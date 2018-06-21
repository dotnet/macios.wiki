#AVFAudio.framework
https://github.com/xamarin/xamarin-macios/pull/4313

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioBuffer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioBuffer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioBuffer.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioBuffer.h	2018-05-30 21:10:51.000000000 -0700
@@ -18,7 +18,7 @@
 		AVAudioBuffer represents a buffer of audio data and its format.
 */
 
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioBuffer : NSObject <NSCopying, NSMutableCopying> {
 @protected
 	void *_impl;
@@ -63,7 +63,7 @@
 		AVAudioPCMBuffer provides a number of methods useful for manipulating buffers of
 		audio in PCM format.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioPCMBuffer : AVAudioBuffer
 
 /*!	@method initWithPCMFormat:frameCapacity:
@@ -152,7 +152,7 @@
 	@class AVAudioCompressedBuffer
 	@abstract A subclass of AVAudioBuffer for use with compressed audio formats.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AVAudioCompressedBuffer : AVAudioBuffer
 
 /*!	@method initWithFormat:packetCapacity:maximumPacketSize:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h	2018-05-30 21:10:51.000000000 -0700
@@ -17,7 +17,7 @@
 		This object is a thin wrapper for the AudioChannelLayout structure, described
 		in <CoreAudio/CoreAudioTypes.h>.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioChannelLayout : NSObject <NSSecureCoding> {
 @private
 	AudioChannelLayoutTag _layoutTag;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConnectionPoint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConnectionPoint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConnectionPoint.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConnectionPoint.h	2018-05-30 21:10:51.000000000 -0700
@@ -19,7 +19,7 @@
 	
 		Instances of this class are immutable.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AVAudioConnectionPoint : NSObject {
 @private
 	AVAudioNode *_node;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2018-04-27 19:28:54.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2018-05-31 01:40:55.000000000 -0700
@@ -156,7 +156,7 @@
 		AVAudioConverter converts streams of audio between various formats.
 	@discussion
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AVAudioConverter : NSObject {
 @private
 	void *_impl;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h	2018-03-14 00:24:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h	2018-05-31 01:40:01.000000000 -0700
@@ -141,7 +141,7 @@
 		audio device and rendering in response to requests from the client, normally at or
 		faster than realtime rate.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioEngine : NSObject {
 @private
 	void *_impl;
@@ -258,7 +258,7 @@
 			- any AVAudioUnitTimeEffect
 			- any sample rate conversion
 */
-- (void)connect:(AVAudioNode *)sourceNode toConnectionPoints:(NSArray<AVAudioConnectionPoint *> *)destNodes fromBus:(AVAudioNodeBus)sourceBus format:(AVAudioFormat * __nullable)format NS_AVAILABLE(10_11, 9_0);
+- (void)connect:(AVAudioNode *)sourceNode toConnectionPoints:(NSArray<AVAudioConnectionPoint *> *)destNodes fromBus:(AVAudioNodeBus)sourceBus format:(AVAudioFormat * __nullable)format API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
 /*! @method disconnectNodeInput:bus:
 	@abstract
@@ -379,7 +379,7 @@
  
 		Returns nil if there is no connection on the node's specified input bus.
 */
-- (AVAudioConnectionPoint * __nullable)inputConnectionPointForNode:(AVAudioNode *)node inputBus:(AVAudioNodeBus)bus NS_AVAILABLE(10_11, 9_0);
+- (AVAudioConnectionPoint * __nullable)inputConnectionPointForNode:(AVAudioNode *)node inputBus:(AVAudioNodeBus)bus API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
 /*! @method outputConnectionPointsForNode:outputBus:
 	@abstract
@@ -396,7 +396,7 @@
  
 		Returns an empty array if there are no connections on the node's specified output bus.
 */
-- (NSArray<AVAudioConnectionPoint *> *)outputConnectionPointsForNode:(AVAudioNode *)node outputBus:(AVAudioNodeBus)bus NS_AVAILABLE(10_11, 9_0);
+- (NSArray<AVAudioConnectionPoint *> *)outputConnectionPointsForNode:(AVAudioNode *)node outputBus:(AVAudioNodeBus)bus API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
 #if AVAUDIOENGINE_HAVE_MUSICPLAYER
 /*! @property musicSequence
@@ -666,6 +666,6 @@
 		synchronously teardown the engine.
 */
 AVF_EXPORT
-NSString *const AVAudioEngineConfigurationChangeNotification NS_AVAILABLE(10_10, 8_0);
+NSString *const AVAudioEngineConfigurationChangeNotification API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h	2018-03-14 00:24:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h	2018-05-31 01:39:32.000000000 -0700
@@ -50,7 +50,7 @@
         A standalone instance of AVAudioEnvironmentDistanceAttenuationParameters cannot be created. 
         Only an instance vended out by a source object (e.g. AVAudioEnvironmentNode) can be used.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioEnvironmentDistanceAttenuationParameters : NSObject {
 @private
 	void *_impl;
@@ -113,7 +113,7 @@
         Only an instance vended out by a source object (e.g. AVAudioEnvironmentNode) can be used.
 */
 
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioEnvironmentReverbParameters : NSObject {
 @private
 	void *_impl;
@@ -183,7 +183,7 @@
         kAudioChannelLayoutTag_AudioUnit_8;
 */
 
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioEnvironmentNode : AVAudioNode <AVAudioMixing>
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h	2018-03-14 00:33:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h	2018-05-31 01:40:55.000000000 -0700
@@ -26,7 +26,7 @@
 		Reads and writes are always sequential, but random access is possible by setting the
 		framePosition property.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioFile : NSObject {
 @private
 	void *_impl;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h	2018-03-14 00:33:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h	2018-05-31 01:40:18.000000000 -0700
@@ -46,7 +46,7 @@
 	
 		Instances of this class are immutable.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioFormat : NSObject <NSSecureCoding> {
 @private
 	AudioStreamBasicDescription _asbd;
@@ -149,7 +149,7 @@
  	@discussion
  		If formatDescription is invalid, this method fails (returns nil).
  */
-- (instancetype)initWithCMAudioFormatDescription:(CMAudioFormatDescriptionRef)formatDescription NS_AVAILABLE(10_11, 9_0);
+- (instancetype)initWithCMAudioFormatDescription:(CMAudioFormatDescriptionRef)formatDescription API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 #endif
 
 /*!	@method isEqual:
@@ -223,7 +223,7 @@
 	 @property formatDescription
 	 @abstract Converts to a CMAudioFormatDescriptionRef, for use with Core Media API's.
  */
-@property (nonatomic, readonly) CMAudioFormatDescriptionRef formatDescription NS_AVAILABLE(10_11, 9_0);
+@property (nonatomic, readonly) CMAudioFormatDescriptionRef formatDescription API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 #endif
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h	2018-03-14 00:24:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h	2018-05-31 01:40:01.000000000 -0700
@@ -54,7 +54,7 @@
 		In the manual rendering mode, the AVAudioInputNode and AVAudioOutputNode perform the input
 		and output in the engine, in response to client's request.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioIONode : AVAudioNode
 
 /*!	@property presentationLatency
@@ -143,7 +143,7 @@
 		The format of the input scope is initially the same as that of the
 		output, but you may set it to a different format, in which case the node will convert.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioOutputNode : AVAudioIONode
 - (instancetype)init NS_UNAVAILABLE; // fetch instance via -[AVAudioEngine outputNode].
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixerNode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixerNode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixerNode.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixerNode.h	2018-05-30 21:10:51.000000000 -0700
@@ -19,7 +19,7 @@
 		conversions. It also accepts any channel count and will correctly upmix or downmix
 		to the output channel count.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioMixerNode : AVAudioNode <AVAudioMixing>
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2018-04-25 16:52:20.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2018-05-15 12:46:03.000000000 -0700
@@ -42,7 +42,7 @@
 		For example, an AVAudioPlayerNode that is being used in a gaming scenario can set up its 
 		3D mixing settings and then move from one environment to another.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @protocol AVAudioMixing <AVAudioStereoMixing, AVAudio3DMixing>
 
 /*! @method destinationForMixer:bus:
@@ -68,7 +68,7 @@
 		Calling this on an AVAudioMixingDestination instance returns self if the specified
 		mixer/input bus match its connection point, otherwise returns nil.
 */
-- (nullable AVAudioMixingDestination *)destinationForMixer:(AVAudioNode *)mixer bus:(AVAudioNodeBus)bus NS_AVAILABLE(10_11, 9_0);
+- (nullable AVAudioMixingDestination *)destinationForMixer:(AVAudioNode *)mixer bus:(AVAudioNodeBus)bus API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
 /*! @property volume
     @abstract Set a bus's input volume
@@ -85,7 +85,7 @@
 /*! @protocol   AVAudioStereoMixing
     @abstract   Protocol that defines stereo mixing properties
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @protocol AVAudioStereoMixing <NSObject>
 
 /*! @property pan
@@ -166,7 +166,7 @@
         Default:    AVAudio3DMixingRenderingAlgorithmEqualPowerPanning
         Mixer:      AVAudioEnvironmentNode
 */
-@property (nonatomic) AVAudio3DMixingRenderingAlgorithm renderingAlgorithm __WATCHOS_PROHIBITED;
+@property (nonatomic) AVAudio3DMixingRenderingAlgorithm renderingAlgorithm API_PROHIBITED(watchos);
 
 /*! @property rate
     @abstract Changes the playback rate of the input signal
@@ -178,7 +178,7 @@
         Default:    1.0
         Mixer:      AVAudioEnvironmentNode
 */
-@property (nonatomic) float rate __WATCHOS_PROHIBITED;
+@property (nonatomic) float rate API_PROHIBITED(watchos);
 
 /*! @property reverbBlend
     @abstract Controls the blend of dry and reverb processed audio
@@ -191,7 +191,7 @@
         Default:    0.0
         Mixer:      AVAudioEnvironmentNode
 */
-@property (nonatomic) float reverbBlend __WATCHOS_PROHIBITED;
+@property (nonatomic) float reverbBlend API_PROHIBITED(watchos);
 
 /*! @property obstruction
     @abstract Simulates filtering of the direct path of sound due to an obstacle
@@ -202,7 +202,7 @@
         Default:    0.0
         Mixer:      AVAudioEnvironmentNode
 */
-@property (nonatomic) float obstruction __WATCHOS_PROHIBITED;
+@property (nonatomic) float obstruction API_PROHIBITED(watchos);
 
 /*! @property occlusion
     @abstract Simulates filtering of the direct and reverb paths of sound due to an obstacle
@@ -213,7 +213,7 @@
         Default:    0.0
         Mixer:      AVAudioEnvironmentNode
 */
-@property (nonatomic) float occlusion __WATCHOS_PROHIBITED;
+@property (nonatomic) float occlusion API_PROHIBITED(watchos);
 
 /*! @property position
     @abstract The location of the source in the 3D environment
@@ -222,7 +222,7 @@
  
         Mixer:      AVAudioEnvironmentNode
 */
-@property (nonatomic) AVAudio3DPoint position __WATCHOS_PROHIBITED;
+@property (nonatomic) AVAudio3DPoint position API_PROHIBITED(watchos);
 
 @end
 
@@ -234,7 +234,7 @@
 		Only an instance vended by a source node (e.g. AVAudioPlayerNode) can be used
 		(see `AVAudioMixing`).
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AVAudioMixingDestination : NSObject <AVAudioMixing> {
 @private
 	void *_impl;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioNode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioNode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioNode.h	2018-03-14 00:24:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioNode.h	2018-05-30 21:11:17.000000000 -0700
@@ -48,7 +48,7 @@
 
 		Nodes do not currently provide useful functionality until attached to an engine.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioNode : NSObject {
 @protected
 	void *_impl;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h	2018-03-14 00:33:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h	2018-05-31 01:40:01.000000000 -0700
@@ -25,7 +25,7 @@
 #endif
 @protocol AVAudioPlayerDelegate;
 
-NS_CLASS_AVAILABLE(10_7, 2_2) __WATCHOS_AVAILABLE(3_0)
+OS_EXPORT API_AVAILABLE(macos(10.7), ios(2.2), watchos(3.0), tvos(9.0))
 @interface AVAudioPlayer : NSObject {
 @private
 	id _impl;
@@ -41,14 +41,14 @@
 
 /* The file type hint is a constant defined in AVMediaFormat.h whose value is a UTI for a file format. e.g. AVFileTypeAIFF. */
 /* Sometimes the type of a file cannot be determined from the data, or it is actually corrupt. The file type hint tells the parser what kind of data to look for so that files which are not self identifying or possibly even corrupt can be successfully parsed. */
-- (nullable instancetype)initWithContentsOfURL:(NSURL *)url fileTypeHint:(NSString * __nullable)utiString error:(NSError **)outError NS_AVAILABLE(10_9, 7_0);
-- (nullable instancetype)initWithData:(NSData *)data fileTypeHint:(NSString * __nullable)utiString error:(NSError **)outError NS_AVAILABLE(10_9, 7_0);
+- (nullable instancetype)initWithContentsOfURL:(NSURL *)url fileTypeHint:(NSString * __nullable)utiString error:(NSError **)outError API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
+- (nullable instancetype)initWithData:(NSData *)data fileTypeHint:(NSString * __nullable)utiString error:(NSError **)outError API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
 /* transport control */
 /* methods that return BOOL return YES on success and NO on failure. */
 - (BOOL)prepareToPlay;	/* get ready to play the sound. happens automatically on play. */
 - (BOOL)play;			/* sound is played asynchronously. */
-- (BOOL)playAtTime:(NSTimeInterval)time NS_AVAILABLE(10_7, 4_0); /* play a sound some time in the future. time is an absolute time based on and greater than deviceCurrentTime. */
+- (BOOL)playAtTime:(NSTimeInterval)time API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0)); /* play a sound some time in the future. time is an absolute time based on and greater than deviceCurrentTime. */
 - (void)pause;			/* pauses playback, but remains ready to play. */
 - (void)stop;			/* stops playback. no longer ready to play. */
 
@@ -59,10 +59,8 @@
 @property(readonly) NSUInteger numberOfChannels;
 @property(readonly) NSTimeInterval duration; /* the duration of the sound. */
 
-#if !TARGET_OS_IPHONE
 /* the UID of the current audio device (as a string) */
-@property(copy, nullable) NSString *currentDevice API_AVAILABLE(macos(10.13));
-#endif
+@property(copy, nullable) NSString *currentDevice API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /* the delegate will be sent messages from the AVAudioPlayerDelegate protocol */ 
 @property(assign, nullable) id<AVAudioPlayerDelegate> delegate;
@@ -71,12 +69,12 @@
 @property(readonly, nullable) NSURL *url; /* returns nil if object was not created with a URL */
 @property(readonly, nullable) NSData *data; /* returns nil if object was not created with a data object */
 
-@property float pan NS_AVAILABLE(10_7, 4_0); /* set panning. -1.0 is left, 0.0 is center, 1.0 is right. */
+@property float pan API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0)); /* set panning. -1.0 is left, 0.0 is center, 1.0 is right. */
 @property float volume; /* The volume for the sound. The nominal range is from 0.0 to 1.0. */
 - (void)setVolume:(float)volume fadeDuration:(NSTimeInterval)duration API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)); /* fade to a new volume over a duration */
 
-@property BOOL enableRate NS_AVAILABLE(10_8, 5_0); /* You must set enableRate to YES for the rate property to take effect. You must set this before calling prepareToPlay. */
-@property float rate NS_AVAILABLE(10_8, 5_0); /* See enableRate. The playback rate for the sound. 1.0 is normal, 0.5 is half speed, 2.0 is double speed. */
+@property BOOL enableRate API_AVAILABLE(macos(10.8), ios(5.0), watchos(2.0), tvos(9.0)); /* You must set enableRate to YES for the rate property to take effect. You must set this before calling prepareToPlay. */
+@property float rate API_AVAILABLE(macos(10.8), ios(5.0), watchos(2.0), tvos(9.0)); /* See enableRate. The playback rate for the sound. 1.0 is normal, 0.5 is half speed, 2.0 is double speed. */
 
 
 /*  If the sound is playing, currentTime is the offset into the sound of the current playback position.  
@@ -84,7 +82,7 @@
 @property NSTimeInterval currentTime;
 
 /* returns the current time associated with the output device */
-@property(readonly) NSTimeInterval deviceCurrentTime NS_AVAILABLE(10_7, 4_0);
+@property(readonly) NSTimeInterval deviceCurrentTime API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
 
 /* "numberOfLoops" is the number of times that the sound will return to the beginning upon reaching the end. 
 A value of zero means to play the sound just once.
@@ -94,7 +92,7 @@
 @property NSInteger numberOfLoops;
 
 /* settings */
-@property(readonly) NSDictionary<NSString *, id> *settings NS_AVAILABLE(10_7, 4_0); /* returns a settings dictionary with keys as described in AVAudioSettings.h */
+@property(readonly) NSDictionary<NSString *, id> *settings API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0)); /* returns a settings dictionary with keys as described in AVAudioSettings.h */
 
 /* returns the format of the audio data */
 @property(readonly) AVAudioFormat *format API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
