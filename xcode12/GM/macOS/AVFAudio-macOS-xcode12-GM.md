#AVFAudio.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h	2020-08-13 13:17:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h	2020-08-10 13:40:50.000000000 -0400
@@ -6,6 +6,7 @@
 */
 
 #import <AVFAudio/AVAudioTypes.h>
+#import <CoreAudio/CoreAudioTypes.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2020-08-21 13:21:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2020-08-10 13:40:51.000000000 -0400
@@ -2,9 +2,10 @@
 	File:		AVAudioConverter.h
 	Framework:	AVFoundation
 	
-	Copyright (c) 2014-2020 Apple Inc. All Rights Reserved.
+	Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
 */
 
+#import <AVFAudio/AVAudioTypes.h>
 #import <AVFAudio/AVAudioFormat.h>
 #import <AVFAudio/AVAudioBuffer.h>
 
@@ -12,15 +13,19 @@
 
 /*! @enum AVAudioConverterPrimeMethod
     @abstract values for the primeMethod property. See further discussion under AVAudioConverterPrimeInfo.
+     
+        AVAudioConverterPrimeMethod_Pre
+            Primes with leading + trailing input frames.
+     
+        AVAudioConverterPrimeMethod_Normal
+			Only primes with trailing (zero latency). Leading frames are assumed to be silence.
+     
+        AVAudioConverterPrimeMethod_None
+			Acts in "latency" mode. Both leading and trailing frames assumed to be silence.
 */
 typedef NS_ENUM(NSInteger, AVAudioConverterPrimeMethod) {
-	/// Primes with leading + trailing input frames.
     AVAudioConverterPrimeMethod_Pre       = 0,
-    
-    /// Only primes with trailing (zero latency). Leading frames are assumed to be silence.
     AVAudioConverterPrimeMethod_Normal    = 1,
-    
-    /// Acts in "latency" mode. Both leading and trailing frames assumed to be silence.
     AVAudioConverterPrimeMethod_None      = 2
 };
 
@@ -28,38 +33,6 @@
     @struct     AVAudioConverterPrimeInfo
     @abstract   This struct is the value of the primeInfo property and specifies priming information.
     
-	When using convertToBuffer:error:withInputFromBlock: (either a single call or a series of calls), some
-	conversions, particularly involving sample-rate conversion, ideally require a certain
-	number of input frames previous to the normal start input frame and beyond the end of
-	the last expected input frame in order to yield high-quality results.
-	
-	These are expressed in the leadingFrames and trailingFrames members of the structure.
-	
-	The very first call to convertToBuffer:error:withInputFromBlock:, or first call after
-	reset, will request additional input frames beyond those normally
-	expected in the input proc callback to fulfill this first AudioConverterFillComplexBuffer()
-	request. The number of additional frames requested, depending on the prime method, will
-	be approximately:
-
-	Prime method						| Additional frames
-	------------------------------------|----------------------
-	AVAudioConverterPrimeMethod_Pre     | leadingFrames + trailingFrames
-	AVAudioConverterPrimeMethod_Normal  | trailingFrames
-	AVAudioConverterPrimeMethod_None    | 0
-
-	Thus, in effect, the first input proc callback(s) may provide not only the leading
-	frames, but also may "read ahead" by an additional number of trailing frames depending
-	on the prime method.
-
-	AVAudioConverterPrimeMethod_None is useful in a real-time application processing live input,
-	in which case trailingFrames (relative to input sample rate) of through latency will be
-	seen at the beginning of the output of the AudioConverter.  In other real-time
-	applications such as DAW systems, it may be possible to provide these initial extra
-	audio frames since they are stored on disk or in memory somewhere and
-	AVAudioConverterPrimeMethod_Pre may be preferable.  The default method is
-	AVAudioConverterPrimeMethod_Normal, which requires no pre-seeking of the input stream and
-	generates no latency at the output.
-
     @field      leadingFrames
         Specifies the number of leading (previous) input frames, relative to the normal/desired
         start input frame, required by the converter to perform a high quality conversion. If
@@ -77,6 +50,39 @@
         AVAudioConverterPrimeMethod_None. If no more frames of input are available in the input stream
         (because, for example, the desired end frame is at the end of an audio file), then zero
         (silent) trailing frames will be synthesized for the client.
+            
+    @discussion
+        When using convertToBuffer:error:withInputFromBlock: (either a single call or a series of calls), some
+        conversions, particularly involving sample-rate conversion, ideally require a certain
+        number of input frames previous to the normal start input frame and beyond the end of
+        the last expected input frame in order to yield high-quality results.
+        
+        These are expressed in the leadingFrames and trailingFrames members of the structure.
+        
+        The very first call to convertToBuffer:error:withInputFromBlock:, or first call after
+        reset, will request additional input frames beyond those normally
+        expected in the input proc callback to fulfill this first AudioConverterFillComplexBuffer()
+        request. The number of additional frames requested, depending on the prime method, will
+        be approximately:
+
+        <pre>
+            AVAudioConverterPrimeMethod_Pre       leadingFrames + trailingFrames
+            AVAudioConverterPrimeMethod_Normal    trailingFrames
+            AVAudioConverterPrimeMethod_None      0
+        </pre>
+
+        Thus, in effect, the first input proc callback(s) may provide not only the leading
+        frames, but also may "read ahead" by an additional number of trailing frames depending
+        on the prime method.
+
+        AVAudioConverterPrimeMethod_None is useful in a real-time application processing live input,
+        in which case trailingFrames (relative to input sample rate) of through latency will be
+        seen at the beginning of the output of the AudioConverter.  In other real-time
+        applications such as DAW systems, it may be possible to provide these initial extra
+        audio frames since they are stored on disk or in memory somewhere and
+        AVAudioConverterPrimeMethod_Pre may be preferable.  The default method is
+        AVAudioConverterPrimeMethod_Normal, which requires no pre-seeking of the input stream and
+        generates no latency at the output.
 */
 typedef struct AVAudioConverterPrimeInfo {
     AVAudioFrameCount      leadingFrames;
@@ -84,75 +90,70 @@
 } AVAudioConverterPrimeInfo;
 
 
-/*! @enum		AVAudioConverterInputStatus
-    @abstract	You must return one of these codes from your AVAudioConverterInputBlock.
+/*! @enum AVAudioConverterInputStatus
+    @abstract You must return one of these codes from your AVAudioConverterInputBlock.
+     
+        AVAudioConverterInputStatus_HaveData
+            This is the normal case where you supply data to the converter.
+     
+        AVAudioConverterInputStatus_NoDataNow
+			If you are out of data for now, set *ioNumberOfPackets = 0 and return AVAudioConverterInputStatus_NoDataNow and the 
+			conversion routine will return as much output as could be converted with the input already supplied.
+     
+        AVAudioConverterInputStatus_EndOfStream
+			If you are at the end of stream, set *ioNumberOfPackets = 0 and return AVAudioConverterInputStatus_EndOfStream.
 */
 typedef NS_ENUM(NSInteger, AVAudioConverterInputStatus) {
-	/// This is the normal case where you supply data to the converter.
 	AVAudioConverterInputStatus_HaveData    = 0,
-	
-	/// If you are out of data for now, set *ioNumberOfPackets = 0 and return
-	// AVAudioConverterInputStatus_NoDataNow; the  conversion routine will return as much output as
-	// could be converted with the input already supplied.
 	AVAudioConverterInputStatus_NoDataNow   = 1,
-	
-	/// If you are at the end of stream, set *ioNumberOfPackets = 0 and return
-	/// AVAudioConverterInputStatus_EndOfStream.
 	AVAudioConverterInputStatus_EndOfStream = 2
 }  NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*! @enum AVAudioConverterOutputStatus
     @abstract These values are returned from convertToBuffer:error:withInputFromBlock:
+
+		AVAudioConverterOutputStatus_HaveData
+			All of the requested data was returned.
+
+		AVAudioConverterOutputStatus_InputRanDry
+			Not enough input was available to satisfy the request at the current time. The output buffer contains as much as could be converted.
+			
+		AVAudioConverterOutputStatus_EndOfStream
+			The end of stream has been reached. No data was returned.
+		
+		AVAudioConverterOutputStatus_Error
+			An error occurred.
 */
 typedef NS_ENUM(NSInteger, AVAudioConverterOutputStatus) {
-	/// All of the requested data was returned.
 	AVAudioConverterOutputStatus_HaveData          = 0,
-	
-	/// Not enough input was available to satisfy the request at the current time. The output buffer
-	/// contains as much as could be converted.
 	AVAudioConverterOutputStatus_InputRanDry       = 1,
-	
-	/// The end of stream has been reached. No data was returned.
 	AVAudioConverterOutputStatus_EndOfStream       = 2,
-	
-	/// An error occurred.
 	AVAudioConverterOutputStatus_Error             = 3
 }  NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*! @typedef AVAudioConverterInputBlock
     @abstract A block which will be called by convertToBuffer:error:withInputFromBlock: to get input data as needed. 
-
 	@param  inNumberOfPackets
-		This will be the number of packets required to complete the request. You may supply more or
-		less that this amount. If less, then the input block will get called again.
-
+		This will be the number of packets required to complete the request.
+		You may supply more or less that this amount. If less, then the input block will get called again.
 	@param outStatus
 		The block must set the appropriate AVAudioConverterInputStatus enum value.
-		
-		If you have supplied data, set outStatus to AVAudioConverterInputStatus_HaveData and return
-		an AVAudioBuffer.
-		
-		If you are out of data for now, set outStatus to AVAudioConverterInputStatus_NoDataNow and
-		return nil, and the conversion routine will return as much output as could be converted with
-		the input already supplied.
-		
-		If you are at the end of stream, set outStatus to AVAudioConverterInputStatus_EndOfStream,
-		and return nil.
-		
+		If you have supplied data, set outStatus to AVAudioConverterInputStatus_HaveData and return an AVAudioBuffer.
+		If you are out of data for now, set outStatus to AVAudioConverterInputStatus_NoDataNow and return nil, and the
+		conversion routine will return as much output as could be converted with the input already supplied.
+		If you are at the end of stream, set outStatus to AVAudioConverterInputStatus_EndOfStream, and return nil.
 	@return
-		An AVAudioBuffer containing data to be converted, or nil if at end of stream or no data is
-		available. The data in the returned buffer must not be cleared or re-filled until the input
-		block is called again or the conversion has finished.
+		An AVAudioBuffer containing data to be converted, or nil if at end of stream or no data is available.
+		The data in the returned buffer must not be cleared or re-filled until the input block is called again or the conversion has finished.
 	@discussion
