#AudioToolbox.framework

``` diff
diff -ruN /tmp/22092-5719/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /tmp/22092-5719/AudioToolbox.framework/Headers/AUComponent.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2019-07-25 17:55:26.000000000 -0400
@@ -66,7 +66,7 @@
 
 CF_ASSUME_NONNULL_BEGIN
 
-#define AU_SUPPORT_INTERAPP_AUDIO (TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC)
+#define AU_SUPPORT_INTERAPP_AUDIO (TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST)
 
 #define INTERAPP_AUDIO_DEPRECATED API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(7.0, 13.0), watchos(2.0, 6.0), tvos(9.0, 13.0))
 
@@ -405,7 +405,7 @@
 CF_ENUM(UInt32) {
 	kAudioUnitSubType_TimePitch				= 'tmpt'
 };
-#elif !TARGET_OS_UIKITFORMAC
+#elif !TARGET_OS_MACCATALYST
 /*!
 	@enum			Apple converter audio unit sub types (iOS only)
 	@constant		kAudioUnitSubType_AUiPodTime
@@ -477,7 +477,7 @@
 	kAudioUnitSubType_Delay					= 'dely',
 	kAudioUnitSubType_SampleDelay			= 'sdly',
 	kAudioUnitSubType_NBandEQ				= 'nbeq',
-#if !TARGET_OS_UIKITFORMAC
+#if !TARGET_OS_MACCATALYST
     kAudioUnitSubType_Reverb2               = 'rvb2'
 #endif
 };
@@ -511,7 +511,7 @@
 	kAudioUnitSubType_NetSend				= 'nsnd',
 	kAudioUnitSubType_RogerBeep				= 'rogr'
 };
-#elif !TARGET_OS_UIKITFORMAC
+#elif !TARGET_OS_MACCATALYST
 /*!
 	@enum			Apple effect audio unit sub types (iOS only)
 	@constant		kAudioUnitSubType_AUiPodEQ
diff -ruN /tmp/22092-5719/AudioToolbox.framework/Headers/AudioQueue.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h
--- /tmp/22092-5719/AudioToolbox.framework/Headers/AudioQueue.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h	2019-07-25 17:47:34.000000000 -0400
@@ -290,7 +290,7 @@
     kAudioQueueTimePitchAlgorithm_Varispeed     = 'vspd'
 };
 
-#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
 /*!	@enum		Time/Pitch algorithms (iOS only)
     @constant kAudioQueueTimePitchAlgorithm_LowQualityZeroLatency
         Low quality, very inexpensive. Suitable for brief fast-forward/rewind effects,
diff -ruN /tmp/22092-5719/AudioToolbox.framework/Headers/AudioServices.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h
--- /tmp/22092-5719/AudioToolbox.framework/Headers/AudioServices.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h	2019-07-25 17:56:59.000000000 -0400
@@ -20,8 +20,8 @@
 #if !TARGET_OS_IPHONE
     #include <CoreAudio/AudioHardware.h>
     #include <AudioToolbox/AudioHardwareService.h>
-#elif TARGET_OS_IOS && !TARGET_OS_UIKITFORMAC
-    // AudioSession.h is deprecated and unavailable in UIKITFORMAC.
+#elif TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+    // AudioSession.h is deprecated and unavailable in MACCATALYST.
     #include <AudioToolbox/AudioSession.h>
 #endif
 #include <CoreFoundation/CoreFoundation.h>
diff -ruN /tmp/22092-5719/AudioToolbox.framework/Headers/AudioUnitParameters.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h
--- /tmp/22092-5719/AudioToolbox.framework/Headers/AudioUnitParameters.h	2019-07-29 14:47:47.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h	2019-07-25 17:56:54.000000000 -0400
@@ -201,7 +201,7 @@
     // Obstruction is a filter applied to the "direct" part of the sound (so is post reverb send)
     k3DMixerParam_ObstructionAttenuationInDecibels API_AVAILABLE(macos(10.15), ios(13.0), tvos(9.0), watchos(6.0)) = 26,
     
-#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
 		// iPhone specific 3D mixer parameters -- deprecated
 
 		// bus enable : 0.0 or 1.0

```