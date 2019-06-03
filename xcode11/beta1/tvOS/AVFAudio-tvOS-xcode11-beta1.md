#AVFAudio.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioBuffer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioBuffer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioBuffer.h	2018-09-17 23:03:31.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioBuffer.h	2019-05-31 04:00:00.000000000 -0400
@@ -189,8 +189,8 @@
 /*!	@property packetCount
 	@abstract The current number of compressed packets in the buffer.
 	@discussion
-		You may modify the packet length as part of an operation that modifies its contents.
-		The packet length must be less than or equal to the packetCapacity.
+		You may modify the packetCount as part of an operation that modifies its contents.
+		The packetCount must be less than or equal to the packetCapacity.
 */
 @property (nonatomic) AVAudioPacketCount packetCount;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2018-10-19 17:06:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2019-05-31 03:58:28.000000000 -0400
@@ -154,7 +154,6 @@
 	@class AVAudioConverter
 	@abstract
 		AVAudioConverter converts streams of audio between various formats.
-	@discussion
 */
 OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AVAudioConverter : NSObject {
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h	2018-10-16 01:39:31.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h	2019-06-02 01:40:15.000000000 -0400
@@ -493,6 +493,12 @@
 */
 @property (nonatomic, getter=isAutoShutdownEnabled) BOOL autoShutdownEnabled API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) API_UNAVAILABLE(watchos);
 
+/*! @property attachedNodes
+	@abstract
+		Set of all nodes attached to the engine.
+ */
+@property (readonly, copy) NSSet<AVAudioNode *> *attachedNodes API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
 #pragma mark -
 #pragma mark Manual Rendering Mode
 
@@ -500,7 +506,7 @@
 	@abstract
 		Set the engine to operate in manual rendering mode with the specified render format and
 		maximum frame count.
-	@param format
+	@param pcmFormat
 		The format of the output PCM audio data from the engine
 	@param maximumFrameCount
 		The maximum number of PCM sample frames the engine will be asked to produce in any single
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h	2018-10-19 17:06:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h	2019-05-23 00:37:49.000000000 -0400
@@ -154,6 +154,37 @@
 @end
 
 
+/*! @enum AVAudioEnvironmentOutputType
+ @abstract   Types of output for AVAudio3DMixingRenderingAlgorithmAuto
+ @discussion
+    The output type determines the rendering method for any input bus using
+    AVAudio3DMixingRenderingAlgorithmAuto.
+ 
+    AVAudioEnvironmentOutputTypeAuto
+        Automatically detect playback route and pick the correct output type when possible.
+        Wired output defaults to AVAudioEnvironmentOutputTypeHeadphones and Manual Rendering
+        with a two-channel output layout defaults to AVAudioEnvironmentOutputTypeExternalSpeakers.
+ 
+    AVAudioEnvironmentOutputTypeHeadphones
+        Render for headphones.
+ 
+    AVAudioEnvironmentOutputTypeBuiltInSpeakers
+        Render for built-in speakers on the current hardware. The output will not be suitable
+        for playback on other hardware. On iOS devices, the rendering may be specific to
+        device orientation. Manual Rendering modes may not provide the intended rendering if
+        the orientation changes between rendering the audio and playing it back.
+ 
+    AVAudioEnvironmentOutputTypeExternalSpeakers
+        Render for external speakers based on the environment node's output channel layout.
+ */
+typedef NS_ENUM(NSInteger, AVAudioEnvironmentOutputType) {
+    AVAudioEnvironmentOutputTypeAuto                = 0,
+    AVAudioEnvironmentOutputTypeHeadphones          = 1,
+    AVAudioEnvironmentOutputTypeBuiltInSpeakers     = 2,
+    AVAudioEnvironmentOutputTypeExternalSpeakers    = 3
+} API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
+
+
 /*!
     @class AVAudioEnvironmentNode
     @abstract Mixer node that simulates a 3D environment
@@ -167,20 +198,11 @@
         In addition, this node also defines properties for distance attenuation and reverberation 
         that help characterize the environment.
  
-        It is important to note that only inputs with a mono channel connection format to the 
-        environment node are spatialized. If the input is stereo, the audio is passed through 
-        without being spatialized. Currently inputs with connection formats of more than 2 channels 
-        are not supported.
- 
-        In order to set the environment node’s output to a multichannel format, use an AVAudioFormat 
-        having one of the following AudioChannelLayoutTags.
- 
-        kAudioChannelLayoutTag_AudioUnit_4
-        kAudioChannelLayoutTag_AudioUnit_5_0;
-        kAudioChannelLayoutTag_AudioUnit_6_0;
-        kAudioChannelLayoutTag_AudioUnit_7_0;
-        kAudioChannelLayoutTag_AudioUnit_7_0_Front;
-        kAudioChannelLayoutTag_AudioUnit_8;
+        It is important to note that AVAudio3DMixingSourceMode affects how inputs with different channel
+        configurations are rendered. By default, only inputs with a mono channel are spatialized.
+ 
+        In order to set the environment node’s output to a multichannel format, use an AVAudioFormat
+        with a desired AudioChannelLayout.
 */
 
 OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_UNAVAILABLE(watchos)
@@ -188,6 +210,21 @@
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
 
+/*! @property outputType
+    @abstract Type of output hardware to be used with AVAudio3DMixingRenderingAlgorithmAuto
+    @discussion
+        Output hardware cannot be automatically determined in Manual Rendering modes or for wired
+        output. This property can be used to override the output type if the correct type is known.
+ 
+        Selecting an output type that does not match the actual hardware can produce unexpected
+        results, especially with AVAudioEnvironmentOutputTypeBuiltInSpeakers. An app choosing
+        a value other than AVAudio3DMixingOutputTypeAuto should listen to route change
+        notifications and update the output type accordingly.
+ 
+        Default:    AVAudio3DMixingOutputTypeAuto
+ */
+@property (nonatomic) AVAudioEnvironmentOutputType outputType API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos) ;
+
 /*! @property outputVolume
 	@abstract The mixer's output volume.
 	@discussion
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h	2018-10-19 17:05:44.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h	2019-06-01 16:42:54.000000000 -0400
@@ -77,6 +77,35 @@
 @property (nonatomic, readonly, nullable) AudioUnit audioUnit;
 #endif
 
+/*! @property voiceProcessingEnabled
+    @abstract
+        Indicates whether voice processing is enabled.
+*/
+@property (nonatomic, readonly, getter=isVoiceProcessingEnabled) BOOL voiceProcessingEnabled API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+/*! @method setVoiceProcessingEnabled:error:
+    @abstract
+        Enable or disable voice processing on the IO node.
+    @param outError
+        On exit, if the IO node cannot enable or diable voice processing, a description of the error
+    @return
+        YES for success
+    @discussion
+        If enabled, the input node does signal processing on the incoming audio (taking out any
+        of the audio that is played from the device at a given time from the incoming audio).
+        Disabling this mode on either of the IO nodes automatically disabled it on the other IO node.
+
+        Voice processing requires both input and output nodes to be in the voice processing mode.
+        Enabling this mode on either of the IO nodes automatically enables it on the other IO node.
+        Voice processing is only supported when the engine is rendering to the audio device and not
+        in the manual rendering mode.
+        Voice processing can only be be enabled or disabled when the engine is in a stopped state.
+
+        The output format of the input node and the input format of the output node have to be
+        the same and they can only be changed when the engine is in a stopped state.
+ */
+- (BOOL)setVoiceProcessingEnabled:(BOOL)enabled error:(NSError **)outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
 @end
 
 