-		convertToBuffer:error:withInputFromBlock: will return as much output as could be converted
-		with the input already supplied.
+		convertToBuffer:error:withInputFromBlock: will return as much output as could be converted with the input already supplied.
 */
 typedef AVAudioBuffer * __nullable (^AVAudioConverterInputBlock)(AVAudioPacketCount inNumberOfPackets, AVAudioConverterInputStatus* outStatus);
 
 /*!
 	@class AVAudioConverter
 	@abstract
-		Converts streams of audio between various formats.
+		AVAudioConverter converts streams of audio between various formats.
 */
 API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AVAudioConverter : NSObject {
@@ -190,49 +191,45 @@
 /*! @property channelMap
     @abstract An array of integers indicating from which input to derive each output.
 	@discussion 
-		The array has size equal to the number of output channels. Each element's value is the input
-		channel number, starting with zero, that is to be copied to that output. A negative value
-		means that the output channel will have no source and will be silent. Setting a channel map
-		overrides channel mapping due to any channel layouts in the input and output formats that
-		may have been supplied.
+		The array has size equal to the number of output channels. Each element's value is
+		the input channel number, starting with zero, that is to be copied to that output. A negative value means 
+		that the output channel will have no source and will be silent.
+		Setting a channel map overrides channel mapping due to any channel layouts in the input and output formats that may have been supplied.
 */
 @property (nonatomic, retain) NSArray<NSNumber *> *channelMap;
 
-/*! @property	magicCookie
-	@abstract	Decoders require some data in the form of a magicCookie in order to decode properly.
-				Encoders will produce a magicCookie.
+/*! @property magicCookie
+    @abstract Decoders require some data in the form of a magicCookie in order to decode properly. Encoders will produce a magicCookie.
 */
 @property (nonatomic, retain, nullable) NSData *magicCookie;
 
-/*! @property	downmix
-    @abstract	If YES and channel remapping is necessary, then channels will be mixed as
-    			appropriate instead of remapped. Default value is NO.
+/*! @property downmix
+    @abstract If YES and channel remapping is necessary, then channels will be mixed as appropriate instead of remapped. Default value is NO.
 */
 @property (nonatomic) BOOL downmix;
 
-/*! @property	dither
-    @abstract	Setting YES will turn on dither, if dither makes sense in given the current formats
-    			and settings. Default value is NO.
+/*! @property dither
+    @abstract Setting YES will turn on dither, if dither makes sense in given the current formats and settings. Default value is NO.
 */
 @property (nonatomic) BOOL dither;
 
-/*! @property	sampleRateConverterQuality
-    @abstract	An AVAudioQuality value as defined in AVAudioSettings.h.
+/*! @property sampleRateConverterQuality
+    @abstract An AVAudioQuality value as defined in AVAudioSettings.h.
 */
 @property (nonatomic) NSInteger sampleRateConverterQuality;
 
-/*! @property	sampleRateConverterAlgorithm
-    @abstract	An AVSampleRateConverterAlgorithmKey value as defined in AVAudioSettings.h.
+/*! @property sampleRateConverterAlgorithm
+    @abstract An AVSampleRateConverterAlgorithmKey value as defined in AVAudioSettings.h.
 */
 @property (nonatomic, retain, nullable) NSString *sampleRateConverterAlgorithm;
 
-/*! @property	primeMethod
-    @abstract	Indicates the priming method to be used by the sample rate converter or decoder.
+/*! @property primeMethod
+    @abstract Indicates the priming method to be used by the sample rate converter or decoder.
 */
 @property (nonatomic) AVAudioConverterPrimeMethod primeMethod;
 
-/*! @property	primeInfo
-    @abstract	Indicates the the number of priming frames.
+/*! @property primeInfo
+    @abstract Indicates the the number of priming frames .
 */
 @property (nonatomic) AVAudioConverterPrimeInfo primeInfo;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h	2020-08-21 13:04:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h	2020-08-10 13:40:51.000000000 -0400
@@ -5,6 +5,7 @@
 	Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
 */
 
+#import <AVFAudio/AVAudioTypes.h>
 #import <AVFAudio/AVAudioBuffer.h>
 #import <AVFAudio/AVAudioConnectionPoint.h>
 #import <AVFAudio/AVAudioIONode.h>
@@ -119,43 +120,31 @@
 		returned status code, on exit, the output buffer's mDataByteSize 
 		(outBuffer->mBuffers[x].mDataByteSize) will indicate the number of PCM data bytes rendered by
 		the engine.
-
-	Use this if you want to render the engine from a realtime context when it is operating in
-	the manual rendering mode. See `AVAudioEngine(manualRenderingBlock)` for details.
-
-	Note that when using AVAudioEngine manual rendering with
-	`AVAudioEngineManualRenderingModeRealtime`, calling into the engine or related classes
-	from a non-realtime thread (e.g. for setting or getting node properties), can cause
-	`AVAudioEngineManualRenderingBlock` on the IO thread to return
-	`AVAudioEngineManualRenderingStatusCannotDoInCurrentContext`.
-
-	This is because interacting with some of these properties requires synchronization between
-	the realtime and calling threads.
-
-	In such a case, the client could implement their own synchronization between their realtime
-	and non-realtime threads and retry calling `AVAudioEngineManualRenderingBlock`.
+ 	@discussion
+		Use this if you want to render the engine from a realtime context when it is operating in
+		the manual rendering mode. See `AVAudioEngine(manualRenderingBlock)` for details.
 */
 typedef AVAudioEngineManualRenderingStatus (^AVAudioEngineManualRenderingBlock)(AVAudioFrameCount numberOfFrames, AudioBufferList *outBuffer, OSStatus * __nullable outError) API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /*!
 	@class AVAudioEngine
-
-	An AVAudioEngine contains a group of connected AVAudioNodes ("nodes"), each of which performs
-	an audio signal generation, processing, or input/output task.
-	
-	Nodes are created separately and attached to the engine.
-
-	The engine supports dynamic connection, disconnection and removal of nodes while running,
-	with only minor limitations:
-	- all dynamic reconnections must occur upstream of a mixer
-	- while removals of effects will normally result in the automatic connection of the adjacent
-		nodes, removal of a node which has differing input vs. output channel counts, or which
-		is a mixer, is likely to result in a broken graph.
-
-	By default, the engine is connected to an audio device and automatically renders in realtime. 
-	It can also be configured to operate in manual rendering mode, i.e. not connected to an
-	audio device and rendering in response to requests from the client, normally at or
-	faster than realtime rate.
+	@discussion
+		An AVAudioEngine contains a group of connected AVAudioNodes ("nodes"), each of which performs
+		an audio signal generation, processing, or input/output task.
+		
+		Nodes are created separately and attached to the engine.
+
+		The engine supports dynamic connection, disconnection and removal of nodes while running,
+		with only minor limitations:
+		- all dynamic reconnections must occur upstream of a mixer
+		- while removals of effects will normally result in the automatic connection of the adjacent
+			nodes, removal of a node which has differing input vs. output channel counts, or which
+			is a mixer, is likely to result in a broken graph.
+ 
+		By default, the engine is connected to an audio device and automatically renders in realtime. 
+		It can also be configured to operate in manual rendering mode, i.e. not connected to an
+		audio device and rendering in response to requests from the client, normally at or
+		faster than realtime rate.
 */
 API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioEngine : NSObject {
@@ -166,10 +155,10 @@
 /*! @method init
 	@abstract
 		Initialize a new engine.
-
-	On creation, the engine is by default connected to an audio device and automatically renders 
-	in realtime. It can be configured to operate in manual rendering mode through 
-	`enableManualRenderingMode:format:maximumFrameCount:error:`.
+	@discussion
+		On creation, the engine is by default connected to an audio device and automatically renders 
+		in realtime. It can be configured to operate in manual rendering mode through 
+		`enableManualRenderingMode:format:maximumFrameCount:error:`.
 */
 - (instancetype)init;
 
@@ -178,29 +167,29 @@
 		Take ownership of a new node.
 	@param node
 		The node to be attached to the engine.
-
-	To support the instantiation of arbitrary AVAudioNode subclasses, instances are created
-	externally to the engine, but are not usable until they are attached to the engine via
-	this method. Thus the idiom, without ARC, is:
-
-	```
-	// when building engine:
-	AVAudioNode *_player;	// member of controller class (for example)
-	...
-	_player = [[AVAudioPlayerNode alloc] init];
-	[engine attachNode: _player];
-	...
-	// when destroying engine (without ARC)
-	[_player release];
-	```
+	@discussion
+		To support the instantiation of arbitrary AVAudioNode subclasses, instances are created
+		externally to the engine, but are not usable until they are attached to the engine via
+		this method. Thus the idiom, without ARC, is:
+
+<pre>
+// when building engine:
+AVAudioNode *_player;	// member of controller class (for example)
+...
+_player = [[AVAudioPlayerNode alloc] init];
+[engine attachNode: _player];
+...
+// when destroying engine (without ARC)
+[_player release];
+</pre>
 */
 - (void)attachNode:(AVAudioNode *)node;
 
 /*!	@method detachNode:
 	@abstract
 		Detach a node previously attached to the engine.
-
-	If necessary, the engine will safely disconnect the node before detaching it.
+	@discussion
+		If necessary, the engine will safely disconnect the node before detaching it.
 */
 - (void)detachNode:(AVAudioNode *)node;
 
@@ -219,23 +208,23 @@
 		If non-nil, the format of the source node's output bus is set to this
 		format. In all cases, the format of the destination node's input bus is set to
 		match that of the source node's output bus.
-
-	Nodes have input and output buses (AVAudioNodeBus). Use this method to establish
-	one-to-one connections betweeen nodes. Connections made using this method are always
-	one-to-one, never one-to-many or many-to-one.
-
-	Note that any pre-existing connection(s) involving the source's output bus or the
-	destination's input bus will be broken.
+	@discussion
+		Nodes have input and output buses (AVAudioNodeBus). Use this method to establish
+		one-to-one connections betweeen nodes. Connections made using this method are always
+		one-to-one, never one-to-many or many-to-one.
+	
+		Note that any pre-existing connection(s) involving the source's output bus or the
+		destination's input bus will be broken.
 */
 - (void)connect:(AVAudioNode *)node1 to:(AVAudioNode *)node2 fromBus:(AVAudioNodeBus)bus1 toBus:(AVAudioNodeBus)bus2 format:(AVAudioFormat * __nullable)format;
 
 /*!	@method connect:to:format:
 	@abstract
 		Establish a connection between two nodes
-
-	This calls connect:to:fromBus:toBus:format: using bus 0 on the source node,
-	and bus 0 on the destination node, except in the case of a destination which is a mixer,
-	in which case the destination is the mixer's nextAvailableInputBus.
+	@discussion
+		This calls connect:to:fromBus:toBus:format: using bus 0 on the source node,
+		and bus 0 on the destination node, except in the case of a destination which is a mixer,
+		in which case the destination is the mixer's nextAvailableInputBus.
 */
 - (void)connect:(AVAudioNode *)node1 to:(AVAudioNode *)node2 format:(AVAudioFormat * __nullable)format;
 
@@ -253,26 +242,26 @@
 		If non-nil, the format of the source node's output bus is set to this
 		format. In all cases, the format of the destination nodes' input bus is set to
 		match that of the source node's output bus
-
-	Use this method to establish connections from a source node to multiple destination nodes.
-	Connections made using this method are either one-to-one (when a single destination
-	connection is specified) or one-to-many (when multiple connections are specified), but 
-	never many-to-one.
-
-	To incrementally add a new connection to a source node, use this method with an array
-	of AVAudioConnectionPoint objects comprising of pre-existing connections (obtained from
-	`outputConnectionPointsForNode:outputBus:`) and the new connection.
-
-	Note that any pre-existing connection involving the destination's input bus will be 
-	broken. And, any pre-existing connection on source node which is not a part of the
-	specified destination connection array will also be broken.
-
-	Also note that when the output of a node is split into multiple paths, all the paths
-	must render at the same rate until they reach a common mixer.
-	In other words, starting from the split node until the common mixer node where all split 
-	paths terminate, you cannot have:
-		- any AVAudioUnitTimeEffect
-		- any sample rate conversion
+	@discussion
+		Use this method to establish connections from a source node to multiple destination nodes.
+		Connections made using this method are either one-to-one (when a single destination
+		connection is specified) or one-to-many (when multiple connections are specified), but 
+		never many-to-one.
+
+		To incrementally add a new connection to a source node, use this method with an array
+		of AVAudioConnectionPoint objects comprising of pre-existing connections (obtained from
+		`outputConnectionPointsForNode:outputBus:`) and the new connection.
+ 
+		Note that any pre-existing connection involving the destination's input bus will be 
+		broken. And, any pre-existing connection on source node which is not a part of the
+		specified destination connection array will also be broken.
+
+		Also note that when the output of a node is split into multiple paths, all the paths
+		must render at the same rate until they reach a common mixer.
+		In other words, starting from the split node until the common mixer node where all split 
+		paths terminate, you cannot have:
+			- any AVAudioUnitTimeEffect
+			- any sample rate conversion
 */
 - (void)connect:(AVAudioNode *)sourceNode toConnectionPoints:(NSArray<AVAudioConnectionPoint *> *)destNodes fromBus:(AVAudioNodeBus)sourceBus format:(AVAudioFormat * __nullable)format API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
@@ -291,8 +280,8 @@
 		Remove a connection between two nodes.
 	@param node 
 		The node whose inputs are to be disconnected
-
-	Connections are broken on each of the node's input busses.
+	@discussion
+		Connections are broken on each of the node's input busses.
 */
 - (void)disconnectNodeInput:(AVAudioNode *)node;
 
@@ -311,17 +300,17 @@
 		Remove a connection between two nodes.
 	@param node 
 		The node whose outputs are to be disconnected
-
-	Connections are broken on each of the node's output busses.
+	@discussion
+		Connections are broken on each of the node's output busses.
 */
 - (void)disconnectNodeOutput:(AVAudioNode *)node;
 
 /*!	@method prepare
 	@abstract
 		Prepare the engine for starting.
-
-	This method preallocates many of the resources the engine requires in order to start.
-	It can be used to be able to start more responsively.
+	@discussion
+		This method preallocates many of the resources the engine requires in order to start.
+		It can be used to be able to start more responsively.
 */
 - (void)prepare;
 
@@ -330,43 +319,43 @@
 		Start the engine.
 	@return
 		YES for success
-
-	Calls prepare if it has not already been called since stop.
-
-	When the engine is rendering to/from an audio device, starts the audio hardware via the
-	AVAudioInputNode and/or AVAudioOutputNode instances in the engine. Audio begins to flow 
-	through the engine.
-	Reasons for potential failure to start in this mode include:
-	1. There is problem in the structure of the graph. Input can't be routed to output or to a
-		recording tap through converter type nodes.
-	2. An AVAudioSession error.
-	3. The driver failed to start the hardware.
-
-	In manual rendering mode, prepares the engine to render when requested by the client.
+	@discussion
+		Calls prepare if it has not already been called since stop.
+	
+		When the engine is rendering to/from an audio device, starts the audio hardware via the
+		AVAudioInputNode and/or AVAudioOutputNode instances in the engine. Audio begins to flow 
+		through the engine.
+		Reasons for potential failure to start in this mode include:
+		1. There is problem in the structure of the graph. Input can't be routed to output or to a
+			recording tap through converter type nodes.
+		2. An AVAudioSession error.
+		3. The driver failed to start the hardware.
+ 
+		In manual rendering mode, prepares the engine to render when requested by the client.
 */
 - (BOOL)startAndReturnError:(NSError **)outError;
 
 /*!	@method pause
 	@abstract
 		Pause the engine.
+	@discussion
+		When the engine is rendering to/from an audio device, stops the audio hardware and the flow
+		of audio through the engine. When operating in this mode, it is recommended that the engine
+		be paused or stopped (as applicable) when not in use, to minimize power consumption.
 
-	When the engine is rendering to/from an audio device, stops the audio hardware and the flow
-	of audio through the engine. When operating in this mode, it is recommended that the engine
-	be paused or stopped (as applicable) when not in use, to minimize power consumption.
-
-	Pausing the engine does not deallocate the resources allocated by prepare. Resume the
-	engine by invoking start again.
+		Pausing the engine does not deallocate the resources allocated by prepare. Resume the
+		engine by invoking start again.
 */
 - (void)pause;
 
 /*!	@method reset
 	@abstract reset
 		Reset all of the nodes in the engine.
-
-	This will reset all of the nodes in the engine. This is useful, for example, for silencing
-	reverb and delay tails.
-
-	In manual rendering mode, the render timeline is reset to a sample time of zero.
+	@discussion
+		This will reset all of the nodes in the engine. This is useful, for example, for silencing
+		reverb and delay tails.
+ 
+		In manual rendering mode, the render timeline is reset to a sample time of zero.
 */
 - (void)reset;
 
@@ -390,10 +379,10 @@
 	@return	
 		An AVAudioConnectionPoint object with connection information on the node's
 		specified input bus.
-
-	Connections are always one-to-one or one-to-many, never many-to-one.
-
-	Returns nil if there is no connection on the node's specified input bus.
+	@discussion
+		Connections are always one-to-one or one-to-many, never many-to-one.
+ 
+		Returns nil if there is no connection on the node's specified input bus.
 */
 - (AVAudioConnectionPoint * __nullable)inputConnectionPointForNode:(AVAudioNode *)node inputBus:(AVAudioNodeBus)bus API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
@@ -407,10 +396,10 @@
 	@return
 		An array of AVAudioConnectionPoint objects with connection information on the node's
 		specified output bus.
-
-	Connections are always one-to-one or one-to-many, never many-to-one.
-
-	Returns an empty array if there are no connections on the node's specified output bus.
+	@discussion
+		Connections are always one-to-one or one-to-many, never many-to-one.
+ 
+		Returns an empty array if there are no connections on the node's specified output bus.
 */
 - (NSArray<AVAudioConnectionPoint *> *)outputConnectionPointsForNode:(AVAudioNode *)node outputBus:(AVAudioNodeBus)bus API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
@@ -425,42 +414,42 @@
 /*! @property outputNode
 	@abstract
 		The engine's singleton output node.
-
-	Audio output is performed via an output node. The engine creates a singleton on demand when
-	this property is first accessed. Connect another node to the input of the output node, or
-	obtain a mixer that is connected there by default, using the "mainMixerNode" property.
-
-	When the engine is rendering to/from an audio device, the AVAudioSesssion category and/or
-	availability of hardware determine whether an app can perform output. Check the output
-	format of output node (i.e. hardware format) for non-zero sample rate and channel count to
-	see if output is enabled. 
-	Trying to perform output through the output node when it is not enabled or available will 
-	cause the engine to throw an error (when possible) or an exception.
-
-	In manual rendering mode, the output format of the output node will determine the
-	render format of the engine. It can be changed through
-	`enableManualRenderingMode:format:maximumFrameCount:error:`.
+	@discussion
+		Audio output is performed via an output node. The engine creates a singleton on demand when
+		this property is first accessed. Connect another node to the input of the output node, or
+		obtain a mixer that is connected there by default, using the "mainMixerNode" property.
+ 
+		When the engine is rendering to/from an audio device, the AVAudioSesssion category and/or
+		availability of hardware determine whether an app can perform output. Check the output
+		format of output node (i.e. hardware format) for non-zero sample rate and channel count to
+		see if output is enabled. 
+		Trying to perform output through the output node when it is not enabled or available will 
+		cause the engine to throw an error (when possible) or an exception.
+ 
+		In manual rendering mode, the output format of the output node will determine the
+		render format of the engine. It can be changed through
+		`enableManualRenderingMode:format:maximumFrameCount:error:`.
 */
 @property (readonly, nonatomic) AVAudioOutputNode *outputNode;
 
 /*! @property inputNode
 	@abstract
 		The engine's singleton input node.
-
-	Audio input is performed via an input node. The engine creates a singleton on demand when
-	this property is first accessed. To receive input, connect another node from the output of 
-	the input node, or create a recording tap on it.
-
-	When the engine is rendering to/from an audio device, the AVAudioSesssion category and/or
-	availability of hardware determine whether an app can perform input (e.g. input hardware is
-	not available on tvos). Check for the input node's input format (i.e. hardware format) for
-	non-zero sample rate and channel count to see if input is enabled.
-	Trying to perform input through the input node when it is not enabled or available will 
-	cause the engine to throw an error (when possible) or an exception.
-
-	In manual rendering mode, the input node can be used to synchronously supply data to
-	the engine while it is rendering (see 
-	`AVAudioInputNode(setManualRenderingInputPCMFormat:inputBlock:)`.
+	@discussion
+		Audio input is performed via an input node. The engine creates a singleton on demand when
+		this property is first accessed. To receive input, connect another node from the output of 
+		the input node, or create a recording tap on it.
+ 
+		When the engine is rendering to/from an audio device, the AVAudioSesssion category and/or
+		availability of hardware determine whether an app can perform input (e.g. input hardware is
+		not available on tvos). Check for the input node's input format (i.e. hardware format) for
+		non-zero sample rate and channel count to see if input is enabled.
+		Trying to perform input through the input node when it is not enabled or available will 
+		cause the engine to throw an error (when possible) or an exception.
+
+		In manual rendering mode, the input node can be used to synchronously supply data to
+		the engine while it is rendering (see 
+		`AVAudioInputNode(setManualRenderingInputPCMFormat:inputBlock:)`.
 */
 @property (readonly, nonatomic) AVAudioInputNode *inputNode  API_AVAILABLE(macos(10.10), ios(8.0), watchos(4.0), tvos(11.0));
 
@@ -468,18 +457,12 @@
 /*! @property mainMixerNode
 	@abstract
 		The engine's optional singleton main mixer node.
-
-	The engine will construct a singleton main mixer and connect it to the outputNode on demand,
-	when this property is first accessed. You can then connect additional nodes to the mixer.
-
-	If the client has never explicitly set the connection format between the mainMixerNode and
-	the outputNode, the engine will always set/update the format to track the format of the outputNode
-	on (re)start, even after an AVAudioEngineConfigurationChangeNotification.
-	Otherwise, it's the client's responsibility to set/update this connection format after an
-	AVAudioEngineConfigurationChangeNotification.
-
-	By default, the mixer's output format (sample rate and channel count) will track the format 
-	of the output node. You may however make the connection explicitly with a different format.
+	@discussion
+		The engine will construct a singleton main mixer and connect it to the outputNode on demand,
+		when this property is first accessed. You can then connect additional nodes to the mixer.
+		
+		By default, the mixer's output format (sample rate and channel count) will track the format 
+		of the output node. You may however make the connection explicitly with a different format.
 */
 @property (readonly, nonatomic) AVAudioMixerNode *mainMixerNode;
 
@@ -494,19 +477,19 @@
 		When auto shutdown is enabled, the engine can start and stop the audio hardware dynamically,
 		to conserve power. This is the enforced behavior on watchOS and can be optionally enabled on
 		other platforms.
-
-	To conserve power, it is advised that the client pause/stop the engine when not in use.
-	But when auto shutdown is enabled, the engine will stop the audio hardware if it was running 
-	idle for a certain duration, and restart it later when required.
-	Note that, because this operation is dynamic, it may affect the start times of the source 
-	nodes (e.g. `AVAudioPlayerNode`), if the engine has to resume from its shutdown state.
-
-	On watchOS, auto shutdown is always enabled. On other platforms, it is disabled by
-	default, but the client can enable it if needed.
-
-	This property is applicable only when the engine is rendering to/from an audio device. If
-	the value is changed when the engine is in manual rendering mode, it will take effect
-	whenever the engine is switched to render to/from the audio device.
+	@discussion
+		To conserve power, it is advised that the client pause/stop the engine when not in use.
+		But when auto shutdown is enabled, the engine will stop the audio hardware if it was running 
+		idle for a certain duration, and restart it later when required.
+		Note that, because this operation is dynamic, it may affect the start times of the source 
+		nodes (e.g. `AVAudioPlayerNode`), if the engine has to resume from its shutdown state.
+ 
+		On watchOS, auto shutdown is always enabled. On other platforms, it is disabled by
+		default, but the client can enable it if needed.
+ 
+		This property is applicable only when the engine is rendering to/from an audio device. If
+		the value is changed when the engine is in manual rendering mode, it will take effect
+		whenever the engine is switched to render to/from the audio device.
 */
 @property (nonatomic, getter=isAutoShutdownEnabled) BOOL autoShutdownEnabled API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) API_UNAVAILABLE(watchos);
 
@@ -521,60 +504,52 @@
 
 /*!	@method enableManualRenderingMode:format:maximumFrameCount:error:
 	@abstract
-		Set the engine to operate in a manual rendering mode with the specified render format and
+		Set the engine to operate in manual rendering mode with the specified render format and
 		maximum frame count.
-	@param mode
-		The manual rendering mode to use.
 	@param pcmFormat
-		The format of the output PCM audio data from the engine.
+		The format of the output PCM audio data from the engine
 	@param maximumFrameCount
 		The maximum number of PCM sample frames the engine will be asked to produce in any single
-		render call.
+		render call
  	@param outError
 		On exit, if the engine cannot switch to the manual rendering mode, a description of the
-		error (see `AVAudioEngineManualRenderingError` for the possible errors).
+		error (see `AVAudioEngineManualRenderingError` for the possible errors)
 	@return
-		YES for success.
-
-	Use this method to configure the engine to render in response to requests from the client.
-
-	The engine must be in a stopped state before calling this method.
-	The render format must be a PCM format and match the format of the buffer to which
-	the engine is asked to render (see `renderOffline:toBuffer:error:`).
-
-	It is advised to enable manual rendering mode soon after the engine is created, and
-	before accessing any of mainMixerNode, inputNode or outputNode of the engine.
-	Otherwise, accessing or interacting with the engine before enabling manual rendering
-	mode could have the unintended side-effect of configuring the hardware for device-rendering
-	mode.
-
-	The input data in manual rendering mode can be supplied through the source nodes, e.g.
-	`AVAudioPlayerNode`, `AVAudioInputNode` etc.
-
-	When switching to manual rendering mode, the engine:
-	1. Switches the input and output nodes to manual rendering mode. Their input and output
-	   formats may change.
-	2. Removes any taps previously installed on the input and output nodes.
-	3. Maintains all the engine connections as is.
+		YES for success
+	@discussion
+		Use this method to configure the engine to render in response to requests from the client.
+ 
+		The engine must be in a stopped state before calling this method.
+		The render format must be a PCM format and match the format of the buffer to which
+		the engine is asked to render (see `renderOffline:toBuffer:error:`).
+ 
+		The input data in manual rendering mode can be supplied through the source nodes, e.g.
+		`AVAudioPlayerNode`, `AVAudioInputNode` etc.
+ 
+ 		When switching to manual rendering mode, the engine:
+		1. Switches the input and output nodes to manual rendering mode. Their input and output
+		   formats may change.
+		2. Removes any taps previously installed on the input and output nodes.
+		3. Maintains all the engine connections as is.
 
-	Reasons for potential failure when switching to manual rendering mode include:
-	- Engine is not in a stopped state.
+		Reasons for potential failure when switching to manual rendering mode include:
+		- Engine is not in a stopped state.
 */
 - (BOOL)enableManualRenderingMode:(AVAudioEngineManualRenderingMode)mode format:(AVAudioFormat *)pcmFormat maximumFrameCount:(AVAudioFrameCount)maximumFrameCount error:(NSError **)outError API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /*!	@method disableManualRenderingMode
 	@abstract
 		Set the engine to render to/from an audio device.
-
-	When disabling the manual rendering mode, the engine:
-	1. Stops and resets itself (see `stop` and `reset`).
-	2. Switches the output/input nodes to render to/from an audio device. Their input and
-	   output formats may change.
-	3. Removes any taps previously installed on the input and output nodes.
-	4. Maintains all the engine connections as is.
-
-	Calling this method when the engine is already rendering to/from an audio device has no 
-	effect.
+	@discussion
+ 		When disabling the manual rendering mode, the engine:
+		1. Stops and resets itself (see `stop` and `reset`).
+		2. Switches the output/input nodes to render to/from an audio device. Their input and
+		   output formats may change.
+		3. Removes any taps previously installed on the input and output nodes.
+		4. Maintains all the engine connections as is.
+ 
+		Calling this method when the engine is already rendering to/from an audio device has no 
+		effect.
 */
 - (void)disableManualRenderingMode API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
@@ -592,42 +567,42 @@
 		One of the status codes from `AVAudioEngineManualRenderingStatus`. Irrespective of the
 		returned status code, on exit, the output buffer's frameLength will indicate the number of
 		PCM samples rendered by the engine
-
-	The engine must be in the offline manual rendering mode 
-	(`AVAudioEngineManualRenderingModeOffline`) and started before calling this method.
+	@discussion
+		The engine must be in the offline manual rendering mode 
+		(`AVAudioEngineManualRenderingModeOffline`) and started before calling this method.
  
-	The format of the buffer must match the render format set through 
-	`enableManualRenderingMode:format:maximumFrameCount:error:`. The buffer capacity must be
-	greater than or equal to the number of samples asked to render.
-	On exit, the buffer's frameLength will indicate the number of PCM samples rendered by the 
-	engine.
-
-	The engine's timeline in manual rendering mode starts at a sample time of zero, and is in
-	terms of the render format's sample rate. Resetting the engine (see `reset`) will reset the
-	timeline back to zero.
-
-	When rendering in `AVAudioEngineManualRenderingModeRealtime`, this ObjC render method 
-	must not be used, an error is returned otherwise. Use the block based render call
-	(`manualRenderingBlock`) in that mode instead.
+		The format of the buffer must match the render format set through 
+		`enableManualRenderingMode:format:maximumFrameCount:error:`. The buffer capacity must be
+		greater than or equal to the number of samples asked to render.
+		On exit, the buffer's frameLength will indicate the number of PCM samples rendered by the 
+		engine.
+ 
+ 		The engine's timeline in manual rendering mode starts at a sample time of zero, and is in
+		terms of the render format's sample rate. Resetting the engine (see `reset`) will reset the
+		timeline back to zero.
+ 
+ 		When rendering in `AVAudioEngineManualRenderingModeRealtime`, this ObjC render method 
+		must not be used, an error is returned otherwise. Use the block based render call
+		(`manualRenderingBlock`) in that mode instead.
 */
 - (AVAudioEngineManualRenderingStatus)renderOffline:(AVAudioFrameCount)numberOfFrames toBuffer:(AVAudioPCMBuffer *)buffer error:(NSError **)outError API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) __attribute__((swift_error(nonnull_error)));
 
 /*!	@property manualRenderingBlock
 	@abstract
 		Block to render the engine operating in manual rendering mode
-
-	This block based render call must be used to render the engine when operating in
-	`AVAudioEngineManualRenderingModeRealtime`. In this mode, the engine operates under
-	realtime constraints and will not make any blocking call (e.g. calling libdispatch, blocking 
-	on a mutex, allocating memory etc.) while rendering. 
-
-	Before invoking the rendering functionality, client must fetch this block and cache the
-	result. The block can then be called from a realtime context, without any possibility of 
-	blocking.
-
-	When rendering in `AVAudioEngineManualRenderingModeOffline`, either this block based render
-	call or	`renderOffline:toBuffer:error:` ObjC method can be used.
-	All the rules outlined in `renderOffline:toBuffer:error:` are applicable here as well.
+	@discussion
+		This block based render call must be used to render the engine when operating in
+		`AVAudioEngineManualRenderingModeRealtime`. In this mode, the engine operates under
+		realtime constraints and will not make any blocking call (e.g. calling libdispatch, blocking 
+		on a mutex, allocating memory etc.) while rendering. 
+ 
+		Before invoking the rendering functionality, client must fetch this block and cache the
+		result. The block can then be called from a realtime context, without any possibility of 
+		blocking.
+ 
+		When rendering in `AVAudioEngineManualRenderingModeOffline`, either this block based render
+		call or	`renderOffline:toBuffer:error:` ObjC method can be used.
+		All the rules outlined in `renderOffline:toBuffer:error:` are applicable here as well.
 */
 @property (readonly, nonatomic) AVAudioEngineManualRenderingBlock manualRenderingBlock API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
@@ -641,18 +616,18 @@
 /*! @property manualRenderingMode
 	@abstract
 		The manual rendering mode configured on the engine
-
-	This property is meaningful only when the engine is operating in manual rendering mode,
-	i.e. when `isInManualRenderingMode` returns true.
+	@discussion
+		This property is meaningful only when the engine is operating in manual rendering mode,
+		i.e. when `isInManualRenderingMode` returns true.
 */
 @property (readonly, nonatomic) AVAudioEngineManualRenderingMode manualRenderingMode API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /*! @property manualRenderingFormat
 	@abstract
 		The render format of the engine in manual rendering mode.
-
-	Querying this property when the engine is not in manual rendering mode will return an
-	invalid format, with zero sample rate and channel count.
+	@discussion
+		Querying this property when the engine is not in manual rendering mode will return an
+		invalid format, with zero sample rate and channel count.
 */
 @property (readonly, nonatomic) AVAudioFormat *manualRenderingFormat API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
@@ -660,18 +635,18 @@
 	@abstract
 		The maximum number of PCM sample frames the engine can produce in any single render call in 
 		the manual rendering mode.
-
-	Querying this property when the engine is not in manual rendering mode will return zero.
+	@discussion
+		Querying this property when the engine is not in manual rendering mode will return zero.
 */
 @property (readonly, nonatomic) AVAudioFrameCount manualRenderingMaximumFrameCount API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /*! @property manualRenderingSampleTime
 	@abstract
 		Indicates where the engine is on its render timeline in manual rendering mode.
-
-	The timeline in manual rendering mode starts at a sample time of zero, and is in terms
-	of the render format's sample rate. Resetting the engine (see `reset`) will reset the
-	timeline back to zero.
+	@discussion
+		The timeline in manual rendering mode starts at a sample time of zero, and is in terms
+		of the render format's sample rate. Resetting the engine (see `reset`) will reset the
+		timeline back to zero.
 */
 @property (readonly, nonatomic) AVAudioFramePosition manualRenderingSampleTime API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
@@ -693,18 +668,18 @@
         If non-nil, this block is called from the source node's `AUMIDIOutputEventBlock`
         on the realtime thread. The host can tap the MIDI data of the source node through
         this block. May be nil.
+    @discussion
+        Use this method to establish a MIDI only connection between a source node and a
+        destination node that has MIDI input capability.
+
+        The source node can only be a AVAudioUnit node of type `kAudioUnitType_MIDIProcessor`.
+        The destination node types can be `kAudioUnitType_MusicDevice`,
+        `kAudioUnitType_MusicEffect` or `kAudioUnitType_MIDIProcessor`.
 
-	Use this method to establish a MIDI only connection between a source node and a
-	destination node that has MIDI input capability.
-
-	The source node can only be a AVAudioUnit node of type `kAudioUnitType_MIDIProcessor`.
-	The destination node types can be `kAudioUnitType_MusicDevice`,
-	`kAudioUnitType_MusicEffect` or `kAudioUnitType_MIDIProcessor`.
+        Note that any pre-existing MIDI connection involving the destination will be broken.
 
-	Note that any pre-existing MIDI connection involving the destination will be broken.
-
-	Any client installed block on the source node's audio unit `AUMIDIOutputEventBlock`
-	will be overwritten when making the MIDI connection.
+        Any client installed block on the source node's audio unit `AUMIDIOutputEventBlock`
+        will be overwritten when making the MIDI connection.
  */
 - (void)connectMIDI:(AVAudioNode *)sourceNode to:(AVAudioNode *)destinationNode format:(AVAudioFormat * __nullable)format block:(AUMIDIOutputEventBlock __nullable)tapBlock API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
@@ -725,22 +700,22 @@
         If non-nil, this block is called from the source node's `AUMIDIOutputEventBlock`
         on the realtime thread. The host can tap the MIDI data of the source node through
         this block. May be nil.
+    @discussion
+        Use this method to establish a MIDI only connection between a source node and
+        multiple destination nodes.
+
+        The source node can only be a AVAudioUnit node of type `kAudioUnitType_MIDIProcessor`.
+        The destination node types can be `kAudioUnitType_MusicDevice`,
+        `kAudioUnitType_MusicEffect` or `kAudioUnitType_MIDIProcessor`.
+
+        MIDI connections made using this method are either one-to-one (when a single
+        destination connection is specified) or one-to-many (when multiple connections are
+        specified), but never many-to-one.
 
-	Use this method to establish a MIDI only connection between a source node and
-	multiple destination nodes.
-
-	The source node can only be a AVAudioUnit node of type `kAudioUnitType_MIDIProcessor`.
-	The destination node types can be `kAudioUnitType_MusicDevice`,
-	`kAudioUnitType_MusicEffect` or `kAudioUnitType_MIDIProcessor`.
-
-	MIDI connections made using this method are either one-to-one (when a single
-	destination connection is specified) or one-to-many (when multiple connections are
-	specified), but never many-to-one.
+        Note that any pre-existing connection involving the destination will be broken.
 
-	Note that any pre-existing connection involving the destination will be broken.
-
-	Any client installed block on the source node's audio unit `AUMIDIOutputEventBlock`
-	will be overwritten when making the MIDI connection.
+        Any client installed block on the source node's audio unit `AUMIDIOutputEventBlock`
+        will be overwritten when making the MIDI connection.
  */
 - (void)connectMIDI:(AVAudioNode *)sourceNode toNodes:(NSArray<AVAudioNode *> *)destinationNodes format:(AVAudioFormat * __nullable)format block:(AUMIDIOutputEventBlock __nullable)tapBlock API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
@@ -751,9 +726,9 @@
         The node whose MIDI output is to be disconnected.
     @param destinationNode
         The node whose MIDI input is to be disconnected.
-
-	If a tap block is installed on the source node, it will be removed when the last
-	connection from the source node is removed.
+    @discussion
+        If a tap block is installed on the source node, it will be removed when the last
+        connection from the source node is removed.
  */
 - (void)disconnectMIDI:(AVAudioNode *)sourceNode from:(AVAudioNode *)destinationNode API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
@@ -764,9 +739,9 @@
         The node whose MIDI output is to be disconnected.
     @param destinationNodes
         An array of AVAudioNodes specifying nodes whose MIDI input is to be disconnected.
-
-	If a tap block is installed on the source node, it will be removed when the last
-	connection from the source node is removed.
+    @discussion
+        If a tap block is installed on the source node, it will be removed when the last
+        connection from the source node is removed.
  */
 - (void)disconnectMIDI:(AVAudioNode *)sourceNode fromNodes:(NSArray<AVAudioNode *> *)destinationNodes API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
@@ -794,27 +769,25 @@
 	@abstract
 		A notification generated on engine configuration changes when rendering to/from an audio
 		device.
-
-	Register for this notification on your engine instances, as follows:
-	
-	```
-	[[NSNotificationCenter defaultCenter] addObserver: myObject
-		 selector:    @selector(handleInterruption:)
-		 name:        AVAudioEngineConfigurationChangeNotification
-		 object:      engine];
-	```
-
-	When the engine's I/O unit observes a change to the audio input or output hardware's
-	channel count or sample rate, the engine stops itself (see `AVAudioEngine(stop)`), and
-	issues this notification.
-	The nodes remain attached and connected with previously set formats. However, the app
-	must reestablish connections if the connection formats need to change (e.g. in an
-	input node chain, connections must follow the hardware sample rate, while in an output only
-	chain, the output node supports rate conversion).
-
-	Note that the engine must not be deallocated from within the client's notification handler
-	because the callback happens on an internal dispatch queue and can deadlock while trying to
-	synchronously teardown the engine.
+	@discussion
+		Register for this notification on your engine instances, as follows:
+		
+		[[NSNotificationCenter defaultCenter] addObserver: myObject 
+			 selector:    @selector(handleInterruption:)
+			 name:        AVAudioEngineConfigurationChangeNotification
+			 object:      engine];
+
+		When the engine's I/O unit observes a change to the audio input or output hardware's
+		channel count or sample rate, the engine stops itself (see `AVAudioEngine(stop)`), and
+		issues this notification.
+		The nodes remain attached and connected with previously set formats. However, the app 
+		must reestablish connections if the connection formats need to change (e.g. in an 
+		input node chain, connections must follow the hardware sample rate, while in an output only
+		chain, the output node supports rate conversion).
+ 
+		Note that the engine must not be deallocated from within the client's notification handler
+		because the callback happens on an internal dispatch queue and can deadlock while trying to 
+		synchronously teardown the engine.
 */
 extern NSString *const AVAudioEngineConfigurationChangeNotification API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0));
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h	2020-08-21 13:22:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h	2020-08-10 13:40:51.000000000 -0400
@@ -5,6 +5,7 @@
 	Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
 */
 
+#import <AVFAudio/AVAudioTypes.h>
 #import <AVFAudio/AVAudioFormat.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -15,7 +16,7 @@
 /*!
 	@class AVAudioFile
 	@abstract
-		An audio file opened for reading or writing.
+		AVAudioFile represents an audio file opened for reading or writing.
 	@discussion
 		Regardless of the file's actual format, reading and writing the file is done via 
 		`AVAudioPCMBuffer` objects, containing samples in an `AVAudioCommonFormat`,
@@ -59,9 +60,7 @@
 	@param fileURL
 		the path at which to create the file
 	@param settings
-		the format of the file to create (See `AVAudioRecorder`.)  For linear PCM,
-		only interleaved formats are supported for the saved file, non interleaved setting will be
-		ignored and a warning is shown.
+		the format of the file to create (See `AVAudioRecorder`.)
 	@param outError
 		on exit, if an error occurs, a description of the error
 	@discussion
@@ -77,11 +76,9 @@
 	@param fileURL
 		the path at which to create the file
 	@param settings
-		the format of the file to create (See `AVAudioRecorder`.) For linear PCM,
-		only interleaved formats are supported for the saved file, non interleaved setting will be
-		ignored and a warning is shown.
+		the format of the file to create (See `AVAudioRecorder`.)
 	@param format
-		the processing format to use when writing to the file.
+		the processing format to use when writing to the file
 	@param interleaved
 		whether to use an interleaved processing format
 	@param outError
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h	2020-08-21 13:06:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h	2020-08-10 13:40:51.000000000 -0400
@@ -5,6 +5,7 @@
 	Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
 */
 
