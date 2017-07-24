#Speech.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTask.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTask.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTask.h	2017-06-27 20:32:54.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Speech.framework/Headers/SFSpeechRecognitionTask.h	2017-07-14 19:53:06.000000000 -0400
@@ -26,7 +26,8 @@
 
 // True if recognition audio input has stopped
 @property (nonatomic, readonly, getter=isFinishing) BOOL finishing;
-// Instructs the task to stop accepting new audio (e.g. stop recording) but complete processing on anything already
+// Instructs the task to stop accepting new audio (e.g. stop recording) but complete processing on audio already buffered.
+// This has no effect on URL-based recognition requests, which effectively buffer the entire file immediately.
 - (void)finish;
 
 // True if recognition has been cancelled

```