@@ -112,7 +110,7 @@
 /* The channels property lets you assign the output to play to specific channels as described by AVAudioSession's channels property */
 /* This property is nil valued until set. */
 /* The array must have the same number of channels as returned by the numberOfChannels property. */
-@property(nonatomic, copy, nullable) NSArray<AVAudioSessionChannelDescription *> *channelAssignments NS_AVAILABLE(10_9, 7_0); /* Array of AVAudioSessionChannelDescription objects */
+@property(nonatomic, copy, nullable) NSArray<AVAudioSessionChannelDescription *> *channelAssignments API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0)); /* Array of AVAudioSessionChannelDescription objects */
 #endif
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayerNode.h	2018-05-31 01:40:18.000000000 -0700
@@ -23,12 +23,14 @@
 					The buffer interrupts any buffer already playing.
 	@constant	AVAudioPlayerNodeBufferInterruptsAtLoop
 					The buffer interrupts any buffer already playing, at its loop point.
+
+	API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 */
 typedef NS_OPTIONS(NSUInteger, AVAudioPlayerNodeBufferOptions) {
     AVAudioPlayerNodeBufferLoops			= 1UL << 0,		// 0x01
 	AVAudioPlayerNodeBufferInterrupts		= 1UL << 1,		// 0x02
 	AVAudioPlayerNodeBufferInterruptsAtLoop	= 1UL << 2		// 0x04
-} NS_AVAILABLE(10_10, 8_0);
+};
 
 /*!
 	@enum AVAudioPlayerNodeCompletionCallbackType
@@ -45,12 +47,14 @@
 					The buffer or file has finished playing. This accounts for both (small) signal 
 					processing latencies downstream of the player in the engine, as well as
 					(possibly significant) latency in the audio playback device.
-*/
+
+ 	API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+ */
 typedef NS_ENUM(NSInteger, AVAudioPlayerNodeCompletionCallbackType) {
 	AVAudioPlayerNodeCompletionDataConsumed		= 0,
 	AVAudioPlayerNodeCompletionDataRendered		= 1,
 	AVAudioPlayerNodeCompletionDataPlayedBack	= 2,
-} API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+};
 
 /*! @typedef AVAudioPlayerNodeCompletionHandler
 	@abstract Buffer or file completion callback handler.
@@ -144,7 +148,7 @@
 		`outputPresentationLatency`) can be used to track how much data the player has rendered and
 		how much more data is left to render.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioPlayerNode : AVAudioNode <AVAudioMixing>
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h	2018-03-14 00:33:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h	2018-05-31 01:40:55.000000000 -0700
@@ -40,9 +40,9 @@
 /* methods that return BOOL return YES on success and NO on failure. */
 - (BOOL)prepareToRecord; /* creates the file and gets ready to record. happens automatically on record. */
 - (BOOL)record; /* start or resume recording to file. */
-- (BOOL)recordAtTime:(NSTimeInterval)time NS_AVAILABLE_IOS(6_0); /* start recording at specified time in the future. time is an absolute time based on and greater than deviceCurrentTime. */
+- (BOOL)recordAtTime:(NSTimeInterval)time API_AVAILABLE(macos(10.9), ios(6.0), watchos(4.0)) API_UNAVAILABLE(tvos); /* start recording at specified time in the future. time is an absolute time based on and greater than deviceCurrentTime. */
 - (BOOL)recordForDuration:(NSTimeInterval) duration; /* record a file of a specified duration. the recorder will stop when it has recorded this length of audio */
-- (BOOL)recordAtTime:(NSTimeInterval)time forDuration:(NSTimeInterval) duration NS_AVAILABLE_IOS(6_0); /* record a file of a specified duration starting at specified time. time is an absolute time based on and greater than deviceCurrentTime. */
+- (BOOL)recordAtTime:(NSTimeInterval)time forDuration:(NSTimeInterval) duration API_AVAILABLE(macos(10.9), ios(6.0), watchos(4.0)) API_UNAVAILABLE(tvos); /* record a file of a specified duration starting at specified time. time is an absolute time based on and greater than deviceCurrentTime. */
 - (void)pause; /* pause recording */
 - (void)stop; /* stops recording. closes the file. */
 
@@ -66,7 +66,7 @@
 /* get the current time of the recording - only valid while recording */
 @property(readonly) NSTimeInterval currentTime;
 /* get the device current time - always valid */
-@property(readonly) NSTimeInterval deviceCurrentTime NS_AVAILABLE_IOS(6_0);
+@property(readonly) NSTimeInterval deviceCurrentTime API_AVAILABLE(macos(10.9), ios(6.0), watchos(4.0)) API_UNAVAILABLE(tvos);
 
 /* metering */
 
@@ -81,7 +81,7 @@
 /* The channels property lets you assign the output to record specific channels as described by AVAudioSession's channels property */
 /* This property is nil valued until set. */
 /* The array must have the same number of channels as returned by the numberOfChannels property. */
-@property(nonatomic, copy, nullable) NSArray<AVAudioSessionChannelDescription *> *channelAssignments NS_AVAILABLE(10_9, 7_0); /* Array of AVAudioSessionChannelDescription objects */
+@property(nonatomic, copy, nullable) NSArray<AVAudioSessionChannelDescription *> *channelAssignments API_AVAILABLE(macos(10.9), ios(7.0), watchos(4.0)) API_UNAVAILABLE(tvos); /* Array of AVAudioSessionChannelDescription objects */
 #endif
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2018-04-27 19:25:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2018-05-31 01:40:55.000000000 -0700
@@ -40,11 +40,13 @@
 		If AVMusicSequenceLoadSMF_ChannelsToTracks is not set, the loadad MIDI Sequence will
 		contain one track for each track that is found in the SMF, plus a tempo track (if not found
 		in the SMF).
+		
+		API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 */
 typedef NS_OPTIONS(NSUInteger, AVMusicSequenceLoadOptions) {
 	AVMusicSequenceLoadSMF_PreserveTracks		= 0,				// 0x00
 	AVMusicSequenceLoadSMF_ChannelsToTracks		= (1UL << 0)		// 0x01
-} NS_AVAILABLE(10_11, 9_0);
+};
 
 /*! @typedef AVBeatRange
 	@abstract Used to describe a specific time range within an AVMusicTrack.
@@ -64,7 +66,7 @@
 /*! @class AVAudioSequencer
 	@abstract A collection of MIDI events organized into AVMusicTracks, plus a player to play back the events.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioSequencer : NSObject {
 @protected
 	void *_impl;
@@ -76,7 +78,7 @@
 	@discussion
 		This is used to create a sequencer whose tracks will only send events to external MIDI endpoints.
 */
-- (instancetype)init	__TVOS_UNAVAILABLE;
+- (instancetype)init	API_UNAVAILABLE(tvos);
 
 /*! @method initWithAudioEngine:
 	@abstract
@@ -254,7 +256,7 @@
 	@abstract A collection of music events which will be sent to a given destination, and which can be 
 				offset, muted, etc. independently of events in other tracks.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVMusicTrack : NSObject {
 @protected
 	void *_impl;
@@ -280,7 +282,7 @@
 		events to the MIDI Endpoint.  See also MIDIDestinationCreate.  The endpoint cannot be
 		changed while the track's sequence is playing.
 */
-#if (TARGET_OS_MAC && !TARGET_OS_IPHONE) || TARGET_OS_IOS
+#if TARGET_OS_OSX || TARGET_OS_IOS
 @property (nonatomic) MIDIEndpointRef destinationMIDIEndpoint;
 #endif
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2018-03-14 00:24:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2018-05-30 21:10:51.000000000 -0700
@@ -3,16 +3,18 @@
 	
 	Framework:  AVFoundation
 	
-	Copyright 2009-2017 Apple Inc. All rights reserved.
-	
+	Copyright © 2009-2018 Apple Inc. All rights reserved.
 */
 
+#ifdef __OBJC2__
+
 #import <AVFoundation/AVBase.h>
-#import <Foundation/NSObject.h>
 #import <Foundation/NSArray.h>
-#import <Foundation/NSDate.h>	/* for NSTimeInterval */
-#import <AvailabilityMacros.h>
+#import <Foundation/NSDate.h> /* for NSTimeInterval */
+#import <Foundation/NSObject.h>
 #import <CoreAudio/CoreAudioTypes.h>
+#import <os/availability.h>
+#import <os/base.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -24,24 +26,42 @@
 /*
  Notes on terminology used in this API.
  Some of the property names and class names in AVAudioSession differ from
- the names used in the 'C' language Audio Session API.  In this API, an audio 
- "route" is made up of zero or more input "ports" and zero or more ouput "ports". 
- If the current audio category does not support inputs, the route will consist purely of 
+ the names used in the 'C' language Audio Session API.  In this API, an audio
+ "route" is made up of zero or more input "ports" and zero or more ouput "ports".
+ If the current audio category does not support inputs, the route will consist purely of
  outputs.  Conversely, if the category does not support output, the route will
  consist purely of inputs.  Categories that support simultaneous input and output
- will have both inputs and outputs in the route.  
- 
- A "port" refers to a single input or output within an audio route.  Examples of 
+ will have both inputs and outputs in the route.
+
+ A "port" refers to a single input or output within an audio route.  Examples of
  ports include built-in speaker, wired microphone, or Bluetooth A2DP output.
 */
 
 #pragma mark -- enumerations --
 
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
 /* For use with AVAudioSessionInterruptionNotification */
 typedef NS_OPTIONS(NSUInteger, AVAudioSessionInterruptionOptions)
 {
 	AVAudioSessionInterruptionOptionShouldResume = 1
-} NS_AVAILABLE_IOS(6_0);
+};
 
 /*  options for use when calling setActive:withOptions:error: 
 AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation -- 
@@ -50,7 +70,18 @@
 typedef NS_OPTIONS(NSUInteger, AVAudioSessionSetActiveOptions)
 {
 	AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation = 1
-} NS_AVAILABLE_IOS(6_0);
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
 
 /* values to use for setting overrideOutputAudioPort property
 AVAudioSessionPortOverrideNone -- 
@@ -61,8 +92,8 @@
 typedef NS_ENUM(NSUInteger, AVAudioSessionPortOverride)
 {
 	AVAudioSessionPortOverrideNone = 0,
-	AVAudioSessionPortOverrideSpeaker __TVOS_PROHIBITED __WATCHOS_PROHIBITED = 'spkr'
-} NS_AVAILABLE_IOS(6_0);
+	AVAudioSessionPortOverrideSpeaker API_PROHIBITED(tvos, watchos, macos) = 'spkr'
+};
 
 /* values for AVAudioSessionRouteChangeReasonKey in AVAudioSessionRouteChangeNotification userInfo dictionary
  AVAudioSessionRouteChangeReasonUnknown
@@ -94,8 +125,8 @@
 	AVAudioSessionRouteChangeReasonOverride = 4,
 	AVAudioSessionRouteChangeReasonWakeFromSleep = 6,
 	AVAudioSessionRouteChangeReasonNoSuitableRouteForCategory = 7,
-	AVAudioSessionRouteChangeReasonRouteConfigurationChange NS_ENUM_AVAILABLE_IOS(7_0) = 8
-} NS_AVAILABLE_IOS(6_0);
+	AVAudioSessionRouteChangeReasonRouteConfigurationChange = 8 // added in iOS 7
+};
 
 /* values for setCategory:withOptions:error:
 AVAudioSessionCategoryOptionMixWithOthers -- 
@@ -194,29 +225,29 @@
 	/* DuckOthers is only valid with AVAudioSessionCategoryAmbient, AVAudioSessionCategoryPlayAndRecord, AVAudioSessionCategoryPlayback, and AVAudioSessionCategoryMultiRoute */
 	AVAudioSessionCategoryOptionDuckOthers				= 0x2,
 	/* AllowBluetooth is only valid with AVAudioSessionCategoryRecord and AVAudioSessionCategoryPlayAndRecord */
