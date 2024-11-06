#CoreAudio.framework

``` diff
diff -ruN /Applications/Xcode_16.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h /Applications/Xcode_16.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h
--- /Applications/Xcode_16.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h	2024-10-01 23:59:04
+++ /Applications/Xcode_16.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h	2024-10-31 00:51:58
@@ -1963,10 +1963,6 @@
                         A UInt32 where a value of 0 indicates that the process is not running any
                         IO or there is not any active output streams, and a value of 1 indicates that
                         the process is running IO and there is at least one active output stream.
-    @constant       kAudioProcessPropertyIsMuted
-                        A UInt32 where a value of 0 indicates that the process is playing audio
-                        through its selected audio devices and a value of 1 indicates that a process
-                        is currently muted by an audio tap.
 */
 CF_ENUM(AudioObjectPropertySelector)
 {

```