+#import <AVFAudio/AVAudioTypes.h>
 #import <AVFAudio/AVAudioChannelLayout.h>
 
 #if __has_include(<CoreMedia/CMFormatDescription.h>)
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h	2020-08-21 13:04:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h	2020-08-10 13:40:51.000000000 -0400
@@ -86,8 +86,6 @@
 /*! @method setVoiceProcessingEnabled:error:
     @abstract
         Enable or disable voice processing on the IO node.
-	@param enabled
-		Whether voice processing is to be enabled.
     @param outError
         On exit, if the IO node cannot enable or diable voice processing, a description of the error
     @return
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2020-08-21 13:22:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2020-08-10 13:40:51.000000000 -0400
@@ -16,57 +16,57 @@
 /*! @protocol   AVAudioMixing
     @abstract   Protocol that defines properties applicable to the input bus of a mixer
                 node
-
-	Nodes that conform to the AVAudioMixing protocol can talk to a mixer node downstream,
-	specifically of type AVAudioMixerNode or AVAudioEnvironmentNode. The properties defined
-	by this protocol apply to the respective input bus of the mixer node that the source node is
-	connected to. Note that effect nodes cannot talk to their downstream mixer.
-
-	Properties can be set either on the source node, or directly on individual mixer connections.
-	Source node properties are:
-	- applied to all existing mixer connections when set
-	- applied to new mixer connections
-	- preserved upon disconnection from mixers
-	- not affected by connections/disconnections to/from mixers
-	- not affected by any direct changes to properties on individual mixer connections
-
-	Individual mixer connection properties, when set, will override any values previously derived
-	from the corresponding source node properties. However, if a source node property is
-	subsequently set, it will override the corresponding property value of all individual mixer
-	connections.
-	Unlike source node properties, individual mixer connection properties are not preserved upon
-	disconnection (see `AVAudioMixing(destinationForMixer:bus:)` and `AVAudioMixingDestination`).
-
-	Source nodes that are connected to a mixer downstream can be disconnected from
-	one mixer and connected to another mixer with source node's mixing settings intact.
-	For example, an AVAudioPlayerNode that is being used in a gaming scenario can set up its
-	3D mixing settings and then move from one environment to another.
+    @discussion
+        Nodes that conforms to the AVAudioMixing protocol can talk to a mixer node downstream,
+        specifically of type AVAudioMixerNode or AVAudioEnvironmentNode. The properties defined 
+        by this protocol apply to the respective input bus of the mixer node that the source node is 
+        connected to. Note that effect nodes cannot talk to their downstream mixer.
+
+		Properties can be set either on the source node, or directly on individual mixer connections.
+		Source node properties are:
+		- applied to all existing mixer connections when set
+		- applied to new mixer connections
+		- preserved upon disconnection from mixers
+		- not affected by connections/disconnections to/from mixers
+		- not affected by any direct changes to properties on individual mixer connections
+
+		Individual mixer connection properties, when set, will override any values previously derived 
+		from the corresponding source node properties. However, if a source node property is 
+		subsequently set, it will override the corresponding property value of all individual mixer 
+		connections.
+		Unlike source node properties, individual mixer connection properties are not preserved upon
+		disconnection (see `AVAudioMixing(destinationForMixer:bus:)` and `AVAudioMixingDestination`).
+
+		Source nodes that are connected to a mixer downstream can be disconnected from
+		one mixer and connected to another mixer with source node's mixing settings intact.
+		For example, an AVAudioPlayerNode that is being used in a gaming scenario can set up its 
+		3D mixing settings and then move from one environment to another.
 */
 API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @protocol AVAudioMixing <AVAudioStereoMixing, AVAudio3DMixing>
 
-/*! @abstract Returns the AVAudioMixingDestination object corresponding to specified mixer node and
+/*! @method destinationForMixer:bus:
+	@abstract Returns the AVAudioMixingDestination object corresponding to specified mixer node and
 		its input bus
-
-	When a source node is connected to multiple mixers downstream, setting AVAudioMixing
-	properties directly on the source node will apply the change to all the mixers downstream.
-	If you want to set/get properties on a specific mixer, use this method to get the
-	corresponding AVAudioMixingDestination and set/get properties on it.
-
-	Note:
-	- Properties set on individual AVAudioMixingDestination instances will not reflect at the
-		source node level.
-
-	- AVAudioMixingDestination reference returned by this method could become invalid when
-		there is any disconnection between the source and the mixer node. Hence this reference
-		should not be retained and should be fetched every time you want to set/get properties
-		on a specific mixer.
-
-	If the source node is not connected to the specified mixer/input bus, this method
-	returns nil.
-	
-	Calling this on an AVAudioMixingDestination instance returns self if the specified
-	mixer/input bus matches its connection point, otherwise, it returns nil.
+	@discussion
+		When a source node is connected to multiple mixers downstream, setting AVAudioMixing 
+		properties directly on the source node will apply the change to all the mixers downstream. 
+		If you want to set/get properties on a specific mixer, use this method to get the 
+		corresponding AVAudioMixingDestination and set/get properties on it. 
+ 
+		Note:
+		- Properties set on individual AVAudioMixingDestination instances will not reflect at the
+			source node level.
+
+		- AVAudioMixingDestination reference returned by this method could become invalid when
+			there is any disconnection between the source and the mixer node. Hence this reference
+			should not be retained and should be fetched every time you want to set/get properties 
+			on a specific mixer.
+ 
+		If the source node is not connected to the specified mixer/input bus, this method
+		returns nil.
+		Calling this on an AVAudioMixingDestination instance returns self if the specified
+		mixer/input bus match its connection point, otherwise returns nil.
 */
 - (nullable AVAudioMixingDestination *)destinationForMixer:(AVAudioNode *)mixer bus:(AVAudioNodeBus)bus API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
@@ -102,53 +102,54 @@
 
 /*! @enum AVAudio3DMixingRenderingAlgorithm
     @abstract   Types of rendering algorithms available per input bus of the environment node
-
-	The rendering algorithms differ in terms of quality and cpu cost.
-	AVAudio3DMixingRenderingAlgorithmEqualPowerPanning is the simplest panning algorithm and also
-	the least expensive computationally.
-
-	When rendering to multi-channel hardware, audio data will only be rendered to channels 1 & 2
-	with all rendering algorithms except AVAudio3DMixingRenderingAlgorithmSoundField and
-	AVAudio3DMixingRenderingAlgorithmAuto.
-
-	AVAudio3DMixingRenderingAlgorithmEqualPowerPanning
-		EqualPowerPanning merely pans the data of the mixer bus into a stereo field. This
-		algorithm is analogous to the pan knob found on a mixing board channel strip.
-
-	AVAudio3DMixingRenderingAlgorithmSphericalHead
-		SphericalHead is designed to emulate 3 dimensional space in headphones by simulating
-		inter-aural time delays and other spatial cues. SphericalHead is slightly less CPU
-		intensive than the HRTF algorithm.
-
-	AVAudio3DMixingRenderingAlgorithmHRTF
-		HRTF (Head Related Transfer Function) is a high quality algorithm using filtering to
-		emulate 3 dimensional space in headphones. HRTF is a cpu intensive algorithm.
-
-	AVAudio3DMixingRenderingAlgorithmHRTFHQ
-		Higher quality HRTF rendering algorithm compared to AVAudio3DMixingRenderingAlgorithmHRTF.
-		Improvements have been made to the overall frequency response and localization of
-		sources in a 3D space.
-
-	AVAudio3DMixingRenderingAlgorithmSoundField
-		SoundField is designed for rendering to multi channel hardware. The mixer takes data
-		being rendered with SoundField and distributes it amongst all the output channels with
-		a weighting toward the location in which the sound derives. It is very effective for
-		ambient sounds, which may derive from a specific location in space, yet should be heard
-		through the listener's entire space.
-
-	AVAudio3DMixingRenderingAlgorithmStereoPassThrough
-		StereoPassThrough should be used when no localization is desired for the source data.
-		Setting this algorithm tells the mixer to pass the input channels to output without
-		localization. If the input and output AudioChannelLayouts differ, mixing is done
-		according to the kAudioFormatProperty_MatrixMixMap property of the layouts.
-
-	AVAudio3DMixingRenderingAlgorithmAuto
-		Automatically pick the highest-quality rendering algorithm available for current playback
-		hardware. The algorithm may not be identical to other existing algorithms and may change
-		in the future as new algorithms are developed. When using Manual Rendering modes or
-		wired output, it may be necessary to manually set the AVAudioEnvironmentNode's output
-		type. Multi-channel rendering requires setting a channel layout on the
-		AVAudioEnvironmentNode's output.
+    @discussion
+        The rendering algorithms differ in terms of quality and cpu cost. 
+        AVAudio3DMixingRenderingAlgorithmEqualPowerPanning is the simplest panning algorithm and also 
+        the least expensive computationally.
+ 
+        When rendering to multi-channel hardware, audio data will only be rendered to channels 1 & 2
+        with all rendering algorithms except AVAudio3DMixingRenderingAlgorithmSoundField and
+        AVAudio3DMixingRenderingAlgorithmAuto.
+ 
+        AVAudio3DMixingRenderingAlgorithmEqualPowerPanning
+            EqualPowerPanning merely pans the data of the mixer bus into a stereo field. This 
+            algorithm is analogous to the pan knob found on a mixing board channel strip. 
+ 
+        AVAudio3DMixingRenderingAlgorithmSphericalHead
+            SphericalHead is designed to emulate 3 dimensional space in headphones by simulating 
+            inter-aural time delays and other spatial cues. SphericalHead is slightly less CPU 
+            intensive than the HRTF algorithm.
+ 
+        AVAudio3DMixingRenderingAlgorithmHRTF
+            HRTF (Head Related Transfer Function) is a high quality algorithm using filtering to 
+            emulate 3 dimensional space in headphones. HRTF is a cpu intensive algorithm.
+ 
+        AVAudio3DMixingRenderingAlgorithmHRTFHQ
+            Higher quality HRTF rendering algorithm compared to AVAudio3DMixingRenderingAlgorithmHRTF.
+            Improvements have been made to the overall frequency response and localization of
+            sources in a 3D space.
+ 
+        AVAudio3DMixingRenderingAlgorithmSoundField
+            SoundField is designed for rendering to multi channel hardware. The mixer takes data 
+            being rendered with SoundField and distributes it amongst all the output channels with 
+            a weighting toward the location in which the sound derives. It is very effective for 
+            ambient sounds, which may derive from a specific location in space, yet should be heard 
+            through the listener's entire space.
+ 
+        AVAudio3DMixingRenderingAlgorithmStereoPassThrough
+            StereoPassThrough should be used when no localization is desired for the source data. 
+            Setting this algorithm tells the mixer to pass the input channels to output without
+            localization. If the input and output AudioChannelLayouts differ, mixing is done
+            according to the kAudioFormatProperty_MatrixMixMap property of the layouts.
+ 
+        AVAudio3DMixingRenderingAlgorithmAuto
+            Automatically pick the highest-quality rendering algorithm available for current playback
+            hardware. The algorithm may not be identical to other existing algorithms and may change
+            in the future as new algorithms are developed. When using Manual Rendering modes or
+            wired output, it may be necessary to manually set the AVAudioEnvironmentNode's output
+            type. Multi-channel rendering requires setting a channel layout on the
+            AVAudioEnvironmentNode's output.
+ 
 */
 typedef NS_ENUM(NSInteger, AVAudio3DMixingRenderingAlgorithm) {
     AVAudio3DMixingRenderingAlgorithmEqualPowerPanning      = 0,
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h	2020-08-21 13:00:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h	2020-08-10 13:40:51.000000000 -0400
@@ -7,10 +7,11 @@
 */
 
 #import <AVFAudio/AVAudioFormat.h>
+#import <Foundation/Foundation.h>
 #import <AVFAudio/AVAudioSettings.h>
-#if __has_include(<AVFAudio/AVAudioSession.h>)
 #import <AVFAudio/AVAudioSession.h>
-#endif
+
+#import <Availability.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -37,24 +38,13 @@
 - (nullable instancetype)initWithContentsOfURL:(NSURL *)url fileTypeHint:(NSString * __nullable)utiString error:(NSError **)outError API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 - (nullable instancetype)initWithData:(NSData *)data fileTypeHint:(NSString * __nullable)utiString error:(NSError **)outError API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
-/* Transport control */
-/* Methods that return BOOL return YES on success and NO on failure. */
-/* Get ready to play the sound. This happens automatically on play. */
-- (BOOL)prepareToPlay;
-
-/* This method starts the audio hardware synchronously (if not already running), and triggers the sound playback which is streamed asynchronously. */
-- (BOOL)play;
-
-/* This method starts the audio hardware synchronously (if not already running), and triggers the sound playback which is streamed asynchronously at the specified time in the future.
- Time is an absolute time based on and greater than deviceCurrentTime. */
-- (BOOL)playAtTime:(NSTimeInterval)time API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
-
-/* Pauses playback, but remains ready to play. */
-- (void)pause;
-
-/* Synchronously stops playback, no longer ready to play.
- NOTE: - This will block while releasing the audio hardware that was acquired upon calling play() or prepareToPlay() */
-- (void)stop;
+/* transport control */
+/* methods that return BOOL return YES on success and NO on failure. */
+- (BOOL)prepareToPlay;	/* get ready to play the sound. happens automatically on play. */
+- (BOOL)play;			/* sound is played asynchronously. */
+- (BOOL)playAtTime:(NSTimeInterval)time API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0)); /* play a sound some time in the future. time is an absolute time based on and greater than deviceCurrentTime. */
+- (void)pause;			/* pauses playback, but remains ready to play. */
+- (void)stop;			/* stops playback. no longer ready to play. */
 
 /* properties */
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h	2020-08-21 13:00:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h	2020-08-10 13:40:50.000000000 -0400
@@ -70,10 +70,6 @@
  
 		In general the callbacks arrive on a non-main thread and it is the client's responsibility
 		to handle them in a thread-safe manner.
-
-		Setting or getting properties on an AVAudioPlayerNode while the AVAudioEngine is running requires
-		some synchronisation between the calling threads internally. If you want to call player node API within this
-		completion handler block, calls should be synchronised to the same thread/queue.
 */
 typedef void (^AVAudioPlayerNodeCompletionHandler)(AVAudioPlayerNodeCompletionCallbackType callbackType) API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h	2020-08-21 13:00:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h	2020-08-10 13:40:50.000000000 -0400
@@ -7,9 +7,12 @@
 */
 
 #import <AVFAudio/AVAudioFormat.h>
+#import <Foundation/Foundation.h>
 #import <AVFAudio/AVAudioSettings.h>
 #import <AVFAudio/AVAudioSession.h>
 
+#import <Availability.h>
+
 NS_ASSUME_NONNULL_BEGIN
 
 @protocol AVAudioRecorderDelegate;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h	2020-08-13 13:18:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,110 +0,0 @@
-#if (defined(USE_AVFAUDIO_PUBLIC_HEADERS) && USE_AVFAUDIO_PUBLIC_HEADERS) || !__has_include(<AudioSession/AVAudioRoutingArbiter.h>)
-/*!
-    @file       AVAudioRoutingArbiter.h
-    @framework  AudioSession.framework
-    @copyright  (c) 2020 by Apple Inc. All rights reserved.
-    @abstract   API's to allow macOS apps to participate in audio routing arbitration.
-
-    @discussion
-        Audio routing arbitration is a feature of Apple operating systems for automatically connecting wireless headphones
-        to the best audio source device in a multi-product environment. The supported Apple products are iOS devices,
-        iPadOS devices, watchOS devices, and Mac computers. The best audio source is the device from which the user is
-        most likely to want  audio playing. The operating system tries to determine that device intelligently. For example, if a
-        user was playing a movie with their iPad, then locked the iPad, and started using their iPhone to play music, the iPad
-        would stop being the source audio device and the iPhone would become the source audio. This feature is limited
-        to select Apple and Beats wireless headsets.
-
-        The intention of the API is to give a hint to the operating system that the app is about to start audio and
-        to provide context about what type of audio is to be used. To be a participant of the routing arbitration the app has
-        to begin the arbitration. Once arbitration completes, the application is free to start running audio I/O.  The result of
-        arbitration may change the system default input and/or output audio devices, so the use of this API will affect any applications
-        that are impacted when system default devices change. When the app is no longer interested in using audio I/O it should
-        leave audio routing arbitration.
-
-        Applications that use the AVAudioRoutingArbiter API are encouraged to also use MPRemoteCommandCenter and
-        MPNowPlayingInfoCenter classes provided by Media Player framework. The use of those classes provides the operating system
-        additional context about the content being played and allow the application to respond to remote command events.
-*/
-#ifndef AudioSession_AVAudioRoutingArbiter_h
-#define AudioSession_AVAudioRoutingArbiter_h
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/*!
-    @typedef    AVAudioRoutingArbitrationCategory
-    @abstract   The category describes the general type of audio that the app plans to use.
-    @discussion
-        Provides context to the operating system about the type of audio an application intends to use. The system uses this information
-        when arbitrating between Apple products that want to take ownership of Bluetooth audio routes.
-    @constant   AVAudioRoutingArbitrationCategoryPlayback
-        Used for Audio playback.
-    @constant   AVAudioRoutingArbitrationCategoryPlayAndRecord
-        Used for recording and playing back audio.
-    @constant   AVAudioRoutingArbitrationCategoryPlayAndRecordVoice
-        Appropriate for Voice over IP(VoIP) applications.
-*/
-typedef NS_ENUM(NSInteger, AVAudioRoutingArbitrationCategory) {
-    AVAudioRoutingArbitrationCategoryPlayback           = 0,
-    AVAudioRoutingArbitrationCategoryPlayAndRecord      = 1,
-    AVAudioRoutingArbitrationCategoryPlayAndRecordVoice = 2,
-} NS_SWIFT_NAME(AVAudioRoutingArbiter.Category);
-
-/*!
-    @class      AVAudioRoutingArbiter
-    @brief      The interface to participate in audio routing arbitration.
-*/
-API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios, watchos, tvos)
-@interface AVAudioRoutingArbiter : NSObject
-
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-/*!
-    @property sharedRoutingArbiter
-    @abstract Returns the singleton AVAudioRoutingArbiter instance.
-*/
-@property (class, readonly, nonatomic) AVAudioRoutingArbiter *sharedRoutingArbiter;
-
-/*!
-    @method        beginArbitrationWithCategory:completionHandler:
-    @abstract      Begin routing arbitration to take ownership of nearby Bluetooth audio routes.
-    @discussion
-       When an app wants to participate in automatic audio arbitration for the wireless headphones route, it has to begin arbitration
-       specifying its arbitration session category. It provides the operating system time to arbitrate with other nearby Apple
-       devices to obtain  ownership of supported Bluetooth audio devices. Then upon completion of arbitration, the operating system
-       will automatically determine  whether to route audio to the nearby Bluetooth device. Once arbitration completes, the application
-       is free to start running audio I/O. I/O will be started upon the app request even if the -beginArbitrationWithCategory:completionHandler: fails.
-    @param         category
-       The category describes the general type of audio that the app plans to use.
-    @param         handler
-        A client-supplied block called asynchronously when audio routing arbitration is completed.
-        This completion handler takes the following parameters:
-        defaultDeviceChanged
-            Indicating that the system default audio device has been changed as a result of the arbitration operation.
-        error
-            An error object that indicates why the request failed, or nil if the request was successful.
-*/
-- (void)beginArbitrationWithCategory:(AVAudioRoutingArbitrationCategory)category completionHandler:(void(^)(BOOL defaultDeviceChanged, NSError * _Nullable error))handler
-NS_SWIFT_NAME(begin(category:completionHandler:));
-
-/*!
-    @method   leaveArbitration
-    @abstract   Stop participating in audio routing arbitration.
-    @discussion
-        When an application has stopped using audio for the foreseeable future, it should notify the system. For example,
-        in Voice over IP (VoIP)  use cases, the application should call -leaveArbitration when the VoIP call has ended.
-        This allows the system to make a better decision when other participating Apple devices would like to take ownership
-        of a nearby Bluetooth device. Applications should not call this API in cases where audio is only momentarily paused.
-*/
-- (void)leaveArbitration NS_SWIFT_NAME(leave());
-
-@end
-
-NS_ASSUME_NONNULL_END
-
-#endif /* AudioSession_AVAudioRoutingArbiter_h */
-#else
-#include <AudioSession/AVAudioRoutingArbiter.h>
-#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2020-08-21 12:57:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2020-08-10 13:40:51.000000000 -0400
@@ -1,487 +1,990 @@
-#if (defined(USE_AVFAUDIO_PUBLIC_HEADERS) && USE_AVFAUDIO_PUBLIC_HEADERS) || !__has_include(<AudioSession/AVAudioSession.h>)
-/*!
-	@file		AVAudioSession.h
-	@framework	AudioSession.framework
-	@copyright	(c) 2009-2020 Apple Inc. All rights reserved.
+/*
+	File:  AVAudioSession.h
+	
+	Framework:  AVFoundation
+	
+	Copyright © 2009-2018 Apple Inc. All rights reserved.
 */
 
-#ifndef AudioSession_AVAudioSession_h
-#define AudioSession_AVAudioSession_h
+#ifdef __OBJC2__
 
-#import <os/availability.h>
-// Note: historically, declarations in AVAudioSessionRoute.h and AVAudioSessionTypes.h were
-// declared in AVAudioSession.h. They must be imported here to preserve backwards compatibility.
-#import <AVFAudio/AVAudioSessionRoute.h>
-#import <AVFAudio/AVAudioSessionTypes.h>
+#import <Foundation/NSArray.h>
+#import <Foundation/NSDate.h> /* for NSTimeInterval */
+#import <Foundation/NSObject.h>
+#import <CoreAudio/CoreAudioTypes.h>
 #import <CoreAudioTypes/AudioSessionTypes.h>
+#import <os/availability.h>
+#import <os/base.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-// Forward declarations
+/* This protocol is available with iPhone 3.0 or later */
+@protocol AVAudioSessionDelegate;
 @class NSError, NSString, NSNumber;
+@class AVAudioSessionChannelDescription, AVAudioSessionPortDescription, AVAudioSessionRouteDescription, AVAudioSessionDataSourceDescription;
 
