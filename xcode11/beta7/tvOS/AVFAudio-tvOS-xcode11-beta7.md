#AVFAudio.framework

``` diff
diff -ruN /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h
--- /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2019-08-27 14:45:47.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2019-08-05 01:09:37.000000000 -0400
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
diff -ruN /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h
--- /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h	2019-08-27 14:45:47.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEnvironmentNode.h	2019-08-06 21:03:46.000000000 -0400
@@ -41,7 +41,7 @@
     AVAudioEnvironmentDistanceAttenuationModelExponential   = 1,
     AVAudioEnvironmentDistanceAttenuationModelInverse       = 2,
     AVAudioEnvironmentDistanceAttenuationModelLinear        = 3
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 /*! @class AVAudioEnvironmentDistanceAttenuationParameters
diff -ruN /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h
--- /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h	2019-08-27 14:45:47.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h	2019-08-06 20:56:12.000000000 -0400
@@ -34,7 +34,7 @@
 	AVAudioPCMFormatFloat64 = 2,
 	AVAudioPCMFormatInt16 = 3,
 	AVAudioPCMFormatInt32 = 4
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 /*! @class AVAudioFormat
diff -ruN /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h
--- /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2019-08-27 14:45:47.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2019-08-06 21:03:47.000000000 -0400
@@ -159,7 +159,7 @@
     AVAudio3DMixingRenderingAlgorithmStereoPassThrough      = 5,
     AVAudio3DMixingRenderingAlgorithmHRTFHQ                 = 6,
     AVAudio3DMixingRenderingAlgorithmAuto   API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos)     = 7
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 /*! @enum AVAudio3DMixingSourceMode
diff -ruN /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h
--- /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2019-08-27 14:45:47.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2019-08-06 21:08:01.000000000 -0400
@@ -309,7 +309,7 @@
 
 typedef NS_ENUM(NSInteger, AVMusicTrackLoopCount) {
 	AVMusicTrackLoopCountForever		= -1
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 /*!	@property numberOfLoops
 	@abstract The number of times that the track's loop will repeat
diff -ruN /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h
--- /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h	2019-08-27 14:45:47.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitDistortion.h	2019-08-06 21:03:47.000000000 -0400
@@ -32,7 +32,7 @@
     AVAudioUnitDistortionPresetSpeechGoldenPi          = 19,
     AVAudioUnitDistortionPresetSpeechRadioTower        = 20,
     AVAudioUnitDistortionPresetSpeechWaves             = 21
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 /*! @class AVAudioUnitDistortion
     @abstract An AVAudioUnitEffect that implements a multi-stage distortion effect.
diff -ruN /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h
--- /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h	2019-08-27 14:45:47.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitEQ.h	2019-08-06 21:05:32.000000000 -0400
@@ -72,7 +72,7 @@
     AVAudioUnitEQFilterTypeHighShelf         = 8,
     AVAudioUnitEQFilterTypeResonantLowShelf  = 9,
     AVAudioUnitEQFilterTypeResonantHighShelf = 10,
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 /*! @class AVAudioUnitEQFilterParameters
diff -ruN /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h
--- /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h	2019-08-27 14:45:47.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitReverb.h	2019-08-06 21:03:47.000000000 -0400
@@ -23,7 +23,7 @@
     AVAudioUnitReverbPresetMediumHall2     = 10,
     AVAudioUnitReverbPresetMediumHall3     = 11,
     AVAudioUnitReverbPresetLargeHall2      = 12
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 /*! @class AVAudioUnitReverb
     @abstract an AVAudioUnitEffect that implements a reverb
diff -ruN /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h
--- /tmp/82911-25323/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2019-08-27 14:45:47.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2019-08-08 04:09:16.000000000 -0400
@@ -17,18 +17,18 @@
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
 
 extern const float AVSpeechUtteranceMinimumSpeechRate API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));
 extern const float AVSpeechUtteranceMaximumSpeechRate API_AVAILABLE(ios(7.0), watchos(1.0), tvos(7.0), macos(10.14));

```