@@ -123,6 +152,32 @@
 		and makes this method ineffective.
 */
 - (BOOL)setManualRenderingInputPCMFormat:(AVAudioFormat *)format inputBlock:(AVAudioIONodeInputBlock)block API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+
+/*! @property voiceProcessingBypassed
+    @abstract
+       Bypass all processing done by the voice processing unit.
+    @discussion
+       Querying this property when voice processing is disabled will return false.
+ */
+@property (nonatomic, getter=isVoiceProcessingBypassed) BOOL voiceProcessingBypassed API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+/*! @property voiceProcessingAGCEnabled
+    @abstract
+        Enable automatic gain control on the processed microphone/uplink
+        signal. Enabled by default.
+    @discussion
+        Querying this property when voice processing is disabled will return false.
+ */
+@property (nonatomic, getter=isVoiceProcessingAGCEnabled) BOOL voiceProcessingAGCEnabled API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+/*! @property voiceProcessingInputMuted
+    @abstract
+        Mutes the input of the voice processing unit.
+    @discussion
+        Querying this property when voice processing is disabled will return false.
+    */
+@property (nonatomic, getter=isVoiceProcessingInputMuted) BOOL voiceProcessingInputMuted API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
 @end
 
 /*! @class AVAudioOutputNode
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2018-10-19 17:05:44.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2019-05-31 03:58:28.000000000 -0400
@@ -107,8 +107,9 @@
         AVAudio3DMixingRenderingAlgorithmEqualPowerPanning is the simplest panning algorithm and also 
         the least expensive computationally.
  
-        With the exception of AVAudio3DMixingRenderingAlgorithmSoundField, while the mixer is
-        rendering to multi channel hardware, audio data will only be rendered to channels 1 & 2.
+        When rendering to multi-channel hardware, audio data will only be rendered to channels 1 & 2
+        with all rendering algorithms except AVAudio3DMixingRenderingAlgorithmSoundField and
+        AVAudio3DMixingRenderingAlgorithmAuto.
  
         AVAudio3DMixingRenderingAlgorithmEqualPowerPanning
             EqualPowerPanning merely pans the data of the mixer bus into a stereo field. This 
@@ -137,8 +138,17 @@
  
         AVAudio3DMixingRenderingAlgorithmStereoPassThrough
             StereoPassThrough should be used when no localization is desired for the source data. 
-            Setting this algorithm tells the mixer to take mono/stereo input and pass it directly to 
-            channels 1 & 2 without localization.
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
  
 */
 typedef NS_ENUM(NSInteger, AVAudio3DMixingRenderingAlgorithm) {
@@ -147,10 +157,70 @@
     AVAudio3DMixingRenderingAlgorithmHRTF                   = 2,
     AVAudio3DMixingRenderingAlgorithmSoundField             = 3,
     AVAudio3DMixingRenderingAlgorithmStereoPassThrough      = 5,
-    AVAudio3DMixingRenderingAlgorithmHRTFHQ                 = 6
+    AVAudio3DMixingRenderingAlgorithmHRTFHQ                 = 6,
+    AVAudio3DMixingRenderingAlgorithmAuto   API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos)     = 7
 } NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
+/*! @enum AVAudio3DMixingSourceMode
+    @abstract   Source types available per input bus of the environment node
+    @discussion
+        The source types differ in how the individual channels of an input bus are distributed
+        in space.
+ 
+        AVAudio3DMixingSourceModeSpatializeIfMono
+            A mono input bus is rendered as a point source at the location of the source node.
+            An input bus with more than one channel is bypassed. This corresponds to legacy
+            behavior and is equivalent to AVAudio3DMixingSourceModePointSource for a mono bus
+            and AVAudio3DMixingSourceModeBypass for a bus with more than one channel.
+ 
+        AVAudio3DMixingSourceModeBypass
+            No spatial rendering. If input and output AudioChannelLayouts are equivalent, all
+            input channels are directly copied to corresponding output channels. If the input and
+            output AudioChannelLayouts differ, mixing is done according to the
+            kAudioFormatProperty_MatrixMixMap property of the layouts. No occlusion, obstruction,
+            or reverb is applied in this mode.
+ 
+        AVAudio3DMixingSourceModePointSource
+            All channels of the bus are rendered as a single source at the location of the source
+            node.
+ 
+        AVAudio3DMixingSourceModeAmbienceBed
+            The input channels are spatialized around the listener as far-field sources anchored to
+            global space. This means that the rendering depends on listener orientation but not on
+            listener position. The directions of the input channels are specified by the
+            AudioChannelLayout of the bus. The rotation of the whole bed in the global space is
+            controlled by the direction of the source node.
+*/
+typedef NS_ENUM(NSInteger, AVAudio3DMixingSourceMode) {
+    AVAudio3DMixingSourceModeSpatializeIfMono   = 0,
+    AVAudio3DMixingSourceModeBypass             = 1,
+    AVAudio3DMixingSourceModePointSource        = 2,
+    AVAudio3DMixingSourceModeAmbienceBed        = 3
+} API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
+
+
+/*! @enum AVAudio3DMixingPointSourceInHeadMode
+    @abstract In-head modes available for AVAudio3DMixingSourceModePointSource in AVAudio3DMixingRenderingAlgorithmAuto
+    @discussion
+        The in-head modes differ in what happens when a point source moves inside the
+        listener's head while using AVAudio3DMixingRenderingAlgorithmAuto.
+
+        AVAudio3DMixingPointSourceInHeadModeMono
+            A point source remains a single mono source inside the listener's head regardless
+            of the channels it consists of.
+
+        AVAudio3DMixingPointSourceInHeadModeBypass
+            A point source splits into bypass inside the listener's head. This enables transitions
+            between traditional, non-spatialized rendering and spatialized sources outside the
+            listener's head.
+ */
+typedef NS_ENUM(NSInteger, AVAudio3DMixingPointSourceInHeadMode) {
+    AVAudio3DMixingPointSourceInHeadModeMono    = 0,
+    AVAudio3DMixingPointSourceInHeadModeBypass  = 1
+} API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
+
+
 /*! @protocol   AVAudio3DMixing
     @abstract   Protocol that defines 3D mixing properties
 */
@@ -168,6 +238,22 @@
 */
 @property (nonatomic) AVAudio3DMixingRenderingAlgorithm renderingAlgorithm API_UNAVAILABLE(watchos);
 