+/*
+ Notes on terminology used in this API.
+ Some of the property names and class names in AVAudioSession differ from
+ the names used in the 'C' language Audio Session API.  In this API, an audio
+ "route" is made up of zero or more input "ports" and zero or more ouput "ports".
+ If the current audio category does not support inputs, the route will consist purely of
+ outputs.  Conversely, if the category does not support output, the route will
+ consist purely of inputs.  Categories that support simultaneous input and output
+ will have both inputs and outputs in the route.
+
+ A "port" refers to a single input or output within an audio route.  Examples of
+ ports include built-in speaker, wired microphone, or Bluetooth A2DP output.
+*/
+
+#pragma mark -- enumerations --
+
+/* Category property */
+typedef NSString *AVAudioSessionCategory NS_TYPED_ENUM;
+
+/* Mode property */
+typedef NSString *AVAudioSessionMode NS_TYPED_ENUM;
+
+/* AVAudioSessionPort */
+typedef NSString *AVAudioSessionPort NS_TYPED_ENUM;
+
+/* AVAudioSessionLocation */
+typedef NSString *AVAudioSessionLocation NS_TYPED_ENUM;
+
+/* AVAudioSessionOrientation */
+typedef NSString *AVAudioSessionOrientation NS_TYPED_ENUM;
+
+/* AVAudioSessionPolarPattern */
+typedef NSString *AVAudioSessionPolarPattern NS_TYPED_ENUM;
+
+/* For use with AVAudioSessionInterruptionNotification */
+typedef NS_OPTIONS(NSUInteger, AVAudioSessionInterruptionOptions)
+{
+	AVAudioSessionInterruptionOptionShouldResume = 1
+};
+
+/*  options for use when calling setActive:withOptions:error: 
+AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation -- 
+Notify an interrupted app that the interruption has ended and it may resume playback. Only valid on 
+session deactivation. */
+typedef NS_OPTIONS(NSUInteger, AVAudioSessionSetActiveOptions)
+{
+	AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation = 1
+};
+
+/*!
+ @enum AVAudioSessionActivationOptions values
+ @abstract   For use with -activateWithOptions:completionHandler:.
+ @discussion Reserved for future use.
+ Added in watchOS 5.0.
+ */
+typedef NS_OPTIONS(NSUInteger, AVAudioSessionActivationOptions)
+{
+	AVAudioSessionActivationOptionNone	= 0
+};
+
+/* values to use for setting overrideOutputAudioPort property
+AVAudioSessionPortOverrideNone -- 
+No override.  Return audio routing to the default state for the current audio category.
+AVAudioSessionPortOverrideSpeaker -- 
+Route audio output to speaker.  Use this override with AVAudioSessionCategoryPlayAndRecord, which by 
+default routes the output to the receiver. */
+typedef NS_ENUM(NSUInteger, AVAudioSessionPortOverride)
+{
+	AVAudioSessionPortOverrideNone = 0,
+	AVAudioSessionPortOverrideSpeaker API_UNAVAILABLE(tvos, watchos, macos) = 'spkr'
+};
+
+/* values for AVAudioSessionRouteChangeReasonKey in AVAudioSessionRouteChangeNotification userInfo dictionary
+ AVAudioSessionRouteChangeReasonUnknown
+	The reason is unknown.
+ AVAudioSessionRouteChangeReasonNewDeviceAvailable
+	A new device became available (e.g. headphones have been plugged in).
+ AVAudioSessionRouteChangeReasonOldDeviceUnavailable
+	The old device became unavailable (e.g. headphones have been unplugged).
+ AVAudioSessionRouteChangeReasonCategoryChange
+	The audio category has changed (e.g. AVAudioSessionCategoryPlayback has been changed to AVAudioSessionCategoryPlayAndRecord).
+ AVAudioSessionRouteChangeReasonOverride
+	The route has been overridden (e.g. category is AVAudioSessionCategoryPlayAndRecord and the output 
+	has been changed from the receiver, which is the default, to the speaker).
+ AVAudioSessionRouteChangeReasonWakeFromSleep
+	The device woke from sleep.
+ AVAudioSessionRouteChangeReasonNoSuitableRouteForCategory
+	Returned when there is no route for the current category (for instance, the category is AVAudioSessionCategoryRecord
+	but no input device is available).
+ AVAudioSessionRouteChangeReasonRouteConfigurationChange
+	Indicates that the set of input and/our output ports has not changed, but some aspect of their
+	configuration has changed.  For example, a port's selected data source has changed.
+*/
+typedef NS_ENUM(NSUInteger, AVAudioSessionRouteChangeReason)
+{
+	AVAudioSessionRouteChangeReasonUnknown = 0,
+	AVAudioSessionRouteChangeReasonNewDeviceAvailable = 1,
+	AVAudioSessionRouteChangeReasonOldDeviceUnavailable = 2,
+	AVAudioSessionRouteChangeReasonCategoryChange = 3,
+	AVAudioSessionRouteChangeReasonOverride = 4,
+	AVAudioSessionRouteChangeReasonWakeFromSleep = 6,
+	AVAudioSessionRouteChangeReasonNoSuitableRouteForCategory = 7,
+	AVAudioSessionRouteChangeReasonRouteConfigurationChange = 8 // added in iOS 7
+};
+
+/* values for setCategory:withOptions:error:
+AVAudioSessionCategoryOptionMixWithOthers -- 
+	This allows an application to set whether or not other active audio apps will be interrupted or mixed with
+	when your app's audio session goes active. The typical cases are:
+	 (1) AVAudioSessionCategoryPlayAndRecord or AVAudioSessionCategoryMultiRoute
+		 this will default to false, but can be set to true. This would allow other applications to play in the background
+		 while an app had both audio input and output enabled
+	 (2) AVAudioSessionCategoryPlayback
+		 this will default to false, but can be set to true. This would allow other applications to play in the background,
+		 but an app will still be able to play regardless of the setting of the ringer switch
+	 (3) Other categories
+		 this defaults to false and cannot be changed (that is, the mix with others setting of these categories
+		 cannot be overridden. An application must be prepared for setting this property to fail as behaviour 
+		 may change in future releases. If an application changes their category, they should reassert the 
+		 option (it is not sticky across category changes).
+ 
+AVAudioSessionCategoryOptionDuckOthers -- 
+	This allows an application to set whether or not other active audio apps will be ducked when when your app's audio
+	session goes active. An example of this is the Nike app, which provides periodic updates to its user (it reduces the
+	volume of any music currently being played while it provides its status). This defaults to off. Note that the other
+	audio will be ducked for as long as the current session is active. You will need to deactivate your audio
+	session when you want full volume playback of the other audio. 
+    If your category is AVAudioSessionCategoryPlayback, AVAudioSessionCategoryPlayAndRecord, or 
+	AVAudioSessionCategoryMultiRoute, by default the audio session will be non-mixable and non-ducking. 
+	Setting this option will also make your category mixable with others (AVAudioSessionCategoryOptionMixWithOthers
+	will be set).
+ 
+AVAudioSessionCategoryOptionAllowBluetooth --
+	This allows an application to change the default behaviour of some audio session categories with regards to showing
+	bluetooth Hands-Free Profile (HFP) devices as available routes. The current category behavior is:
+	 (1) AVAudioSessionCategoryPlayAndRecord
+		 this will default to false, but can be set to true. This will allow a paired bluetooth HFP device to show up as
+		 an available route for input, while playing through the category-appropriate output
+	 (2) AVAudioSessionCategoryRecord
+		 this will default to false, but can be set to true. This will allow a paired bluetooth HFP device to show up
+		 as an available route for input
+	 (3) Other categories
+		 this defaults to false and cannot be changed (that is, enabling bluetooth for input in these categories is
+		 not allowed)
+		 An application must be prepared for setting this option to fail as behaviour may change in future releases.
+		 If an application changes their category or mode, they should reassert the override (it is not sticky
+		 across category and mode changes).
+ 
+AVAudioSessionCategoryOptionDefaultToSpeaker --
+	This allows an application to change the default behaviour of some audio session categories with regards to
+	the audio route. The current category behavior is:
+	 (1) AVAudioSessionCategoryPlayAndRecord category
+		 this will default to false, but can be set to true. this will route to Speaker (instead of Receiver)
+		 when no other audio route is connected.
+	 (2) Other categories
+		 this defaults to false and cannot be changed (that is, the default to speaker setting of these
+		 categories cannot be overridden
+		 An application must be prepared for setting this property to fail as behaviour may change in future releases.
+		 If an application changes their category, they should reassert the override (it is not sticky across
+		 category and mode changes). 
+ 
+AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers --
+	If another app's audio session mode is set to AVAudioSessionModeSpokenAudio (podcast playback in the background for example),
+	then that other app's audio will be interrupted when the current application's audio session goes active. An example of this
+	is a navigation app that provides navigation prompts to its user (it pauses any spoken audio currently being played while it
+	plays the prompt). This defaults to off. Note that the other app's audio will be paused for as long as the current session is
+	active. You will need to deactivate your audio session to allow the other audio to resume playback.
+	Setting this option will also make your category mixable with others (AVAudioSessionCategoryOptionMixWithOthers
+	will be set).  If you want other non-spoken audio apps to duck their audio when your app's session goes active, also set
+	AVAudioSessionCategoryOptionDuckOthers.
+ 
+AVAudioSessionCategoryOptionAllowBluetoothA2DP --
+    This allows an application to change the default behaviour of some audio session categories with regards to showing
+	bluetooth Advanced Audio Distribution Profile (A2DP), i.e. stereo Bluetooth, devices as available routes. The current 
+	category behavior is:
+    (1) AVAudioSessionCategoryPlayAndRecord
+    this will default to false, but can be set to true. This will allow a paired bluetooth A2DP device to show up as
+    an available route for output, while recording through the category-appropriate input
+    (2) AVAudioSessionCategoryMultiRoute and AVAudioSessionCategoryRecord
+    this will default to false, and cannot be set to true.
+    (3) Other categories
+    this defaults to true and cannot be changed (that is, bluetooth A2DP ports are always supported in output-only categories).
+    An application must be prepared for setting this option to fail as behaviour may change in future releases.
+    If an application changes their category or mode, they should reassert the override (it is not sticky
+    across category and mode changes).
+	Setting both AVAudioSessionCategoryOptionAllowBluetooth and AVAudioSessionCategoryOptionAllowBluetoothA2DP is allowed. In cases
+	where a single Bluetooth device supports both HFP and A2DP, the HFP ports will be given a higher priority for routing. For HFP 
+	and A2DP ports on separate hardware devices, the last-in wins rule applies.
+
+ AVAudioSessionCategoryOptionAllowAirPlay --
+    This allows an application to change the default behaviour of some audio session categories with regards to showing
+	AirPlay devices as available routes. See the documentation of AVAudioSessionCategoryOptionAllowBluetoothA2DP for details on 
+    how this option applies to specific categories.
+ 
+ */
+typedef NS_OPTIONS(NSUInteger, AVAudioSessionCategoryOptions)
+{
+	/* MixWithOthers is only valid with AVAudioSessionCategoryPlayAndRecord, AVAudioSessionCategoryPlayback, and  AVAudioSessionCategoryMultiRoute */
+	AVAudioSessionCategoryOptionMixWithOthers			= 0x1,
+	/* DuckOthers is only valid with AVAudioSessionCategoryAmbient, AVAudioSessionCategoryPlayAndRecord, AVAudioSessionCategoryPlayback, and AVAudioSessionCategoryMultiRoute */
+	AVAudioSessionCategoryOptionDuckOthers				= 0x2,
+	/* AllowBluetooth is only valid with AVAudioSessionCategoryRecord and AVAudioSessionCategoryPlayAndRecord */
+	AVAudioSessionCategoryOptionAllowBluetooth	API_UNAVAILABLE(tvos, watchos, macos) = 0x4,
+	/* DefaultToSpeaker is only valid with AVAudioSessionCategoryPlayAndRecord */
+	AVAudioSessionCategoryOptionDefaultToSpeaker API_UNAVAILABLE(tvos, watchos, macos) = 0x8,
+	/* InterruptSpokenAudioAndMixWithOthers is only valid with AVAudioSessionCategoryPlayAndRecord, AVAudioSessionCategoryPlayback, and AVAudioSessionCategoryMultiRoute */
+	AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos)  = 0x11,
+	/* AllowBluetoothA2DP is only valid with AVAudioSessionCategoryPlayAndRecord */
+	AVAudioSessionCategoryOptionAllowBluetoothA2DP API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos) = 0x20,
+	/* AllowAirPlay is only valid with AVAudioSessionCategoryPlayAndRecord */
+	AVAudioSessionCategoryOptionAllowAirPlay API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(watchos, macos) = 0x40,
+};
+
+typedef NS_ENUM(NSUInteger, AVAudioSessionInterruptionType)
+{
+	AVAudioSessionInterruptionTypeBegan = 1,  /* the system has interrupted your audio session */
+	AVAudioSessionInterruptionTypeEnded = 0,  /* the interruption has ended */
+};
+
+/* Used in AVAudioSessionSilenceSecondaryAudioHintNotification to indicate whether optional secondary audio muting should begin or end */
+typedef NS_ENUM(NSUInteger, AVAudioSessionSilenceSecondaryAudioHintType)
+{
+	AVAudioSessionSilenceSecondaryAudioHintTypeBegin = 1,  /* the system is indicating that another application's primary audio has started */
+	AVAudioSessionSilenceSecondaryAudioHintTypeEnd = 0,    /* the system is indicating that another application's primary audio has stopped */
+};
+
+/*!
+	@enum AVAudioSessionRecordPermission values
+	@abstract   These are the values returned by recordPermission.
+	@constant   AVAudioSessionRecordPermissionUndetermined
+		The user has not yet been asked for permission.
+	@constant   AVAudioSessionRecordPermissionDenied
+ 		The user has been asked and has denied permission.
+	@constant   AVAudioSessionRecordPermissionGranted
+ 		The user has been asked and has granted permission.
+
+ 	Added in iOS 8.0, watchos 4.0.
+*/
+typedef NS_ENUM(NSUInteger, AVAudioSessionRecordPermission)
+{
+	AVAudioSessionRecordPermissionUndetermined		= 'undt',
+	AVAudioSessionRecordPermissionDenied			= 'deny',
+	AVAudioSessionRecordPermissionGranted			= 'grnt'
+};
+
+/*
+ @enum AVAudioSessionIOType values
+	@abstract   Values to be used by setAggregatedIOPreference:error: method.
+	@discussion Starting in iOS 10, applications that use AVCaptureSession on iPads and iPhones that
+		support taking Live Photos, will have non-aggregated audio I/O unless the app opts out by
+		setting its AVAudioSessionIOType to Aggregated. Non-aggregated audio I/O means that separate
+		threads will be used to service audio I/O for input and output directions.
+
+		Note that in cases where the I/O is not aggregated, the sample rate and IO buffer duration 
+		properties will map to the output audio device. In this scenario, the input and
+		output audio hardware may be running at different sample rates and with different IO buffer 
+		durations. If your app requires input and output audio to be presented in the same realtime 
+		I/O callback, or requires that input and output audio have the same sample rate or IO buffer
+		duration, or if your app requires the ability to set a preferred sample rate or IO buffer duration
+		for audio input, set the AVAudioSessionIOType to Aggregated.
+
+		Apps that don't use AVCaptureSession and use AVAudioSessionCategoryPlayAndRecord will continue
+		to have aggregated audio I/O, as in previous versions of iOS.
+
+	@constant   AVAudioSessionIOTypeNotSpecified
+		The default value.  If your app does not use AVCaptureSession or does not have any specific 
+		requirement for aggregating input and output audio in the same realtime I/O callback, use this 
+		value. Note that if your app does not use AVCaptureSession, it will get aggregated I/O when using 
+		AVAudioSessionCategoryPlayAndRecord.
+
+		If your app does utilize AVCaptureSession, use of this value will allow AVCaptureSession to 
+		start recording without glitching already running output audio and will allow the system to
+		utilize power-saving optimizations.
+
+	@constant	AVAudioSessionIOTypeAggregated
+		Use this value if your session uses AVAudioSessionCategoryPlayAndRecord and requires input and
+		output audio to be presented in the same realtime I/O callback. For example, if your app will be using
+		a RemoteIO with both input and output enabled. 
+
+		Note that your session's preference to use aggregated IO will not be honored if it specifies 
+		AVAudioSessionCategoryOptionMixWithOthers AND another app's audio session was already active 
+		with non-mixable, non-aggregated input/output.
+	
+	Added in iOS 10.0. Not applicable on watchos, tvos, macos.
+*/
+typedef NS_ENUM(NSUInteger, AVAudioSessionIOType)
+{
+	AVAudioSessionIOTypeNotSpecified = 0,
+	AVAudioSessionIOTypeAggregated = 1
+};
+
+/*!
+	@enum		AVAudioSessionRouteSharingPolicy
+	@abstract   Starting in iOS 11, tvOS 11, and watchOS 5, the route sharing policy allows a session
+		to specify that its output audio should be routed somewhere other than the default system output,
+		when appropriate alternative routes are available.
+	@constant	AVAudioSessionRouteSharingPolicyDefault
+		Follow normal rules for routing audio output.
+	@constant	AVAudioSessionRouteSharingPolicyLongFormAudio
+		Route output to the shared long-form audio output. A session whose primary use case is as a
+		music or podcast player may use this value to play to the same output as the built-in Music (iOS), 
+		Podcasts, or iTunes (macOS) applications. Typically applications that use this policy will also
+		want sign up for remote control events as documented in “Event Handling Guide for UIKit Apps” 
+		and will want to utilize MediaPlayer framework’s MPNowPlayingInfoCenter class. All applications
+		on the system that use the long-form audio route sharing policy will have their audio routed to the
+		same location.
+		Apps running on watchOS using this policy will also be able to play audio in the background,
+		as long as an eligible audio route can be activated. Apps running on watchOS using this policy
+		must use -activateWithOptions:completionHandler: instead of -setActive:withOptions:error: in
+		order to ensure that the user will be given the opportunity to pick an appropriate audio route
+		in cases where the system is unable to automatically pick the route.
+	@constant	AVAudioSessionRouteSharingPolicyLongForm
+		Deprecated. Replaced by AVAudioSessionRouteSharingPolicyLongFormAudio.
+	@constant	AVAudioSessionRouteSharingPolicyIndependent
+		Applications should not attempt to set this value directly. On iOS, this value will be set by
+		the system in cases where route picker UI is used to direct video to a wireless route.
+	@constant	AVAudioSessionRouteSharingPolicyLongFormVideo
+		Route output to the shared long-form video output. A session whose primary use case is as a
+		movie or other long-form video content player may use this value to play to the same output as
+		other long-form video content applications such as the built-in TV (iOS) application. Applications
+		that use this policy will also want to also set the AVInitialRouteSharingPolicy key
+		in their Info.plist to "LongFormVideo". All applications on the system that use the long-form video
+		route sharing policy will have their audio and video routed to the same location (e.g. AppleTV when
+		an AirPlay route is selected). Video content not using this route sharing policy will remain local
+		to the playback device even when long form video content is being routed to AirPlay.
+*/
+typedef NS_ENUM(NSUInteger, AVAudioSessionRouteSharingPolicy)
+{
+	AVAudioSessionRouteSharingPolicyDefault = 0,
+	AVAudioSessionRouteSharingPolicyLongFormAudio = 1,
+	AVAudioSessionRouteSharingPolicyLongForm API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionRouteSharingPolicyLongFormAudio", ios(11.0, 13.0), watchos(4.0, 6.0), tvos(11.0, 13.0)) API_UNAVAILABLE(macos) = AVAudioSessionRouteSharingPolicyLongFormAudio,
+	AVAudioSessionRouteSharingPolicyIndependent = 2,
+	AVAudioSessionRouteSharingPolicyLongFormVideo API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos) = 3,
+};
+
+
+/*!
+ @enum AVAudioSessionPromptStyle values
+ @abstract
+ The prompt style is a hint to sessions that use AVAudioSessionModeVoicePrompt to modify the type of
+ prompt they play in response to other audio activity on the system, such as Siri or phone calls.
+ Sessions that issue voice prompts are encouraged to pay attention to changes in the prompt style and
+ modify their prompts in response. Apple encourages the use of non-verbal prompts when the Short
+ style is requested.
+ @constant AVAudioSessionPromptStyleNone
+ Indicates that another session is actively using microphone input and would be negatively impacted
+ by having prompts play at that time. For example if Siri is recognizing speech, having navigation or
+ exercise prompts play, could interfere with its ability to accurately recognize the user’s speech.
+ Client sessions should refrain from playing any prompts while the prompt style is None.
+ @constant AVAudioSessionPromptStyleShort
+ Indicates one of three states: Siri is active but not recording, voicemail playback is active, or
+ voice call is active. Short, non-verbal versions of prompts should be used.
+ @constant AVAudioSessionPromptStyleNormal
+ Indicates that normal (long, verbal) versions of prompts may be used.
+ */
+typedef NS_ENUM(NSUInteger, AVAudioSessionPromptStyle)
+{
+    AVAudioSessionPromptStyleNone = 'none',
+    AVAudioSessionPromptStyleShort = 'shrt',
+    AVAudioSessionPromptStyleNormal = 'nrml',
+};
 
-// =================================================================================================
-#pragma mark-- iOS/tvOS/watchOS AVAudioSession interface --
-
+#pragma mark -- AVAudioSession interface --
 API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
 @interface AVAudioSession : NSObject {
 @private
 	void *_impl;
 }
 
-/// Return singleton instance.
+/* returns singleton instance */
 + (AVAudioSession *)sharedInstance API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// Get the list of categories available on the device.  Certain categories may be unavailable on
-/// particular devices.  For example, AVAudioSessionCategoryRecord will not be available on devices
-/// that have no support for audio input.
-@property (readonly, nonatomic) NSArray<AVAudioSessionCategory> *availableCategories API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Set session category.
-- (BOOL)setCategory:(AVAudioSessionCategory)category error:(NSError **)outError API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-/// Set session category with options.
-- (BOOL)setCategory:(AVAudioSessionCategory)category
-		withOptions:(AVAudioSessionCategoryOptions)options
-			  error:(NSError **)outError
-	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-/// Set session category and mode with options.
-- (BOOL)setCategory:(AVAudioSessionCategory)category
-			   mode:(AVAudioSessionMode)mode
-			options:(AVAudioSessionCategoryOptions)options
-			  error:(NSError **)outError
-	API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
-	@brief	Set session category, mode, routing sharing policy, and options.
-
-	Use of the long-form route sharing policy is only valid in conjunction with a limited set of
-	category, mode, and option values.
+/* Set the session active or inactive. Note that activating an audio session is a synchronous (blocking) operation.
+ Therefore, we recommend that applications not activate their session from a thread where a long blocking operation will be problematic.
+ When deactivating a session, the caller is required to first stop or pause all running I/Os (e.g. audio queues, players, recorders,
+ converters, remote I/Os, etc.). Starting in iOS 8, if the session has running IOs at the time that deactivation is requested,
+ the session will be deactivated, but the method will return NO and populate the NSError with the code property set to AVAudioSessionErrorCodeIsBusy
+ to indicate the misuse of the API. Prior to iOS 8, the session would have remained active if it had running IOs at the time of the
+ deactivation request.
+*/
+- (BOOL)setActive:(BOOL)active error:(NSError **)outError API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+- (BOOL)setActive:(BOOL)active withOptions:(AVAudioSessionSetActiveOptions)options error:(NSError **)outError API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-	Allowed categories: AVAudioSessionCategoryPlayback.
+/* Asynchronously activate the session. This is relatively time consuming operation. The completion handler will be called when the activation completes or
+ if an error occurs while attempting to activate the session. If the session is configured to use AVAudioSessionRouteSharingPolicyLongFormAudio on watchOS, this method
+ will also cause a route picker to be presented to the user in cases where an appropriate output route has not already been selected automatically.
+ watchOS apps using AVAudioSessionRouteSharingPolicyLongFormAudio should be prepared for this method to fail if no eligible audio route can be activated or if the user
+ cancels the route picker view.
+ */
+- (void)activateWithOptions:(AVAudioSessionActivationOptions)options completionHandler:(void (^)(BOOL activated, NSError * _Nullable error))handler API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios, tvos) API_UNAVAILABLE(macos, macCatalyst);
 
-	Allowed modes: AVAudioSessionModeDefault, AVAudioSessionModeMoviePlayback,
-	AVAudioSessionModeSpokenAudio.
+// Get the list of categories available on the device.  Certain categories may be unavailable on particular devices.  For example,
+// AVAudioSessionCategoryRecord will not be available on devices that have no support for audio input.
+@property (readonly) NSArray<AVAudioSessionCategory> *availableCategories API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-	Allowed options: None. Options are allowed when changing the routing policy back to Default,
-	however.
-*/
-- (BOOL)setCategory:(AVAudioSessionCategory)category
-				  mode:(AVAudioSessionMode)mode
-	routeSharingPolicy:(AVAudioSessionRouteSharingPolicy)policy
-			   options:(AVAudioSessionCategoryOptions)options
-				 error:(NSError **)outError API_AVAILABLE(ios(11.0), tvos(11.0), watchos(5.0)) API_UNAVAILABLE(macos);
+/* set session category */
+- (BOOL)setCategory:(AVAudioSessionCategory)category error:(NSError **)outError API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+/* set session category with options */
+- (BOOL)setCategory:(AVAudioSessionCategory)category withOptions:(AVAudioSessionCategoryOptions)options error:(NSError **)outError API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+/* set session category and mode with options */
+- (BOOL)setCategory:(AVAudioSessionCategory)category mode:(AVAudioSessionMode)mode options:(AVAudioSessionCategoryOptions)options error:(NSError **)outError API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+
+/* set session category, mode, routing sharing policy, and options 
+ Use of the long-form route sharing policy is only valid in conjunction with a limited set of category, mode, and option values.
+ Allowed categories: AVAudioSessionCategoryPlayback
+ Allowed modes: AVAudioSessionModeDefault, AVAudioSessionModeMoviePlayback, AVAudioSessionModeSpokenAudio
+ Allowed options: None. Options are allowed when changing the routing policy back to Default, however. */
+- (BOOL)setCategory:(AVAudioSessionCategory)category mode:(AVAudioSessionMode)mode routeSharingPolicy:(AVAudioSessionRouteSharingPolicy)policy options:(AVAudioSessionCategoryOptions)options error:(NSError **)outError API_AVAILABLE(ios(11.0), tvos(11.0), watchos(5.0)) API_UNAVAILABLE(macos);
 
-/// Get session category.
-/// Examples: AVAudioSessionCategoryRecord, AVAudioSessionCategoryPlayAndRecord, etc.
+/* get session category. Examples: AVAudioSessionCategoryRecord, AVAudioSessionCategoryPlayAndRecord, etc. */
 @property (readonly) AVAudioSessionCategory category API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// Get the current set of AVAudioSessionCategoryOptions.
+/* get the current set of AVAudioSessionCategoryOptions */
 @property (readonly) AVAudioSessionCategoryOptions categoryOptions API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*!
-	@brief	Get the route sharing policy.
-
-	See AVAudioSessionRouteSharingPolicy for a description of the available policies.
-	See setCategory:mode:routeSharingPolicy:options:error: for additional discussion.
-*/
+/* Get the routing policy. See AVAudioSessionRouteSharingPolicy for a description of the available policies
+ See -setCategory:mode:routeSharingPolicy:options:error: method for additional discussion. */
 @property (readonly) AVAudioSessionRouteSharingPolicy routeSharingPolicy API_AVAILABLE(ios(11.0), tvos(11.0), watchos(5.0)) API_UNAVAILABLE(macos);
 
-/// Get the list of modes available on the device.  Certain modes may be unavailable on particular
-/// devices.  For example, AVAudioSessionModeVideoRecording will not be available on devices that
-/// have no support for recording video.
-@property (readonly) NSArray<AVAudioSessionMode> *availableModes API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*!
-	@brief	Set the session's mode.
-
-	Modes modify the audio category in order to introduce behavior that is tailored to the specific
-	use of audio within an application. Examples:  AVAudioSessionModeVideoRecording,
-	AVAudioSessionModeVoiceChat, AVAudioSessionModeMeasurement, etc.
-*/
-- (BOOL)setMode:(AVAudioSessionMode)mode
-		  error:(NSError **)outError
-	API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Get the session's mode.
-@property (readonly)
-	AVAudioSessionMode mode API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+// Modes modify the audio category in order to introduce behavior that is tailored to the specific
+// use of audio within an application. Examples:  AVAudioSessionModeVideoRecording, AVAudioSessionModeVoiceChat,
+// AVAudioSessionModeMeasurement, etc.
 
-/// Set allowHapticsAndSystemSoundsDuringRecording to YES in order to allow system sounds and haptics to play while the session is actively using audio input.
-/// Default value is NO.
-- (BOOL)setAllowHapticsAndSystemSoundsDuringRecording:(BOOL)inValue error:(NSError **)outError API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
+// Get the list of modes available on the device.  Certain modes may be unavailable on particular devices.  For example,
+// AVAudioSessionModeVideoRecording will not be available on devices that have no support for recording video.
+@property (readonly) NSArray<AVAudioSessionMode> *availableModes API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// Whether system sounds and haptics can play while the session is actively using audio input.
-@property(readonly) BOOL allowHapticsAndSystemSoundsDuringRecording API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
+- (BOOL)setMode:(AVAudioSessionMode)mode error:(NSError **)outError API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* set session mode */
+@property (readonly) AVAudioSessionMode mode API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* get session mode */
 
-/// Returns an enum indicating whether the user has granted or denied permission to record, or has
-/// not been asked
+/* Returns an enum indicating whether the user has granted or denied permission to record, or has not been asked */
 @property (readonly) AVAudioSessionRecordPermission recordPermission API_AVAILABLE(ios(8.0), watchos(4.0)) API_UNAVAILABLE(macos, tvos);
 
