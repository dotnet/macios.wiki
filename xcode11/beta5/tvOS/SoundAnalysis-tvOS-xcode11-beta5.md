#SoundAnalysis.framework
https://github.com/xamarin/xamarin-macios/pull/6705

``` diff
diff -ruN /tmp/22092-5719/SoundAnalysis.framework/Headers/SNAnalyzer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SoundAnalysis.framework/Headers/SNAnalyzer.h
--- /tmp/22092-5719/SoundAnalysis.framework/Headers/SNAnalyzer.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SoundAnalysis.framework/Headers/SNAnalyzer.h	2019-07-25 17:37:44.000000000 -0400
@@ -54,7 +54,7 @@
  @brief Provides the next buffer for analysis
  @param audioBuffer The buffer containing the audio to be processed
  @param audioFramePosition The frame position of the data in the buffer
- @discussion The framePosition should be a monotonically increasing sample timestamp. If the sample timeline is detected to be non-continuous, the analyzer's internal state may reset to account for the jump. Some types of audio analysis are performed at a fixed block size, which may differ from the buffer sizes provided for analysis. For this reason, an analysis request observer may be called zero times, one time, or many times, depending on the relationship between the input buffer size, current analyzer state, and native analysis block size. Any errors produced during analysis will be provided though the request observers. This method may block as a means of indicating backpressure to the caller. These methods are not safe to call from a realtime audio context but may be called from lower priority threads (i.e. AVAudioEngine tap callback or AudioQueue callback).
+ @discussion The framePosition should be a monotonically increasing sample timestamp. If the sample timeline is detected to be non-continuous, the analyzer's internal state may reset to account for the jump. Some types of audio analysis are performed at a fixed block size, which may differ from the buffer sizes provided for analysis. For this reason, an invocation of analyzeAudioBuffer may cause an analysis request observer to be called zero times, one time, or many times, depending on the relationship between the input buffer size, current analyzer state, and native analysis block size. Any errors produced during analysis will be provided through the request observers. This method may block as a means of indicating backpressure to the caller. These methods are not safe to call from a realtime audio context but may be called from lower priority threads (i.e. AVAudioEngine tap callback or AudioQueue callback).
  */
 - (void)analyzeAudioBuffer:(AVAudioBuffer *)audioBuffer atAudioFramePosition:(AVAudioFramePosition)audioFramePosition;
 
diff -ruN /tmp/22092-5719/SoundAnalysis.framework/Headers/SNError.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SoundAnalysis.framework/Headers/SNError.h
--- /tmp/22092-5719/SoundAnalysis.framework/Headers/SNError.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SoundAnalysis.framework/Headers/SNError.h	2019-07-25 17:52:11.000000000 -0400
@@ -16,5 +16,6 @@
     SNErrorCodeUnknownError = 1,
     SNErrorCodeOperationFailed,
     SNErrorCodeInvalidFormat,
-    SNErrorCodeInvalidModel
+    SNErrorCodeInvalidModel,
+    SNErrorCodeInvalidFile
 };

```