-	AVAudioSessionCategoryOptionAllowBluetooth	__TVOS_PROHIBITED __WATCHOS_PROHIBITED		= 0x4,
+	AVAudioSessionCategoryOptionAllowBluetooth	API_PROHIBITED(macos, tvos, watchos) = 0x4,
 	/* DefaultToSpeaker is only valid with AVAudioSessionCategoryPlayAndRecord */
-	AVAudioSessionCategoryOptionDefaultToSpeaker __TVOS_PROHIBITED __WATCHOS_PROHIBITED		= 0x8,
+	AVAudioSessionCategoryOptionDefaultToSpeaker API_PROHIBITED(macos, tvos, watchos) = 0x8,
 	/* InterruptSpokenAudioAndMixWithOthers is only valid with AVAudioSessionCategoryPlayAndRecord, AVAudioSessionCategoryPlayback, and AVAudioSessionCategoryMultiRoute */
-	AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers NS_AVAILABLE_IOS(9_0) = 0x11,
+	AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos)  = 0x11,
 	/* AllowBluetoothA2DP is only valid with AVAudioSessionCategoryPlayAndRecord */
-	AVAudioSessionCategoryOptionAllowBluetoothA2DP API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) = 0x20,
+	AVAudioSessionCategoryOptionAllowBluetoothA2DP API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_PROHIBITED(macos) = 0x20,
 	/* AllowAirPlay is only valid with AVAudioSessionCategoryPlayAndRecord */
-	AVAudioSessionCategoryOptionAllowAirPlay API_AVAILABLE(ios(10.0), tvos(10.0)) __WATCHOS_PROHIBITED = 0x40,
-} NS_AVAILABLE_IOS(6_0);
+	AVAudioSessionCategoryOptionAllowAirPlay API_AVAILABLE(ios(10.0), tvos(10.0)) API_PROHIBITED(macos, watchos) = 0x40,
+};
 
 typedef NS_ENUM(NSUInteger, AVAudioSessionInterruptionType)
 {
 	AVAudioSessionInterruptionTypeBegan = 1,  /* the system has interrupted your audio session */
 	AVAudioSessionInterruptionTypeEnded = 0,  /* the interruption has ended */
-} NS_AVAILABLE_IOS(6_0);
+};
 
 /* Used in AVAudioSessionSilenceSecondaryAudioHintNotification to indicate whether optional secondary audio muting should begin or end */
 typedef NS_ENUM(NSUInteger, AVAudioSessionSilenceSecondaryAudioHintType)
 {
 	AVAudioSessionSilenceSecondaryAudioHintTypeBegin = 1,  /* the system is indicating that another application's primary audio has started */
 	AVAudioSessionSilenceSecondaryAudioHintTypeEnd = 0,    /* the system is indicating that another application's primary audio has stopped */
-} NS_AVAILABLE_IOS(8_0);
+};
 
 /*!
 	@enum AVAudioSessionRecordPermission values
@@ -227,14 +258,15 @@
  		The user has been asked and has denied permission.
 	@constant   AVAudioSessionRecordPermissionGranted
  		The user has been asked and has granted permission.
-*/
 
+ 	Added in iOS 8.0, watchos 4.0.
+*/
 typedef NS_ENUM(NSUInteger, AVAudioSessionRecordPermission)
 {
 	AVAudioSessionRecordPermissionUndetermined		= 'undt',
 	AVAudioSessionRecordPermissionDenied			= 'deny',
 	AVAudioSessionRecordPermissionGranted			= 'grnt'
-} __TVOS_PROHIBITED API_AVAILABLE(ios(8.0), watchos(4.0));
+};
 
 /*
  @enum AVAudioSessionIOType values
@@ -273,15 +305,20 @@
 		Note that your session's preference to use aggregated IO will not be honored if it specifies 
 		AVAudioSessionCategoryOptionMixWithOthers AND another app's audio session was already active 
 		with non-mixable, non-aggregated input/output.
+	
+	Added in iOS 10.0. Not applicable on watchos, tvos, macos.
 */
 typedef NS_ENUM(NSUInteger, AVAudioSessionIOType)
 {
 	AVAudioSessionIOTypeNotSpecified = 0,
 	AVAudioSessionIOTypeAggregated = 1
-} API_AVAILABLE(ios(10.0)) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+};
 
 /*!
 	@enum		AVAudioSessionRouteSharingPolicy
+ 	@abstract   Starting in iOS 11, tvOS 11, and watchOS 5, the route sharing policy allows a session
+		to specify that its output audio should be routed somewhere other than the default system output,
+		when appropriate alternative routes are available.
 	@constant	AVAudioSessionRouteSharingPolicyDefault
 		Follow normal rules for routing audio output.
 	@constant	AVAudioSessionRouteSharingPolicyLongForm
@@ -292,6 +329,11 @@
 		and will want to utilize MediaPlayer framework’s MPNowPlayingInfoCenter class. All applications
 		on the system that use the long-form route sharing policy will have their audio routed to the
 		same location.
+		Apps running on watchOS using this policy will also be able to play audio in the background,
+ 		as long as an eligible audio route can be activated. Apps running on watchOS using this policy
+ 		must use -activateWithOptions:completionHandler: instead of -setActive:withOptions:error: in
+  		order to ensure	that the user will be given the opportunity to pick an appropriate audio route
+ 		in cases where the system is unable to automatically pick the route.
 	@constant	AVAudioSessionRouteSharingPolicyIndependent
 		Applications should not attempt to set this value directly. On iOS, this value will be set by
 		the system in cases where route picker UI is used to direct video to a wireless route.
@@ -301,7 +343,7 @@
 	AVAudioSessionRouteSharingPolicyDefault			= 0,
 	AVAudioSessionRouteSharingPolicyLongForm		= 1,
 	AVAudioSessionRouteSharingPolicyIndependent		= 2,
-} API_AVAILABLE(ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
+};
 
 /*!
 	@enum AVAudioSession error codes
@@ -332,7 +374,7 @@
  		background and is not an Inter-App Audio app.
 	@constant	AVAudioSessionErrorCodeBadParam
  		An illegal value was used for a property.
-	@constant	AVAudioSessionErrorInsufficientPriority
+	@constant	AVAudioSessionErrorCodeInsufficientPriority
  		The app was not allowed to set the audio category because another app (Phone, etc.) is controlling it.
 	@constant	AVAudioSessionErrorCodeResourceNotAvailable
 		The operation failed because the device does not have sufficient hardware resources to complete the action. 
@@ -353,57 +395,66 @@
 	AVAudioSessionErrorCodeCannotStartPlaying			= '!pla',			/* 0x21706C61, 561015905	*/
 	AVAudioSessionErrorCodeCannotStartRecording			= '!rec',			/* 0x21726563, 561145187	*/
 	AVAudioSessionErrorCodeBadParam						= -50,
-	AVAudioSessionErrorInsufficientPriority				= '!pri',			/* 0x21707269, 561017449	*/
+	AVAudioSessionErrorCodeInsufficientPriority			= '!pri',			/* 0x21707269, 561017449	*/
 	AVAudioSessionErrorCodeResourceNotAvailable			= '!res',			/* 0x21726573, 561145203	*/
 	AVAudioSessionErrorCodeUnspecified					= 'what'			/* 0x77686174, 2003329396	*/
-} API_AVAILABLE(ios(7.0), watchos(2.0), tvos(7.0));
+};
 
-#if !TARGET_OS_OSX
-#pragma mark -- iOS/tvOS/watchOS AVAudioSession interface --
-NS_CLASS_AVAILABLE(NA, 3_0)
+#pragma mark -- AVAudioSession interface --
+OS_EXPORT API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos)
 @interface AVAudioSession : NSObject {
 @private
 	void *_impl;
 }
 
 /* returns singleton instance */
-+ (AVAudioSession *)sharedInstance;
++ (AVAudioSession *)sharedInstance API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Set the session active or inactive. Note that activating an audio session is a synchronous (blocking) operation.
  Therefore, we recommend that applications not activate their session from a thread where a long blocking operation will be problematic.
- Note that this method will throw an exception in apps linked on or after iOS 8 if the session is set inactive while it has running or 
- paused I/O (e.g. audio queues, players, recorders, converters, remote I/Os, etc.).
-*/
-- (BOOL)setActive:(BOOL)active error:(NSError **)outError;
-- (BOOL)setActive:(BOOL)active withOptions:(AVAudioSessionSetActiveOptions)options error:(NSError **)outError NS_AVAILABLE_IOS(6_0);
+ When deactivating a session, the caller is required to first stop or pause all running I/Os (e.g. audio queues, players, recorders,
+ converters, remote I/Os, etc.). Starting in iOS 8, if the session has running IOs at the time that deactivation is requested,
+ the session will be deactivated, but the method will return NO and populate the NSError with the code property set to AVAudioSessionErrorCodeIsBusy
+ to indicate the misuse of the API. Prior to iOS 8, the session would have remained active if it had running IOs at the time of the
+ deactivation request.
+*/
+- (BOOL)setActive:(BOOL)active error:(NSError **)outError API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+- (BOOL)setActive:(BOOL)active withOptions:(AVAudioSessionSetActiveOptions)options error:(NSError **)outError API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+
+/* Asynchronously activate the session. This is relatively time consuming operation. The completion handler will be called when the activation completes or
+ if an error occurs while attempting to activate the session. If the session is configured to use AVAudioSessionRouteSharingPolicyLongForm on watchOS, this method
+ will also cause a route picker to be presented to the user in cases where an appropriate output route has not already been selected automatically.
+ watchOS apps using AVAudioSessionRouteSharingPolicyLongForm should be prepared for this method to fail if no eligible audio route can be activated.
+ */
+- (void)activateWithOptions:(AVAudioSessionActivationOptions)options completionHandler:(void (^)(NSError *))handler API_AVAILABLE(watchos(5.0)) API_PROHIBITED(ios, tvos) API_UNAVAILABLE(macos);
 
 // Get the list of categories available on the device.  Certain categories may be unavailable on particular devices.  For example,
 // AVAudioSessionCategoryRecord will not be available on devices that have no support for audio input.
-@property (readonly) NSArray<NSString *> *availableCategories NS_AVAILABLE_IOS(9_0);
+@property (readonly) NSArray<AVAudioSessionCategory> *availableCategories API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* set session category */
-- (BOOL)setCategory:(NSString *)category error:(NSError **)outError;
+- (BOOL)setCategory:(AVAudioSessionCategory)category error:(NSError **)outError API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 /* set session category with options */
-- (BOOL)setCategory:(NSString *)category withOptions:(AVAudioSessionCategoryOptions)options error:(NSError **)outError NS_AVAILABLE_IOS(6_0);
+- (BOOL)setCategory:(AVAudioSessionCategory)category withOptions:(AVAudioSessionCategoryOptions)options error:(NSError **)outError API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 /* set session category and mode with options */
-- (BOOL)setCategory:(NSString *)category mode:(NSString *)mode options:(AVAudioSessionCategoryOptions)options error:(NSError **)outError API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
+- (BOOL)setCategory:(AVAudioSessionCategory)category mode:(AVAudioSessionMode)mode options:(AVAudioSessionCategoryOptions)options error:(NSError **)outError API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_PROHIBITED(macos);
 
 /* set session category, mode, routing sharing policy, and options 
  Use of the long-form route sharing policy is only valid in conjunction with a limited set of category, mode, and option values.
  Allowed categories: AVAudioSessionCategoryPlayback
  Allowed modes: AVAudioSessionModeDefault, AVAudioSessionModeMoviePlayback, AVAudioSessionModeSpokenAudio
  Allowed options: None. Options are allowed when changing the routing policy back to Default, however. */