-
-/*!
- 	@brief Checks to see if calling process has permission to record audio.
- 
-	The 'response' block will be called immediately if permission has already been granted or
-	denied.  Otherwise, it presents a dialog to notify the user and allow them to choose, and calls
-	the block once the UI has been dismissed.  'granted' indicates whether permission has been
-	granted. Note that the block may be called in a different thread context.
+/* Checks to see if calling process has permission to record audio.  The 'response' block will be called
+ immediately if permission has already been granted or denied.  Otherwise, it presents a dialog to notify
+ the user and allow them to choose, and calls the block once the UI has been dismissed.  'granted'
+ indicates whether permission has been granted. Note that the block may be called in a different thread context.
+ */
+typedef void (^PermissionBlock)(BOOL granted);
+
+- (void)requestRecordPermission:(PermissionBlock)response API_AVAILABLE(ios(7.0), watchos(4.0)) API_UNAVAILABLE(macos, tvos);
+
+- (BOOL)overrideOutputAudioPort:(AVAudioSessionPortOverride)portOverride error:(NSError **)outError API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Will be true when another application is playing audio.
+Note: As of iOS 8.0, Apple recommends that most applications use secondaryAudioShouldBeSilencedHint instead of this property.
+The otherAudioPlaying property will be true if any other audio (including audio from an app using AVAudioSessionCategoryAmbient)
+is playing, whereas the secondaryAudioShouldBeSilencedHint property is more restrictive in its consideration of whether 
+primary audio from another application is playing.  
+For additional information, see https://developer.apple.com/library/content/qa/qa1882/_index.html
 */
-- (void)requestRecordPermission:(void (^)(BOOL granted))response API_AVAILABLE(ios(7.0), watchos(4.0)) API_UNAVAILABLE(macos, tvos);
+@property (readonly, getter=isOtherAudioPlaying) BOOL otherAudioPlaying API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*!
-    @brief Use this method to temporarily override the output to built-in speaker.
- 
-    This method is only valid for a session using PlayAndRecord category. This change remains in
-    effect only until the current route changes or you call this method again with the
-    AVAudioSessionPortOverrideNone option. Sessions using PlayAndRecord category that always want to
-    prefer the built-in speaker output over the receiver, should use
-    AVAudioSessionCategoryOptionDefaultToSpeaker instead.
+/* Will be true when another application with a non-mixable audio session is playing audio.  Applications may use
+this property as a hint to silence audio that is secondary to the functionality of the application. For example, a game app
+using AVAudioSessionCategoryAmbient may use this property to decide to mute its soundtrack while leaving its sound effects unmuted.
+Note: This property is closely related to AVAudioSessionSilenceSecondaryAudioHintNotification.
 */
-- (BOOL)overrideOutputAudioPort:(AVAudioSessionPortOverride)portOverride
-						  error:(NSError **)outError
-	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
+@property (readonly) BOOL secondaryAudioShouldBeSilencedHint API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*!
-    @brief Select a preferred input port for audio routing.
- 
-    If the input port is already part of the current audio route, this will have no effect.
-    Otherwise, selecting an input port for routing will initiate a route change to use the preferred
-    input port. Setting a nil value will clear the preference.
-*/
-- (BOOL)setPreferredInput:(nullable AVAudioSessionPortDescription *)inPort
-					error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
+/* A description of the current route, consisting of zero or more input ports and zero or more output ports */
+@property (readonly) AVAudioSessionRouteDescription *currentRoute API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// Get the preferred input port.  Will be nil if no preference has been set.
-@property (readonly, nullable) AVAudioSessionPortDescription *preferredInput API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
+/* Select a preferred input port for audio routing. If the input port is already part of the current audio route, this will have no effect.
+   Otherwise, selecting an input port for routing will initiate a route change to use the preferred input port, provided that the application's
+   session controls audio routing. Setting a nil value will clear the preference. */
+- (BOOL)setPreferredInput:(nullable AVAudioSessionPortDescription *)inPort error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
+@property (readonly, nullable) AVAudioSessionPortDescription *preferredInput API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos); /* Get the preferred input port.  Will be nil if no preference has been set */
 
-@end
+/* Get the set of input ports that are available for routing. Note that this property only applies to the session's current category and mode.
+   For example, if the session's current category is AVAudioSessionCategoryPlayback, there will be no available inputs.  */
+@property (readonly, nullable) NSArray<AVAudioSessionPortDescription *> *availableInputs API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// -------------------------------------------------------------------------------------------------
-#pragma mark-- activation and deactivation --
-// -------------------------------------------------------------------------------------------------
-@interface AVAudioSession (Activation)
+/* The prompt style is a hint to sessions using AVAudioSessionModeVoicePrompt to alter the type of prompts they issue in
+ response to other audio activity on the system, such as Siri and phone calls. This property is key-value observable.
+ */
+@property(readonly) AVAudioSessionPromptStyle promptStyle API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
 
-/*!
-    @brief  Set the session active or inactive.
- 
-	Note that activating an audio session is a synchronous (blocking) operation.
-	Therefore, we recommend that applications not activate their session from a thread where a long
-	blocking operation will be problematic. When deactivating a session, the caller is required to
-	first stop or pause all running I/Os (e.g. audio queues, players, recorders, converters,
-	remote I/Os, etc.). Starting in iOS 8, if the session has running I/Os at the time that
-	deactivation is requested, the session will be deactivated, but the method will return NO and
-	populate the NSError with the code property set to AVAudioSessionErrorCodeIsBusy to indicate the
-	misuse of the API. Prior to iOS 8, the session would have remained active if it had running I/Os
-	at the time of the deactivation request.
-*/
-- (BOOL)setActive:(BOOL)active error:(NSError **)outError API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-- (BOOL)setActive:(BOOL)active withOptions:(AVAudioSessionSetActiveOptions)options error:(NSError **)outError API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+// Set allowHapticsAndSystemSoundsDuringRecording to YES in order to allow system sounds and haptics to play while the session is actively using audio input.
+// Default value is NO.
+- (BOOL)setAllowHapticsAndSystemSoundsDuringRecording:(BOOL)inValue error:(NSError **)outError API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
 
-/*!
-    @brief Asynchronously activate the session.
- 
-	This is a relatively time consuming operation. The completion handler will be called when the
-	activation completes or if an error occurs while attempting to activate the session. If the
-	session is configured to use AVAudioSessionRouteSharingPolicyLongFormAudio on watchOS, this
-	method will also cause a route picker to be presented to the user in cases where an appropriate
-	output route has not already been selected automatically. watchOS apps using
-	AVAudioSessionRouteSharingPolicyLongFormAudio should be prepared for this method to fail if no
-	eligible audio route can be activated or if the user cancels the route picker view.
-*/
-- (void)activateWithOptions:(AVAudioSessionActivationOptions)options completionHandler:(void (^)(BOOL activated, NSError * _Nullable error))handler API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios, tvos) API_UNAVAILABLE(macos, macCatalyst);
+@property(readonly) BOOL allowHapticsAndSystemSoundsDuringRecording API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
 
-@end // AVAudioSession(Activation)
+@end
 
-/*!
-    @brief this category deals with the set of properties that reflect the current state of
-	audio hardware in the current route.  Applications whose functionality depends on these
-	properties should reevaluate them any time the route changes.
-*/
+/* AVAudioSessionHardwareConfiguration manages the set of properties that reflect the current state of
+ audio hardware in the current route.  Applications whose functionality depends on these properties should
+ reevaluate them any time the route changes. */
 @interface AVAudioSession (AVAudioSessionHardwareConfiguration)
 
-/*! Get and set preferred values for hardware properties.  Note: that there are corresponding read-only
- properties that describe the actual values for sample rate, I/O buffer duration, etc.
-*/
+/* Get and set preferred values for hardware properties.  Note: that there are corresponding read-only
+ properties that describe the actual values for sample rate, I/O buffer duration, etc. */
 
-/// The preferred hardware sample rate for the session. The actual sample rate may be different.
+/* The preferred hardware sample rate for the session. The actual sample rate may be different. */
 - (BOOL)setPreferredSampleRate:(double)sampleRate error:(NSError **)outError API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 @property (readonly) double preferredSampleRate API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/// The preferred hardware IO buffer duration in seconds. The actual IO buffer duration may be
-/// different.
+/* The preferred hardware IO buffer duration in seconds. The actual IO buffer duration may be different.  */
 - (BOOL)setPreferredIOBufferDuration:(NSTimeInterval)duration error:(NSError **)outError API_AVAILABLE(ios(3.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 @property (readonly) NSTimeInterval preferredIOBufferDuration API_AVAILABLE(ios(3.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/// Sets the number of input channels that the app would prefer for the current route
+/* Sets the number of input channels that the app would prefer for the current route */
 - (BOOL)setPreferredInputNumberOfChannels:(NSInteger)count error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 @property (readonly) NSInteger preferredInputNumberOfChannels API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/// Sets the number of output channels that the app would prefer for the current route
+/* Sets the number of output channels that the app would prefer for the current route */
 - (BOOL)setPreferredOutputNumberOfChannels:(NSInteger)count error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 @property (readonly) NSInteger preferredOutputNumberOfChannels API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/*! Sets the preferred input orientation.
- The input orientation determines which directions will be left and right
- when a built-in mic data source with the AVAudioSessionPolarPatternStereo polar pattern is selected.
- Typically, this orientation should match how the user is holding the device while recording, which will match
- the application's interface orientation when a single app is on the screen.
- The actual input orientation may be different, for example, if another app's session is in control of routing.
- The input orientation is independent of the orientation property of an AVAudioSessionDataSourceDescription. */
-- (BOOL)setPreferredInputOrientation:(AVAudioStereoOrientation)orientation error:(NSError **)outError API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos);
-@property (readonly) AVAudioStereoOrientation preferredInputOrientation API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos);
-
-/// Describes the orientation of the input data source (valid for the built-in mic input data source when a stereo polar pattern is selected).
-@property (readonly) AVAudioStereoOrientation inputOrientation API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos);
-
-/// Returns the largest number of audio input channels available for the current route
+/* Returns the largest number of audio input channels available for the current route */
 @property (readonly) NSInteger maximumInputNumberOfChannels API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// Returns the largest number of audio output channels available for the current route
+/* Returns the largest number of audio output channels available for the current route */
 @property (readonly) NSInteger maximumOutputNumberOfChannels API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*!
-	@brief A value defined over the range [0.0, 1.0], with 0.0 corresponding to the lowest analog
-	gain setting and 1.0 corresponding to the highest analog gain setting.
-
-	Attempting to set values outside of the defined range will result in the value being "clamped"
-	to a valid input.  This is a global input gain setting that applies to the current input source
-	for the entire system. When no applications are using the input gain control, the system will
-	restore the default input gain setting for the input source.  Note that some audio accessories,
-	such as USB devices, may not have a default value.  This property is only valid if
-	inputGainSettable is true.  Note: inputGain is key-value observable.
-*/
+/* A value defined over the range [0.0, 1.0], with 0.0 corresponding to the lowest analog
+gain setting and 1.0 corresponding to the highest analog gain setting.  Attempting to set values
+outside of the defined range will result in the value being "clamped" to a valid input.  This is
+a global input gain setting that applies to the current input source for the entire system.
+When no applications are using the input gain control, the system will restore the default input
+gain setting for the input source.  Note that some audio accessories, such as USB devices, may
+not have a default value.  This property is only valid if inputGainSettable
+is true.  Note: inputGain is key-value observable */
 - (BOOL)setInputGain:(float)gain error:(NSError **)outError API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
-/// value in range [0.0, 1.0]
-@property (readonly) float inputGain API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
+@property (readonly) float inputGain API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos); /* value in range [0.0, 1.0] */
 
-/// True when audio input gain is available.  Some input ports may not provide the ability to set the
-/// input gain, so check this value before attempting to set input gain.
+/* True when audio input gain is available.  Some input ports may not provide the ability to set the
+input gain, so check this value before attempting to set input gain. */
 @property (readonly, getter=isInputGainSettable) BOOL inputGainSettable API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/// True if input hardware is available.
+/* True if input hardware is available. */
 @property (readonly, getter=isInputAvailable) BOOL inputAvailable API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*!
-	@brief DataSource methods are for use with routes that support input or output data source
-	selection.
- 
-	If the attached accessory supports data source selection, the data source properties/methods
-	provide for discovery and selection of input and/or output data sources. Note that the
-	properties and methods for data source selection below are equivalent to the properties and
-	methods on AVAudioSessionPortDescription. The methods below only apply to the currently routed
-	ports.
-	
-	Key-value observable.
-*/
+/* DataSource methods are for use with routes that support input or output data source selection.
+If the attached accessory supports data source selection, the data source properties/methods provide for discovery and 
+selection of input and/or output data sources. Note that the properties and methods for data source selection below are
+equivalent to the properties and methods on AVAudioSessionPortDescription. The methods below only apply to the currently 
+routed ports. */
+
+/* Key-value observable. */
 @property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *inputDataSources API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// Obtain the currently selected input data source.  Will be nil if no data sources are available.
+/* Get and set the currently selected data source.  Will be nil if no data sources are available.
+Setting a nil value will clear the data source preference. */
 @property (readonly, nullable) AVAudioSessionDataSourceDescription *inputDataSource API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Select a new input data source. Setting a nil value will clear the data source preference.
 - (BOOL)setInputDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/// See inputDataSources for background. Key-value observable.
+/* Key-value observable. */
 @property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *outputDataSources API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// Obtain the currently selected output data source.  Will be nil if no data sources are available.
+/* Get and set currently selected data source.  Will be nil if no data sources are available. 
+Setting a nil value will clear the data source preference. */
 @property (readonly, nullable) AVAudioSessionDataSourceDescription *outputDataSource API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Select a new output data source. Setting a nil value will clear the data source preference.
 - (BOOL)setOutputDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/*!
-	@brief Current values for hardware properties.
- 
-	Note that most of these properties have corresponding methods for getting and setting preferred
-	values.  Input- and output-specific properties will generate an error if they are queried if the
-	audio session category does not support them.  Each of these will return 0 (or 0.0) if there is
-	an error.
-*/
+/* Current values for hardware properties.  Note that most of these properties have corresponding methods 
+for getting and setting preferred values.  Input- and output-specific properties will generate an error if they are 
+queried if the audio session category does not support them.  Each of these will return 0 (or 0.0) if there is an error.  */
 
-/// The current hardware sample rate
+/* The current hardware sample rate */
 @property (readonly) double sampleRate API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// The current number of hardware input channels. Is key-value observable.
+/* The current number of hardware input channels. Is key-value observable */
 @property (readonly) NSInteger inputNumberOfChannels API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// The current number of hardware output channels. Is key-value observable.
+/* The current number of hardware output channels. Is key-value observable */
 @property (readonly) NSInteger outputNumberOfChannels API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// The current hardware input latency in seconds.
+/* The current output volume. Is key-value observable */
+@property (readonly) float outputVolume API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* value in range [0.0, 1.0] */
+
+/* The current hardware input latency in seconds. */
 @property (readonly) NSTimeInterval inputLatency API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// The current hardware output latency in seconds.
+/* The current hardware output latency in seconds. */
 @property (readonly) NSTimeInterval outputLatency API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// The current hardware IO buffer duration in seconds.
+/* The current hardware IO buffer duration in seconds. */
 @property (readonly) NSTimeInterval IOBufferDuration API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
+/* Set inIOType to AVAudioSessionIOTypeAggregated if your app uses AVAudioSessionCategoryPlayAndRecord
+ and requires input and output audio to be presented in the same realtime I/O callback. See the AVAudioSessionIOType
+ documentation for more details.
+ */
+- (BOOL)setAggregatedIOPreference:(AVAudioSessionIOType)inIOType error:(NSError **)outError API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(tvos, watchos, macos);
+
 @end
 
+#pragma mark -- Names for NSNotifications --
 
-// -------------------------------------------------------------------------------------------------
-#pragma mark-- observation --
-// -------------------------------------------------------------------------------------------------
-@interface AVAudioSession (Observation)
+/* Registered listeners will be notified when the system has interrupted the audio session and when
+ the interruption has ended.  Check the notification's userInfo dictionary for the interruption type -- either begin or end.
+ In the case of an end interruption notification, check the userInfo dictionary for AVAudioSessionInterruptionOptions that
+ indicate whether audio playback should resume.
+ In cases where the interruption is a consequence of the application being suspended, the info dictionary will contain
+ AVAudioSessionInterruptionWasSuspendedKey, with the boolean value set to true.
+ */
+extern NSNotificationName const AVAudioSessionInterruptionNotification API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Registered listeners will be notified when a route change has occurred.  Check the notification's userInfo dictionary for the
+ route change reason and for a description of the previous audio route.
+ */
+extern NSNotificationName const AVAudioSessionRouteChangeNotification API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Registered listeners will be notified if the media server is killed.  In the event that the server is killed,
+ take appropriate steps to handle requests that come in before the server resets.  See Technical Q&A QA1749.
+ */
+extern NSNotificationName const AVAudioSessionMediaServicesWereLostNotification API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Registered listeners will be notified when the media server restarts.  In the event that the server restarts,
+ take appropriate steps to re-initialize any audio objects used by your application.  See Technical Q&A QA1749.
+ */
+extern NSNotificationName const AVAudioSessionMediaServicesWereResetNotification API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Registered listeners that are currently in the foreground and have active audio sessions will be notified 
+ when primary audio from other applications starts and stops.  Check the notification's userInfo dictionary 
+ for the notification type -- either begin or end.
+ Foreground applications may use this notification as a hint to enable or disable audio that is secondary
+ to the functionality of the application. For more information, see the related property secondaryAudioShouldBeSilencedHint.
+*/
+extern NSNotificationName const AVAudioSessionSilenceSecondaryAudioHintNotification API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+#pragma mark -- Keys for NSNotification userInfo dictionaries --
+
+/* keys for AVAudioSessionInterruptionNotification */
+/* Value is an NSNumber representing an AVAudioSessionInterruptionType */
+extern NSString *const AVAudioSessionInterruptionTypeKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Only present for end interruption events.  Value is of type AVAudioSessionInterruptionOptions.*/
+extern NSString *const AVAudioSessionInterruptionOptionKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Only present in begin interruption events, where the interruption is a direct result of the application being suspended
+	by the operating sytem. Value is a boolean NSNumber, where a true value indicates that the interruption is the result
+	of the application being suspended, rather than being interrupted by another audio session.
+	
+	Starting in iOS 10, the system will deactivate the audio session of most apps in response to the app process
+	being suspended. When the app starts running again, it will receive the notification that its session has been deactivated
+	by the system. Note that the notification is necessarily delayed in time, due to the fact that the application was suspended
+	at the time the session was deactivated by the system and the notification can only be delivered once the app is running again. */
+extern NSString *const AVAudioSessionInterruptionWasSuspendedKey API_AVAILABLE(ios(10.3), watchos(2.3), tvos(10.3)) API_UNAVAILABLE(macos);
+
+/* keys for AVAudioSessionRouteChangeNotification */
+/* value is an NSNumber representing an AVAudioSessionRouteChangeReason */
+extern NSString *const AVAudioSessionRouteChangeReasonKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+/* value is AVAudioSessionRouteDescription * */
+extern NSString *const AVAudioSessionRouteChangePreviousRouteKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* keys for AVAudioSessionSilenceSecondaryAudioHintNotification */
+/* value is an NSNumber representing an AVAudioSessionSilenceSecondaryAudioHintType */
+extern NSString *const AVAudioSessionSilenceSecondaryAudioHintTypeKey API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+#pragma mark -- Values for the category property --
+
+/*  Use this category for background sounds such as rain, car engine noise, etc.  
+ Mixes with other music. */
+extern AVAudioSessionCategory const AVAudioSessionCategoryAmbient API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/*  Use this category for background sounds.  Other music will stop playing. */
+extern AVAudioSessionCategory const AVAudioSessionCategorySoloAmbient API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Use this category for music tracks.*/
+extern AVAudioSessionCategory const AVAudioSessionCategoryPlayback API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/*  Use this category when recording audio. */
+extern AVAudioSessionCategory const AVAudioSessionCategoryRecord API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/*  Use this category when recording and playing back audio. */
+extern AVAudioSessionCategory const AVAudioSessionCategoryPlayAndRecord API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/*  Use this category when using a hardware codec or signal processor while
+ not playing or recording audio. */
+extern AVAudioSessionCategory const AVAudioSessionCategoryAudioProcessing API_DEPRECATED("No longer supported", ios(3.0, 10.0)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(macos);
+
+/*  Use this category to customize the usage of available audio accessories and built-in audio hardware.
+ For example, this category provides an application with the ability to use an available USB output 
+ and headphone output simultaneously for separate, distinct streams of audio data. Use of 
+ this category by an application requires a more detailed knowledge of, and interaction with, 
+ the capabilities of the available audio routes.  May be used for input, output, or both.
+ Note that not all output types and output combinations are eligible for multi-route.  Input is limited
+ to the last-in input port. Eligible inputs consist of the following:
+	AVAudioSessionPortUSBAudio, AVAudioSessionPortHeadsetMic, and AVAudioSessionPortBuiltInMic.  
+ Eligible outputs consist of the following: 
+	AVAudioSessionPortUSBAudio, AVAudioSessionPortLineOut, AVAudioSessionPortHeadphones, AVAudioSessionPortHDMI, 
+	and AVAudioSessionPortBuiltInSpeaker.  
+ Note that AVAudioSessionPortBuiltInSpeaker is only allowed to be used when there are no other eligible 
+ outputs connected.  */
+extern AVAudioSessionCategory const AVAudioSessionCategoryMultiRoute API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+#pragma mark -- Values for the mode property --
+
+/*!
+@abstract      Modes modify the audio category in order to introduce behavior that is tailored to the specific
+use of audio within an application.  Available in iOS 5.0 and greater.
+ */
+
+/* The default mode */
+extern AVAudioSessionMode const AVAudioSessionModeDefault API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Only valid with AVAudioSessionCategoryPlayAndRecord.  Appropriate for Voice over IP
+(VoIP) applications.  Reduces the number of allowable audio routes to be only those
+that are appropriate for VoIP applications and may engage appropriate system-supplied
+signal processing.  Has the side effect of setting AVAudioSessionCategoryOptionAllowBluetooth */
+extern AVAudioSessionMode const AVAudioSessionModeVoiceChat API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Set by Game Kit on behalf of an application that uses a GKVoiceChat object; valid
+ only with the AVAudioSessionCategoryPlayAndRecord category.
+ Do not set this mode directly. If you need similar behavior and are not using
+ a GKVoiceChat object, use AVAudioSessionModeVoiceChat instead. */
+extern AVAudioSessionMode const AVAudioSessionModeGameChat API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Only valid with AVAudioSessionCategoryPlayAndRecord or AVAudioSessionCategoryRecord.
+ Modifies the audio routing options and may engage appropriate system-supplied signal processing. */
+extern AVAudioSessionMode const AVAudioSessionModeVideoRecording API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Appropriate for applications that wish to minimize the effect of system-supplied signal
+processing for input and/or output audio signals. */
+extern AVAudioSessionMode const AVAudioSessionModeMeasurement API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Engages appropriate output signal processing for movie playback scenarios.  Currently
+only applied during playback over built-in speaker. */
+extern AVAudioSessionMode const AVAudioSessionModeMoviePlayback API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Only valid with kAudioSessionCategory_PlayAndRecord. Reduces the number of allowable audio
+routes to be only those that are appropriate for video chat applications. May engage appropriate
+system-supplied signal processing.  Has the side effect of setting
+AVAudioSessionCategoryOptionAllowBluetooth and AVAudioSessionCategoryOptionDefaultToSpeaker. */
+extern AVAudioSessionMode const AVAudioSessionModeVideoChat API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Appropriate for applications which play spoken audio and wish to be paused (via audio session interruption) rather than ducked
+if another app (such as a navigation app) plays a spoken audio prompt.  Examples of apps that would use this are podcast players and
+audio books.  For more information, see the related category option AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers. */
+extern AVAudioSessionMode const AVAudioSessionModeSpokenAudio API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Appropriate for applications which play audio using text to speech. Setting this mode allows for different routing behaviors when
+connected to certain audio devices such as CarPlay. An example of an app that would use this mode is a turn by turn navigation app that
+plays short prompts to the user. Typically, these same types of applications would also configure their session to use
+AVAudioSessionCategoryOptionDuckOthers and AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers */
+extern AVAudioSessionMode const AVAudioSessionModeVoicePrompt API_AVAILABLE(ios(12.0), watchos(5.0), tvos(12.0)) API_UNAVAILABLE(macos);
+
+#pragma mark -- constants for port types --
+
+/* input port types */
+extern AVAudioSessionPort const AVAudioSessionPortLineIn       API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Line level input on a dock connector */
+extern AVAudioSessionPort const AVAudioSessionPortBuiltInMic   API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Built-in microphone on an iOS device */
+extern AVAudioSessionPort const AVAudioSessionPortHeadsetMic   API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Microphone on a wired headset.  Headset refers to an
+																				   accessory that has headphone outputs paired with a
+																				   microphone. */
+
+/* output port types */
+extern AVAudioSessionPort const AVAudioSessionPortLineOut          API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Line level output on a dock connector */
+extern AVAudioSessionPort const AVAudioSessionPortHeadphones       API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Headphone or headset output */
+extern AVAudioSessionPort const AVAudioSessionPortBluetoothA2DP    API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Output on a Bluetooth A2DP device */
+extern AVAudioSessionPort const AVAudioSessionPortBuiltInReceiver  API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* The speaker you hold to your ear when on a phone call */
+extern AVAudioSessionPort const AVAudioSessionPortBuiltInSpeaker   API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Built-in speaker on an iOS device */
+extern AVAudioSessionPort const AVAudioSessionPortHDMI             API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Output via High-Definition Multimedia Interface */
+extern AVAudioSessionPort const AVAudioSessionPortAirPlay          API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Output on a remote Air Play device */
+extern AVAudioSessionPort const AVAudioSessionPortBluetoothLE	  API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Output on a Bluetooth Low Energy device */
+
+/* port types that refer to either input or output */
+extern AVAudioSessionPort const AVAudioSessionPortBluetoothHFP API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Input or output on a Bluetooth Hands-Free Profile device */
+extern AVAudioSessionPort const AVAudioSessionPortUSBAudio     API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Input or output on a Universal Serial Bus device */
+extern AVAudioSessionPort const AVAudioSessionPortCarAudio     API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos); /* Input or output via Car Audio */
+
+#pragma mark -- constants for data source locations, orientations, polar patterns, and channel roles --
+
+/* The following represent the location of a data source on an iOS device. */
+extern AVAudioSessionLocation const AVAudioSessionLocationUpper					API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+extern AVAudioSessionLocation const AVAudioSessionLocationLower					API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* The following represent the orientation or directionality of a data source on an iOS device. */
+extern AVAudioSessionLocation const AVAudioSessionOrientationTop					API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+extern AVAudioSessionLocation const AVAudioSessionOrientationBottom				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+extern AVAudioSessionLocation const AVAudioSessionOrientationFront				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+extern AVAudioSessionLocation const AVAudioSessionOrientationBack				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+extern AVAudioSessionLocation const AVAudioSessionOrientationLeft				API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+extern AVAudioSessionLocation const AVAudioSessionOrientationRight				API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* The following represent the possible polar patterns for a data source on an iOS device. */
+extern AVAudioSessionLocation const AVAudioSessionPolarPatternOmnidirectional	API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+extern AVAudioSessionLocation const AVAudioSessionPolarPatternCardioid			API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+extern AVAudioSessionLocation const AVAudioSessionPolarPatternSubcardioid		API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+#pragma mark -- helper class interfaces --
+
+/* 
+ AVAudioSessionChannelDescription objects provide information about a port's audio channels.
+ AudioQueues, AURemoteIO and AUVoiceIO instances can be assigned to communicate with specific 
+ hardware channels by setting an array of <port UID, channel index> pairs.
+ */
+API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
+@interface AVAudioSessionChannelDescription : NSObject {
+@private
+	void *_impl;
+}
 
