#AVFAudio.framework
https://github.com/xamarin/xamarin-macios/pull/5554

``` diff
diff -ruN /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h
--- /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2019-01-22 13:21:19.000000000 -0500
+++ /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2019-02-01 03:56:02.000000000 -0500
@@ -346,6 +346,32 @@
 };
 
 /*!
+ @enum AVAudioSessionPromptStyle values
+ @abstract
+     The prompt style is a hint to sessions that use AVAudioSessionModeVoicePrompt to modify the type of
+     prompt they play in response to other audio activity on the system, such as Siri or phone calls.
+     Sessions that issue voice prompts are encouraged to pay attention to changes in the prompt style and
+     modify their prompts in response. Apple encourages the use of non-verbal prompts when the Short
+     style is requested.
+ @constant AVAudioSessionPromptStyleNone
+     Indicates that another session is actively using microphone input and would be negatively impacted
+     by having prompts play at that time. For example if Siri is recognizing speech, having navigation or
+     exercise prompts play, could interfere with its ability to accurately recognize the user’s speech.
+     Client sessions should refrain from playing any prompts while the prompt style is None.
+ @constant AVAudioSessionPromptStyleShort
+     Indicates one of three states: Siri is active but not recording, voicemail playback is active, or
+     voice call is active. Short, non-verbal versions of prompts should be used.
+ @constant AVAudioSessionPromptStyleNormal
+     Indicates that normal (long, verbal) versions of prompts may be used.
+ */
+typedef NS_ENUM(NSUInteger, AVAudioSessionPromptStyle)
+{
+    AVAudioSessionPromptStyleNone = 'none',
+    AVAudioSessionPromptStyleShort = 'shrt',
+    AVAudioSessionPromptStyleNormal = 'nrml',
+};
+
+/*!
 	@enum AVAudioSession error codes
 	@abstract   These are the error codes returned from the AVAudioSession API.
 	@constant   AVAudioSessionErrorCodeNone
@@ -511,6 +537,11 @@
    For example, if the session's current category is AVAudioSessionCategoryPlayback, there will be no available inputs.  */
 @property (readonly, nullable) NSArray<AVAudioSessionPortDescription *> *availableInputs API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
+/* The prompt style is a hint to sessions using AVAudioSessionModeVoicePrompt to alter the type of prompts they issue in
+ response to other audio activity on the system, such as Siri and phone calls. This property is key-value observable.
+ */
+@property(readonly) AVAudioSessionPromptStyle promptStyle API_AVAILABLE(ios(12.2), watchos(5.2), tvos(12.2)) API_UNAVAILABLE(macos);
+
 @end
 
 /* AVAudioSessionHardwareConfiguration manages the set of properties that reflect the current state of

```
