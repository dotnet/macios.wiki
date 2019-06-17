#AVFAudio.framework

``` diff
diff -ruN /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h
--- /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2019-06-14 02:39:36.000000000 -0400
@@ -107,7 +107,7 @@
 	AVAudioConverterInputStatus_HaveData    = 0,
 	AVAudioConverterInputStatus_NoDataNow   = 1,
 	AVAudioConverterInputStatus_EndOfStream = 2
-}  API_AVAILABLE(macos(10.11), ios(9.0));
+}  NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*! @enum AVAudioConverterOutputStatus
     @abstract These values are returned from convertToBuffer:error:withInputFromBlock:
@@ -129,7 +129,7 @@
 	AVAudioConverterOutputStatus_InputRanDry       = 1,
 	AVAudioConverterOutputStatus_EndOfStream       = 2,
 	AVAudioConverterOutputStatus_Error             = 3
-}  API_AVAILABLE(macos(10.11), ios(9.0));
+}  NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*! @typedef AVAudioConverterInputBlock
     @abstract A block which will be called by convertToBuffer:error:withInputFromBlock: to get input data as needed. 
diff -ruN /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h
--- /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h	2019-06-14 02:37:59.000000000 -0400
@@ -41,7 +41,7 @@
     AVAudioEnvironmentDistanceAttenuationModelExponential   = 1,
     AVAudioEnvironmentDistanceAttenuationModelInverse       = 2,
     AVAudioEnvironmentDistanceAttenuationModelLinear        = 3
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 /*! @class AVAudioEnvironmentDistanceAttenuationParameters
diff -ruN /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h
--- /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h	2019-06-14 04:57:12.000000000 -0400
@@ -34,7 +34,7 @@
 	AVAudioPCMFormatFloat64 = 2,
 	AVAudioPCMFormatInt16 = 3,
 	AVAudioPCMFormatInt32 = 4
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 /*! @class AVAudioFormat
diff -ruN /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h
--- /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2019-06-14 02:38:00.000000000 -0400
@@ -159,7 +159,7 @@
     AVAudio3DMixingRenderingAlgorithmStereoPassThrough      = 5,
     AVAudio3DMixingRenderingAlgorithmHRTFHQ                 = 6,
     AVAudio3DMixingRenderingAlgorithmAuto   API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos)     = 7
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 /*! @enum AVAudio3DMixingSourceMode
diff -ruN /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h
--- /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2019-06-13 23:52:28.000000000 -0400
@@ -307,7 +307,7 @@
 
 typedef NS_ENUM(NSInteger, AVMusicTrackLoopCount) {
 	AVMusicTrackLoopCountForever		= -1
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 /*!	@property numberOfLoops
 	@abstract The number of times that the track's loop will repeat
diff -ruN /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSourceNode.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSourceNode.h
--- /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSourceNode.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSourceNode.h	2019-06-14 04:57:12.000000000 -0400
@@ -70,12 +70,12 @@
  */
 - (instancetype)initWithRenderBlock:(AVAudioSourceNodeRenderBlock)block NS_DESIGNATED_INITIALIZER;
 
-/*! @method initWithRenderBlock:format:
+/*! @method initWithFormat:renderBlock:
     @abstract Create a node with a render block.
-    @param block
-        The block to supply audio data to the output.
     @param format
         The format of the PCM audio data that will be supplied by the block.
+    @param block
+        The block to supply audio data to the output.
     @discussion
         The block can be called on realtime or non-realtime threads depending on the engine’s
         operating mode and it is the client's responsibility to handle it in a thread-safe manner.
@@ -86,7 +86,7 @@
         AVAudioSourceNode supports different audio formats for the block and output, but only
         Linear PCM conversions are supported (sample rate, bit depth, interleaving).
  */
-- (instancetype)initWithRenderBlock:(AVAudioSourceNodeRenderBlock)block format:(AVAudioFormat*)format NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithFormat:(AVAudioFormat*)format renderBlock:(AVAudioSourceNodeRenderBlock)block NS_DESIGNATED_INITIALIZER;
 
 @end
 
diff -ruN /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h
--- /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h	2019-06-13 23:50:56.000000000 -0400
@@ -32,7 +32,7 @@
     AVAudioUnitDistortionPresetSpeechGoldenPi          = 19,
     AVAudioUnitDistortionPresetSpeechRadioTower        = 20,
     AVAudioUnitDistortionPresetSpeechWaves             = 21
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 /*! @class AVAudioUnitDistortion
     @abstract An AVAudioUnitEffect that implements a multi-stage distortion effect.
diff -ruN /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h
--- /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h	2019-06-13 23:52:29.000000000 -0400
@@ -72,7 +72,7 @@
     AVAudioUnitEQFilterTypeHighShelf         = 8,
     AVAudioUnitEQFilterTypeResonantLowShelf  = 9,
     AVAudioUnitEQFilterTypeResonantHighShelf = 10,
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 /*! @class AVAudioUnitEQFilterParameters
diff -ruN /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h
--- /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h	2019-06-13 23:50:56.000000000 -0400
@@ -23,7 +23,7 @@
     AVAudioUnitReverbPresetMediumHall2     = 10,
     AVAudioUnitReverbPresetMediumHall3     = 11,
     AVAudioUnitReverbPresetLargeHall2      = 12
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 /*! @class AVAudioUnitReverb
     @abstract an AVAudioUnitEffect that implements a reverb
diff -ruN /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h
--- /tmp/67513-15552/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2019-06-17 14:07:58.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2019-06-14 04:57:12.000000000 -0400
@@ -18,18 +18,18 @@
 typedef NS_ENUM(NSInteger, AVSpeechBoundary) {
     AVSpeechBoundaryImmediate,
     AVSpeechBoundaryWord
-} API_AVAILABLE(macos(10.14), ios(7.0));
+} NS_ENUM_AVAILABLE(10_14, 7_0);
 
 typedef NS_ENUM(NSInteger, AVSpeechSynthesisVoiceQuality) {
     AVSpeechSynthesisVoiceQualityDefault = 1,
     AVSpeechSynthesisVoiceQualityEnhanced
-} API_AVAILABLE(macos(10.14), ios(9.0));
+} NS_ENUM_AVAILABLE(10_14, 9_0);
 
 typedef NS_ENUM(NSInteger, AVSpeechSynthesisVoiceGender) {
     AVSpeechSynthesisVoiceGenderUnspecified,
     AVSpeechSynthesisVoiceGenderMale,
     AVSpeechSynthesisVoiceGenderFemale
-} API_AVAILABLE(macos(10.15), ios(13.0));
+} NS_ENUM_AVAILABLE(10_15, 13_0);
 
 AVF_EXPORT const float AVSpeechUtteranceMinimumSpeechRate API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
 AVF_EXPORT const float AVSpeechUtteranceMaximumSpeechRate API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));

```