-/*!
-	@brief	True when another application is playing audio.
+@property(readonly) NSString *			channelName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+@property(readonly) NSString *			owningPortUID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);  /* the unique identifier (UID) for the channel's owning port */
+@property(readonly) NSUInteger			channelNumber API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);  /* the index of this channel in its owning port's array of channels */
+@property(readonly) AudioChannelLabel	channelLabel API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);	/* description of the physical location of this channel.   */
 
-	Note: As of iOS 8.0, Apple recommends that most applications use
-	secondaryAudioShouldBeSilencedHint instead of this property. The otherAudioPlaying property
-    will be true if any other audio (including audio from an app using
-    AVAudioSessionCategoryAmbient) is playing, whereas the secondaryAudioShouldBeSilencedHint
-    property is more restrictive in its consideration of whether primary audio from another
-    application is playing.
-*/
-@property (readonly, getter=isOtherAudioPlaying) BOOL otherAudioPlaying API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+@end
 
-/*!
-	@brief	True when another application with a non-mixable audio session is playing audio.
+API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
+@interface AVAudioSessionPortDescription : NSObject {
+@private
+	void *_impl;
+}
 
-	Applications may use this property as a hint to silence audio that is secondary to the
-	functionality of the application. For example, a game app using AVAudioSessionCategoryAmbient
-	may use this property to decide to mute its soundtrack while leaving its sound effects unmuted.
-	Note: This property is closely related to AVAudioSessionSilenceSecondaryAudioHintNotification.
-*/
-@property (readonly) BOOL secondaryAudioShouldBeSilencedHint API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+/* Value is one of the AVAudioSessionPort constants declared above. */
+@property (readonly) AVAudioSessionPort portType API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// The current output volume. Value in range [0.0, 1.0]. Is key-value observable.
-@property (readonly) float outputVolume API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+/* A descriptive name for the port */
+@property (readonly) NSString *portName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// The prompt style is a hint to sessions using AVAudioSessionModeVoicePrompt to alter the type of
-/// prompts they issue in response to other audio activity on the system, such as Siri and phone
-/// calls. This property is key-value observable.
-@property(readonly) AVAudioSessionPromptStyle promptStyle API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
+/* A system-assigned unique identifier for the port */
+@property (readonly) NSString *UID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-@end // AVAudioSession (Observation)
+/* This property's value will be true if the associated hardware port has built-in processing for two-way 
+ voice communication. Applications that use their own proprietary voice processing algorithms should use 
+ this property to decide when to disable processing.  On the other hand, if using Apple's Voice Processing 
+ I/O unit (subtype kAudioUnitSubType_VoiceProcessingIO), the system will automatically manage this for the 
+ application. In particular, ports of type AVAudioSessionPortBluetoothHFP and AVAudioSessionPortCarAudio
+ often have hardware voice processing. */
+@property (readonly) BOOL hasHardwareVoiceCallProcessing API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+
+@property (readonly, nullable) NSArray<AVAudioSessionChannelDescription *> *channels API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/* Will be nil if there are no selectable data sources. */
+@property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *dataSources API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
+
+/* Will be nil if there are no selectable data sources. In all other cases, this
+ property reflects the currently selected data source.*/
+@property (readonly, nullable) AVAudioSessionDataSourceDescription *selectedDataSource API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
+
+/* This property reflects the application's preferred data source for the Port.
+ Will be nil if there are no selectable data sources or if no preference has been set.*/
+@property (readonly, nullable) AVAudioSessionDataSourceDescription *preferredDataSource API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
+
+/* Select the preferred data source for this port. The input dataSource parameter must be one of the dataSources exposed by 
+the dataSources property. Setting a nil value will clear the preference.
+Note: if the port is part of the active audio route, changing the data source will likely
+result in a route reconfiguration.  If the port is not part of the active route, selecting a new data source will
+not result in an immediate route reconfiguration.  Use AVAudioSession's setPreferredInput:error: method to activate the port. */
+- (BOOL)setPreferredDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-// -------------------------------------------------------------------------------------------------
-#pragma mark-- routing configuration --
-// -------------------------------------------------------------------------------------------------
-@interface AVAudioSession (RoutingConfiguration)
+@end
 
-/*!
-	@brief	Get the set of input ports that are available for routing.
+API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
+@interface AVAudioSessionRouteDescription : NSObject {
+@private
+	void *_impl;
+}
 
-	Note that this property only applies to the session's current category and mode. For
-    example, if the session's current category is AVAudioSessionCategoryPlayback, there will be
-    no available inputs.
-*/
-@property (readonly, nullable) NSArray<AVAudioSessionPortDescription *> *availableInputs API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+@property (readonly) NSArray<AVAudioSessionPortDescription *> *inputs API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// A description of the current route, consisting of zero or more input ports and zero or more
-/// output ports
-@property (readonly) AVAudioSessionRouteDescription *currentRoute
-	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+@property (readonly) NSArray<AVAudioSessionPortDescription *> *outputs API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+@end
 
-/*!
-    @brief    Controls whether audio input and output are aggregated. Only valid in combination with
-    AVAudioSessionCategoryPlayAndRecord or AVAudioSessionCategoryMultiRoute.
- 
-    See the AVAudioSessionIOType documentation for a more detailed explanation of why a client may
-    want to change the IO type.
-*/
-- (BOOL)setAggregatedIOPreference:(AVAudioSessionIOType)inIOType
-							error:(NSError **)outError API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(tvos, watchos, macos);
+API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
+@interface AVAudioSessionDataSourceDescription : NSObject {
+@private
+	void *_impl;
+}
 
-@end // interface for AVAudioSession (RoutingConfiguration)
+/* system-assigned ID for the data source */
+@property (readonly) NSNumber *dataSourceID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-#pragma mark-- Names for NSNotifications --
+/* human-readable name for the data source */
+@property (readonly) NSString *dataSourceName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*!
-	@brief	Notification sent to registered listeners when the system has interrupted the audio
-			session and when the interruption has ended.
+/* Location and orientation can be used to distinguish between multiple data sources belonging to a single port.  For example, in the case of a port of type AVAudioSessionPortBuiltInMic, one can
+   use these properties to differentiate between an upper/front-facing microphone and a lower/bottom-facing microphone. */
 
-    Check the notification's userInfo dictionary for the interruption type, which is either
-    Begin or End. In the case of an end interruption notification, check the userInfo dictionary
-    for AVAudioSessionInterruptionOptions that indicate whether audio playback should resume. In
-    cases where the interruption is a consequence of the application being suspended, the info
-    dictionary will contain AVAudioSessionInterruptionWasSuspendedKey, with the boolean value set
-    to true.
-*/
-OS_EXPORT NSNotificationName const  AVAudioSessionInterruptionNotification API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0));
+/* Describes the general location of a data source. Will be nil for data sources for which the location is not known. */
+@property (readonly, nullable) AVAudioSessionLocation location API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*!
-	@brief	Notification sent to registered listeners when an audio route change has occurred.
+/* Describes the orientation of a data source.  Will be nil for data sources for which the orientation is not known. */
+@property (readonly, nullable) AVAudioSessionOrientation orientation API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-	Check the notification's userInfo dictionary for the route change reason and for a description
-	of the previous audio route.
-*/
-OS_EXPORT NSNotificationName const  AVAudioSessionRouteChangeNotification API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0));
+/* Array of one or more AVAudioSessionPolarPatterns describing the supported polar patterns for a data source.  Will be nil for data sources that have no selectable patterns. */
+@property (readonly, nullable) NSArray<AVAudioSessionPolarPattern> *supportedPolarPatterns API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/*!
-	@brief	Notification sent to registered listeners if the media server is killed.
+/* Describes the currently selected polar pattern.  Will be nil for data sources that have no selectable patterns. */
+@property (readonly, nullable) AVAudioSessionPolarPattern selectedPolarPattern API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-	In the event that the server is killed, take appropriate steps to handle requests that come in
-	before the server resets.  See Technical Q&A QA1749.
-*/
-OS_EXPORT NSNotificationName const  AVAudioSessionMediaServicesWereLostNotification API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
+/* Describes the preferred polar pattern.  Will be nil for data sources that have no selectable patterns or if no preference has been set. */
+@property (readonly, nullable) AVAudioSessionPolarPattern preferredPolarPattern API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/*!
-	@brief	Notification sent to registered listeners when the media server restarts.
+/* Select the desired polar pattern from the set of available patterns. Setting a nil value will clear the preference.
+   Note: if the owning port and data source are part of the active audio route,
+   changing the polar pattern will likely result in a route reconfiguration. If the owning port and data source are not part of the active route,
+   selecting a polar pattern will not result in an immediate route reconfiguration.  Use AVAudioSession's setPreferredInput:error: method
+   to activate the port. Use setPreferredDataSource:error: to active the data source on the port. */
+- (BOOL)setPreferredPolarPattern:(nullable AVAudioSessionPolarPattern)pattern error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-	In the event that the server restarts, take appropriate steps to re-initialize any audio objects
-	used by your application.  See Technical Q&A QA1749.
-*/
-OS_EXPORT NSNotificationName const  AVAudioSessionMediaServicesWereResetNotification API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0));
+@end
 
-/*!
-	@brief	Notification sent to registered listeners when they are in the foreground with an active
-		audio session and primary audio from other applications starts and stops.
 
-	Check the notification's userInfo dictionary for the notification type, which is either Begin or
-	End. Foreground applications may use this notification as a hint to enable or disable audio that
-	is secondary to the functionality of the application. For more information, see the related
-	property secondaryAudioShouldBeSilencedHint.
-*/
-OS_EXPORT NSNotificationName const  AVAudioSessionSilenceSecondaryAudioHintNotification API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0));
+#pragma mark -- Deprecated API --
+@interface AVAudioSession (AVAudioSessionDeprecated)
 
+/* The delegate property is deprecated. Instead, you should register for the NSNotifications named below. */
+/* For example:
+ [[NSNotificationCenter defaultCenter] addObserver: myObject
+ selector:    @selector(handleInterruption:)
+ name:        AVAudioSessionInterruptionNotification
+ object:      [AVAudioSession sharedInstance]];
+ */
+@property (assign, nullable) id<AVAudioSessionDelegate> delegate API_DEPRECATED("No longer supported", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
+
+/* AVAudioSession is a singleton. Use +sharedInstance instead of -init */
+- (instancetype)init API_DEPRECATED_WITH_REPLACEMENT("+sharedInstance", ios(3.0, 10.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, macCatalyst);
+
+- (BOOL)setActive:(BOOL)active withFlags:(NSInteger)flags error:(NSError **)outError API_DEPRECATED_WITH_REPLACEMENT("-setActive:withOptions:error:", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, macCatalyst);
+
+//isInputAvailable
+@property (readonly) BOOL inputIsAvailable API_DEPRECATED_WITH_REPLACEMENT("isInputAvailable", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, macCatalyst); /* is input hardware available or not? */
+
+/* deprecated.  Use the corresponding properties without "Hardware" in their names. */
+@property (readonly) double currentHardwareSampleRate API_DEPRECATED_WITH_REPLACEMENT("sampleRate", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, macCatalyst);
+@property (readonly) NSInteger currentHardwareInputNumberOfChannels API_DEPRECATED_WITH_REPLACEMENT("inputNumberOfChannels", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, macCatalyst);
+@property (readonly) NSInteger currentHardwareOutputNumberOfChannels API_DEPRECATED_WITH_REPLACEMENT("outputNumberOfChannels", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, macCatalyst);
+- (BOOL)setPreferredHardwareSampleRate:(double)sampleRate error:(NSError **)outError API_DEPRECATED_WITH_REPLACEMENT("setPreferredSampleRate:error:", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos,macCatalyst);
+@property (readonly) double preferredHardwareSampleRate API_DEPRECATED_WITH_REPLACEMENT("preferredSampleRate", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, macCatalyst);
 
-#pragma mark-- Keys for NSNotification userInfo dictionaries --
+@end
 
-/// keys for AVAudioSessionInterruptionNotification
-/// Value is an NSNumber representing an AVAudioSessionInterruptionType
-OS_EXPORT NSString *const AVAudioSessionInterruptionTypeKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0));
+#pragma mark -- AVAudioSessionDelegate protocol --
+/* The AVAudioSessionDelegate protocol is deprecated. Instead you should register for notifications. */
+API_DEPRECATED("No longer supported", ios(3.0, 6.0)) API_UNAVAILABLE(tvos, watchos, macos)
+@protocol AVAudioSessionDelegate <NSObject>
+@optional
 
-/// Only present for end interruption events.  Value is of type AVAudioSessionInterruptionOptions.
-OS_EXPORT NSString *const AVAudioSessionInterruptionOptionKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0));
+- (void)beginInterruption API_DEPRECATED("No longer supported", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos); /* something has caused your audio session to be interrupted */
 
-/*!
-    Only present in begin interruption events, where the interruption is a direct result of the
-    application being suspended by the operating sytem. Value is a boolean NSNumber, where a true
-    value indicates that the interruption is the result of the application being suspended, rather
-    than being interrupted by another audio session.
-
-	Starting in iOS 10, the system will deactivate the audio session of most apps in response to the
-    app process being suspended. When the app starts running again, it will receive the notification
-    that its session has been deactivated by the system. Note that the notification is necessarily
-    delayed in time, due to the fact that the application was suspended at the time the session was
-    deactivated by the system and the notification can only be delivered once the app is running
-    again.
-*/
-OS_EXPORT NSString *const AVAudioSessionInterruptionWasSuspendedKey API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.3));
+/* the interruption is over */
+- (void)endInterruptionWithFlags:(NSUInteger)flags API_DEPRECATED("No longer supported", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos); /* Currently the only flag is AVAudioSessionInterruptionFlags_ShouldResume. */
+
+- (void)endInterruption API_DEPRECATED("No longer supported", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos); /* endInterruptionWithFlags: will be called instead if implemented. */
+
+/* notification for input become available or unavailable */
+- (void)inputIsAvailableChanged:(BOOL)isInputAvailable API_DEPRECATED("No longer supported", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
+
+@end
+
+#pragma mark -- Deprecated enumerations --
 
-/// keys for AVAudioSessionRouteChangeNotification
-/// value is an NSNumber representing an AVAudioSessionRouteChangeReason
-OS_EXPORT NSString *const AVAudioSessionRouteChangeReasonKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0));
-/// value is AVAudioSessionRouteDescription *
-OS_EXPORT NSString *const AVAudioSessionRouteChangePreviousRouteKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0));
-
-/// keys for AVAudioSessionSilenceSecondaryAudioHintNotification
-/// value is an NSNumber representing an AVAudioSessionSilenceSecondaryAudioHintType
-OS_EXPORT NSString *const AVAudioSessionSilenceSecondaryAudioHintTypeKey API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0));
+/* Deprecated in iOS 6.0.  Use AVAudioSessionInterruptionOptions instead.
+ Flags passed to you when endInterruptionWithFlags: is called on the delegate */
+enum {
+	AVAudioSessionInterruptionFlags_ShouldResume API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionInterruptionOptions", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos) = 1
+};
+
+/* Deprecated in iOS 6.0.  Use AVAudioSessionSetActiveOptions instead.
+ flags for use when calling setActive:withFlags:error: */
+enum {
+	AVAudioSessionSetActiveFlags_NotifyOthersOnDeactivation API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionSetActiveOptions", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos) = 1
+};
 
 NS_ASSUME_NONNULL_END
 
