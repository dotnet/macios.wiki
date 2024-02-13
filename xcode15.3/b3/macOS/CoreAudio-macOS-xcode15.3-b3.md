#CoreAudio.framework

``` diff
diff -ruN /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h /Applications/Xcode_15.3.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h
--- /Applications/Xcode_15.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h	2024-01-27 19:47:19
+++ /Applications/Xcode_15.3.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h	2024-02-06 09:50:25
@@ -1948,7 +1948,8 @@
                         responsible for releasing the returned CFObject.
     @constant       kAudioProcessPropertyDevices
                         An array of AudioObjectIDs that represent the devices currently used by the
-                        process for output.
+                        process for input or used by the process for output. The scope will select
+                        the input or output device list.
     @constant       kAudioProcessPropertyIsRunning
                         A UInt32 where a value of 0 indicates that there is not audio IO in progress
                         in the process, and a value of 1 indicates that there is audio IO in progress

```