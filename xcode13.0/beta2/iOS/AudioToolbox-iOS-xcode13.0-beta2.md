#AudioToolbox.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h
--- /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h	2021-06-02 12:42:53.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h	2021-06-17 14:31:43.000000000 -0400
@@ -174,7 +174,7 @@
 		kAudioSessionOverrideAudioRoute_None    = 0,
 		kAudioSessionOverrideAudioRoute_Speaker = 'spkr'
 	};
-	
+
 	//==================================================================================================
 #pragma mark    AudioSession reason codes for route change
 	
@@ -375,7 +375,7 @@
 	 The actual IO buffer duration may be different
 	 @constant       kAudioSessionProperty_AudioCategory 
 	 A UInt32 value indicating the audio category for the AudioSession (see constants above).
-	 @constant       kAudioSessionProperty_AudioRouteChange 
+     @constant       kAudioSessionProperty_AudioRouteChange
 	 The value for this property is ONLY provided with the property changed callback. You 
 	 cannot get the value of this property (or set it).
 	 The property changed callback provides a CFDictionaryRef with keyed values:

```