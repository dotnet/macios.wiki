#CoreAudio.framework
https://github.com/xamarin/xamarin-macios/pull/9325

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h	2020-02-29 02:22:46.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h	2020-06-09 03:04:53.000000000 -0400
@@ -956,6 +956,10 @@
                         A CFString that contains the UID for the AudioClockDevice that is currently
                         serving as the master time base of the device. The caller is responsible
                         for releasing the returned CFObject.
+	@constant		kAudioDevicePropertyIOThreadOSWorkgroup
+						An os_workgroup_t that represents the thread workgroup the AudioDevice's
+						IO thread belongs to. The caller is responsible for releasing the returned
+						object.
 */
 CF_ENUM(AudioObjectPropertySelector)
 {
@@ -972,7 +976,8 @@
     kAudioDevicePropertyStreamConfiguration             = 'slay',
     kAudioDevicePropertyIOProcStreamUsage               = 'suse',
     kAudioDevicePropertyActualSampleRate                = 'asrt',
-    kAudioDevicePropertyClockDevice                     = 'apcd'
+    kAudioDevicePropertyClockDevice                     = 'apcd',
+    kAudioDevicePropertyIOThreadOSWorkgroup				= 'oswg'
 };
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h	2020-02-29 02:22:46.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h	2020-06-09 03:04:53.000000000 -0400
@@ -651,7 +651,7 @@
                         their clock domain as well.
     @constant       kAudioDevicePropertyDeviceIsAlive
                         A UInt32 where a value of 1 means the device is ready and available and 0
-                        means the device is usable and will most likely go away shortly.
+                        means the device is unusable and will most likely go away shortly.
     @constant       kAudioDevicePropertyDeviceIsRunning
                         A UInt32 where a value of 0 means the AudioDevice is not performing IO and
                         a value of 1 means that it is. Note that the device can be running even if

```