-// Note: This import comes at the end of the header because it contains content that was
-// historically part of AVAudioSession.h and it declares a class category on AVAudioSession.
-#import <AVFAudio/AVAudioSessionDeprecated.h>
-
-#endif // AudioSession_AVAudioSession_h
-#else
-#include <AudioSession/AVAudioSession.h>
-#endif
+#elif defined(__OBJC__) && TARGET_OS_OSX
+#import <AVFAudio/AVAudioSession_i386.h>
+#endif // __OBJC2__
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionDeprecated.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionDeprecated.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionDeprecated.h	2020-08-21 13:04:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionDeprecated.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,90 +0,0 @@
-#if (defined(USE_AVFAUDIO_PUBLIC_HEADERS) && USE_AVFAUDIO_PUBLIC_HEADERS) || !__has_include(<AudioSession/AVAudioSessionDeprecated.h>)
-/*!
-	@file		AVAudioSessionDeprecated.h
-	@framework	AudioSession.framework
-	@copyright	(c) 2009-2020 Apple Inc. All rights reserved.
-*/
-
-#ifndef AudioSession_AVAudioSession_Deprecated_h
-#define AudioSession_AVAudioSession_Deprecated_h
-
-#import <AVFAudio/AVAudioSessionRoute.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-#pragma mark -- Deprecated API --
-
-/* This protocol is available with iPhone 3.0 or later */
-@protocol AVAudioSessionDelegate;
-
-@interface AVAudioSession (AVAudioSessionDeprecated)
-
-/* The delegate property is deprecated. Instead, you should register for the NSNotifications named below. */
-/* For example:
- [[NSNotificationCenter defaultCenter] addObserver: myObject
- selector:    @selector(handleInterruption:)
- name:        AVAudioSessionInterruptionNotification
- object:      [AVAudioSession sharedInstance]];
- */
-#pragma clang diagnostic push
-#pragma clang diagnostic ignored "-Wunknown-warning-option"
-#pragma clang diagnostic ignored "-Wobjc-property-assign-on-object-type"
-@property (assign, nullable) id<AVAudioSessionDelegate> delegate API_DEPRECATED("No longer supported", ios(4.0, 6.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-#pragma clang diagnostic pop
-
-/* AVAudioSession is a singleton. Use +sharedInstance instead of -init */
-- (instancetype)init API_DEPRECATED_WITH_REPLACEMENT("+sharedInstance", ios(3.0, 10.0), macCatalyst(14.0, 14.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-
-- (BOOL)setActive:(BOOL)active withFlags:(NSInteger)flags error:(NSError **)outError API_DEPRECATED_WITH_REPLACEMENT("-setActive:withOptions:error:", ios(4.0, 6.0), macCatalyst(14.0, 14.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-
-@property (readonly) BOOL inputIsAvailable API_DEPRECATED_WITH_REPLACEMENT("isInputAvailable", ios(3.0, 6.0), macCatalyst(14.0, 14.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos); /* is input hardware available or not? */
-
-/* deprecated.  Use the corresponding properties without "Hardware" in their names. */
-@property (readonly) double currentHardwareSampleRate API_DEPRECATED_WITH_REPLACEMENT("sampleRate", ios(3.0, 6.0), macCatalyst(14.0, 14.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-@property (readonly) NSInteger currentHardwareInputNumberOfChannels API_DEPRECATED_WITH_REPLACEMENT("inputNumberOfChannels", ios(3.0, 6.0), macCatalyst(14.0, 14.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-@property (readonly) NSInteger currentHardwareOutputNumberOfChannels API_DEPRECATED_WITH_REPLACEMENT("outputNumberOfChannels", ios(3.0, 6.0), macCatalyst(14.0, 14.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-- (BOOL)setPreferredHardwareSampleRate:(double)sampleRate error:(NSError **)outError API_DEPRECATED_WITH_REPLACEMENT("setPreferredSampleRate:error:", ios(3.0, 6.0), macCatalyst(14.0, 14.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-@property (readonly) double preferredHardwareSampleRate API_DEPRECATED_WITH_REPLACEMENT("preferredSampleRate", ios(3.0, 6.0), macCatalyst(14.0, 14.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-
-
-@end
-
-#pragma mark -- AVAudioSessionDelegate protocol --
-/* The AVAudioSessionDelegate protocol is deprecated. Instead you should register for notifications. */
-API_DEPRECATED("No longer supported", ios(3.0, 6.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(tvos, watchos, macos)
-@protocol AVAudioSessionDelegate <NSObject>
-@optional
-
-- (void)beginInterruption; /* something has caused your audio session to be interrupted */
-
-/* the interruption is over */
-- (void)endInterruptionWithFlags:(NSUInteger)flags API_AVAILABLE(ios(4.0), watchos(2.0), tvos(9.0)); /* Currently the only flag is AVAudioSessionInterruptionFlags_ShouldResume. */
-
-- (void)endInterruption; /* endInterruptionWithFlags: will be called instead if implemented. */
-
-/* notification for input become available or unavailable */
-- (void)inputIsAvailableChanged:(BOOL)isInputAvailable;
-
-@end
-
-
-#pragma mark -- Deprecated enumerations --
-
-/* Deprecated in iOS 6.0.  Use AVAudioSessionInterruptionOptions instead.
- Flags passed to you when endInterruptionWithFlags: is called on the delegate */
-enum {
-	AVAudioSessionInterruptionFlags_ShouldResume API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionInterruptionOptions", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos) = 1
-};
-
-/* Deprecated in iOS 6.0.  Use AVAudioSessionSetActiveOptions instead.
- flags for use when calling setActive:withFlags:error: */
-enum {
-	AVAudioSessionSetActiveFlags_NotifyOthersOnDeactivation API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionSetActiveOptions", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos) = 1
-};
-
-NS_ASSUME_NONNULL_END
-
-#endif // AudioSession_AVAudioSession_Deprecated_h
-#else
-#include <AudioSession/AVAudioSessionDeprecated.h>
-#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionRoute.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionRoute.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionRoute.h	2020-08-13 13:18:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionRoute.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,198 +0,0 @@
-#if (defined(USE_AVFAUDIO_PUBLIC_HEADERS) && USE_AVFAUDIO_PUBLIC_HEADERS) || !__has_include(<AudioSession/AVAudioSessionRoute.h>)
-/*!
-	@file		AVAudioSessionRoute.h
-	@framework	AudioSession.framework
-	@copyright	(c) 2017-2020 Apple Inc. All rights reserved.
-*/
-
-#ifndef AudioSession_AVAudioSessionRoute_h
-#define AudioSession_AVAudioSessionRoute_h
-
-#import <AVFAudio/AVAudioSessionTypes.h>
-
-
-NS_ASSUME_NONNULL_BEGIN
-
-#pragma mark-- constants for data source locations, orientations, polar patterns, and channel roles --
-
-/// The location of a data source on an iOS device.
-typedef NSString *AVAudioSessionLocation NS_STRING_ENUM;
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionLocationUpper					API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionLocationLower					API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-
-/// The orientation or directionality of a data source on an iOS device.
-typedef NSString *AVAudioSessionOrientation NS_STRING_ENUM;
-OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationTop				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationBottom			API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationFront			API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationBack				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationLeft				API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationRight			API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0));
-
-/// The possible polar patterns for a data source on an iOS device.
-typedef NSString *AVAudioSessionPolarPattern NS_STRING_ENUM;
-OS_EXPORT AVAudioSessionPolarPattern const AVAudioSessionPolarPatternOmnidirectional	API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionPolarPattern const AVAudioSessionPolarPatternCardioid			API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionPolarPattern const AVAudioSessionPolarPatternSubcardioid		API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-
-/*! If you select a data source with AVAudioSessionPolarPatternStereo, then you must call setPreferredInputOrientation:error: on your Audio Session so that left and right are presented from the correct directions. */
-OS_EXPORT AVAudioSessionPolarPattern const AVAudioSessionPolarPatternStereo			API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos);
-
-#pragma mark-- class interfaces --
-
-/*!
-	@class	AVAudioSessionChannelDescription
-	@brief	Information about a port's audio channels.
-	
-	AudioQueue, AURemoteIO and AUVoiceIO instances can be assigned to communicate with specific
-	hardware channels by setting an array of <port UID, channel index> pairs.
-*/
-API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
-@interface AVAudioSessionChannelDescription : NSObject {
-@private
-	void *_impl;
-}
-
-/// A human-readable name for the channel.
-@property (nonatomic, readonly) NSString *			channelName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// The UID (unique identifier) of the port owning the channel.
-@property (nonatomic, readonly) NSString *			owningPortUID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// The index of this channel in its owning port's array of channels.
-@property (nonatomic, readonly) NSUInteger			channelNumber API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Description of the physical location of this channel.
-@property (nonatomic, readonly) AudioChannelLabel	channelLabel API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-@end
-
-/// Information about one of potentially multiple data sources associated with a port.
-API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
-@interface AVAudioSessionDataSourceDescription : NSObject {
-@private
-	void *_impl;
-}
-
-/// System-assigned ID for the data source.
-@property (readonly) NSNumber *dataSourceID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Human-readable name for the data source.
-@property (readonly) NSString *dataSourceName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*
-	Location and orientation can be used to distinguish between multiple data sources
-	belonging to a single port.  For example, in the case of a port of type
-	AVAudioSessionPortBuiltInMic, one can use these properties to differentiate between an
-	upper/front-facing microphone and a lower/bottom-facing microphone.
-*/
-
-/// Describes the general location of a data source. Will be nil for data sources for which the
-/// location is not known.
-@property (readonly, nullable) AVAudioSessionLocation location API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Describes the orientation of a data source.  Will be nil for data sources for which the
-/// orientation is not known.
-@property (readonly, nullable) AVAudioSessionOrientation orientation API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Array of one or more AVAudioSessionPolarPatterns describing the supported polar patterns for a
-/// data source.  Will be nil for data sources that have no selectable patterns.
-@property (readonly, nullable) NSArray<AVAudioSessionPolarPattern> *supportedPolarPatterns API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
-
-/// Describes the currently selected polar pattern.  Will be nil for data sources that have no
-/// selectable patterns.
-@property (readonly, nullable) AVAudioSessionPolarPattern selectedPolarPattern API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
-
-/// Describes the preferred polar pattern.  Will be nil for data sources that have no selectable
-/// patterns or if no preference has been set.
-@property (readonly, nullable) AVAudioSessionPolarPattern preferredPolarPattern API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
-
-/*!
-	@brief Select the desired polar pattern from the set of available patterns. Setting a nil value
-	will clear the preference.
- 
-	@note If the owning port and data source are part of the active audio route, changing the polar
-	pattern will likely result in a route reconfiguration. If the owning port and data source are
-	not part of the active route, selecting a polar pattern will not result in an immediate route
-	reconfiguration.  Use AVAudioSession's setPreferredInput:error: method to activate the port. Use
-	setPreferredDataSource:error: to active the data source on the port.
-	You must call setPreferredInputOrientation:error: on the AVAudioSession if you chose the
-	AVAudioSessionPolarPatternStereo polar pattern.
-*/
-- (BOOL)setPreferredPolarPattern:(nullable AVAudioSessionPolarPattern)pattern error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
-
-@end // AVAudioSessionDataSourceDescription
-
-/// Information about a port, a physical connector or audio device.
-API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
-@interface AVAudioSessionPortDescription : NSObject {
-@private
-	void *_impl;
-}
-
-@property (readonly, nonatomic) AVAudioSessionPort portType API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// A descriptive name for the associated hardware port
-@property (readonly, nonatomic) NSString *portName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// A system-assigned unique identifier for the associated hardware port
-@property (readonly, nonatomic) NSString *UID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*!
-	@brief This property's value will be true if the associated hardware port has built-in
-	processing for two-way voice communication.
- 
-	Applications that use their own proprietary voice processing algorithms should use this property
-	to decide when to disable processing.  On the other hand, if using Apple's Voice Processing I/O
-	unit (subtype kAudioUnitSubType_VoiceProcessingIO), the system will automatically manage this
-	for the application. In particular, ports of type AVAudioSessionPortBluetoothHFP and
-	AVAudioSessionPortCarAudio often have hardware voice processing.
-*/
-@property (readonly) BOOL hasHardwareVoiceCallProcessing API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-@property (readonly, nonatomic, nullable) NSArray<AVAudioSessionChannelDescription *> *channels API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Will be nil if there are no selectable data sources.
-@property (readonly, nonatomic, nullable) NSArray<AVAudioSessionDataSourceDescription *> *dataSources API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
-
-/// Will be nil if there are no selectable data sources. In all other cases, this property reflects
-/// the currently selected data source.
-@property (readonly, nonatomic, nullable) AVAudioSessionDataSourceDescription *selectedDataSource API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
-
-/// This property reflects the application's preferred data source for the Port. Will be nil if
-/// there are no selectable data sources or if no preference has been set.
-@property (readonly, nonatomic, nullable) AVAudioSessionDataSourceDescription *preferredDataSource API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
-
-/*!
-	@brief Select the preferred data source for this port. The input dataSource parameter must be
-	one of the dataSources exposed by the dataSources property. Setting a nil value will clear the
-	preference. Note: if the port is part of the active audio route, changing the data source will
-	likely result in a route reconfiguration.  If the port is not part of the active route,
-	selecting a new data source will not result in an immediate route reconfiguration.  Use
-	AVAudioSession's -setPreferredInput:error: method to activate the port.
-*/
-- (BOOL)setPreferredDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
-
-@end // AVAudioSessionPortDescription
-
-/// A description of the input and output ports which comprise a route.
-API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
-@interface AVAudioSessionRouteDescription : NSObject {
-@private
-	void *_impl;
-}
-
-/// Flattened list of all input port descriptions associated with all the streams as part of the route.
-@property (readonly, nonatomic) NSArray<AVAudioSessionPortDescription *> *inputs API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Flattened list of all output port descriptions associated with all the streams as part of the route.
-@property (readonly, nonatomic) NSArray<AVAudioSessionPortDescription *> *outputs API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-@end // AVAudioSessionRouteDescription
-
-NS_ASSUME_NONNULL_END
-
-#endif // AudioSession_AVAudioSessionRoute_h
-#else
-#include <AudioSession/AVAudioSessionRoute.h>
-#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h	2020-08-21 13:22:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,565 +0,0 @@
-#if (defined(USE_AVFAUDIO_PUBLIC_HEADERS) && USE_AVFAUDIO_PUBLIC_HEADERS) || !__has_include(<AudioSession/AVAudioSessionTypes.h>)
-/*!
-	@file		AVAudioSessionTypes.h
-	@framework	AudioSession.framework
-	@copyright	(c) 2009-2020 Apple Inc. All rights reserved.
-*/
-
-#ifndef AudioSession_AVAudioSessionTypes_h
-#define AudioSession_AVAudioSessionTypes_h
-
-#import <CoreAudioTypes/CoreAudioTypes.h>
-#import <Foundation/Foundation.h>
-#import <os/base.h>
-
-
-#pragma mark -- constants for endpoint and port types --
-
-/// A port describes a specific type of audio input or output device or connector.
-typedef NSString *AVAudioSessionPort NS_STRING_ENUM;
-
-/* input port types */
-/// Line level input on a dock connector
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortLineIn      		API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-/// Built-in microphone on an iOS device
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBuiltInMic  		API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-/// Microphone on a wired headset.  Headset refers to an accessory that has headphone outputs paired with a
-/// microphone.
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortHeadsetMic		API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/* output port types */
-
-/// Line level output on a dock connector
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortLineOut          	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Headphone or headset output
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortHeadphones       	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Output on a Bluetooth A2DP device
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBluetoothA2DP    	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// The speaker you hold to your ear when on a phone call
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBuiltInReceiver  	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Built-in speaker on an iOS device
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBuiltInSpeaker   	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Output via High-Definition Multimedia Interface
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortHDMI             	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Output on a remote Air Play device
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortAirPlay          	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Output on a Bluetooth Low Energy device
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBluetoothLE	   	API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/* port types that refer to either input or output */
-
-/// Input or output on a Bluetooth Hands-Free Profile device
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBluetoothHFP 		API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Input or output on a Universal Serial Bus device
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortUSBAudio     		API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Input or output via Car Audio
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortCarAudio     		API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/// Input or output that does not correspond to real audio hardware
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortVirtual            API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
-
-/// Input or output connected via the PCI (Peripheral Component Interconnect) bus
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortPCI                API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
-
-/// Input or output connected via FireWire
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortFireWire           API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
-
-/// Input or output connected via DisplayPort
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortDisplayPort        API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
-
-/// Input or output connected via AVB (Audio Video Bridging)
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortAVB                API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
-
-/// Input or output connected via Thunderbolt
-OS_EXPORT AVAudioSessionPort const AVAudioSessionPortThunderbolt        API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
-
-#pragma mark -- audio session categories --
-
-/// A category defines a broad set of behaviors for a session.
-typedef NSString *AVAudioSessionCategory NS_STRING_ENUM;
-
-/*! Use this category for background sounds such as rain, car engine noise, etc.
- Mixes with other music. */
-OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryAmbient			API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Use this category for background sounds.  Other music will stop playing. */
-OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategorySoloAmbient		API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Use this category for music tracks.*/
-OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryPlayback			API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Use this category when recording audio. */
-OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryRecord				API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Use this category when recording and playing back audio. */
-OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryPlayAndRecord		API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Use this category when using a hardware codec or signal processor while
- not playing or recording audio. */
-OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryAudioProcessing API_DEPRECATED("No longer supported", ios(3.0, 10.0)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(macos);
-
-/*! Use this category to customize the usage of available audio accessories and built-in audio hardware.
- For example, this category provides an application with the ability to use an available USB output
- and headphone output simultaneously for separate, distinct streams of audio data. Use of
- this category by an application requires a more detailed knowledge of, and interaction with,
- the capabilities of the available audio routes.  May be used for input, output, or both.
- Note that not all output types and output combinations are eligible for multi-route.  Input is limited
- to the last-in input port. Eligible inputs consist of the following:
- AVAudioSessionPortUSBAudio, AVAudioSessionPortHeadsetMic, and AVAudioSessionPortBuiltInMic.
- Eligible outputs consist of the following:
- AVAudioSessionPortUSBAudio, AVAudioSessionPortLineOut, AVAudioSessionPortHeadphones, AVAudioSessionPortHDMI,
- and AVAudioSessionPortBuiltInSpeaker.
- Note that AVAudioSessionPortBuiltInSpeaker is only allowed to be used when there are no other eligible
- outputs connected.  */
-OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryMultiRoute API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-#pragma mark -- Values for the mode property --
-
-/*!
- @brief      Modes modify the audio category in order to introduce behavior that is tailored to the specific
- use of audio within an application.  Available in iOS 5.0 and greater.
-*/
-typedef NSString *AVAudioSessionMode NS_STRING_ENUM;
-
-/*! The default mode */
-OS_EXPORT AVAudioSessionMode const AVAudioSessionModeDefault API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Only valid with AVAudioSessionCategoryPlayAndRecord.  Appropriate for Voice over IP
- (VoIP) applications.  Reduces the number of allowable audio routes to be only those
- that are appropriate for VoIP applications and may engage appropriate system-supplied
- signal processing.  Has the side effect of setting AVAudioSessionCategoryOptionAllowBluetooth */
-OS_EXPORT AVAudioSessionMode const AVAudioSessionModeVoiceChat API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Set by Game Kit on behalf of an application that uses a GKVoiceChat object; valid
- only with the AVAudioSessionCategoryPlayAndRecord category.
- Do not set this mode directly. If you need similar behavior and are not using
- a GKVoiceChat object, use AVAudioSessionModeVoiceChat instead. */
-OS_EXPORT AVAudioSessionMode const AVAudioSessionModeGameChat API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Only valid with AVAudioSessionCategoryPlayAndRecord or AVAudioSessionCategoryRecord.
- Modifies the audio routing options and may engage appropriate system-supplied signal processing. */
-OS_EXPORT AVAudioSessionMode const AVAudioSessionModeVideoRecording API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Appropriate for applications that wish to minimize the effect of system-supplied signal
- processing for input and/or output audio signals. */
-OS_EXPORT AVAudioSessionMode const AVAudioSessionModeMeasurement API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Engages appropriate output signal processing for movie playback scenarios.  Currently
- only applied during playback over built-in speaker. */
-OS_EXPORT AVAudioSessionMode const AVAudioSessionModeMoviePlayback API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Only valid with kAudioSessionCategory_PlayAndRecord. Reduces the number of allowable audio
- routes to be only those that are appropriate for video chat applications. May engage appropriate
- system-supplied signal processing.  Has the side effect of setting
- AVAudioSessionCategoryOptionAllowBluetooth and AVAudioSessionCategoryOptionDefaultToSpeaker. */
-OS_EXPORT AVAudioSessionMode const AVAudioSessionModeVideoChat API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Appropriate for applications which play spoken audio and wish to be paused (via audio session interruption) rather than ducked
- if another app (such as a navigation app) plays a spoken audio prompt.  Examples of apps that would use this are podcast players and
- audio books.  For more information, see the related category option AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers. */
-OS_EXPORT AVAudioSessionMode const AVAudioSessionModeSpokenAudio API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-
-/*! Appropriate for applications which play audio using text to speech. Setting this mode allows for different routing behaviors when
- connected to certain audio devices such as CarPlay. An example of an app that would use this mode is a turn by turn navigation app that
- plays short prompts to the user. Typically, these same types of applications would also configure their session to use
- AVAudioSessionCategoryOptionDuckOthers and AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers */
-OS_EXPORT AVAudioSessionMode const AVAudioSessionModeVoicePrompt API_AVAILABLE(ios(12.0), watchos(5.0), tvos(12.0)) API_UNAVAILABLE(macos);
-
-#pragma mark-- enumerations --
-
-/*!
-    @enum AVAudioSessionActivationOptions
-    @brief   For use with activateWithOptions:completionHandler:
-    
-    Reserved for future use. Added in watchOS 5.0.
-*/
-typedef NS_OPTIONS(NSUInteger, AVAudioSessionActivationOptions) {
-    AVAudioSessionActivationOptionNone    = 0
-};
-
-/// For use with overrideOutputAudioPort:error:
-typedef NS_ENUM(NSUInteger, AVAudioSessionPortOverride) {
-    /// No override.  Return audio routing to the default state for the current audio category.
-    AVAudioSessionPortOverrideNone = 0,
-    /// Route audio output to speaker.  Use this override with AVAudioSessionCategoryPlayAndRecord,
-    /// which by default routes the output to the receiver.
-    /// SPI_AVAILABLE(tvos(9.0), watchos(2.0), macos(10.14))
-    AVAudioSessionPortOverrideSpeaker = 'spkr'
-};
-
-/// Values for AVAudioSessionRouteChangeReasonKey in AVAudioSessionRouteChangeNotification's
-/// userInfo dictionary
-typedef NS_ENUM(NSUInteger, AVAudioSessionRouteChangeReason) {
-    /// The reason is unknown.
-    AVAudioSessionRouteChangeReasonUnknown = 0,
-
-    /// A new device became available (e.g. headphones have been plugged in).
-    AVAudioSessionRouteChangeReasonNewDeviceAvailable = 1,
-
-    /// The old device became unavailable (e.g. headphones have been unplugged).
-    AVAudioSessionRouteChangeReasonOldDeviceUnavailable = 2,
-
-    /// The audio category has changed (e.g. AVAudioSessionCategoryPlayback has been changed to
-    /// AVAudioSessionCategoryPlayAndRecord).
-    AVAudioSessionRouteChangeReasonCategoryChange = 3,
-
-    /// The route has been overridden (e.g. category is AVAudioSessionCategoryPlayAndRecord and
-    /// the output has been changed from the receiver, which is the default, to the speaker).
-    AVAudioSessionRouteChangeReasonOverride = 4,
-
-    /// The device woke from sleep.
-    AVAudioSessionRouteChangeReasonWakeFromSleep = 6,
-
-    /// Returned when there is no route for the current category (for instance, the category is
-    /// AVAudioSessionCategoryRecord but no input device is available).
-    AVAudioSessionRouteChangeReasonNoSuitableRouteForCategory = 7,
-
-    /// Indicates that the set of input and/our output ports has not changed, but some aspect of
-    /// their configuration has changed.  For example, a port's selected data source has changed.
-    /// (Introduced in iOS 7.0, watchOS 2.0, tvOS 9.0).
-    AVAudioSessionRouteChangeReasonRouteConfigurationChange = 8
-};
-
-/*!
-    @enum        AVAudioSessionCategoryOptions
-    @brief        Customization of various aspects of a category's behavior. Use with
-                setCategory:mode:options:error:.
-
-    Applications must be prepared for changing category options to fail as behavior may change
-    in future releases. If an application changes its category, it should reassert the options,
-    since they are not sticky across category changes. Introduced in iOS 6.0 / watchOS 2.0 /
-    tvOS 9.0.
-
-    @var AVAudioSessionCategoryOptionMixWithOthers
-        Controls whether other active audio apps will be interrupted or mixed with when your app's
-        audio session goes active. Details depend on the category.
-
-        AVAudioSessionCategoryPlayAndRecord or AVAudioSessionCategoryMultiRoute:
-             MixWithOthers defaults to false, but can be set to true, allowing other applications to
-             play in the background while your app has both audio input and output enabled.
-
-        AVAudioSessionCategoryPlayback:
-             MixWithOthers defaults to false, but can be set to true, allowing other applications to
-             play in the background. Your app will still be able to play regardless of the setting
-             of the ringer switch.
- 
-        Other categories:
-             MixWithOthers defaults to false and cannot be changed.
-
-        MixWithOthers is only valid with AVAudioSessionCategoryPlayAndRecord,
-        AVAudioSessionCategoryPlayback, and AVAudioSessionCategoryMultiRoute.
-
-    @var AVAudioSessionCategoryOptionDuckOthers
-        Controls whether or not other active audio apps will be ducked when when your app's audio
-        session goes active. An example of this is a workout app, which provides periodic updates to
-        the user. It reduces the volume of any music currently being played while it provides its
-        status.
-
-        Defaults to off. Note that the other audio will be ducked for as long as the current session
-        is active. You will need to deactivate your audio session when you want to restore full
-        volume playback (un-duck) other sessions.
-
-        Setting this option will also make your session mixable with others
-        (AVAudioSessionCategoryOptionMixWithOthers will be set).
-
-        DuckOthers is only valid with AVAudioSessionCategoryAmbient,
-        AVAudioSessionCategoryPlayAndRecord, AVAudioSessionCategoryPlayback, and
-        AVAudioSessionCategoryMultiRoute.
-
-    @var AVAudioSessionCategoryOptionAllowBluetooth
-        Allows an application to change the default behavior of some audio session categories with
-        regard to whether Bluetooth Hands-Free Profile (HFP) devices are available for routing. The
-        exact behavior depends on the category.
-
-        AVAudioSessionCategoryPlayAndRecord:
-            AllowBluetooth defaults to false, but can be set to true, allowing a paired bluetooth
-            HFP device to appear as an available route for input, while playing through the
-            category-appropriate output.
-
-        AVAudioSessionCategoryRecord:
-            AllowBluetooth defaults to false, but can be set to true, allowing a paired Bluetooth
-            HFP device to appear as an available route for input
-
-        Other categories:
-            AllowBluetooth defaults to false and cannot be changed. Enabling Bluetooth for input in
-            these categories is not allowed.
-		
-		SPI_AVAILABLE(tvos(9.0), watchos(2.0), macos(10.14))
-
-    @var AVAudioSessionCategoryOptionDefaultToSpeaker
-        Allows an application to change the default behavior of some audio session categories with
-        regard to the audio route. The exact behavior depends on the category.
-
-        AVAudioSessionCategoryPlayAndRecord:
-            DefaultToSpeaker will default to false, but can be set to true, routing to Speaker
-            (instead of Receiver) when no other audio route is connected.
-
-        Other categories:
-            DefaultToSpeaker is always false and cannot be changed.
-		
-		SPI_AVAILABLE(tvos(9.0), watchos(2.0), macos(10.14))
-
-    @var AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers
-        When a session with InterruptSpokenAudioAndMixWithOthers set goes active, then if there is
-        another playing app whose session mode is AVAudioSessionModeSpokenAudio (for podcast
-        playback in the background, for example), then the spoken-audio session will be
-        interrupted. A good use of this is for a navigation app that provides prompts to its user:
-        it pauses any spoken audio currently being played while it plays the prompt.
-
-        InterruptSpokenAudioAndMixWithOthers defaults to off. Note that the other app's audio will
-        be paused for as long as the current session is active. You will need to deactivate your
-        audio session to allow the other session to resume playback. Setting this option will also
-        make your category mixable with others (AVAudioSessionCategoryOptionMixWithOthers will be
-        set). If you want other non-spoken audio apps to duck their audio when your app's session
-        goes active, also set AVAudioSessionCategoryOptionDuckOthers.
-
-        Only valid with AVAudioSessionCategoryPlayAndRecord, AVAudioSessionCategoryPlayback, and
-        AVAudioSessionCategoryMultiRoute. Introduced in iOS 9.0 / watchOS 2.0 / tvOS 9.0.
-        
-    @var AVAudioSessionCategoryOptionAllowBluetoothA2DP
-        Allows an application to change the default behavior of some audio session categories with
-        regard to whether Bluetooth Advanced Audio Distribution Profile (A2DP) devices are
-        available for routing. The exact behavior depends on the category.
-
-        AVAudioSessionCategoryPlayAndRecord:
-            AllowBluetoothA2DP defaults to false, but can be set to true, allowing a paired
-            Bluetooth A2DP device to appear as an available route for output, while recording
-            through the category-appropriate input.
-
-        AVAudioSessionCategoryMultiRoute and AVAudioSessionCategoryRecord:
-            AllowBluetoothA2DP is false, and cannot be set to true.
-
-        Other categories:
-            AllowBluetoothA2DP is always implicitly true and cannot be changed; Bluetooth A2DP ports
-            are always supported in output-only categories.
-
-        Setting both AVAudioSessionCategoryOptionAllowBluetooth and
-        AVAudioSessionCategoryOptionAllowBluetoothA2DP is allowed. In cases where a single
-        Bluetooth device supports both HFP and A2DP, the HFP ports will be given a higher priority
-        for routing. For HFP and A2DP ports on separate hardware devices, the last-in wins rule
-        applies.
-
-        Introduced in iOS 10.0 / watchOS 3.0 / tvOS 10.0.
-
-    @var AVAudioSessionCategoryOptionAllowAirPlay
-        Allows an application to change the default behavior of some audio session categories with
-        with regard to showing AirPlay devices as available routes. This option applies to
-        various categories in the same way as AVAudioSessionCategoryOptionAllowBluetoothA2DP;
-        see above for details.
-
-        Only valid with AVAudioSessionCategoryPlayAndRecord. Introduced in iOS 10.0 / tvOS 10.0.
-*/
-typedef NS_OPTIONS(NSUInteger, AVAudioSessionCategoryOptions) {
-    AVAudioSessionCategoryOptionMixWithOthers            = 0x1,
-    AVAudioSessionCategoryOptionDuckOthers               = 0x2,
-    AVAudioSessionCategoryOptionAllowBluetooth           = 0x4,
-    AVAudioSessionCategoryOptionDefaultToSpeaker         = 0x8,
-    AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers = 0x11,
-    AVAudioSessionCategoryOptionAllowBluetoothA2DP       = 0x20,
-    AVAudioSessionCategoryOptionAllowAirPlay             = 0x40,
-};
-
-/// Values for AVAudioSessionInterruptionTypeKey in AVAudioSessionInterruptionNotification's
-/// userInfo dictionary.
-typedef NS_ENUM(NSUInteger, AVAudioSessionInterruptionType) {
-    AVAudioSessionInterruptionTypeBegan = 1, ///< the system has interrupted your audio session
-    AVAudioSessionInterruptionTypeEnded = 0, ///< the interruption has ended
-};
-
-/// Values for AVAudioSessionInterruptionOptionKey in AVAudioSessionInterruptionNotification's
-/// userInfo dictionary.
-typedef NS_OPTIONS(NSUInteger, AVAudioSessionInterruptionOptions) {
-    /// Indicates that you should resume playback now that the interruption has ended.
-    AVAudioSessionInterruptionOptionShouldResume = 1
-};
-
-///  options for use when calling setActive:withOptions:error:
-typedef NS_OPTIONS(NSUInteger, AVAudioSessionSetActiveOptions)
-{
-    /// Notify an interrupted app that the interruption has ended and it may resume playback. Only
-    /// valid on session deactivation.
-    AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation = 1
-};
-
-/// Values for AVAudioSessionSilenceSecondaryAudioHintTypeKey in
-/// AVAudioSessionSilenceSecondaryAudioHintNotification's userInfo dictionary, to indicate whether
-/// optional secondary audio muting should begin or end.
-typedef NS_ENUM(NSUInteger, AVAudioSessionSilenceSecondaryAudioHintType) {
-    /// Another application's primary audio has started.
-    AVAudioSessionSilenceSecondaryAudioHintTypeBegin = 1,
-
-    /// Another application's primary audio has stopped.
-    AVAudioSessionSilenceSecondaryAudioHintTypeEnd = 0,
-};
-
-/*!
-	@enum AVAudioSessionIOType
-    @brief   Values to be used by setAggregatedIOPreference:error: method.
-    
-	Starting in iOS 10, applications that use AVCaptureSession on iPads and iPhones that
-	support taking Live Photos, will have non-aggregated audio I/O unless the app opts out by
-	setting its AVAudioSessionIOType to Aggregated. Non-aggregated audio I/O means that separate
-	threads will be used to service audio I/O for input and output directions.
-
-	Note that in cases where the I/O is not aggregated, the sample rate and IO buffer duration
-	properties will map to the output audio device. In this scenario, the input and
-	output audio hardware may be running at different sample rates and with different IO buffer
-	durations. If your app requires input and output audio to be presented in the same realtime
-	I/O callback, or requires that input and output audio have the same sample rate or IO buffer
-	duration, or if your app requires the ability to set a preferred sample rate or IO buffer duration
-	for audio input, set the AVAudioSessionIOType to Aggregated.
-
-	Apps that don't use AVCaptureSession and use AVAudioSessionCategoryPlayAndRecord will continue
-	to have aggregated audio I/O, as in previous versions of iOS.
-
-    @var   AVAudioSessionIOTypeNotSpecified
-        The default value.  If your app does not use AVCaptureSession or does not have any specific
-        requirement for aggregating input and output audio in the same realtime I/O callback, use this
-        value. Note that if your app does not use AVCaptureSession, it will get aggregated I/O when using
-        AVAudioSessionCategoryPlayAndRecord.
-
-        If your app does utilize AVCaptureSession, use of this value will allow AVCaptureSession to
-        start recording without glitching already running output audio and will allow the system to
-        utilize power-saving optimizations.
-
-    @var    AVAudioSessionIOTypeAggregated
-        Use this value if your session uses AVAudioSessionCategoryPlayAndRecord and requires input and
-        output audio to be presented in the same realtime I/O callback. For example, if your app will be using
-        a RemoteIO with both input and output enabled.
-
-        Note that your session's preference to use aggregated IO will not be honored if it specifies
-        AVAudioSessionCategoryOptionMixWithOthers AND another app's audio session was already active
-        with non-mixable, non-aggregated input/output.
- 
-    Added in iOS 10.0. Not applicable on watchos, tvos, macos.
-*/
-typedef NS_ENUM(NSUInteger, AVAudioSessionIOType) {
-    AVAudioSessionIOTypeNotSpecified = 0,
-    AVAudioSessionIOTypeAggregated = 1,
-};
-
-/*!
-    @enum        AVAudioSessionRouteSharingPolicy
-    @brief   Starting in iOS 11, tvOS 11, and watchOS 5, the route sharing policy allows a session
-        to specify that its output audio should be routed somewhere other than the default system output,
-        when appropriate alternative routes are available.
-    @var    AVAudioSessionRouteSharingPolicyDefault
-        Follow normal rules for routing audio output.
-    @var    AVAudioSessionRouteSharingPolicyLongFormAudio
-        Route output to the shared long-form audio output. A session whose primary use case is as a
-        music or podcast player may use this value to play to the same output as the built-in Music (iOS),
-        Podcasts, or iTunes (macOS) applications. Typically applications that use this policy will also
-        want sign up for remote control events as documented in “Event Handling Guide for UIKit Apps”
-        and will want to utilize MediaPlayer framework’s MPNowPlayingInfoCenter class. All applications
-        on the system that use the long-form audio route sharing policy will have their audio routed to the
-        same location.
-        Apps running on watchOS using this policy will also be able to play audio in the background,
-        as long as an eligible audio route can be activated. Apps running on watchOS using this policy
-        must use -activateWithOptions:completionHandler: instead of -setActive:withOptions:error: in
-        order to ensure that the user will be given the opportunity to pick an appropriate audio route
-        in cases where the system is unable to automatically pick the route.
-    @var    AVAudioSessionRouteSharingPolicyLongForm
-        Deprecated. Replaced by AVAudioSessionRouteSharingPolicyLongFormAudio.
-    @var    AVAudioSessionRouteSharingPolicyIndependent
-        Applications should not attempt to set this value directly. On iOS, this value will be set by
-        the system in cases where route picker UI is used to direct video to a wireless route.
-    @var    AVAudioSessionRouteSharingPolicyLongFormVideo
-        Route output to the shared long-form video output. A session whose primary use case is as a
-        movie or other long-form video content player may use this value to play to the same output as
-        other long-form video content applications such as the built-in TV (iOS) application. Applications
-        that use this policy will also want to also set the AVInitialRouteSharingPolicy key
-        in their Info.plist to "LongFormVideo". All applications on the system that use the long-form video
-        route sharing policy will have their audio and video routed to the same location (e.g. AppleTV when
-        an AirPlay route is selected). Video content not using this route sharing policy will remain local
-        to the playback device even when long form video content is being routed to AirPlay.
-        API_AVAILABLE(ios(13.0)) SPI_AVAILABLE(watchos(6.0), tvos(13.0), macos(10.15))
-*/
-typedef NS_ENUM(NSUInteger, AVAudioSessionRouteSharingPolicy) {
-    AVAudioSessionRouteSharingPolicyDefault = 0,
-    AVAudioSessionRouteSharingPolicyLongFormAudio = 1,
-    AVAudioSessionRouteSharingPolicyLongForm API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionRouteSharingPolicyLongFormAudio", ios(11.0, 13.0), watchos(4.0, 6.0), tvos(11.0, 13.0)) API_UNAVAILABLE(macos) = AVAudioSessionRouteSharingPolicyLongFormAudio,
-    AVAudioSessionRouteSharingPolicyIndependent = 2,
-    AVAudioSessionRouteSharingPolicyLongFormVideo = 3,
-};
-
-/*!
-     @enum     AVAudioSessionPromptStyle
-     @brief
-         The prompt style is a hint to sessions that use AVAudioSessionModeVoicePrompt to modify the type of
-         prompt they play in response to other audio activity on the system, such as Siri or phone calls.
-         Sessions that issue voice prompts are encouraged to pay attention to changes in the prompt style and
-         modify their prompts in response. Apple encourages the use of non-verbal prompts when the Short
-         style is requested.
-     @var AVAudioSessionPromptStyleNone
-         Indicates that another session is actively using microphone input and would be negatively impacted
-         by having prompts play at that time. For example if Siri is recognizing speech, having navigation or
-         exercise prompts play, could interfere with its ability to accurately recognize the user’s speech.
-         Client sessions should refrain from playing any prompts while the prompt style is None.
-     @var AVAudioSessionPromptStyleShort
-         Indicates one of three states: Siri is active but not recording, voicemail playback is active, or
-         voice call is active. Short, non-verbal versions of prompts should be used.
-     @var AVAudioSessionPromptStyleNormal
-         Indicates that normal (long, verbal) versions of prompts may be used.
- */
-typedef NS_ENUM(NSUInteger, AVAudioSessionPromptStyle)
-{
-    AVAudioSessionPromptStyleNone = 'none',
-    AVAudioSessionPromptStyleShort = 'shrt',
-    AVAudioSessionPromptStyleNormal = 'nrml',
-};
-
-/*!
-	@enum AVAudioStereoOrientation
-	@brief
-	Constants indicating stereo input audio orientation, for use with built-in mic input data sources with a stereo polar pattern selected.
-
-	@var AVAudioStereoOrientationNone
-	Indicates that audio capture orientation is not applicable (on mono capture, for instance).
-	@var AVAudioStereoOrientationPortrait
-	Indicates that audio capture should be oriented vertically, Lightning connector on the bottom.
-	@var AVAudioStereoOrientationPortraitUpsideDown
-	Indicates that audio capture should be oriented vertically, Lightning connector on the top.
-	@var AVAudioStereoOrientationLandscapeRight
-	Indicates that audio capture should be oriented horizontally, Lightning connector on the right.
-	@var AVAudioStereoOrientationLandscapeLeft
-	Indicates that audio capture should be oriented horizontally, Lightning connector on the left.
-*/
-typedef NS_ENUM(NSInteger, AVAudioStereoOrientation) {
-    AVAudioStereoOrientationNone               = 0,
-    AVAudioStereoOrientationPortrait           = 1,
-    AVAudioStereoOrientationPortraitUpsideDown = 2,
-    AVAudioStereoOrientationLandscapeRight     = 3,
-    AVAudioStereoOrientationLandscapeLeft      = 4,
-} NS_SWIFT_NAME(AVAudioSession.StereoOrientation);
-
-/*!
-	@enum AVAudioSessionRecordPermission
-	@brief	These are the values returned by recordPermission.
-	@var	AVAudioSessionRecordPermissionUndetermined
-	The user has not yet been asked for permission.
-	@var	AVAudioSessionRecordPermissionDenied
-	The user has been asked and has denied permission.
-	@var	AVAudioSessionRecordPermissionGranted
-	The user has been asked and has granted permission.
-
-	Introduced: ios(8.0), watchos(4.0)
-*/
-typedef NS_ENUM(NSUInteger, AVAudioSessionRecordPermission) {
-	AVAudioSessionRecordPermissionUndetermined = 'undt',
-	AVAudioSessionRecordPermissionDenied = 'deny',
-	AVAudioSessionRecordPermissionGranted = 'grnt'
-};
-
-#endif // AudioSession_AVAudioSessionTypes_h
-#else
-#include <AudioSession/AVAudioSessionTypes.h>
-#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSinkNode.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSinkNode.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSinkNode.h	2020-08-13 13:17:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSinkNode.h	2020-08-10 13:40:50.000000000 -0400
@@ -37,13 +37,8 @@
     @discussion
         AVAudioSinkNode is restricted to be used in the input chain and does not support format
         conversion. Hence when connecting to an AVAudioSinkNode node, the format for the connection
-        should be the output scope format of the input node (essentialy the format should match the input hardware
- 		sample rate).
+        should be the output scope format of the input node.
 
-		The voice processing IO unit is an exception to the above as it supports sample rate conversion. 
-        The input scope format (HW format) and output scope format (client format) of the input node can differ 
-        in that case.
-        
         This node is only supported when the engine is rendering to the audio device and not in
         manual rendering mode.
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h	2020-08-21 12:54:25.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h	2020-06-06 00:11:31.000000000 -0400
@@ -2,14 +2,14 @@
 	File:		AVAudioTypes.h
 	Framework:	AVFoundation
 	
-	Copyright (c) 2014-2020 Apple Inc. All Rights Reserved.
+	Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
 */
 
 #ifndef __AVAudioTypes_h__
 #define __AVAudioTypes_h__
 
 #import <Foundation/Foundation.h>
-#import <CoreAudioTypes/CoreAudioTypes.h>
+#import <CoreAudio/CoreAudioTypes.h>
 
 /*! @typedef AVAudioFramePosition
 	@abstract A position in an audio file or stream.
@@ -18,11 +18,23 @@
 
 /*!	@typedef AVAudioFrameCount
 	@abstract A number of audio sample frames.
+	
+	@discussion
+		Rationale: making this a potentially larger-than-32-bit type like NSUInteger would open the
+		door to a large set of runtime failures due to underlying implementations' use of UInt32.
+		
+		TODO: Remove rationales.
 */
 typedef uint32_t	AVAudioFrameCount;
 
 /*!	@typedef AVAudioPacketCount
 	@abstract A number of packets of compressed audio data.
+	
+	@discussion
+		Rationale: making this a potentially larger-than-32-bit type like NSUInteger would open the
+		door to a large set of runtime failures due to underlying implementations' use of UInt32.
+		
+		TODO: Remove rationales.
 */
 typedef uint32_t	AVAudioPacketCount;
 
@@ -81,8 +93,8 @@
 /*!	@typedef AVAudio3DVector
     @abstract Struct representing a vector in 3D space
     @discussion
-        This struct is used by classes dealing with 3D audio such as `AVAudioMixing`
-        and `AVAudioEnvironmentNode`.
+        This struct is used by classes dealing with 3D audio such as @link AVAudioMixing @/link
+        and @link AVAudioEnvironmentNode @/link and represents a vector in 3D space.
 */
 typedef struct AVAudio3DPoint AVAudio3DVector;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h	2020-08-21 13:06:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h	2020-08-10 13:40:51.000000000 -0400
@@ -3,7 +3,7 @@
  Framework:	AVFoundation
  
  Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
-*/
+ */
 
 #import <AVFAudio/AVAudioTypes.h>
 
@@ -34,10 +34,12 @@
 
 /*!
  @class AVAudioUnitComponent
- @brief
-	 Provides details about an audio unit such as type, subtype, manufacturer, location etc. User
-	 tags can be added to the AVAudioUnitComponent which can be queried later for display.
-*/
+ @discussion
+	 AVAudioUnitComponent provides details about an audio unit such as type, subtype, manufacturer, 
+	 location etc. User tags can be added to the AVAudioUnitComponent which can be queried later
+ 	 for display.
+ */
+
 API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_UNAVAILABLE(watchos)
 @interface AVAudioUnitComponent : NSObject
 {
@@ -45,88 +47,88 @@
 }
 /*! @property name
 	@abstract the name of an audio component
-*/
+ */
 @property (nonatomic, readonly) NSString		*name;
 
 /*! @property typeName
 	@abstract standard audio component types returned as strings
-*/
+ */
 @property (nonatomic, readonly) NSString		*typeName;
 
-/*! @property localizedTypeName
+/*! @property typeName
 	@abstract localized string of typeName for display
-*/
+ */
 @property (nonatomic, readonly) NSString		*localizedTypeName;
 
 /*! @property manufacturerName
 	@abstract the manufacturer name, extracted from the manufacturer key defined in Info.plist dictionary
-*/
+ */
 @property (nonatomic, readonly) NSString		*manufacturerName;
 
 /*! @property version
 	@abstract version number comprised of a hexadecimal number with major, minor, dot-release format: 0xMMMMmmDD
-*/
+ */
 @property (nonatomic, readonly) NSUInteger	version;
 
 /*! @property versionString
 	@abstract version number as string
-*/
+ */
 @property (nonatomic, readonly) NSString		*versionString;
 
 /*! @property componentURL
 	@abstract URL representing location of component
-*/
+ */
 @property (nonatomic, readonly, nullable) NSURL		*componentURL NS_DEPRECATED(10_10, 10_11, NA, NA);
 
 /*! @property availableArchitectures
 	@abstract NSArray of NSNumbers each of which corresponds to one of the constants in Mach-O Architecture in NSBundle Class Reference
-*/
+ */
 @property (nonatomic, readonly) NSArray<NSNumber *>		*availableArchitectures API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property sandboxSafe
 	@abstract On OSX, YES if the AudioComponent can be loaded into a sandboxed process otherwise NO.
 			  On iOS, this is always YES.
-*/
+ */
 @property (nonatomic, readonly, getter=isSandboxSafe) BOOL		sandboxSafe;
 
 /*! @property hasMIDIInput
 	@abstract YES if AudioComponent has midi input, otherwise NO
-*/
+ */
 @property (nonatomic, readonly) BOOL		hasMIDIInput;
 
 /*! @property hasMIDIOutput
 	@abstract YES if AudioComponent has midi output, otherwise NO
-*/
+ */
 @property (nonatomic, readonly) BOOL		hasMIDIOutput;
 
 #if AVAUDIOUNITCOMPONENT_HAVE_AUDIOCOMPONENT
 /*! @property audioComponent
 	@abstract the audioComponent that can be used in AudioComponent APIs.
-*/
+ */
 @property (nonatomic, readonly) AudioComponent	audioComponent;
 #endif
 
 /*! @property userTagNames
 	@abstract User tags represent the tags from the current user.
-*/
+ */
 @property (copy) NSArray<NSString *>		*userTagNames API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property allTagNames
 	@abstract represent the tags from the current user and the system tags defined by AudioComponent.
-*/
+ */
 @property (nonatomic, readonly) NSArray<NSString *>		*allTagNames;
 
 #if AVAUDIOUNITCOMPONENT_HAVE_AUDIOCOMPONENT
 /*! @property audioComponentDescription
 	@abstract description of the audio component that can be used in AudioComponent APIs.
-*/
+ */
 @property (nonatomic, readonly) AudioComponentDescription	audioComponentDescription;
 #endif
 
 /*! @property iconURL
 	@abstract A URL that will specify the location of an icon file that can be used when presenting UI
  for this audio component.
-*/
+ */
 @property (nonatomic, readonly, nullable) NSURL		*iconURL API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 #if TARGET_OS_OSX
@@ -137,29 +139,29 @@
         application containing the extension.
         
         For components loaded from bundles, the icon will be that of the bundle.
-*/
+ */
 @property (nonatomic, readonly, nullable) NSImage *icon API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*! @property passesAUVal
 	@abstract YES if the AudioComponent has passed the AU validation tests, otherwise NO
-*/
+ */
 @property (nonatomic, readonly) BOOL		passesAUVal API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property hasCustomView
 	@abstract YES if the AudioComponent provides custom view, otherwise NO
-*/
+ */
 @property (nonatomic, readonly) BOOL		hasCustomView API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property configurationDictionary
 	@abstract A NSDictionary that contains information describing the capabilities of the AudioComponent.
 	The specific information depends on the type and the keys are defined in AudioUnitProperties.h
-*/
+ */
 @property (nonatomic, readonly) NSDictionary<NSString *, id>		*configurationDictionary API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
-/*! @method supportsNumberInputChannels:outputChannels:
+/*! @property supportsNumberInputChannels: outputChannels:
 	@abstract returns YES if the AudioComponent supports the input/output channel configuration
-*/
+ */
 - (BOOL)supportsNumberInputChannels:(NSInteger)numInputChannels outputChannels:(NSInteger)numOutputChannels API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 @end
@@ -171,24 +173,23 @@
 extern NSString * const AVAudioUnitComponentTagsDidChangeNotification API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_UNAVAILABLE(watchos);
 
 /*!
-	@class	AVAudioUnitComponentManager
-	@brief	A singleton object that provides an easy way to find audio components that are
-			registered with the system.
-
-	AVAudioUnitComponentManager provides methods to search and query various information about the
-	audio components without opening them.
-
-	Currently audio components that are audio units can only be searched.
-
-	The class also supports predefined system tags and arbitrary user tags. Each audio unit can be
-	tagged as part of its definition. Refer to AudioComponent.h for more details. AudioUnit Hosts
-	such as Logic or GarageBand can present groupings of audio units based on the tags.
-
-	Searching for audio units can be done in various ways
-		- using a NSPredicate that contains search strings for tags or descriptions
-		- using a block to match on custom criteria
-		- using an AudioComponentDescription
-*/
+ @class AVAudioUnitComponentManager
+ @discussion 
+ 		AVAudioUnitComponentManager is a singleton object that provides an easy way to find
+ 		audio components that are registered with the system. It provides methods to search and
+ 		query various information about the audio components without opening them.
+ 
+ 		Currently audio components that are audio units can only be searched.
+ 
+ 		The class also supports predefined system tags and arbitrary user tags. Each audio unit can be 
+ 		tagged as part of its definition. Refer to AudioComponent.h for more details. AudioUnit Hosts
+ 		such as Logic or GarageBand can present groupings of audio units based on the tags.
+ 
+ 		Searching for audio units can be done in various ways
+ 			- using a NSPredicate that contains search strings for tags or descriptions
+ 			- using a block to match on custom criteria 
+			- using an AudioComponentDescription
+ */
 
 API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_UNAVAILABLE(watchos)
 @interface AVAudioUnitComponentManager : NSObject
@@ -199,12 +200,12 @@
 /*! @discussion 
  		returns all tags associated with the current user as well as all system tags defined by 
 		the audio unit(s).
-*/
+ */
 @property (nonatomic, readonly) NSArray<NSString *>		*tagNames;
 
 /*! @discussion
 		returns the localized standard system tags defined by the audio unit(s).
-*/
+ */
 
 @property (nonatomic, readonly) NSArray<NSString *>		*standardLocalizedTagNames;
 
@@ -217,7 +218,7 @@
  @discussion
  		AudioComponent's information or tags can be used to build a search criteria. 
  		For example, "typeName CONTAINS 'Effect'" or tags IN {'Sampler', 'MIDI'}"
-*/
+ */
 - (NSArray<AVAudioUnitComponent *> *)componentsMatchingPredicate:(NSPredicate *)predicate;
 
 /*!
@@ -227,7 +228,7 @@
 		For each AudioComponent found by the manager, the block method will be called. If the return
  		value is YES then the AudioComponent is added to the resulting array else it will excluded. 
  		This gives more control to the block provider to filter out the components returned.
-*/
+ */
 - (NSArray<AVAudioUnitComponent *> *)componentsPassingTest:(BOOL(^)(AVAudioUnitComponent *comp, BOOL *stop))testHandler;
 
 #if AVAUDIOUNITCOMPONENT_HAVE_AUDIOCOMPONENT
@@ -238,7 +239,7 @@
  		This method provides a mechanism to search for AudioComponents using AudioComponentDescription
 		structure. The type, subtype and manufacturer fields are used to search for audio units. A 
  		value of 0 for any of these fields is a wildcard and returns the first match found.
-*/
+ */
 - (NSArray<AVAudioUnitComponent *> *)componentsMatchingDescription:(AudioComponentDescription)desc;
 #endif
 
@@ -251,13 +252,11 @@
 		Register for this notification on the shared AVAudioUnitComponentManager instance,
 		as follows:
 
-	```
-	[[NSNotificationCenter defaultCenter] addObserver: myObject
-		selector:    @selector(registrationsChanged:)
-		name:        AVAudioUnitComponentManagerRegistrationsChangedNotification
-		object:      [AVAudioUnitComponentManager sharedAudioUnitComponentManager]];
-	```
-*/
+		[[NSNotificationCenter defaultCenter] addObserver: myObject
+			selector:    @selector(registrationsChanged:)
+			name:        AVAudioUnitComponentManagerRegistrationsChangedNotification
+			object:      [AVAudioUnitComponentManager sharedAudioUnitComponentManager]];
+ */
 extern NSNotificationName const AVAudioUnitComponentManagerRegistrationsChangedNotification NS_SWIFT_NAME(AVAudioUnitComponentManager.registrationsChangedNotification) API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h	2020-08-13 13:18:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h	2020-08-10 13:40:51.000000000 -0400
@@ -48,8 +48,7 @@
     specifies the volume with which the note is played.
     Range: 0 -> 127
  @param channel
-    the channel number to which the event is sent
-	Range: 0 -> 15
+    the channel number to which the event is sent.
  */
 - (void)startNote:(uint8_t)note withVelocity:(uint8_t)velocity onChannel:(uint8_t)channel;
 
@@ -59,9 +58,8 @@
     the note number (key) to stop
     Range: 0 -> 127
  @param channel
-    the channel number to which the event is sent.
-	Range: 0 -> 15
- 
+    the channel number to which the event is sent. 
+
  */
 - (void)stopNote:(uint8_t)note onChannel:(uint8_t)channel;
 
@@ -74,9 +72,8 @@
     value for the controller. 
     Range: 0 -> 127
  @param channel
-    the channel number to which the event is sent.
-	Range: 0 -> 15
-
+    the channel number to which the event is sent. 
+ 
  */
 - (void)sendController:(uint8_t)controller withValue:(uint8_t)value onChannel:(uint8_t)channel;
 
@@ -86,9 +83,8 @@
     value of the pitchbend
     Range: 0 -> 16383
  @param channel
-    the channel number to which the event is sent.
-	Range: 0 -> 15
-
+    the channel number to which the pitch bend message is sent
+ 
  */
 - (void)sendPitchBend:(uint16_t)pitchbend onChannel:(uint8_t)channel;
 
@@ -98,8 +94,7 @@
     value of the pressure.
     Range: 0 -> 127
  @param channel
-    the channel number to which the event is sent.
-	Range: 0 -> 15
+    the channel number to which the event is sent. 
 
  */
 - (void)sendPressure:(uint8_t)pressure onChannel:(uint8_t)channel;
@@ -113,8 +108,7 @@
     value of the pressure
     Range: 0 -> 127
  @param channel
-    the channel number to which the event is sent.
-	Range: 0 -> 15
+    channel number to which the event is sent. 
 
  */
 - (void)sendPressureForKey:(uint8_t)key withValue:(uint8_t)value onChannel:(uint8_t)channel;
@@ -125,8 +119,7 @@
     the program number.
     Range: 0 -> 127
  @param channel
-    the channel number to which the event is sent.
-	Range: 0 -> 15
+    channel number to which the event is sent.
  @discussion
     the instrument will be loaded from the bank that has been previous set by MIDI Bank Select
     controller messages (0 and 31). If none has been set, bank 0 will be used. 
@@ -145,8 +138,7 @@
     specifies the least significant byte value for the bank to select.
     Range: 0 -> 127
  @param channel
-    the channel number to which the event is sent.
-	Range: 0 -> 15
+    channel number to which the events are sent.
  */
 - (void)sendProgramChange:(uint8_t)program bankMSB:(uint8_t)bankMSB bankLSB:(uint8_t)bankLSB onChannel:(uint8_t)channel;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVFAudio.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVFAudio.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVFAudio.h	2020-08-13 09:32:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVFAudio.h	2020-06-06 00:11:30.000000000 -0400
@@ -17,9 +17,7 @@
 #import <AVFAudio/AVAudioNode.h>
 #import <AVFAudio/AVAudioPlayer.h>
 #import <AVFAudio/AVAudioPlayerNode.h>
-#if !0
 #import <AVFAudio/AVAudioRecorder.h>
-#endif
 #import <AVFAudio/AVAudioSequencer.h>
 #import <AVFAudio/AVAudioSettings.h>
 #import <AVFAudio/AVAudioSinkNode.h>
@@ -40,19 +38,8 @@
 #import <AVFAudio/AVAudioUnitTimePitch.h>
 #import <AVFAudio/AVAudioUnitVarispeed.h>
 #import <AVFAudio/AVMIDIPlayer.h>
-
-#if !0
 #import <AVFAudio/AVSpeechSynthesis.h>
-#endif
 
-#if TARGET_OS_IPHONE && !0
+#if TARGET_OS_IPHONE
 #import <AVFAudio/AVAudioSession.h>
-#import <AVFAudio/AVAudioSessionRoute.h>
-#import <AVFAudio/AVAudioSessionTypes.h>
-#import <AVFAudio/AVAudioSessionDeprecated.h>
 #endif
-
-#if TARGET_OS_OSX
-#import <AVFAudio/AVAudioRoutingArbiter.h>
-#endif
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2020-08-21 13:22:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2020-08-10 13:40:51.000000000 -0400
@@ -43,7 +43,6 @@
 
 typedef void (^AVSpeechSynthesizerBufferCallback)(AVAudioBuffer *buffer) NS_SWIFT_NAME(AVSpeechSynthesizer.BufferCallback);
 
-
 @protocol AVSpeechSynthesizerDelegate;
 
 /*!
@@ -128,11 +127,6 @@
 @property(nonatomic) float pitchMultiplier;  // [0.5 - 2] Default = 1
 @property(nonatomic) float volume;           // [0-1] Default = 1
 
-/* If an assistive technology is on, like VoiceOver, the user's selected voice, rate and other settings will be used for this speech utterance instead of the default values.
-   If no assistive technologies are on, then the values of the properties on AVSpeechUtterance will be used.
-   Note that querying the properties will not refect the user's settings. */
-@property(nonatomic) BOOL prefersAssistiveTechnologySettings API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0), macos(11.0));
-
 @property(nonatomic) NSTimeInterval preUtteranceDelay;    // Default is 0.0
 @property(nonatomic) NSTimeInterval postUtteranceDelay;   // Default is 0.0
 
@@ -178,7 +172,7 @@
    The AVSpeechSynthesizer will use a separate AVAudioSession for playback when set to NO. Additionally, the audio session will mix and duck other audio, and its active state will be managed automatically.
    The separate audio session will use AVAudioSessionRouteSharingPolicyDefault, which means that it may have a different route from the app’s shared instance session.
    Default is YES. */
-@property(nonatomic, assign) BOOL usesApplicationAudioSession API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macCatalyst(14.0)) API_UNAVAILABLE(macos) ;
+@property(nonatomic, assign) BOOL usesApplicationAudioSession API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE( macCatalyst, macos);
 
 // Set to YES to send synthesized speech into an outgoing telephony audio stream.
 // If there's no active call, setting this property has no effect.
@@ -203,7 +197,6 @@
 - (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer willSpeakRangeOfSpeechString:(NSRange)characterRange utterance:(AVSpeechUtterance *)utterance API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
 @end
 
-
 NS_ASSUME_NONNULL_END
 
 #endif // __OBJC2__

```