+/*! @property sourceMode
+    @abstract Controls how individual channels of an input bus are rendered
+    @discussion
+        Default:    AVAudio3DMixingSourceModeSpatializeIfMono
+        Mixer:      AVAudioEnvironmentNode
+*/
+@property (nonatomic) AVAudio3DMixingSourceMode sourceMode API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos) ;
+
+/*! @property pointSourceInHeadMode
+    @abstract In-head rendering choice for AVAudio3DMixingSourceModePointSource in AVAudio3DMixingRenderingAlgorithmAuto
+    @discussion
+        Default:    AVAudio3DMixingPointSourceInHeadModeMono
+        Mixer:      AVAudioEnvironmentNode
+ */
+@property (nonatomic) AVAudio3DMixingPointSourceInHeadMode pointSourceInHeadMode API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos) ;
+
 /*! @property rate
     @abstract Changes the playback rate of the input signal
     @discussion
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioNode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioNode.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioNode.h	2018-10-16 01:39:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioNode.h	2019-05-31 03:58:28.000000000 -0400
@@ -120,8 +120,6 @@
 	@abstract Destroy a tap.
 	@param bus
 		the node output bus whose tap is to be destroyed
-	@return
-		YES for success.
 */
 - (void)removeTapOnBus:(AVAudioNodeBus)bus;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h	2018-10-19 17:06:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h	2019-06-02 01:40:16.000000000 -0400
@@ -10,19 +10,14 @@
 #import <AVFoundation/AVAudioFormat.h>
 #import <Foundation/Foundation.h>
 #import <AVFAudio/AVAudioSettings.h>
-
-#if (TARGET_OS_IPHONE && __has_include(<AVFoundation/AVAudioSession.h>))
 #import <AVFAudio/AVAudioSession.h>
-#endif // #if TARGET_OS_EMBEDDED
 
 #import <Availability.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSData, NSURL, NSError;
-#if (TARGET_OS_IPHONE && __has_include(<AVFoundation/AVAudioSession.h>))
 @class AVAudioSessionChannelDescription;
-#endif
 @protocol AVAudioPlayerDelegate;
 
 OS_EXPORT API_AVAILABLE(macos(10.7), ios(2.2), watchos(3.0), tvos(9.0))
@@ -63,7 +58,7 @@
 @property(copy, nullable) NSString *currentDevice API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /* the delegate will be sent messages from the AVAudioPlayerDelegate protocol */ 
-@property(assign, nullable) id<AVAudioPlayerDelegate> delegate;
+@property(weak, nullable) id<AVAudioPlayerDelegate> delegate;
 
 /* one of these properties will be non-nil based on the init... method used */
 @property(readonly, nullable) NSURL *url; /* returns nil if object was not created with a URL */
@@ -106,12 +101,10 @@
 - (float)peakPowerForChannel:(NSUInteger)channelNumber; /* returns peak power in decibels for a given channel */
 - (float)averagePowerForChannel:(NSUInteger)channelNumber; /* returns average power in decibels for a given channel */
 
-#if (TARGET_OS_IPHONE && !0 && __has_include(<AVFoundation/AVAudioSession.h>))
 /* The channels property lets you assign the output to play to specific channels as described by AVAudioSession's channels property */
 /* This property is nil valued until set. */
 /* The array must have the same number of channels as returned by the numberOfChannels property. */
-@property(nonatomic, copy, nullable) NSArray<AVAudioSessionChannelDescription *> *channelAssignments API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0)); /* Array of AVAudioSessionChannelDescription objects */
-#endif
+@property(nonatomic, copy, nullable) NSArray<AVAudioSessionChannelDescription *> *channelAssignments API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) ; /* Array of AVAudioSessionChannelDescription objects */
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h	2018-10-19 17:06:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h	2019-06-02 01:38:26.000000000 -0400
@@ -297,7 +297,6 @@
 	@abstract Prepares previously scheduled file regions or buffers for playback.
 	@param frameCount
 		The number of sample frames of data to be prepared before returning.
-	@discussion
 */		
 - (void)prepareWithFrameCount:(AVAudioFrameCount)frameCount;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h	2018-10-16 01:39:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h	2019-06-02 01:40:15.000000000 -0400
@@ -10,10 +10,7 @@
 #import <AVFoundation/AVAudioFormat.h>
 #import <Foundation/Foundation.h>
 #import <AVFAudio/AVAudioSettings.h>
-
-#if TARGET_OS_IPHONE
 #import <AVFAudio/AVAudioSession.h>
-#endif // #if TARGET_OS_EMBEDDED
 
 #import <Availability.h>
 
@@ -23,7 +20,7 @@
 @class NSURL, NSError;
 
 