-- (BOOL)setCategory:(NSString *)category mode:(NSString *)mode routeSharingPolicy:(AVAudioSessionRouteSharingPolicy)policy options:(AVAudioSessionCategoryOptions)options error:(NSError **)outError API_AVAILABLE(ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
+- (BOOL)setCategory:(AVAudioSessionCategory)category mode:(AVAudioSessionMode)mode routeSharingPolicy:(AVAudioSessionRouteSharingPolicy)policy options:(AVAudioSessionCategoryOptions)options error:(NSError **)outError API_AVAILABLE(ios(11.0), tvos(11.0), watchos(5.0)) API_PROHIBITED(macos);
 
 /* get session category. Examples: AVAudioSessionCategoryRecord, AVAudioSessionCategoryPlayAndRecord, etc. */
-@property (readonly) NSString *category;
+@property (readonly) AVAudioSessionCategory category API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* get the current set of AVAudioSessionCategoryOptions */
-@property (readonly) AVAudioSessionCategoryOptions categoryOptions NS_AVAILABLE_IOS(6_0);
+@property (readonly) AVAudioSessionCategoryOptions categoryOptions API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Get the routing policy. See AVAudioSessionRouteSharingPolicy for a description of the available policies
  See -setCategory:mode:routeSharingPolicy:options:error: method for additional discussion. */
-@property (readonly) AVAudioSessionRouteSharingPolicy routeSharingPolicy API_AVAILABLE(ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
+@property (readonly) AVAudioSessionRouteSharingPolicy routeSharingPolicy API_AVAILABLE(ios(11.0), tvos(11.0), watchos(5.0)) API_PROHIBITED(macos);
 
 // Modes modify the audio category in order to introduce behavior that is tailored to the specific
 // use of audio within an application. Examples:  AVAudioSessionModeVideoRecording, AVAudioSessionModeVoiceChat,
@@ -411,13 +462,13 @@
 
 // Get the list of modes available on the device.  Certain modes may be unavailable on particular devices.  For example,
 // AVAudioSessionModeVideoRecording will not be available on devices that have no support for recording video.
-@property (readonly) NSArray<NSString *> *availableModes NS_AVAILABLE_IOS(9_0);
+@property (readonly) NSArray<AVAudioSessionMode> *availableModes API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
-- (BOOL)setMode:(NSString *)mode error:(NSError **)outError NS_AVAILABLE_IOS(5_0); /* set session mode */
-@property (readonly) NSString *mode NS_AVAILABLE_IOS(5_0); /* get session mode */
+- (BOOL)setMode:(AVAudioSessionMode)mode error:(NSError **)outError API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* set session mode */
+@property (readonly) AVAudioSessionMode mode API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* get session mode */
 
 /* Returns an enum indicating whether the user has granted or denied permission to record, or has not been asked */
-- (AVAudioSessionRecordPermission)recordPermission __TVOS_PROHIBITED API_AVAILABLE(ios(8.0), watchos(4.0));
+@property (readonly) AVAudioSessionRecordPermission recordPermission API_AVAILABLE(ios(8.0), watchos(4.0)) API_PROHIBITED(macos, tvos);
 
 /* Checks to see if calling process has permission to record audio.  The 'response' block will be called
  immediately if permission has already been granted or denied.  Otherwise, it presents a dialog to notify
@@ -426,37 +477,38 @@
  */
 typedef void (^PermissionBlock)(BOOL granted);
 
-- (void)requestRecordPermission:(PermissionBlock)response __TVOS_PROHIBITED API_AVAILABLE(ios(7.0), watchos(4.0));
+- (void)requestRecordPermission:(PermissionBlock)response API_AVAILABLE(ios(7.0), watchos(4.0)) API_PROHIBITED(macos, tvos);
 
-- (BOOL)overrideOutputAudioPort:(AVAudioSessionPortOverride)portOverride error:(NSError **)outError NS_AVAILABLE_IOS(6_0);
+- (BOOL)overrideOutputAudioPort:(AVAudioSessionPortOverride)portOverride error:(NSError **)outError API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Will be true when another application is playing audio.
 Note: As of iOS 8.0, Apple recommends that most applications use secondaryAudioShouldBeSilencedHint instead of this property.
 The otherAudioPlaying property will be true if any other audio (including audio from an app using AVAudioSessionCategoryAmbient)
 is playing, whereas the secondaryAudioShouldBeSilencedHint property is more restrictive in its consideration of whether 
 primary audio from another application is playing.  
+For additional information, see https://developer.apple.com/library/content/qa/qa1882/_index.html
 */
-@property (readonly, getter=isOtherAudioPlaying) BOOL otherAudioPlaying NS_AVAILABLE_IOS(6_0);
+@property (readonly, getter=isOtherAudioPlaying) BOOL otherAudioPlaying API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Will be true when another application with a non-mixable audio session is playing audio.  Applications may use
 this property as a hint to silence audio that is secondary to the functionality of the application. For example, a game app
 using AVAudioSessionCategoryAmbient may use this property to decide to mute its soundtrack while leaving its sound effects unmuted.
 Note: This property is closely related to AVAudioSessionSilenceSecondaryAudioHintNotification.
 */
-@property (readonly) BOOL secondaryAudioShouldBeSilencedHint NS_AVAILABLE_IOS(8_0);
+@property (readonly) BOOL secondaryAudioShouldBeSilencedHint API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* A description of the current route, consisting of zero or more input ports and zero or more output ports */
-@property (readonly) AVAudioSessionRouteDescription *currentRoute NS_AVAILABLE_IOS(6_0);
+@property (readonly) AVAudioSessionRouteDescription *currentRoute API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Select a preferred input port for audio routing. If the input port is already part of the current audio route, this will have no effect.
    Otherwise, selecting an input port for routing will initiate a route change to use the preferred input port, provided that the application's
    session controls audio routing. Setting a nil value will clear the preference. */
-- (BOOL)setPreferredInput:(nullable AVAudioSessionPortDescription *)inPort error:(NSError **)outError NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
-@property (readonly, nullable) AVAudioSessionPortDescription *preferredInput NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED; /* Get the preferred input port.  Will be nil if no preference has been set */
+- (BOOL)setPreferredInput:(nullable AVAudioSessionPortDescription *)inPort error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
+@property (readonly, nullable) AVAudioSessionPortDescription *preferredInput API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos); /* Get the preferred input port.  Will be nil if no preference has been set */
 
 /* Get the set of input ports that are available for routing. Note that this property only applies to the session's current category and mode.
    For example, if the session's current category is AVAudioSessionCategoryPlayback, there will be no available inputs.  */
-@property (readonly, nullable) NSArray<AVAudioSessionPortDescription *> *availableInputs NS_AVAILABLE_IOS(7_0);
+@property (readonly, nullable) NSArray<AVAudioSessionPortDescription *> *availableInputs API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 @end
 
@@ -469,26 +521,26 @@
  properties that describe the actual values for sample rate, I/O buffer duration, etc. */
 
 /* The preferred hardware sample rate for the session. The actual sample rate may be different. */
-- (BOOL)setPreferredSampleRate:(double)sampleRate error:(NSError **)outError NS_AVAILABLE_IOS(6_0) __WATCHOS_PROHIBITED;
-@property (readonly) double preferredSampleRate NS_AVAILABLE_IOS(6_0) __WATCHOS_PROHIBITED;
+- (BOOL)setPreferredSampleRate:(double)sampleRate error:(NSError **)outError API_AVAILABLE(ios(6.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
+@property (readonly) double preferredSampleRate API_AVAILABLE(ios(6.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* The preferred hardware IO buffer duration in seconds. The actual IO buffer duration may be different.  */
-- (BOOL)setPreferredIOBufferDuration:(NSTimeInterval)duration error:(NSError **)outError __WATCHOS_PROHIBITED;
-@property (readonly) NSTimeInterval preferredIOBufferDuration __WATCHOS_PROHIBITED;
+- (BOOL)setPreferredIOBufferDuration:(NSTimeInterval)duration error:(NSError **)outError API_AVAILABLE(ios(3.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
+@property (readonly) NSTimeInterval preferredIOBufferDuration API_AVAILABLE(ios(3.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* Sets the number of input channels that the app would prefer for the current route */
-- (BOOL)setPreferredInputNumberOfChannels:(NSInteger)count error:(NSError **)outError NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
-@property (readonly) NSInteger preferredInputNumberOfChannels NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
+- (BOOL)setPreferredInputNumberOfChannels:(NSInteger)count error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
+@property (readonly) NSInteger preferredInputNumberOfChannels API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* Sets the number of output channels that the app would prefer for the current route */
-- (BOOL)setPreferredOutputNumberOfChannels:(NSInteger)count error:(NSError **)outError NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
-@property (readonly) NSInteger preferredOutputNumberOfChannels NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
+- (BOOL)setPreferredOutputNumberOfChannels:(NSInteger)count error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
+@property (readonly) NSInteger preferredOutputNumberOfChannels API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* Returns the largest number of audio input channels available for the current route */
-@property (readonly) NSInteger maximumInputNumberOfChannels NS_AVAILABLE_IOS(7_0);
+@property (readonly) NSInteger maximumInputNumberOfChannels API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Returns the largest number of audio output channels available for the current route */
-@property (readonly) NSInteger maximumOutputNumberOfChannels NS_AVAILABLE_IOS(7_0);
+@property (readonly) NSInteger maximumOutputNumberOfChannels API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* A value defined over the range [0.0, 1.0], with 0.0 corresponding to the lowest analog
 gain setting and 1.0 corresponding to the highest analog gain setting.  Attempting to set values
@@ -498,15 +550,15 @@
 gain setting for the input source.  Note that some audio accessories, such as USB devices, may
 not have a default value.  This property is only valid if inputGainSettable
 is true.  Note: inputGain is key-value observable */
-- (BOOL)setInputGain:(float)gain error:(NSError **)outError NS_AVAILABLE_IOS(6_0) __WATCHOS_PROHIBITED;
-@property (readonly) float inputGain NS_AVAILABLE_IOS(6_0) __WATCHOS_PROHIBITED; /* value in range [0.0, 1.0] */
+- (BOOL)setInputGain:(float)gain error:(NSError **)outError API_AVAILABLE(ios(6.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
+@property (readonly) float inputGain API_AVAILABLE(ios(6.0), tvos(9.0)) API_PROHIBITED(macos, watchos); /* value in range [0.0, 1.0] */
 
 /* True when audio input gain is available.  Some input ports may not provide the ability to set the
 input gain, so check this value before attempting to set input gain. */
-@property (readonly, getter=isInputGainSettable) BOOL inputGainSettable NS_AVAILABLE_IOS(6_0) __WATCHOS_PROHIBITED;
+@property (readonly, getter=isInputGainSettable) BOOL inputGainSettable API_AVAILABLE(ios(6.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* True if input hardware is available. */
-@property (readonly, getter=isInputAvailable) BOOL inputAvailable NS_AVAILABLE_IOS(6_0);
+@property (readonly, getter=isInputAvailable) BOOL inputAvailable API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* DataSource methods are for use with routes that support input or output data source selection.
 If the attached accessory supports data source selection, the data source properties/methods provide for discovery and 
@@ -515,51 +567,51 @@
 routed ports. */
 
 /* Key-value observable. */
-@property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *inputDataSources NS_AVAILABLE_IOS(6_0);
+@property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *inputDataSources API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Get and set the currently selected data source.  Will be nil if no data sources are available.
 Setting a nil value will clear the data source preference. */
-@property (readonly, nullable) AVAudioSessionDataSourceDescription *inputDataSource NS_AVAILABLE_IOS(6_0);
-- (BOOL)setInputDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError NS_AVAILABLE_IOS(6_0) __WATCHOS_PROHIBITED;
+@property (readonly, nullable) AVAudioSessionDataSourceDescription *inputDataSource API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+- (BOOL)setInputDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError API_AVAILABLE(ios(6.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* Key-value observable. */
-@property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *outputDataSources NS_AVAILABLE_IOS(6_0);
+@property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *outputDataSources API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Get and set currently selected data source.  Will be nil if no data sources are available. 
 Setting a nil value will clear the data source preference. */
-@property (readonly, nullable) AVAudioSessionDataSourceDescription *outputDataSource NS_AVAILABLE_IOS(6_0);
-- (BOOL)setOutputDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError NS_AVAILABLE_IOS(6_0) __WATCHOS_PROHIBITED;
+@property (readonly, nullable) AVAudioSessionDataSourceDescription *outputDataSource API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+- (BOOL)setOutputDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError API_AVAILABLE(ios(6.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* Current values for hardware properties.  Note that most of these properties have corresponding methods 
 for getting and setting preferred values.  Input- and output-specific properties will generate an error if they are 
 queried if the audio session category does not support them.  Each of these will return 0 (or 0.0) if there is an error.  */
 
 /* The current hardware sample rate */
-@property (readonly) double sampleRate NS_AVAILABLE_IOS(6_0);
+@property (readonly) double sampleRate API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* The current number of hardware input channels. Is key-value observable */
-@property (readonly) NSInteger inputNumberOfChannels NS_AVAILABLE_IOS(6_0);
+@property (readonly) NSInteger inputNumberOfChannels API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* The current number of hardware output channels. Is key-value observable */
-@property (readonly) NSInteger outputNumberOfChannels NS_AVAILABLE_IOS(6_0);
+@property (readonly) NSInteger outputNumberOfChannels API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* The current output volume. Is key-value observable */
-@property (readonly) float outputVolume NS_AVAILABLE_IOS(6_0); /* value in range [0.0, 1.0] */
+@property (readonly) float outputVolume API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* value in range [0.0, 1.0] */
 
 /* The current hardware input latency in seconds. */
-@property (readonly) NSTimeInterval inputLatency NS_AVAILABLE_IOS(6_0);
+@property (readonly) NSTimeInterval inputLatency API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* The current hardware output latency in seconds. */
-@property (readonly) NSTimeInterval outputLatency NS_AVAILABLE_IOS(6_0);
+@property (readonly) NSTimeInterval outputLatency API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* The current hardware IO buffer duration in seconds. */
-@property (readonly) NSTimeInterval IOBufferDuration NS_AVAILABLE_IOS(6_0);
+@property (readonly) NSTimeInterval IOBufferDuration API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Set inIOType to AVAudioSessionIOTypeAggregated if your app uses AVAudioSessionCategoryPlayAndRecord
  and requires input and output audio to be presented in the same realtime I/O callback. See the AVAudioSessionIOType
  documentation for more details.
  */
-- (BOOL)setAggregatedIOPreference:(AVAudioSessionIOType)inIOType error:(NSError **)outError API_AVAILABLE(ios(10.0)) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+- (BOOL)setAggregatedIOPreference:(AVAudioSessionIOType)inIOType error:(NSError **)outError API_AVAILABLE(ios(10.0)) API_PROHIBITED(macos, tvos, watchos);
 
 @end
 
@@ -572,22 +624,22 @@
  In cases where the interruption is a consequence of the application being suspended, the info dictionary will contain
  AVAudioSessionInterruptionWasSuspendedKey, with the boolean value set to true.
  */
-AVF_EXPORT NSString *const AVAudioSessionInterruptionNotification NS_AVAILABLE_IOS(6_0);
+AVF_EXPORT NSNotificationName const AVAudioSessionInterruptionNotification API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Registered listeners will be notified when a route change has occurred.  Check the notification's userInfo dictionary for the
  route change reason and for a description of the previous audio route.
  */
-AVF_EXPORT NSString *const AVAudioSessionRouteChangeNotification NS_AVAILABLE_IOS(6_0);
+AVF_EXPORT NSNotificationName const AVAudioSessionRouteChangeNotification API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Registered listeners will be notified if the media server is killed.  In the event that the server is killed,
  take appropriate steps to handle requests that come in before the server resets.  See Technical Q&A QA1749.
  */
-AVF_EXPORT NSString *const AVAudioSessionMediaServicesWereLostNotification NS_AVAILABLE_IOS(7_0);
+AVF_EXPORT NSNotificationName const AVAudioSessionMediaServicesWereLostNotification API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Registered listeners will be notified when the media server restarts.  In the event that the server restarts,
  take appropriate steps to re-initialize any audio objects used by your application.  See Technical Q&A QA1749.
  */
-AVF_EXPORT NSString *const AVAudioSessionMediaServicesWereResetNotification NS_AVAILABLE_IOS(6_0);
+AVF_EXPORT NSNotificationName const AVAudioSessionMediaServicesWereResetNotification API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Registered listeners that are currently in the foreground and have active audio sessions will be notified 
  when primary audio from other applications starts and stops.  Check the notification's userInfo dictionary 
@@ -595,16 +647,16 @@
  Foreground applications may use this notification as a hint to enable or disable audio that is secondary
  to the functionality of the application. For more information, see the related property secondaryAudioShouldBeSilencedHint.
 */
-AVF_EXPORT NSString *const AVAudioSessionSilenceSecondaryAudioHintNotification NS_AVAILABLE_IOS(8_0);
+AVF_EXPORT NSNotificationName const AVAudioSessionSilenceSecondaryAudioHintNotification API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 #pragma mark -- Keys for NSNotification userInfo dictionaries --
 
 /* keys for AVAudioSessionInterruptionNotification */
 /* Value is an NSNumber representing an AVAudioSessionInterruptionType */
-AVF_EXPORT NSString *const AVAudioSessionInterruptionTypeKey NS_AVAILABLE_IOS(6_0);
+AVF_EXPORT NSString *const AVAudioSessionInterruptionTypeKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Only present for end interruption events.  Value is of type AVAudioSessionInterruptionOptions.*/
-AVF_EXPORT NSString *const AVAudioSessionInterruptionOptionKey NS_AVAILABLE_IOS(6_0);
+AVF_EXPORT NSString *const AVAudioSessionInterruptionOptionKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Only present in begin interruption events, where the interruption is a direct result of the application being suspended
 	by the operating sytem. Value is a boolean NSNumber, where a true value indicates that the interruption is the result
@@ -614,39 +666,39 @@
 	being suspended. When the app starts running again, it will receive the notification that its session has been deactivated
 	by the system. Note that the notification is necessarily delayed in time, due to the fact that the application was suspended
 	at the time the session was deactivated by the system and the notification can only be delivered once the app is running again. */
-AVF_EXPORT NSString *const AVAudioSessionInterruptionWasSuspendedKey NS_AVAILABLE_IOS(10_3);
+AVF_EXPORT NSString *const AVAudioSessionInterruptionWasSuspendedKey API_AVAILABLE(ios(10.3), watchos(2.3), tvos(10.3)) API_PROHIBITED(macos);
 
 /* keys for AVAudioSessionRouteChangeNotification */
 /* value is an NSNumber representing an AVAudioSessionRouteChangeReason */
-AVF_EXPORT NSString *const AVAudioSessionRouteChangeReasonKey NS_AVAILABLE_IOS(6_0);
+AVF_EXPORT NSString *const AVAudioSessionRouteChangeReasonKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 /* value is AVAudioSessionRouteDescription * */
-AVF_EXPORT NSString *const AVAudioSessionRouteChangePreviousRouteKey NS_AVAILABLE_IOS(6_0);
+AVF_EXPORT NSString *const AVAudioSessionRouteChangePreviousRouteKey API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* keys for AVAudioSessionSilenceSecondaryAudioHintNotification */
 /* value is an NSNumber representing an AVAudioSessionSilenceSecondaryAudioHintType */
-AVF_EXPORT NSString *const AVAudioSessionSilenceSecondaryAudioHintTypeKey NS_AVAILABLE_IOS(8_0);
+AVF_EXPORT NSString *const AVAudioSessionSilenceSecondaryAudioHintTypeKey API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 #pragma mark -- Values for the category property --
 
 /*  Use this category for background sounds such as rain, car engine noise, etc.  
  Mixes with other music. */
-AVF_EXPORT NSString *const AVAudioSessionCategoryAmbient;
+AVF_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryAmbient API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /*  Use this category for background sounds.  Other music will stop playing. */
-AVF_EXPORT NSString *const AVAudioSessionCategorySoloAmbient;
+AVF_EXPORT AVAudioSessionCategory const AVAudioSessionCategorySoloAmbient API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Use this category for music tracks.*/
-AVF_EXPORT NSString *const AVAudioSessionCategoryPlayback;
+AVF_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryPlayback API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /*  Use this category when recording audio. */
-AVF_EXPORT NSString *const AVAudioSessionCategoryRecord;
+AVF_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryRecord API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /*  Use this category when recording and playing back audio. */
-AVF_EXPORT NSString *const AVAudioSessionCategoryPlayAndRecord;
+AVF_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryPlayAndRecord API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /*  Use this category when using a hardware codec or signal processor while
  not playing or recording audio. */
-AVF_EXPORT NSString *const AVAudioSessionCategoryAudioProcessing NS_DEPRECATED_IOS(3_0, 10_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryAudioProcessing API_DEPRECATED("No longer supported", ios(3.0, 10.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos);
 
 /*  Use this category to customize the usage of available audio accessories and built-in audio hardware.
  For example, this category provides an application with the ability to use an available USB output 
@@ -661,7 +713,7 @@
 	and AVAudioSessionPortBuiltInSpeaker.  
  Note that AVAudioSessionPortBuiltInSpeaker is only allowed to be used when there are no other eligible 
  outputs connected.  */
-AVF_EXPORT NSString *const AVAudioSessionCategoryMultiRoute NS_AVAILABLE_IOS(6_0);
+AVF_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryMultiRoute API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 #pragma mark -- Values for the mode property --
 
@@ -671,85 +723,91 @@
  */
 
 /* The default mode */
-AVF_EXPORT NSString *const AVAudioSessionModeDefault NS_AVAILABLE_IOS(5_0);
+AVF_EXPORT AVAudioSessionMode const AVAudioSessionModeDefault API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Only valid with AVAudioSessionCategoryPlayAndRecord.  Appropriate for Voice over IP
 (VoIP) applications.  Reduces the number of allowable audio routes to be only those
 that are appropriate for VoIP applications and may engage appropriate system-supplied
 signal processing.  Has the side effect of setting AVAudioSessionCategoryOptionAllowBluetooth */
-AVF_EXPORT NSString *const AVAudioSessionModeVoiceChat NS_AVAILABLE_IOS(5_0);
+AVF_EXPORT AVAudioSessionMode const AVAudioSessionModeVoiceChat API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Set by Game Kit on behalf of an application that uses a GKVoiceChat object; valid
  only with the AVAudioSessionCategoryPlayAndRecord category.
  Do not set this mode directly. If you need similar behavior and are not using
  a GKVoiceChat object, use AVAudioSessionModeVoiceChat instead. */
-AVF_EXPORT NSString *const AVAudioSessionModeGameChat NS_AVAILABLE_IOS(5_0);
+AVF_EXPORT AVAudioSessionMode const AVAudioSessionModeGameChat API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Only valid with AVAudioSessionCategoryPlayAndRecord or AVAudioSessionCategoryRecord.
  Modifies the audio routing options and may engage appropriate system-supplied signal processing. */
-AVF_EXPORT NSString *const AVAudioSessionModeVideoRecording NS_AVAILABLE_IOS(5_0);
+AVF_EXPORT AVAudioSessionMode const AVAudioSessionModeVideoRecording API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Appropriate for applications that wish to minimize the effect of system-supplied signal
 processing for input and/or output audio signals. */
-AVF_EXPORT NSString *const AVAudioSessionModeMeasurement NS_AVAILABLE_IOS(5_0);
+AVF_EXPORT AVAudioSessionMode const AVAudioSessionModeMeasurement API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Engages appropriate output signal processing for movie playback scenarios.  Currently
 only applied during playback over built-in speaker. */
-AVF_EXPORT NSString *const AVAudioSessionModeMoviePlayback NS_AVAILABLE_IOS(6_0);
+AVF_EXPORT AVAudioSessionMode const AVAudioSessionModeMoviePlayback API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Only valid with kAudioSessionCategory_PlayAndRecord. Reduces the number of allowable audio
 routes to be only those that are appropriate for video chat applications. May engage appropriate
 system-supplied signal processing.  Has the side effect of setting
 AVAudioSessionCategoryOptionAllowBluetooth and AVAudioSessionCategoryOptionDefaultToSpeaker. */
-AVF_EXPORT NSString *const AVAudioSessionModeVideoChat NS_AVAILABLE_IOS(7_0);
+AVF_EXPORT AVAudioSessionMode const AVAudioSessionModeVideoChat API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Appropriate for applications which play spoken audio and wish to be paused (via audio session interruption) rather than ducked
 if another app (such as a navigation app) plays a spoken audio prompt.  Examples of apps that would use this are podcast players and
 audio books.  For more information, see the related category option AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers. */
-AVF_EXPORT NSString *const AVAudioSessionModeSpokenAudio NS_AVAILABLE_IOS(9_0);
+AVF_EXPORT AVAudioSessionMode const AVAudioSessionModeSpokenAudio API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+
+/* Appropriate for applications which play audio using text to speech. Setting this mode allows for different routing behaviors when
+connected to certain audio devices such as CarPlay. An example of an app that would use this mode is a turn by turn navigation app that
+plays short prompts to the user. Typically, these same types of applications would also configure their session to use
+AVAudioSessionCategoryOptionDuckOthers and AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers */
+AVF_EXPORT AVAudioSessionMode const AVAudioSessionModeVoicePrompt API_AVAILABLE(ios(12.0), watchos(5.0), tvos(12.0)) API_PROHIBITED(macos);
 
 #pragma mark -- constants for port types --
 
 /* input port types */
-AVF_EXPORT NSString *const AVAudioSessionPortLineIn       NS_AVAILABLE_IOS(6_0); /* Line level input on a dock connector */
-AVF_EXPORT NSString *const AVAudioSessionPortBuiltInMic   NS_AVAILABLE_IOS(6_0); /* Built-in microphone on an iOS device */
-AVF_EXPORT NSString *const AVAudioSessionPortHeadsetMic   NS_AVAILABLE_IOS(6_0); /* Microphone on a wired headset.  Headset refers to an
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortLineIn       API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Line level input on a dock connector */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortBuiltInMic   API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Built-in microphone on an iOS device */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortHeadsetMic   API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Microphone on a wired headset.  Headset refers to an
 																				   accessory that has headphone outputs paired with a
 																				   microphone. */
 
 /* output port types */
-AVF_EXPORT NSString *const AVAudioSessionPortLineOut          NS_AVAILABLE_IOS(6_0); /* Line level output on a dock connector */
-AVF_EXPORT NSString *const AVAudioSessionPortHeadphones       NS_AVAILABLE_IOS(6_0); /* Headphone or headset output */
-AVF_EXPORT NSString *const AVAudioSessionPortBluetoothA2DP    NS_AVAILABLE_IOS(6_0); /* Output on a Bluetooth A2DP device */
-AVF_EXPORT NSString *const AVAudioSessionPortBuiltInReceiver  NS_AVAILABLE_IOS(6_0); /* The speaker you hold to your ear when on a phone call */
-AVF_EXPORT NSString *const AVAudioSessionPortBuiltInSpeaker   NS_AVAILABLE_IOS(6_0); /* Built-in speaker on an iOS device */
-AVF_EXPORT NSString *const AVAudioSessionPortHDMI             NS_AVAILABLE_IOS(6_0); /* Output via High-Definition Multimedia Interface */
-AVF_EXPORT NSString *const AVAudioSessionPortAirPlay          NS_AVAILABLE_IOS(6_0); /* Output on a remote Air Play device */
-AVF_EXPORT NSString *const AVAudioSessionPortBluetoothLE	  NS_AVAILABLE_IOS(7_0); /* Output on a Bluetooth Low Energy device */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortLineOut          API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Line level output on a dock connector */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortHeadphones       API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Headphone or headset output */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortBluetoothA2DP    API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Output on a Bluetooth A2DP device */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortBuiltInReceiver  API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* The speaker you hold to your ear when on a phone call */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortBuiltInSpeaker   API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Built-in speaker on an iOS device */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortHDMI             API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Output via High-Definition Multimedia Interface */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortAirPlay          API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Output on a remote Air Play device */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortBluetoothLE	  API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Output on a Bluetooth Low Energy device */
 
 /* port types that refer to either input or output */
-AVF_EXPORT NSString *const AVAudioSessionPortBluetoothHFP NS_AVAILABLE_IOS(6_0); /* Input or output on a Bluetooth Hands-Free Profile device */
-AVF_EXPORT NSString *const AVAudioSessionPortUSBAudio     NS_AVAILABLE_IOS(6_0); /* Input or output on a Universal Serial Bus device */
-AVF_EXPORT NSString *const AVAudioSessionPortCarAudio     NS_AVAILABLE_IOS(7_0); /* Input or output via Car Audio */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortBluetoothHFP API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Input or output on a Bluetooth Hands-Free Profile device */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortUSBAudio     API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Input or output on a Universal Serial Bus device */
+AVF_EXPORT AVAudioSessionPort const AVAudioSessionPortCarAudio     API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos); /* Input or output via Car Audio */
 
 #pragma mark -- constants for data source locations, orientations, polar patterns, and channel roles --
 
 /* The following represent the location of a data source on an iOS device. */
-AVF_EXPORT NSString *const AVAudioSessionLocationUpper					NS_AVAILABLE_IOS(7_0);
-AVF_EXPORT NSString *const AVAudioSessionLocationLower					NS_AVAILABLE_IOS(7_0);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionLocationUpper					API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionLocationLower					API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* The following represent the orientation or directionality of a data source on an iOS device. */
-AVF_EXPORT NSString *const AVAudioSessionOrientationTop					NS_AVAILABLE_IOS(7_0);
-AVF_EXPORT NSString *const AVAudioSessionOrientationBottom				NS_AVAILABLE_IOS(7_0);
-AVF_EXPORT NSString *const AVAudioSessionOrientationFront				NS_AVAILABLE_IOS(7_0);
-AVF_EXPORT NSString *const AVAudioSessionOrientationBack				NS_AVAILABLE_IOS(7_0);
-AVF_EXPORT NSString *const AVAudioSessionOrientationLeft				NS_AVAILABLE_IOS(8_0);
-AVF_EXPORT NSString *const AVAudioSessionOrientationRight				NS_AVAILABLE_IOS(8_0);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationTop					API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationBottom				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationFront				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationBack				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationLeft				API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationRight				API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* The following represent the possible polar patterns for a data source on an iOS device. */
-AVF_EXPORT NSString *const AVAudioSessionPolarPatternOmnidirectional	NS_AVAILABLE_IOS(7_0);
-AVF_EXPORT NSString *const AVAudioSessionPolarPatternCardioid			NS_AVAILABLE_IOS(7_0);
-AVF_EXPORT NSString *const AVAudioSessionPolarPatternSubcardioid		NS_AVAILABLE_IOS(7_0);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionPolarPatternOmnidirectional	API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionPolarPatternCardioid			API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+AVF_EXPORT AVAudioSessionLocation const AVAudioSessionPolarPatternSubcardioid		API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 #pragma mark -- helper class interfaces --
 
@@ -758,33 +816,33 @@
  AudioQueues, AURemoteIO and AUVoiceIO instances can be assigned to communicate with specific 
  hardware channels by setting an array of <port UID, channel index> pairs.
  */
-NS_CLASS_AVAILABLE(NA, 6_0)
+OS_EXPORT API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos)
 @interface AVAudioSessionChannelDescription : NSObject {
 @private
 	void *_impl;
 }
 
-@property(readonly) NSString *			channelName;
-@property(readonly) NSString *			owningPortUID;  /* the unique identifier (UID) for the channel's owning port */
-@property(readonly) NSUInteger			channelNumber;  /* the index of this channel in its owning port's array of channels */
-@property(readonly) AudioChannelLabel	channelLabel;	/* description of the physical location of this channel.   */
+@property(readonly) NSString *			channelName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
+@property(readonly) NSString *			owningPortUID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);  /* the unique identifier (UID) for the channel's owning port */
+@property(readonly) NSUInteger			channelNumber API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);  /* the index of this channel in its owning port's array of channels */
+@property(readonly) AudioChannelLabel	channelLabel API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);	/* description of the physical location of this channel.   */
 
 @end
 
-NS_CLASS_AVAILABLE(NA, 6_0)
+OS_EXPORT API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos)
 @interface AVAudioSessionPortDescription : NSObject {
 @private
 	void *_impl;
 }
 
 /* Value is one of the AVAudioSessionPort constants declared above. */
-@property (readonly) NSString *portType;
+@property (readonly) AVAudioSessionPort portType API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* A descriptive name for the port */
-@property (readonly) NSString *portName;
+@property (readonly) NSString *portName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* A system-assigned unique identifier for the port */
-@property (readonly) NSString *UID;
+@property (readonly) NSString *UID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* This property's value will be true if the associated hardware port has built-in processing for two-way 
  voice communication. Applications that use their own proprietary voice processing algorithms should use 
@@ -792,77 +850,77 @@
  I/O unit (subtype kAudioUnitSubType_VoiceProcessingIO), the system will automatically manage this for the 
  application. In particular, ports of type AVAudioSessionPortBluetoothHFP and AVAudioSessionPortCarAudio
  often have hardware voice processing. */
-@property (readonly) BOOL hasHardwareVoiceCallProcessing API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
+@property (readonly) BOOL hasHardwareVoiceCallProcessing API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_PROHIBITED(macos);
 
-@property (readonly, nullable) NSArray<AVAudioSessionChannelDescription *> *channels;
+@property (readonly, nullable) NSArray<AVAudioSessionChannelDescription *> *channels API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Will be nil if there are no selectable data sources. */
-@property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *dataSources NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
+@property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *dataSources API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* Will be nil if there are no selectable data sources. In all other cases, this
  property reflects the currently selected data source.*/
-@property (readonly, nullable) AVAudioSessionDataSourceDescription *selectedDataSource NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
+@property (readonly, nullable) AVAudioSessionDataSourceDescription *selectedDataSource API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* This property reflects the application's preferred data source for the Port.
  Will be nil if there are no selectable data sources or if no preference has been set.*/
-@property (readonly, nullable) AVAudioSessionDataSourceDescription *preferredDataSource NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
+@property (readonly, nullable) AVAudioSessionDataSourceDescription *preferredDataSource API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* Select the preferred data source for this port. The input dataSource parameter must be one of the dataSources exposed by 
 the dataSources property. Setting a nil value will clear the preference.
 Note: if the port is part of the active audio route, changing the data source will likely
 result in a route reconfiguration.  If the port is not part of the active route, selecting a new data source will
 not result in an immediate route reconfiguration.  Use AVAudioSession's setPreferredInput:error: method to activate the port. */
-- (BOOL)setPreferredDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
+- (BOOL)setPreferredDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 @end
 
-NS_CLASS_AVAILABLE(NA, 6_0)
+OS_EXPORT API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos)
 @interface AVAudioSessionRouteDescription : NSObject {
 @private
 	void *_impl;
 }
 
-@property (readonly) NSArray<AVAudioSessionPortDescription *> *inputs;
+@property (readonly) NSArray<AVAudioSessionPortDescription *> *inputs API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
-@property (readonly) NSArray<AVAudioSessionPortDescription *> *outputs;
+@property (readonly) NSArray<AVAudioSessionPortDescription *> *outputs API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 @end
 
-NS_CLASS_AVAILABLE(NA, 6_0)
+OS_EXPORT API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos)
 @interface AVAudioSessionDataSourceDescription : NSObject {
 @private
 	void *_impl;
 }
 
 /* system-assigned ID for the data source */
-@property (readonly) NSNumber *dataSourceID;
+@property (readonly) NSNumber *dataSourceID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* human-readable name for the data source */
-@property (readonly) NSString *dataSourceName;
+@property (readonly) NSString *dataSourceName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Location and orientation can be used to distinguish between multiple data sources belonging to a single port.  For example, in the case of a port of type AVAudioSessionPortBuiltInMic, one can
    use these properties to differentiate between an upper/front-facing microphone and a lower/bottom-facing microphone. */
 
 /* Describes the general location of a data source. Will be nil for data sources for which the location is not known. */
-@property (readonly, nullable) NSString *location NS_AVAILABLE_IOS(7_0);
+@property (readonly, nullable) AVAudioSessionLocation location API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
 /* Describes the orientation of a data source.  Will be nil for data sources for which the orientation is not known. */
-@property (readonly, nullable) NSString *orientation NS_AVAILABLE_IOS(7_0);
+@property (readonly, nullable) AVAudioSessionOrientation orientation API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_PROHIBITED(macos);
 
-/* Array of one or more NSStrings describing the supported polar patterns for a data source.  Will be nil for data sources that have no selectable patterns. */
-@property (readonly, nullable) NSArray<NSString *> *supportedPolarPatterns NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
+/* Array of one or more AVAudioSessionPolarPatterns describing the supported polar patterns for a data source.  Will be nil for data sources that have no selectable patterns. */
+@property (readonly, nullable) NSArray<AVAudioSessionPolarPattern> *supportedPolarPatterns API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* Describes the currently selected polar pattern.  Will be nil for data sources that have no selectable patterns. */
-@property (readonly, nullable) NSString *selectedPolarPattern NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
+@property (readonly, nullable) AVAudioSessionPolarPattern selectedPolarPattern API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* Describes the preferred polar pattern.  Will be nil for data sources that have no selectable patterns or if no preference has been set. */
-@property (readonly, nullable) NSString *preferredPolarPattern NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
+@property (readonly, nullable) AVAudioSessionPolarPattern preferredPolarPattern API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 /* Select the desired polar pattern from the set of available patterns. Setting a nil value will clear the preference.
    Note: if the owning port and data source are part of the active audio route,
    changing the polar pattern will likely result in a route reconfiguration. If the owning port and data source are not part of the active route,
    selecting a polar pattern will not result in an immediate route reconfiguration.  Use AVAudioSession's setPreferredInput:error: method
    to activate the port. Use setPreferredDataSource:error: to active the data source on the port. */
-- (BOOL)setPreferredPolarPattern:(nullable NSString *)pattern error:(NSError **)outError NS_AVAILABLE_IOS(7_0) __WATCHOS_PROHIBITED;
+- (BOOL)setPreferredPolarPattern:(nullable AVAudioSessionPolarPattern)pattern error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_PROHIBITED(macos, watchos);
 
 @end
 
@@ -877,39 +935,40 @@
  name:        AVAudioSessionInterruptionNotification
  object:      [AVAudioSession sharedInstance]];
  */
-@property (assign, nullable) id<AVAudioSessionDelegate> delegate NS_DEPRECATED_IOS(4_0, 6_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+@property (assign, nullable) id<AVAudioSessionDelegate> delegate API_DEPRECATED("No longer supported", ios(4.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos);
 
 /* AVAudioSession is a singleton. Use +sharedInstance instead of -init */
-- (instancetype)init NS_DEPRECATED_IOS(3_0, 10_0) __WATCHOS_PROHIBITED;
+- (instancetype)init API_DEPRECATED_WITH_REPLACEMENT("+sharedInstance", ios(3.0, 10.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos);
 
-- (BOOL)setActive:(BOOL)active withFlags:(NSInteger)flags error:(NSError **)outError NS_DEPRECATED_IOS(4_0, 6_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+- (BOOL)setActive:(BOOL)active withFlags:(NSInteger)flags error:(NSError **)outError API_DEPRECATED_WITH_REPLACEMENT("-setActive:withOptions:error:", ios(4.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos);
 
-@property (readonly) BOOL inputIsAvailable NS_DEPRECATED_IOS(3_0, 6_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED; /* is input hardware available or not? */
+//isInputAvailable
+@property (readonly) BOOL inputIsAvailable API_DEPRECATED_WITH_REPLACEMENT("isInputAvailable", ios(3.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos); /* is input hardware available or not? */
 
 /* deprecated.  Use the corresponding properties without "Hardware" in their names. */
-@property (readonly) double currentHardwareSampleRate NS_DEPRECATED_IOS(3_0, 6_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
-@property (readonly) NSInteger currentHardwareInputNumberOfChannels NS_DEPRECATED_IOS(3_0, 6_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
-@property (readonly) NSInteger currentHardwareOutputNumberOfChannels NS_DEPRECATED_IOS(3_0, 6_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
-- (BOOL)setPreferredHardwareSampleRate:(double)sampleRate error:(NSError **)outError NS_DEPRECATED_IOS(3_0, 6_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
-@property (readonly) double preferredHardwareSampleRate NS_DEPRECATED_IOS(3_0, 6_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+@property (readonly) double currentHardwareSampleRate API_DEPRECATED_WITH_REPLACEMENT("sampleRate", ios(3.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos);
+@property (readonly) NSInteger currentHardwareInputNumberOfChannels API_DEPRECATED_WITH_REPLACEMENT("inputNumberOfChannels", ios(3.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos);
+@property (readonly) NSInteger currentHardwareOutputNumberOfChannels API_DEPRECATED_WITH_REPLACEMENT("outputNumberOfChannels", ios(3.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos);
+- (BOOL)setPreferredHardwareSampleRate:(double)sampleRate error:(NSError **)outError API_DEPRECATED_WITH_REPLACEMENT("setPreferredSampleRate:error:", ios(3.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos);
+@property (readonly) double preferredHardwareSampleRate API_DEPRECATED_WITH_REPLACEMENT("preferredSampleRate", ios(3.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos);
 
 @end
 
 #pragma mark -- AVAudioSessionDelegate protocol --
 /* The AVAudioSessionDelegate protocol is deprecated. Instead you should register for notifications. */
-__TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_DEPRECATED("No longer supported", ios(3.0, 6.0)) API_PROHIBITED(macos, tvos, watchos)
 @protocol AVAudioSessionDelegate <NSObject>
 @optional
 
-- (void)beginInterruption; /* something has caused your audio session to be interrupted */
+- (void)beginInterruption API_DEPRECATED("No longer supported", ios(3.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos); /* something has caused your audio session to be interrupted */
 
 /* the interruption is over */
-- (void)endInterruptionWithFlags:(NSUInteger)flags NS_AVAILABLE_IOS(4_0); /* Currently the only flag is AVAudioSessionInterruptionFlags_ShouldResume. */
+- (void)endInterruptionWithFlags:(NSUInteger)flags API_DEPRECATED("No longer supported", ios(4.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos); /* Currently the only flag is AVAudioSessionInterruptionFlags_ShouldResume. */
 
-- (void)endInterruption; /* endInterruptionWithFlags: will be called instead if implemented. */
+- (void)endInterruption API_DEPRECATED("No longer supported", ios(3.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos); /* endInterruptionWithFlags: will be called instead if implemented. */
 
 /* notification for input become available or unavailable */
-- (void)inputIsAvailableChanged:(BOOL)isInputAvailable;
+- (void)inputIsAvailableChanged:(BOOL)isInputAvailable API_DEPRECATED("No longer supported", ios(3.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos);
 
 @end
 
@@ -918,15 +977,21 @@
 /* Deprecated in iOS 6.0.  Use AVAudioSessionInterruptionOptions instead.
  Flags passed to you when endInterruptionWithFlags: is called on the delegate */
 enum {
-	AVAudioSessionInterruptionFlags_ShouldResume = 1
-} NS_DEPRECATED_IOS(4_0, 6_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+	AVAudioSessionInterruptionFlags_ShouldResume API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionInterruptionOptions", ios(4.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos) = 1
+};
 
 /* Deprecated in iOS 6.0.  Use AVAudioSessionSetActiveOptions instead.
  flags for use when calling setActive:withFlags:error: */
 enum {
-	AVAudioSessionSetActiveFlags_NotifyOthersOnDeactivation = 1
-} NS_DEPRECATED_IOS(4_0, 6_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+	AVAudioSessionSetActiveFlags_NotifyOthersOnDeactivation API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionSetActiveOptions", ios(4.0, 6.0)) API_PROHIBITED(watchos, tvos) API_UNAVAILABLE(macos) = 1
+};
 
-#endif // ! TARGET_OS_OSX
+enum {
+	AVAudioSessionErrorInsufficientPriority API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionErrorCodeInsufficientPriority", ios(7.0, 12.0)) API_UNAVAILABLE(macos) = AVAudioSessionErrorCodeInsufficientPriority
+};
 
 NS_ASSUME_NONNULL_END
+
+#elif defined(__OBJC__) && TARGET_OS_OSX
+#import <AVFAudio/AVAudioSession_i386.h>
+#endif // __OBJC2__
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSettings.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSettings.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSettings.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSettings.h	2018-05-30 21:11:17.000000000 -0700
@@ -24,7 +24,7 @@
 AVF_EXPORT NSString *const AVLinearPCMIsBigEndianKey;					/* value is a BOOL */
 AVF_EXPORT NSString *const AVLinearPCMIsFloatKey;						/* value is a BOOL */
 
-AVF_EXPORT NSString *const AVLinearPCMIsNonInterleaved                  NS_AVAILABLE(10_7, 4_0);   /* value is a BOOL */
+AVF_EXPORT NSString *const AVLinearPCMIsNonInterleaved                  API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));   /* value is a BOOL */
 #define AVLinearPCMIsNonInterleavedKey AVLinearPCMIsNonInterleaved
 
 /* audio file type key */
@@ -32,33 +32,33 @@
 
 /* encoder property keys */
 AVF_EXPORT NSString *const AVEncoderAudioQualityKey;					/* value is an integer from enum AVAudioQuality */
-AVF_EXPORT NSString *const AVEncoderAudioQualityForVBRKey               NS_AVAILABLE(10_9, 7_0); /* value is an integer from enum AVAudioQuality. only relevant for AVAudioBitRateStrategy_Variable */
+AVF_EXPORT NSString *const AVEncoderAudioQualityForVBRKey               API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0)); /* value is an integer from enum AVAudioQuality. only relevant for AVAudioBitRateStrategy_Variable */
 
 	/* only one of AVEncoderBitRateKey and AVEncoderBitRatePerChannelKey should be provided. */
 AVF_EXPORT NSString *const AVEncoderBitRateKey;           				/* value is an integer. */
-AVF_EXPORT NSString *const AVEncoderBitRatePerChannelKey                NS_AVAILABLE(10_7, 4_0); /* value is an integer */
-AVF_EXPORT NSString *const AVEncoderBitRateStrategyKey                  NS_AVAILABLE(10_9, 7_0); /* value is an AVAudioBitRateStrategy constant. see below. */
+AVF_EXPORT NSString *const AVEncoderBitRatePerChannelKey                API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0)); /* value is an integer */
+AVF_EXPORT NSString *const AVEncoderBitRateStrategyKey                  API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0)); /* value is an AVAudioBitRateStrategy constant. see below. */
 AVF_EXPORT NSString *const AVEncoderBitDepthHintKey;					/* value is an integer from 8 to 32 */
 
 /* sample rate converter property keys */
-AVF_EXPORT NSString *const AVSampleRateConverterAlgorithmKey NS_AVAILABLE(10_9, 7_0); /* value is an AVSampleRateConverterAlgorithm constant. see below. */
+AVF_EXPORT NSString *const AVSampleRateConverterAlgorithmKey API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0)); /* value is an AVSampleRateConverterAlgorithm constant. see below. */
 AVF_EXPORT NSString *const AVSampleRateConverterAudioQualityKey;		/* value is an integer from enum AVAudioQuality */
 
 /* channel layout */
-AVF_EXPORT NSString *const AVChannelLayoutKey NS_AVAILABLE(10_7, 4_0);	/* value is an NSData containing an AudioChannelLayout */
+AVF_EXPORT NSString *const AVChannelLayoutKey API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));	/* value is an NSData containing an AudioChannelLayout */
 
 
 /* property values */
 
 /* values for AVEncoderBitRateStrategyKey */
-AVF_EXPORT NSString *const AVAudioBitRateStrategy_Constant              NS_AVAILABLE(10_9, 7_0);
-AVF_EXPORT NSString *const AVAudioBitRateStrategy_LongTermAverage       NS_AVAILABLE(10_9, 7_0);
-AVF_EXPORT NSString *const AVAudioBitRateStrategy_VariableConstrained   NS_AVAILABLE(10_9, 7_0);
-AVF_EXPORT NSString *const AVAudioBitRateStrategy_Variable              NS_AVAILABLE(10_9, 7_0);
+AVF_EXPORT NSString *const AVAudioBitRateStrategy_Constant              API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
+AVF_EXPORT NSString *const AVAudioBitRateStrategy_LongTermAverage       API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
+AVF_EXPORT NSString *const AVAudioBitRateStrategy_VariableConstrained   API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
+AVF_EXPORT NSString *const AVAudioBitRateStrategy_Variable              API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
 /* values for AVSampleRateConverterAlgorithmKey */
-AVF_EXPORT NSString *const AVSampleRateConverterAlgorithm_Normal        NS_AVAILABLE(10_9, 7_0);
-AVF_EXPORT NSString *const AVSampleRateConverterAlgorithm_Mastering     NS_AVAILABLE(10_9, 7_0);
+AVF_EXPORT NSString *const AVSampleRateConverterAlgorithm_Normal        API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
+AVF_EXPORT NSString *const AVSampleRateConverterAlgorithm_Mastering     API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 AVF_EXPORT NSString *const AVSampleRateConverterAlgorithm_MinimumPhase  API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 
 typedef NS_ENUM(NSInteger, AVAudioQuality) {
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTime.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTime.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTime.h	2018-04-25 16:52:20.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTime.h	2018-05-31 01:39:32.000000000 -0700
@@ -30,7 +30,7 @@
 	least not be cluttered by ugly multiplications and divisions by the host clock frequency.
 */
 
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioTime : NSObject {
 @private
 	AudioTimeStamp _ats;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnit.h	2018-01-16 19:10:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnit.h	2018-05-31 01:40:55.000000000 -0700
@@ -14,7 +14,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#if __OBJC2__
+#ifdef __OBJC2__
 @class AUAudioUnit;
 #endif // __OBJC2__
 
@@ -24,7 +24,7 @@
         An AVAudioUnit is an AVAudioNode implemented by an audio unit. Depending on the type of
         the audio unit, audio is processed either in real-time or non real-time.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnit : AVAudioNode
 
 #if AVAUDIOUNIT_HAVE_AUDIOUNIT
@@ -47,7 +47,7 @@
 		AVAudioUnitGenerator, AVAudioUnitMIDIInstrument, or AVAudioUnitTimeEffect), selected
 		according to the component's type.
 */
-+ (void)instantiateWithComponentDescription:(AudioComponentDescription)audioComponentDescription options:(AudioComponentInstantiationOptions)options completionHandler:(void (^)(__kindof AVAudioUnit * __nullable audioUnit, NSError * __nullable error))completionHandler NS_AVAILABLE(10_11, 9_0);
++ (void)instantiateWithComponentDescription:(AudioComponentDescription)audioComponentDescription options:(AudioComponentInstantiationOptions)options completionHandler:(void (^)(__kindof AVAudioUnit * __nullable audioUnit, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0));
 
 /*! @method loadAudioUnitPresetAtURL:error:
     @abstract Load an audio unit preset.
@@ -76,7 +76,7 @@
 */
 @property (nonatomic, readonly) AudioUnit audioUnit;
 
-#if __OBJC2__
+#ifdef __OBJC2__
 /*! @property AUAudioUnit
     @abstract An AUAudioUnit wrapping or underlying the implementation's AudioUnit.
     @discussion
@@ -88,7 +88,7 @@
         engine should be performed directly on the audio unit. These include changing initialization
         state, stream formats, channel layouts or connections to other audio units.
 */
-@property (nonatomic, readonly) AUAudioUnit *AUAudioUnit NS_AVAILABLE(10_11, 9_0);
+@property (nonatomic, readonly) AUAudioUnit *AUAudioUnit API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0));
 #endif // __OBJC2__
 
 /*! @property name
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h	2018-04-25 16:52:20.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h	2018-05-31 01:40:18.000000000 -0700
@@ -16,19 +16,19 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // Standard Audio Unit Types
-AVF_EXPORT NSString * const AVAudioUnitTypeOutput				NS_AVAILABLE(10_10, 9_0);
-AVF_EXPORT NSString * const AVAudioUnitTypeMusicDevice			NS_AVAILABLE(10_10, 9_0);
-AVF_EXPORT NSString * const AVAudioUnitTypeMusicEffect			NS_AVAILABLE(10_10, 9_0);
-AVF_EXPORT NSString * const AVAudioUnitTypeFormatConverter		NS_AVAILABLE(10_10, 9_0);
-AVF_EXPORT NSString * const AVAudioUnitTypeEffect				NS_AVAILABLE(10_10, 9_0);
-AVF_EXPORT NSString * const AVAudioUnitTypeMixer				NS_AVAILABLE(10_10, 9_0);
-AVF_EXPORT NSString * const AVAudioUnitTypePanner				NS_AVAILABLE(10_10, 9_0);
-AVF_EXPORT NSString * const AVAudioUnitTypeGenerator			NS_AVAILABLE(10_10, 9_0);
-AVF_EXPORT NSString * const AVAudioUnitTypeOfflineEffect		NS_AVAILABLE(10_10, 9_0);
-AVF_EXPORT NSString * const AVAudioUnitTypeMIDIProcessor		NS_AVAILABLE(10_10, 9_0);
+AVF_EXPORT NSString * const AVAudioUnitTypeOutput				API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
+AVF_EXPORT NSString * const AVAudioUnitTypeMusicDevice			API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
+AVF_EXPORT NSString * const AVAudioUnitTypeMusicEffect			API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
+AVF_EXPORT NSString * const AVAudioUnitTypeFormatConverter		API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
+AVF_EXPORT NSString * const AVAudioUnitTypeEffect				API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
+AVF_EXPORT NSString * const AVAudioUnitTypeMixer				API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
+AVF_EXPORT NSString * const AVAudioUnitTypePanner				API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
+AVF_EXPORT NSString * const AVAudioUnitTypeGenerator			API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
+AVF_EXPORT NSString * const AVAudioUnitTypeOfflineEffect		API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
+AVF_EXPORT NSString * const AVAudioUnitTypeMIDIProcessor		API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
 
 // Standard Audio Unit Manufacturers
-AVF_EXPORT NSString * const AVAudioUnitManufacturerNameApple	NS_AVAILABLE(10_10, 9_0);
+AVF_EXPORT NSString * const AVAudioUnitManufacturerNameApple	API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
 
 #pragma mark AVAudioUnitComponent
 
@@ -40,7 +40,7 @@
  	 for display.
  */
 
-NS_CLASS_AVAILABLE(10_10, 9_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitComponent : NSObject
 {
 	void *_impl;
@@ -83,7 +83,7 @@
 /*! @property availableArchitectures
 	@abstract NSArray of NSNumbers each of which corresponds to one of the constants in Mach-O Architecture in NSBundle Class Reference
  */
-@property (nonatomic, readonly) NSArray<NSNumber *>		*availableArchitectures NS_AVAILABLE(10_10, NA);
+@property (nonatomic, readonly) NSArray<NSNumber *>		*availableArchitectures API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property sandboxSafe
 	@abstract On OSX, YES if the AudioComponent can be loaded into a sandboxed process otherwise NO.
@@ -111,7 +111,7 @@
 /*! @property userTagNames
 	@abstract User tags represent the tags from the current user.
  */
-@property (copy) NSArray<NSString *>		*userTagNames NS_AVAILABLE(10_10, NA);
+@property (copy) NSArray<NSString *>		*userTagNames API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property allTagNames
 	@abstract represent the tags from the current user and the system tags defined by AudioComponent.
@@ -129,9 +129,9 @@
 	@abstract A URL that will specify the location of an icon file that can be used when presenting UI
  for this audio component.
  */
-@property (nonatomic, readonly, nullable) NSURL		*iconURL NS_AVAILABLE(10_10, NA);
+@property (nonatomic, readonly, nullable) NSURL		*iconURL API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 /*! @property icon
 	@abstract An icon representing the component.
     @discussion
@@ -140,29 +140,29 @@
         
         For components loaded from bundles, the icon will be that of the bundle.
  */
-@property (nonatomic, readonly, nullable) NSImage *icon NS_AVAILABLE(10_11, NA);
+@property (nonatomic, readonly, nullable) NSImage *icon API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*! @property passesAUVal
 	@abstract YES if the AudioComponent has passed the AU validation tests, otherwise NO
  */
-@property (nonatomic, readonly) BOOL		passesAUVal NS_AVAILABLE(10_10, NA);
+@property (nonatomic, readonly) BOOL		passesAUVal API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property hasCustomView
 	@abstract YES if the AudioComponent provides custom view, otherwise NO
  */
-@property (nonatomic, readonly) BOOL		hasCustomView NS_AVAILABLE(10_10, NA);
+@property (nonatomic, readonly) BOOL		hasCustomView API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property configurationDictionary
 	@abstract A NSDictionary that contains information describing the capabilities of the AudioComponent.
 	The specific information depends on the type and the keys are defined in AudioUnitProperties.h
  */
-@property (nonatomic, readonly) NSDictionary<NSString *, id>		*configurationDictionary NS_AVAILABLE(10_10, NA);
+@property (nonatomic, readonly) NSDictionary<NSString *, id>		*configurationDictionary API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property supportsNumberInputChannels: outputChannels:
 	@abstract returns YES if the AudioComponent supports the input/output channel configuration
  */
-- (BOOL)supportsNumberInputChannels:(NSInteger)numInputChannels outputChannels:(NSInteger)numOutputChannels NS_AVAILABLE(10_10, NA);
+- (BOOL)supportsNumberInputChannels:(NSInteger)numInputChannels outputChannels:(NSInteger)numOutputChannels API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 @end
 
@@ -170,7 +170,7 @@
 #pragma mark AVAudioUnitComponentManager
 
 /* The notification object is an AVAudioUnitComponent object */
-AVF_EXPORT NSString * const AVAudioUnitComponentTagsDidChangeNotification NS_AVAILABLE(10_10, 9_0);
+AVF_EXPORT NSString * const AVAudioUnitComponentTagsDidChangeNotification API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos);
 
 /*!
  @class AVAudioUnitComponentManager
@@ -191,7 +191,7 @@
 			- using an AudioComponentDescription
  */
 
-NS_CLASS_AVAILABLE(10_10, 9_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitComponentManager : NSObject
 {
 	void *_impl;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDelay.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDelay.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDelay.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDelay.h	2018-05-30 21:10:51.000000000 -0700
@@ -18,7 +18,7 @@
         a tape delay.
  
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitDelay : AVAudioUnitEffect
 
 /*! @property delayTime
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h	2018-05-30 21:10:51.000000000 -0700
@@ -38,7 +38,7 @@
     @abstract An AVAudioUnitEffect that implements a multi-stage distortion effect.
  
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitDistortion : AVAudioUnitEffect
 
 /*! @method loadFactoryPreset:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h	2018-03-14 00:33:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h	2018-05-15 12:46:03.000000000 -0700
@@ -81,7 +81,7 @@
         A standalone instance of AVAudioUnitEQFilterParameters cannot be created. Only an instance
         vended out by a source object (e.g. AVAudioUnitEQ) can be used.
 */
-NS_CLASS_AVAILABLE(10_10, 8_0)
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioUnitEQFilterParameters : NSObject {
 @private
 	void *_impl;
@@ -135,7 +135,7 @@
     @abstract An AVAudioUnitEffect that implements a Multi-Band Equalizer.
  
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitEQ : AVAudioUnitEffect
 
 /*! @method initWithNumberOfBands:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEffect.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEffect.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEffect.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEffect.h	2018-05-30 21:10:51.000000000 -0700
@@ -21,7 +21,7 @@
     example of an effect unit.
  
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitEffect : AVAudioUnit
 
 #if AVAUDIOUNIT_HAVE_AUDIOUNIT
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitGenerator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitGenerator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitGenerator.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitGenerator.h	2018-05-30 21:10:51.000000000 -0700
@@ -18,7 +18,7 @@
     A generator will have no audio input, but will just produce audio output.
     A tone generator is an example of this. 
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitGenerator : AVAudioUnit <AVAudioMixing>
 
 #if AVAUDIOUNIT_HAVE_AUDIOUNIT
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h	2018-04-27 19:25:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitMIDIInstrument.h	2018-05-31 01:40:01.000000000 -0700
@@ -26,7 +26,7 @@
     This base class represents audio units of type kAudioUnitType_MusicDevice or kAudioUnitType_RemoteInstrument. This can be used in a chain
     that processes realtime input (live) and has general concept of music events i.e. notes.
  */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitMIDIInstrument : AVAudioUnit AVAudioUnitMIDIInstrument_MixingConformance
 
 #if AVAUDIOUNIT_HAVE_AUDIOUNIT
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h	2018-05-30 21:10:51.000000000 -0700
@@ -33,7 +33,7 @@
         the original signal using the wetDryMix parameter.
  
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitReverb : AVAudioUnitEffect
 
 /*! @method loadFactoryPreset:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitSampler.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitSampler.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitSampler.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitSampler.h	2018-05-30 21:10:51.000000000 -0700
@@ -19,7 +19,7 @@
 
     The output is a single stereo bus. 
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitSampler : AVAudioUnitMIDIInstrument
 
 /*! @method loadSoundBankInstrumentAtURL:program:bankMSB:bankLSB:error:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimeEffect.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimeEffect.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimeEffect.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimeEffect.h	2018-05-30 21:10:51.000000000 -0700
@@ -17,7 +17,7 @@
     unit is an example of a time effect unit.
  
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitTimeEffect : AVAudioUnit
 
 #if AVAUDIOUNIT_HAVE_AUDIOUNIT
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimePitch.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimePitch.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimePitch.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitTimePitch.h	2018-05-30 21:10:51.000000000 -0700
@@ -15,7 +15,7 @@
         In this time effect, the playback rate and pitch parameters function independently of each other
  
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitTimePitch : AVAudioUnitTimeEffect
 
 /*! @property rate
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitVarispeed.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitVarispeed.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitVarispeed.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitVarispeed.h	2018-05-30 21:10:51.000000000 -0700
@@ -12,7 +12,7 @@
 /*! @class AVAudioUnitVarispeed
     @abstract an AVAudioUnitTimeEffect that can be used to control the playback rate 
 */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVAudioUnitVarispeed : AVAudioUnitTimeEffect
 
 /*! @property rate
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVMIDIPlayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVMIDIPlayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVMIDIPlayer.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVMIDIPlayer.h	2018-05-30 21:10:51.000000000 -0700
@@ -19,7 +19,7 @@
 /*! @class AVMIDIPlayer
 	@abstract A player for music file formats (MIDI, iMelody).
  */
-NS_CLASS_AVAILABLE(10_10, 8_0) __WATCHOS_PROHIBITED
+OS_EXPORT API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_PROHIBITED(watchos)
 @interface AVMIDIPlayer : NSObject {
 @protected
 	void *_impl;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2018-04-25 16:40:35.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2018-05-31 01:40:18.000000000 -0700
@@ -9,6 +9,8 @@
 #import <AVFoundation/AVBase.h>
 #import <Foundation/Foundation.h>
 
+#ifdef __OBJC2__
+
 @class AVAudioSessionChannelDescription;
 
 NS_ASSUME_NONNULL_BEGIN
@@ -16,23 +18,23 @@
 typedef NS_ENUM(NSInteger, AVSpeechBoundary) {
     AVSpeechBoundaryImmediate,
     AVSpeechBoundaryWord
-} NS_ENUM_AVAILABLE_IOS(7_0);
+} NS_ENUM_AVAILABLE(10_14, 7_0);
 
 typedef NS_ENUM(NSInteger, AVSpeechSynthesisVoiceQuality) {
     AVSpeechSynthesisVoiceQualityDefault = 1,
     AVSpeechSynthesisVoiceQualityEnhanced
-} NS_ENUM_AVAILABLE_IOS(9_0);
+} NS_ENUM_AVAILABLE(10_14, 9_0);
 
-AVF_EXPORT const float AVSpeechUtteranceMinimumSpeechRate NS_AVAILABLE_IOS(7_0);
-AVF_EXPORT const float AVSpeechUtteranceMaximumSpeechRate NS_AVAILABLE_IOS(7_0);
-AVF_EXPORT const float AVSpeechUtteranceDefaultSpeechRate NS_AVAILABLE_IOS(7_0);
+AVF_EXPORT const float AVSpeechUtteranceMinimumSpeechRate API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
+AVF_EXPORT const float AVSpeechUtteranceMaximumSpeechRate API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
+AVF_EXPORT const float AVSpeechUtteranceDefaultSpeechRate API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
 
 // Use the Alex identifier with voiceWithIdentifier:. If the voice is present on the system,
 // an AVSpeechSynthesisVoice will be returned. Alex is en-US only.
-AVF_EXPORT NSString *const AVSpeechSynthesisVoiceIdentifierAlex NS_AVAILABLE_IOS(9_0);
+AVF_EXPORT NSString *const AVSpeechSynthesisVoiceIdentifierAlex API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0), macos(10.14));
 
 //NSString, containing International Phonetic Alphabet (IPA) symbols. Controls pronunciation of a certain word or phrase, e.g. a proper name.
-AVF_EXPORT NSString *const AVSpeechSynthesisIPANotationAttribute API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
+AVF_EXPORT NSString *const AVSpeechSynthesisIPANotationAttribute API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macos(10.14));
 
 @protocol AVSpeechSynthesizerDelegate;
 
@@ -45,7 +47,7 @@
  Retrieve a voice by specifying the language code your text should be spoken in, or by using voiceWithIdentifier
  for a known voice identifier.
  */
-NS_CLASS_AVAILABLE_IOS(7_0)
+NS_CLASS_AVAILABLE(10_14, 7_0)
 @interface AVSpeechSynthesisVoice : NSObject<NSSecureCoding>
 
 + (NSArray<AVSpeechSynthesisVoice *> *)speechVoices;
@@ -74,12 +76,12 @@
  Passing in an invalid identifier will return nil.
  Returns nil if the identifier is valid, but the voice is not available on device (i.e. not yet downloaded by the user).
  */
-+ (nullable AVSpeechSynthesisVoice *)voiceWithIdentifier:(NSString *)identifier NS_AVAILABLE_IOS(9_0);
++ (nullable AVSpeechSynthesisVoice *)voiceWithIdentifier:(NSString *)identifier API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0), macos(10.14));
 
 @property(nonatomic, readonly) NSString *language;
-@property(nonatomic, readonly) NSString *identifier NS_AVAILABLE_IOS(9_0);
-@property(nonatomic, readonly) NSString *name NS_AVAILABLE_IOS(9_0);
-@property(nonatomic, readonly) AVSpeechSynthesisVoiceQuality quality NS_AVAILABLE_IOS(9_0);
+@property(nonatomic, readonly) NSString *identifier API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0), macos(10.14));
+@property(nonatomic, readonly) NSString *name API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0), macos(10.14));
+@property(nonatomic, readonly) AVSpeechSynthesisVoiceQuality quality API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0), macos(10.14));
 
 @end
 
@@ -91,20 +93,20 @@
  @discussion
  To start speaking, specify the AVSpeechSynthesisVoice and the string to be spoken, then optionally change the rate, pitch or volume if desired.
  */
-NS_CLASS_AVAILABLE_IOS(7_0)
+NS_CLASS_AVAILABLE(10_14, 7_0)
 @interface AVSpeechUtterance : NSObject<NSCopying, NSSecureCoding>
 
 + (instancetype)speechUtteranceWithString:(NSString *)string;
-+ (instancetype)speechUtteranceWithAttributedString:(NSAttributedString *)string API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
++ (instancetype)speechUtteranceWithAttributedString:(NSAttributedString *)string API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macos(10.14));
 
 - (instancetype)initWithString:(NSString *)string;
-- (instancetype)initWithAttributedString:(NSAttributedString *)string API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
+- (instancetype)initWithAttributedString:(NSAttributedString *)string API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macos(10.14));
 
 /* If no voice is specified, the system's default will be used. */
 @property(nonatomic, retain, nullable) AVSpeechSynthesisVoice *voice;
 
 @property(nonatomic, readonly) NSString *speechString;
-@property(nonatomic, readonly) NSAttributedString *attributedSpeechString API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
+@property(nonatomic, readonly) NSAttributedString *attributedSpeechString API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macos(10.14));
 
 /* Setting these values after a speech utterance has been enqueued will have no effect. */
 
@@ -126,7 +128,7 @@
  @discussion
  Create an instance of AVSpeechSynthesizer to start generating synthesized speech by using AVSpeechUtterance objects.
  */
-NS_CLASS_AVAILABLE_IOS(7_0)
+NS_CLASS_AVAILABLE(10_14, 7_0)
 @interface AVSpeechSynthesizer : NSObject
 
 @property(nonatomic, weak, nullable) id<AVSpeechSynthesizerDelegate> delegate;
@@ -148,7 +150,7 @@
 // Specify the audio channels to be used for synthesized speech as described by the channel descriptions in AVAudioSession's current route.
 // Speech audio will be replicated to each specified channel.
 // Default is nil, which implies system defaults.
-@property(nonatomic, retain, nullable) NSArray<AVAudioSessionChannelDescription *> *outputChannels API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
+@property(nonatomic, retain, nullable) NSArray<AVAudioSessionChannelDescription *> *outputChannels API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macos(10.14));
 
 @end
 
@@ -160,14 +162,16 @@
 @protocol AVSpeechSynthesizerDelegate <NSObject>
 
 @optional
-- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer didStartSpeechUtterance:(AVSpeechUtterance *)utterance;
-- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer didFinishSpeechUtterance:(AVSpeechUtterance *)utterance;
-- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer didPauseSpeechUtterance:(AVSpeechUtterance *)utterance;
-- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer didContinueSpeechUtterance:(AVSpeechUtterance *)utterance;
-- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer didCancelSpeechUtterance:(AVSpeechUtterance *)utterance;
+- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer didStartSpeechUtterance:(AVSpeechUtterance *)utterance API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
+- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer didFinishSpeechUtterance:(AVSpeechUtterance *)utterance API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
+- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer didPauseSpeechUtterance:(AVSpeechUtterance *)utterance API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
+- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer didContinueSpeechUtterance:(AVSpeechUtterance *)utterance API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
+- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer didCancelSpeechUtterance:(AVSpeechUtterance *)utterance API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
 
-- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer willSpeakRangeOfSpeechString:(NSRange)characterRange utterance:(AVSpeechUtterance *)utterance;
+- (void)speechSynthesizer:(AVSpeechSynthesizer *)synthesizer willSpeakRangeOfSpeechString:(NSRange)characterRange utterance:(AVSpeechUtterance *)utterance API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
 @end
 
 NS_ASSUME_NONNULL_END
 
+#endif // __OBJC2__
+

```