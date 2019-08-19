#CoreAudioTypes.framework

``` diff
diff -ruN /tmp/343-10916/CoreAudioTypes.framework/Headers/AudioSessionTypes.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/AudioSessionTypes.h
--- /tmp/343-10916/CoreAudioTypes.framework/Headers/AudioSessionTypes.h	2019-08-19 19:27:43.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/AudioSessionTypes.h	2019-08-06 20:56:03.000000000 -0400
@@ -19,6 +19,11 @@
 typedef unsigned int AVAudioUInteger;
 #endif
 
+#ifdef __OBJC__
+ // Needed for apinotes.
+@class AVAudioSession;
+#endif
+
 /*!
     @enum    AVAudioSessionErrorCode
     @brief    Error codes returned from the AVAudioSession API.
diff -ruN /tmp/343-10916/CoreAudioTypes.framework/Headers/CoreAudioTypes.apinotes /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioTypes.apinotes
--- /tmp/343-10916/CoreAudioTypes.framework/Headers/CoreAudioTypes.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/CoreAudioTypes.apinotes	2019-07-31 02:27:01.000000000 -0400
@@ -0,0 +1,42 @@
+Name: CoreAudioTypes
+Tags:
+- Name: AVAudioSessionErrorCode
+  SwiftName: AVAudioSession.ErrorCode
+
+SwiftVersions:
+- Version: 4
+  Enumerators:
+  # AVAudioSession Error Codes
+  - Name: AVAudioSessionErrorCodeNone
+    SwiftName: codeNone
+  - Name: AVAudioSessionErrorCodeMediaServicesFailed
+    SwiftName: codeMediaServicesFailed
+  - Name: AVAudioSessionErrorCodeIsBusy
+    SwiftName: codeIsBusy
+  - Name: AVAudioSessionErrorCodeIncompatibleCategory
+    SwiftName: codeIncompatibleCategory
+  - Name: AVAudioSessionErrorCodeCannotInterruptOthers
+    SwiftName: codeCannotInterruptOthers
+  - Name: AVAudioSessionErrorCodeMissingEntitlement
+    SwiftName: codeMissingEntitlement
+  - Name: AVAudioSessionErrorCodeSiriIsRecording
+    SwiftName: codeSiriIsRecording
+  - Name: AVAudioSessionErrorCodeCannotStartPlaying
+    SwiftName: codeCannotStartPlaying
+  - Name: AVAudioSessionErrorCodeCannotStartRecording
+    SwiftName: codeCannotStartRecording
+  - Name: AVAudioSessionErrorCodeBadParam
+    SwiftName: codeBadParam
+  - Name: AVAudioSessionErrorCodeInsufficientPriority
+    SwiftName: insufficientPriority
+  - Name: AVAudioSessionErrorCodeResourceNotAvailable
+    SwiftName: codeResourceNotAvailable
+  - Name: AVAudioSessionErrorCodeUnspecified
+    SwiftName: codeUnspecified
+  - Name: AVAudioSessionErrorCodeExpiredSession
+    SwiftName: codeExpiredSession
+  - Name: AVAudioSessionErrorCodeSessionNotActive
+    SwiftName: codeSessionNotActive
+  Tags:
+  - Name: AVAudioSessionErrorCode
+    SwiftName: AVAudioSessionErrorCode

```