-API_AVAILABLE(macos(10.7), ios(3.0), watchos(4.0)) API_UNAVAILABLE(tvos) 
+API_AVAILABLE(macos(10.7), ios(3.0), watchos(4.0)) API_UNAVAILABLE(tvos)
 @interface AVAudioRecorder : NSObject {
 @private
     void *_impl;
@@ -61,7 +58,7 @@
 @property(readonly) AVAudioFormat *format API_AVAILABLE(macos(10.12), ios(10.0), watchos(4.0)) API_UNAVAILABLE(tvos);
 
 /* the delegate will be sent messages from the AVAudioRecorderDelegate protocol */ 
-@property(assign, nullable) id<AVAudioRecorderDelegate> delegate;
+@property(weak, nullable) id<AVAudioRecorderDelegate> delegate;
 
 /* get the current time of the recording - only valid while recording */
 @property(readonly) NSTimeInterval currentTime;
@@ -77,18 +74,16 @@
 - (float)peakPowerForChannel:(NSUInteger)channelNumber; /* returns peak power in decibels for a given channel */
 - (float)averagePowerForChannel:(NSUInteger)channelNumber; /* returns average power in decibels for a given channel */
 
-#if TARGET_OS_IPHONE
 /* The channels property lets you assign the output to record specific channels as described by AVAudioSession's channels property */
 /* This property is nil valued until set. */
 /* The array must have the same number of channels as returned by the numberOfChannels property. */
-@property(nonatomic, copy, nullable) NSArray<AVAudioSessionChannelDescription *> *channelAssignments API_AVAILABLE(macos(10.9), ios(7.0), watchos(4.0)) API_UNAVAILABLE(tvos); /* Array of AVAudioSessionChannelDescription objects */
-#endif
+@property(nonatomic, copy, nullable) NSArray<AVAudioSessionChannelDescription *> *channelAssignments API_AVAILABLE(ios(7.0), watchos(4.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos); /* Array of AVAudioSessionChannelDescription objects */
 
 @end
 
 
 /* A protocol for delegates of AVAudioRecorder */
-API_AVAILABLE(macos(10.7), ios(3.0), watchos(4.0)) API_UNAVAILABLE(tvos) 
+API_AVAILABLE(macos(10.7), ios(3.0), watchos(4.0)) API_UNAVAILABLE(tvos)
 @protocol AVAudioRecorderDelegate <NSObject>
 @optional 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2018-09-17 23:03:31.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2019-05-31 03:58:28.000000000 -0400
@@ -5,8 +5,6 @@
 	Copyright (c) 2015 Apple Inc. All Rights Reserved.
 */
 
-#if !0
-
 #import <Foundation/Foundation.h>
 
 #if __has_include(<CoreMIDI/MIDIServices.h>)
@@ -91,18 +89,22 @@
 /*! @method loadFromURL:options:error:
 	@abstract Load the file referenced by the URL and add the events to the sequence
 	@param fileURL
+        the URL to the file
 	@param options
 		determines how the file's contents are mapped to tracks inside the sequence
 	@param outError
+        on exit, if an error occurs, a description of the error
 */
 - (BOOL)loadFromURL:(NSURL *)fileURL options:(AVMusicSequenceLoadOptions)options error:(NSError **)outError;
 
 /*! @method loadFromData:options:error:
 	@abstract Parse the data and add the its events to the sequence
 	@param data
+        the data to load from
 	@param options
 		determines how the contents are mapped to tracks inside the sequence
 	@param outError
+        on exit, if an error occurs, a description of the error
 */
 - (BOOL)loadFromData:(NSData *)data options:(AVMusicSequenceLoadOptions)options error:(NSError **)outError;
 
@@ -117,6 +119,7 @@
 		if the file already exists, YES will cause it to be overwritten with the new data.
 		Otherwise the call will fail with a permission error.
 	@param outError
+        on exit, if an error occurs, a description of the error
 	@discussion
 		Only MIDI events are written when writing to the MIDI file. MIDI files are normally beat
 		based, but can also have a SMPTE (or real-time rather than beat time) representation.
@@ -374,5 +377,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif // !TARGET_OS_BRIDGE
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2019-03-14 10:55:51.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2019-06-02 01:41:24.000000000 -0400
@@ -13,6 +13,7 @@
 #import <Foundation/NSDate.h> /* for NSTimeInterval */
 #import <Foundation/NSObject.h>
 #import <CoreAudio/CoreAudioTypes.h>
+#import <CoreAudioTypes/AudioSessionTypes.h>
 #import <os/availability.h>
 #import <os/base.h>
 
@@ -316,53 +317,67 @@
 
 /*!
 	@enum		AVAudioSessionRouteSharingPolicy
- 	@abstract   Starting in iOS 11, tvOS 11, and watchOS 5, the route sharing policy allows a session
+	@abstract   Starting in iOS 11, tvOS 11, and watchOS 5, the route sharing policy allows a session
 		to specify that its output audio should be routed somewhere other than the default system output,
 		when appropriate alternative routes are available.
 	@constant	AVAudioSessionRouteSharingPolicyDefault
 		Follow normal rules for routing audio output.
-	@constant	AVAudioSessionRouteSharingPolicyLongForm
+	@constant	AVAudioSessionRouteSharingPolicyLongFormAudio
 		Route output to the shared long-form audio output. A session whose primary use case is as a
 		music or podcast player may use this value to play to the same output as the built-in Music (iOS), 
 		Podcasts, or iTunes (macOS) applications. Typically applications that use this policy will also
 		want sign up for remote control events as documented in “Event Handling Guide for UIKit Apps” 
 		and will want to utilize MediaPlayer framework’s MPNowPlayingInfoCenter class. All applications
-		on the system that use the long-form route sharing policy will have their audio routed to the
+		on the system that use the long-form audio route sharing policy will have their audio routed to the
 		same location.
 		Apps running on watchOS using this policy will also be able to play audio in the background,
- 		as long as an eligible audio route can be activated. Apps running on watchOS using this policy
- 		must use -activateWithOptions:completionHandler: instead of -setActive:withOptions:error: in
-  		order to ensure	that the user will be given the opportunity to pick an appropriate audio route
- 		in cases where the system is unable to automatically pick the route.
+		as long as an eligible audio route can be activated. Apps running on watchOS using this policy
+		must use -activateWithOptions:completionHandler: instead of -setActive:withOptions:error: in
+		order to ensure that the user will be given the opportunity to pick an appropriate audio route
+		in cases where the system is unable to automatically pick the route.
+	@constant	AVAudioSessionRouteSharingPolicyLongForm
+		Deprecated. Replaced by AVAudioSessionRouteSharingPolicyLongFormAudio.
 	@constant	AVAudioSessionRouteSharingPolicyIndependent
 		Applications should not attempt to set this value directly. On iOS, this value will be set by
 		the system in cases where route picker UI is used to direct video to a wireless route.
+	@constant	AVAudioSessionRouteSharingPolicyLongFormVideo
+		Route output to the shared long-form video output. A session whose primary use case is as a
+		movie or other long-form video content player may use this value to play to the same output as
+		other long-form video content applications such as the built-in TV (iOS) application. Applications
+		that use this policy will also want to also set the AVInitialRouteSharingPolicy key
+		in their Info.plist to "LongFormVideo". All applications on the system that use the long-form video
+		route sharing policy will have their audio and video routed to the same location (e.g. AppleTV when
+		an AirPlay route is selected). Video content not using this route sharing policy will remain local
+		to the playback device even when long form video content is being routed to AirPlay.
 */
 typedef NS_ENUM(NSUInteger, AVAudioSessionRouteSharingPolicy)
 {
-	AVAudioSessionRouteSharingPolicyDefault			= 0,
-	AVAudioSessionRouteSharingPolicyLongForm		= 1,
-	AVAudioSessionRouteSharingPolicyIndependent		= 2,
+	AVAudioSessionRouteSharingPolicyDefault = 0,
+	AVAudioSessionRouteSharingPolicyLongFormAudio = 1,
+	AVAudioSessionRouteSharingPolicyLongForm API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionRouteSharingPolicyLongFormAudio", ios(11.0, 13.0), watchos(4.0, 6.0), tvos(11.0, 13.0)) API_UNAVAILABLE(macos) = AVAudioSessionRouteSharingPolicyLongFormAudio,
+	AVAudioSessionRouteSharingPolicyIndependent = 2,
+	AVAudioSessionRouteSharingPolicyLongFormVideo API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos) = 3,
 };
 
+
 /*!
  @enum AVAudioSessionPromptStyle values
  @abstract
-     The prompt style is a hint to sessions that use AVAudioSessionModeVoicePrompt to modify the type of
-     prompt they play in response to other audio activity on the system, such as Siri or phone calls.
-     Sessions that issue voice prompts are encouraged to pay attention to changes in the prompt style and
-     modify their prompts in response. Apple encourages the use of non-verbal prompts when the Short
-     style is requested.
+ The prompt style is a hint to sessions that use AVAudioSessionModeVoicePrompt to modify the type of
+ prompt they play in response to other audio activity on the system, such as Siri or phone calls.
+ Sessions that issue voice prompts are encouraged to pay attention to changes in the prompt style and
+ modify their prompts in response. Apple encourages the use of non-verbal prompts when the Short
+ style is requested.
  @constant AVAudioSessionPromptStyleNone
-     Indicates that another session is actively using microphone input and would be negatively impacted
-     by having prompts play at that time. For example if Siri is recognizing speech, having navigation or
-     exercise prompts play, could interfere with its ability to accurately recognize the user’s speech.
-     Client sessions should refrain from playing any prompts while the prompt style is None.
+ Indicates that another session is actively using microphone input and would be negatively impacted
+ by having prompts play at that time. For example if Siri is recognizing speech, having navigation or
+ exercise prompts play, could interfere with its ability to accurately recognize the user’s speech.
+ Client sessions should refrain from playing any prompts while the prompt style is None.
  @constant AVAudioSessionPromptStyleShort
-     Indicates one of three states: Siri is active but not recording, voicemail playback is active, or
-     voice call is active. Short, non-verbal versions of prompts should be used.
+ Indicates one of three states: Siri is active but not recording, voicemail playback is active, or
+ voice call is active. Short, non-verbal versions of prompts should be used.
  @constant AVAudioSessionPromptStyleNormal
-     Indicates that normal (long, verbal) versions of prompts may be used.
+ Indicates that normal (long, verbal) versions of prompts may be used.
  */
 typedef NS_ENUM(NSUInteger, AVAudioSessionPromptStyle)
 {
@@ -371,61 +386,6 @@
     AVAudioSessionPromptStyleNormal = 'nrml',
 };
 
-/*!
-	@enum AVAudioSession error codes
-	@abstract   These are the error codes returned from the AVAudioSession API.
-	@constant   AVAudioSessionErrorCodeNone
-		Operation succeeded.
-	@constant   AVAudioSessionErrorCodeMediaServicesFailed
-		The app attempted to use the audio session during or after a Media Services failure.  App should
- 		wait for a AVAudioSessionMediaServicesWereResetNotification and then rebuild all its state.
-	@constant	AVAudioSessionErrorCodeIsBusy
- 		The app attempted to set its audio session inactive or change its AVAudioSessionIOType, but it is still actively playing and/or recording.
- 	@constant	AVAudioSessionErrorCodeIncompatibleCategory
- 		The app tried to perform an operation on a session but its category does not support it.
- 		For instance, if the app calls setPreferredInputNumberOfChannels: while in a playback-only category.
-	@constant	AVAudioSessionErrorCodeCannotInterruptOthers
-		The app's audio session is non-mixable and trying to go active while in the background.
- 		This is allowed only when the app is the NowPlaying app.
-	@constant	AVAudioSessionErrorCodeMissingEntitlement
-		The app does not have the required entitlements to perform an operation.
-	@constant	AVAudioSessionErrorCodeSiriIsRecording
- 		The app tried to do something with the audio session that is not allowed while Siri is recording.
- 	@constant	AVAudioSessionErrorCodeCannotStartPlaying
-		The app is not allowed to start recording and/or playing, usually because of a lack of audio key in
- 		its Info.plist.  This could also happen if the app has this key but uses a category that can't record 
- 		and/or play in the background (AVAudioSessionCategoryAmbient, AVAudioSessionCategorySoloAmbient, etc.).
-	@constant	AVAudioSessionErrorCodeCannotStartRecording
-		The app is not allowed to start recording, usually because it is starting a mixable recording from the
- 		background and is not an Inter-App Audio app.
-	@constant	AVAudioSessionErrorCodeBadParam
- 		An illegal value was used for a property.
-	@constant	AVAudioSessionErrorCodeInsufficientPriority
- 		The app was not allowed to set the audio category because another app (Phone, etc.) is controlling it.
-	@constant	AVAudioSessionErrorCodeResourceNotAvailable
-		The operation failed because the device does not have sufficient hardware resources to complete the action. 
-		For example, the operation requires audio input hardware, but the device has no audio input available.
-	@constant	AVAudioSessionErrorCodeUnspecified
- 		An unspecified error has occurred.
-*/
-
-typedef NS_ENUM(NSInteger, AVAudioSessionErrorCode)
-{
-	AVAudioSessionErrorCodeNone							=  0,
-	AVAudioSessionErrorCodeMediaServicesFailed			= 'msrv',			/* 0x6D737276, 1836282486	*/
-	AVAudioSessionErrorCodeIsBusy						= '!act',			/* 0x21616374, 560030580	*/
-	AVAudioSessionErrorCodeIncompatibleCategory			= '!cat',			/* 0x21636174, 560161140	*/
-	AVAudioSessionErrorCodeCannotInterruptOthers		= '!int',			/* 0x21696E74, 560557684	*/
-	AVAudioSessionErrorCodeMissingEntitlement			= 'ent?',			/* 0x656E743F, 1701737535	*/
-	AVAudioSessionErrorCodeSiriIsRecording				= 'siri',			/* 0x73697269, 1936290409	*/
-	AVAudioSessionErrorCodeCannotStartPlaying			= '!pla',			/* 0x21706C61, 561015905	*/
-	AVAudioSessionErrorCodeCannotStartRecording			= '!rec',			/* 0x21726563, 561145187	*/
-	AVAudioSessionErrorCodeBadParam						= -50,
-	AVAudioSessionErrorCodeInsufficientPriority			= '!pri',			/* 0x21707269, 561017449	*/
-	AVAudioSessionErrorCodeResourceNotAvailable			= '!res',			/* 0x21726573, 561145203	*/
-	AVAudioSessionErrorCodeUnspecified					= 'what'			/* 0x77686174, 2003329396	*/
-};
-
 #pragma mark -- AVAudioSession interface --
 OS_EXPORT API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
 @interface AVAudioSession : NSObject {
@@ -448,12 +408,12 @@
 - (BOOL)setActive:(BOOL)active withOptions:(AVAudioSessionSetActiveOptions)options error:(NSError **)outError API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
 /* Asynchronously activate the session. This is relatively time consuming operation. The completion handler will be called when the activation completes or
- if an error occurs while attempting to activate the session. If the session is configured to use AVAudioSessionRouteSharingPolicyLongForm on watchOS, this method
+ if an error occurs while attempting to activate the session. If the session is configured to use AVAudioSessionRouteSharingPolicyLongFormAudio on watchOS, this method
  will also cause a route picker to be presented to the user in cases where an appropriate output route has not already been selected automatically.
- watchOS apps using AVAudioSessionRouteSharingPolicyLongForm should be prepared for this method to fail if no eligible audio route can be activated or if the user
+ watchOS apps using AVAudioSessionRouteSharingPolicyLongFormAudio should be prepared for this method to fail if no eligible audio route can be activated or if the user
  cancels the route picker view.
  */
-- (void)activateWithOptions:(AVAudioSessionActivationOptions)options completionHandler:(void (^)(BOOL activated, NSError * _Nullable error))handler API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios, tvos) API_UNAVAILABLE(macos);
+- (void)activateWithOptions:(AVAudioSessionActivationOptions)options completionHandler:(void (^)(BOOL activated, NSError * _Nullable error))handler API_AVAILABLE(watchos(5.0)) API_UNAVAILABLE(ios, tvos) API_UNAVAILABLE(macos, uikitformac);
 
 // Get the list of categories available on the device.  Certain categories may be unavailable on particular devices.  For example,
 // AVAudioSessionCategoryRecord will not be available on devices that have no support for audio input.
@@ -540,7 +500,13 @@
 /* The prompt style is a hint to sessions using AVAudioSessionModeVoicePrompt to alter the type of prompts they issue in
  response to other audio activity on the system, such as Siri and phone calls. This property is key-value observable.
  */
-@property(readonly) AVAudioSessionPromptStyle promptStyle API_AVAILABLE(ios(12.2), watchos(5.2), tvos(12.2)) API_UNAVAILABLE(macos);
+@property(readonly) AVAudioSessionPromptStyle promptStyle API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
+
+// Set allowHapticsAndSystemSoundsDuringRecording to YES in order to allow system sounds and haptics to play while the session is actively using audio input.
+// Default value is NO.
+- (BOOL)setAllowHapticsAndSystemSoundsDuringRecording:(BOOL)inValue error:(NSError **)outError API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
+
+@property(readonly) BOOL allowHapticsAndSystemSoundsDuringRecording API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
 
 @end
 
@@ -970,19 +936,19 @@
 @property (assign, nullable) id<AVAudioSessionDelegate> delegate API_DEPRECATED("No longer supported", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
 
 /* AVAudioSession is a singleton. Use +sharedInstance instead of -init */
-- (instancetype)init API_DEPRECATED_WITH_REPLACEMENT("+sharedInstance", ios(3.0, 10.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
+- (instancetype)init API_DEPRECATED_WITH_REPLACEMENT("+sharedInstance", ios(3.0, 10.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, uikitformac);
 
-- (BOOL)setActive:(BOOL)active withFlags:(NSInteger)flags error:(NSError **)outError API_DEPRECATED_WITH_REPLACEMENT("-setActive:withOptions:error:", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
+- (BOOL)setActive:(BOOL)active withFlags:(NSInteger)flags error:(NSError **)outError API_DEPRECATED_WITH_REPLACEMENT("-setActive:withOptions:error:", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, uikitformac);
 
 //isInputAvailable
-@property (readonly) BOOL inputIsAvailable API_DEPRECATED_WITH_REPLACEMENT("isInputAvailable", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos); /* is input hardware available or not? */
+@property (readonly) BOOL inputIsAvailable API_DEPRECATED_WITH_REPLACEMENT("isInputAvailable", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, uikitformac); /* is input hardware available or not? */
 
 /* deprecated.  Use the corresponding properties without "Hardware" in their names. */
-@property (readonly) double currentHardwareSampleRate API_DEPRECATED_WITH_REPLACEMENT("sampleRate", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-@property (readonly) NSInteger currentHardwareInputNumberOfChannels API_DEPRECATED_WITH_REPLACEMENT("inputNumberOfChannels", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-@property (readonly) NSInteger currentHardwareOutputNumberOfChannels API_DEPRECATED_WITH_REPLACEMENT("outputNumberOfChannels", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-- (BOOL)setPreferredHardwareSampleRate:(double)sampleRate error:(NSError **)outError API_DEPRECATED_WITH_REPLACEMENT("setPreferredSampleRate:error:", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
-@property (readonly) double preferredHardwareSampleRate API_DEPRECATED_WITH_REPLACEMENT("preferredSampleRate", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos);
+@property (readonly) double currentHardwareSampleRate API_DEPRECATED_WITH_REPLACEMENT("sampleRate", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, uikitformac);
+@property (readonly) NSInteger currentHardwareInputNumberOfChannels API_DEPRECATED_WITH_REPLACEMENT("inputNumberOfChannels", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, uikitformac);
+@property (readonly) NSInteger currentHardwareOutputNumberOfChannels API_DEPRECATED_WITH_REPLACEMENT("outputNumberOfChannels", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, uikitformac);
+- (BOOL)setPreferredHardwareSampleRate:(double)sampleRate error:(NSError **)outError API_DEPRECATED_WITH_REPLACEMENT("setPreferredSampleRate:error:", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos,uikitformac);
+@property (readonly) double preferredHardwareSampleRate API_DEPRECATED_WITH_REPLACEMENT("preferredSampleRate", ios(3.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos, uikitformac);
 
 @end
 
@@ -1018,10 +984,6 @@
 	AVAudioSessionSetActiveFlags_NotifyOthersOnDeactivation API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionSetActiveOptions", ios(4.0, 6.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED API_UNAVAILABLE(macos) = 1
 };
 
-enum {
-	AVAudioSessionErrorInsufficientPriority API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionErrorCodeInsufficientPriority", ios(7.0, 12.0)) API_UNAVAILABLE(macos) = AVAudioSessionErrorCodeInsufficientPriority
-};
-
 NS_ASSUME_NONNULL_END
 
 #elif defined(__OBJC__) && TARGET_OS_OSX
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSinkNode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSinkNode.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSinkNode.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSinkNode.h	2019-06-02 01:38:26.000000000 -0400
@@ -0,0 +1,73 @@
+//
+//  AVAudioSinkNode.h
+//  AVFAudio
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#if __OBJC2__
+
+#import <AVFAudio/AVAudioNode.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class AVAudioFormat;
+
+/*! @typedef AVAudioSinkNodeReceiverBlock
+    @abstract Block to receive audio data from AVAudioSinkNode
+    @param timestamp
+        The time at which the input data will be rendered.
+    @param frameCount
+        The number of sample frames of input provided.
+    @param inputData
+        The input audio data.
+
+        The engine will supply valid buffers in inputData's mBuffers' mData and mDataByteSize.
+        mDataByteSize will be consistent with frameCount.
+
+        The pointer to the AudioBufferList is only valid within the scope of this block.
+    @return
+        An OSStatus result code. If an error is returned, the input data should be assumed to be
+        invalid.
+ */
+typedef OSStatus (^AVAudioSinkNodeReceiverBlock)(const AudioTimeStamp *timestamp, AVAudioFrameCount frameCount, const AudioBufferList *inputData) API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0)) ;
+
+/*! @class AVAudioSinkNode
+    @abstract AVAudioSinkNode wraps a client provided block to receive input audio on the audio IO thread.
+    @discussion
+        AVAudioSinkNode is restricted to be used in the input chain and does not support format
+        conversion. Hence when connecting to an AVAudioSinkNode node, the format for the connection
+        should be the output scope format of the input node.
+
+        This node is only supported when the engine is rendering to the audio device and not in
+        manual rendering mode.
+
+        AVAudioSinkNode does not have an output bus and therefore it does not support tapping.
+ */
+OS_EXPORT API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0)) 
+@interface AVAudioSinkNode : AVAudioNode
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @method initWithReceiverBlock:
+    @abstract Create a node with a receiver block.
+    @param block
+        The block that receives audio data from the input.
+    @discussion
+        The receiver block is called when the input data is available.
+
+        The block will be called on the realtime thread and it is the client's responsibility to
+        handle it in a thread-safe manner and to not make any blocking calls.
+
+        The audio format for the input bus will be set from the connection format when connecting
+        to another node.
+
+        The audio format for the data received by the block will be set to the node's input format.
+ */
+- (instancetype)initWithReceiverBlock:(AVAudioSinkNodeReceiverBlock)block NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSourceNode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSourceNode.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSourceNode.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSourceNode.h	2019-06-01 16:40:24.000000000 -0400
@@ -0,0 +1,95 @@
+//
+//  AVAudioSourceNode.h
+//  AVFAudio
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#if __OBJC2__
+
+#import <AVFAudio/AVAudioNode.h>
+#import <AVFAudio/AVAudioMixing.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class AVAudioFormat;
+
+/*! @typedef AVAudioSourceNodeRenderBlock
+    @abstract Block to supply audio data to AVAudioSourceNode
+    @param isSilence
+        The client may use this flag to indicate that the buffer it vends contains only silence.
+        The receiver of the buffer can then use the flag as a hint as to whether the buffer needs
+        to be processed or not.
+        Note that because the flag is only a hint, when setting the silence flag, the originator of
+        a buffer must also ensure that it contains silence (zeroes).
+    @param timestamp
+        The HAL time at which the audio data will be rendered. If there is a sample rate conversion
+        or time compression/expansion downstream, the sample time will not be valid.
+    @param frameCount
+        The number of sample frames of audio data requested.
+    @param outputData
+        The output data.
+
+        The caller must supply valid buffers in outputData's mBuffers' mData and mDataByteSize.
+        mDataByteSize must be consistent with frameCount. This block may provide output in those
+        specified buffers, or it may replace the mData pointers with pointers to memory which it
+        owns and guarantees will remain valid until the next render cycle.
+    @return
+        An OSStatus result code. If an error is returned, the audio data should be assumed to be
+        invalid.
+ */
+typedef OSStatus (^AVAudioSourceNodeRenderBlock)(BOOL *isSilence, const AudioTimeStamp *timestamp, AVAudioFrameCount frameCount, AudioBufferList *outputData) API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0)) ;
+
+/*!
+    @class AVAudioSourceNode
+    @abstract AVAudioSourceNode wraps a client provided block to supply audio.
+    @discussion
+        With AVAudioSourceNode the client can supply audio data for rendering through an
+        AVAudioSourceNodeRenderBlock block.
+        This is similar to setting the input callback on an Audio Unit with the
+        kAudioUnitProperty_SetRenderCallback property.
+ */
+OS_EXPORT API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0)) 
+@interface AVAudioSourceNode : AVAudioNode <AVAudioMixing>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @method initWithRenderBlock:
+    @abstract Create a node with a render block.
+    @param block
+        The block to supply audio data to the output.
+    @discussion
+        The block can be called on realtime or non-realtime threads depending on the engine’s
+        operating mode and it is the client's responsibility to handle it in a thread-safe manner.
+
+        The audio format for the output bus will be set from the connection format when connecting
+        to another node.
+
+        The audio format for the block will be set to the node's output format. If node is
+        reconnected with a different output format, the audio format for the block will also change.
+ */
+- (instancetype)initWithRenderBlock:(AVAudioSourceNodeRenderBlock)block NS_DESIGNATED_INITIALIZER;
+
+/*! @method initWithRenderBlock:format:
+    @abstract Create a node with a render block.
+    @param block
+        The block to supply audio data to the output.
+    @param format
+        The format of the PCM audio data that will be supplied by the block.
+    @discussion
+        The block can be called on realtime or non-realtime threads depending on the engine’s
+        operating mode and it is the client's responsibility to handle it in a thread-safe manner.
+
+        The audio format for the output bus will be set from the connection format when connecting
+        to another node.
+
+        AVAudioSourceNode supports different audio formats for the block and output, but only
+        Linear PCM conversions are supported (sample rate, bit depth, interleaving).
+ */
+- (instancetype)initWithRenderBlock:(AVAudioSourceNodeRenderBlock)block format:(AVAudioFormat*)format NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h	2018-10-16 01:39:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h	2019-06-02 01:38:27.000000000 -0400
@@ -60,7 +60,7 @@
 /*!	@typedef AVAudioNodeBus
 	@abstract The index of a bus on an AVAudioNode.
 	@discussion
-		@link AVAudioNode @/link objects potentially have multiple input and/or output busses.
+		AVAudioNode objects potentially have multiple input and/or output busses.
 		AVAudioNodeBus represents a bus as a zero-based index.
 */
 typedef NSUInteger AVAudioNodeBus;
@@ -81,8 +81,7 @@
 };
 typedef struct AVAudio3DPoint AVAudio3DPoint;
 
-/*!	@method AVAudioMake3DPoint
-    @abstract Creates and returns an AVAudio3DPoint object
+/*! @abstract Creates and returns an AVAudio3DPoint object
 */
 NS_INLINE AVAudio3DPoint AVAudioMake3DPoint(float x, float y, float z) {
     AVAudio3DPoint p;
@@ -100,8 +99,7 @@
 */
 typedef struct AVAudio3DPoint AVAudio3DVector;
 
-/*!	@method AVAudio3DVector
-    @abstract Creates and returns an AVAudio3DVector object
+/*! @abstract Creates and returns an AVAudio3DVector object
 */
 NS_INLINE AVAudio3DVector AVAudioMake3DVector(float x, float y, float z) {
     AVAudio3DVector v;
@@ -124,8 +122,7 @@
 };
 typedef struct AVAudio3DVectorOrientation AVAudio3DVectorOrientation;
 
-/*!	@method AVAudioMake3DVectorOrientation
-    @abstract Creates and returns an AVAudio3DVectorOrientation object
+/*! @abstract Creates and returns an AVAudio3DVectorOrientation object
 */
 NS_INLINE AVAudio3DVectorOrientation AVAudioMake3DVectorOrientation(AVAudio3DVector forward, AVAudio3DVector up) {
     AVAudio3DVectorOrientation o;
@@ -163,8 +160,7 @@
 };
 typedef struct AVAudio3DAngularOrientation AVAudio3DAngularOrientation;
 
-/*!	@method AVAudioMake3DAngularOrientation
-    @abstract Creates and returns an AVAudio3DAngularOrientation object
+/*! @abstract Creates and returns an AVAudio3DAngularOrientation object
 */
 NS_INLINE AVAudio3DAngularOrientation AVAudioMake3DAngularOrientation(float yaw, float pitch, float roll) {
     AVAudio3DAngularOrientation o;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnit.h	2018-10-19 17:07:01.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnit.h	2019-05-23 00:37:49.000000000 -0400
@@ -54,6 +54,7 @@
     @param url
         NSURL of the .aupreset file.
 	@param outError
+        A pointer to a NSError object
     @discussion
         If the .aupreset file cannot be successfully loaded, an error is returned.
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h	2018-10-19 17:05:44.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h	2019-05-31 03:58:29.000000000 -0400
@@ -5,8 +5,6 @@
  Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
  */
 
-#if !0
-
 #import <AVFAudio/AVAudioTypes.h>
 
 #if __has_include(<AudioToolbox/AudioComponent.h>)
@@ -248,5 +246,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif // !TARGET_OS_BRIDGE
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEffect.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEffect.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEffect.h	2018-10-16 01:39:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEffect.h	2019-06-02 01:38:26.000000000 -0400
@@ -29,7 +29,7 @@
     @abstract Create an AVAudioUnitEffect object.
     
     @param audioComponentDescription
-    @abstract AudioComponentDescription of the audio unit to be instantiated.
+    AudioComponentDescription of the audio unit to be instantiated.
     @discussion
     The componentType must be one of these types
     kAudioUnitType_Effect
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitGenerator.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitGenerator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitGenerator.h	2018-10-16 01:39:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitGenerator.h	2019-06-02 01:38:27.000000000 -0400
@@ -26,7 +26,7 @@
     @abstract Create an AVAudioUnitGenerator object.
     
     @param audioComponentDescription
-    @abstract AudioComponentDescription of the audio unit to be instantiated.
+    AudioComponentDescription of the audio unit to be instantiated.
     @discussion
     The componentType must be kAudioUnitType_Generator or kAudioUnitType_RemoteGenerator
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h	2018-10-19 17:05:44.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h	2019-06-02 01:38:26.000000000 -0400
@@ -139,8 +139,6 @@
     Range: 0 -> 127
  @param channel
     channel number to which the events are sent.
- @discussion
- 
  */
 - (void)sendProgramChange:(uint8_t)program bankMSB:(uint8_t)bankMSB bankLSB:(uint8_t)bankLSB onChannel:(uint8_t)channel;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimeEffect.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimeEffect.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimeEffect.h	2018-10-16 01:39:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimeEffect.h	2019-06-02 01:38:27.000000000 -0400
@@ -25,7 +25,7 @@
     @abstract create an AVAudioUnitTimeEffect object
     
     @param audioComponentDescription
-    @abstract AudioComponentDescription of the audio unit to be initialized
+    AudioComponentDescription of the audio unit to be initialized
     @discussion 
     The componentType must be kAudioUnitType_FormatConverter
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVFAudio.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVFAudio.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVFAudio.h	2018-10-16 01:39:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVFAudio.h	2019-06-02 01:38:26.000000000 -0400
@@ -20,6 +20,8 @@
 #import <AVFAudio/AVAudioRecorder.h>
 #import <AVFAudio/AVAudioSequencer.h>
 #import <AVFAudio/AVAudioSettings.h>
+#import <AVFAudio/AVAudioSinkNode.h>
+#import <AVFAudio/AVAudioSourceNode.h>
 #import <AVFAudio/AVAudioTime.h>
 #import <AVFAudio/AVAudioTypes.h>
 #import <AVFAudio/AVAudioUnit.h>
@@ -36,8 +38,8 @@
 #import <AVFAudio/AVAudioUnitTimePitch.h>
 #import <AVFAudio/AVAudioUnitVarispeed.h>
 #import <AVFAudio/AVMIDIPlayer.h>
+#import <AVFAudio/AVSpeechSynthesis.h>
 
 #if TARGET_OS_IPHONE
 #import <AVFAudio/AVAudioSession.h>
-#import <AVFAudio/AVSpeechSynthesis.h>
 #endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVMIDIPlayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVMIDIPlayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVMIDIPlayer.h	2018-10-16 01:39:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVMIDIPlayer.h	2019-06-02 01:38:26.000000000 -0400
@@ -5,8 +5,6 @@
  	Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
 */
 
-#if !0
-
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -94,5 +92,3 @@
 @end
 
 NS_ASSUME_NONNULL_END
-
-#endif // !TARGET_OS_BRIDGE
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2018-10-19 17:05:44.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2019-06-01 16:42:54.000000000 -0400
@@ -3,17 +3,15 @@
  
  Framework:  AVFoundation
  
- Copyright 2013-2015 Apple Inc. All rights reserved.
+ Copyright 2013-2018 Apple Inc. All rights reserved.
  */
 
-#if !0
-
 #import <AVFoundation/AVBase.h>
 #import <Foundation/Foundation.h>
 
 #ifdef __OBJC2__
 
-@class AVAudioSessionChannelDescription;
+@class AVAudioSession, AVAudioSessionChannelDescription, AVAudioBuffer;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -27,6 +25,12 @@
     AVSpeechSynthesisVoiceQualityEnhanced
 } NS_ENUM_AVAILABLE(10_14, 9_0);
 
+typedef NS_ENUM(NSInteger, AVSpeechSynthesisVoiceGender) {
+    AVSpeechSynthesisVoiceGenderUnspecified,
+    AVSpeechSynthesisVoiceGenderMale,
+    AVSpeechSynthesisVoiceGenderFemale
+} NS_ENUM_AVAILABLE(10_15, 13_0);
+
 AVF_EXPORT const float AVSpeechUtteranceMinimumSpeechRate API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
 AVF_EXPORT const float AVSpeechUtteranceMaximumSpeechRate API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
 AVF_EXPORT const float AVSpeechUtteranceDefaultSpeechRate API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
@@ -38,6 +42,8 @@
 //NSString, containing International Phonetic Alphabet (IPA) symbols. Controls pronunciation of a certain word or phrase, e.g. a proper name.
 AVF_EXPORT NSString *const AVSpeechSynthesisIPANotationAttribute API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macos(10.14));
 
+typedef void (^AVSpeechSynthesizerBufferCallback)(AVAudioBuffer *buffer) NS_SWIFT_NAME(AVSpeechSynthesizer.BufferCallback);
+
 @protocol AVSpeechSynthesizerDelegate;
 
 /*!
@@ -58,7 +64,7 @@
 /*!
  @method        voiceWithLanguage:
  @abstract      Use a BCP-47 language tag to specify the desired language and region.
- @param			language
+ @param			languageCode
  Specifies the BCP-47 language tag that represents the voice.
  @discussion
  The default is the system's region and language.
@@ -84,6 +90,12 @@
 @property(nonatomic, readonly) NSString *identifier API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0), macos(10.14));
 @property(nonatomic, readonly) NSString *name API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0), macos(10.14));
 @property(nonatomic, readonly) AVSpeechSynthesisVoiceQuality quality API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0), macos(10.14));
+@property(nonatomic, readonly) AVSpeechSynthesisVoiceGender gender API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macos(10.15));
+
+// This is a dictionary of properties that can be used to create an AVAudioFile using -[AVAudioFile initForWriting:settings:commonFormat:interleaved:error:]
+// The data provided by AVSpeechSynthesizerBufferCallback will be in this specified format when using this voice.
+// The AVAudioCommonFormat and interleaved properties can be determined by properties within the settings dictionary.
+@property(nonatomic, readonly) NSDictionary<NSString *, id> *audioFileSettings API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macos(10.15));
 
 @end
 
@@ -119,7 +131,6 @@
 @property(nonatomic) NSTimeInterval preUtteranceDelay;    // Default is 0.0
 @property(nonatomic) NSTimeInterval postUtteranceDelay;   // Default is 0.0
 
-
 @end
 
 /*!
@@ -142,6 +153,10 @@
    Enqueing the same AVSpeechUtterance that is already enqueued or is speaking will raise an exception. */
 - (void)speakUtterance:(AVSpeechUtterance *)utterance;
 
+// Use this method to receive audio buffers that can be used to store or further process synthesized speech.
+// The dictionary provided by -[AVSpeechSynthesisVoice audioFileSettings] can be used to create an AVAudioFile.
+- (void)writeUtterance:(AVSpeechUtterance *)utterance toBufferCallback:(AVSpeechSynthesizerBufferCallback)bufferCallback API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macos(10.15)) ;
+
 /* These methods will operate on the speech utterance that is speaking. Returns YES if it succeeds, NO for failure. */
 
 /* Call stopSpeakingAtBoundary: to interrupt current speech and clear the queue. */
@@ -152,7 +167,16 @@
 // Specify the audio channels to be used for synthesized speech as described by the channel descriptions in AVAudioSession's current route.
 // Speech audio will be replicated to each specified channel.
 // Default is nil, which implies system defaults.
-@property(nonatomic, retain, nullable) NSArray<AVAudioSessionChannelDescription *> *outputChannels API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macos(10.14));
+@property(nonatomic, retain, nullable) NSArray<AVAudioSessionChannelDescription *> *outputChannels API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos) ;
+
+// A separate audio session is used for AVSpeechSynthesizer.
+// Use this audio session to set the category and options.
+// The active state of this audio session will be managed internally by AVSpeechSynthesizer.
+@property(nonatomic, readonly) AVAudioSession *synthesizerAudioSession API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos) ;
+
+// Set to YES to send synthesized speech into an outgoing telephony audio stream.
+// If there's no active call, setting this property has no effect.
+@property(nonatomic, assign) BOOL mixToTelephonyUplink  API_AVAILABLE(ios(13.0), watchos(6.0)) API_UNAVAILABLE(tvos, macos);
 
 @end
 
@@ -177,4 +201,3 @@
 
 #endif // __OBJC2__
 
-#endif // !TARGET_OS_BRIDGE

```