#CoreAudio.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h	2020-08-13 09:32:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioDriverPlugIn.h	2020-06-05 21:07:23.000000000 -0400
@@ -44,6 +44,8 @@
 {
 #endif
 
+#pragma GCC visibility push(hidden)
+
 //==================================================================================================
 #pragma mark    Types
 
@@ -347,6 +349,8 @@
 
 //==================================================================================================
 
+#pragma GCC visibility pop
+
 #if defined(__cplusplus)
 }
 #endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h	2020-08-13 13:17:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardware.h	2020-08-10 13:40:45.000000000 -0400
@@ -956,10 +956,6 @@
                         A CFString that contains the UID for the AudioClockDevice that is currently
                         serving as the master time base of the device. The caller is responsible
                         for releasing the returned CFObject.
-	@constant		kAudioDevicePropertyIOThreadOSWorkgroup
-						An os_workgroup_t that represents the thread workgroup the AudioDevice's
-						IO thread belongs to. The caller is responsible for releasing the returned
-						object.
 */
 CF_ENUM(AudioObjectPropertySelector)
 {
@@ -976,8 +972,7 @@
     kAudioDevicePropertyStreamConfiguration             = 'slay',
     kAudioDevicePropertyIOProcStreamUsage               = 'suse',
     kAudioDevicePropertyActualSampleRate                = 'asrt',
-    kAudioDevicePropertyClockDevice                     = 'apcd',
-    kAudioDevicePropertyIOThreadOSWorkgroup				= 'oswg'
+    kAudioDevicePropertyClockDevice                     = 'apcd'
 };
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h	2020-08-13 09:32:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudio.framework/Headers/AudioHardwareBase.h	2020-06-05 21:07:23.000000000 -0400
@@ -651,7 +651,7 @@
                         their clock domain as well.
     @constant       kAudioDevicePropertyDeviceIsAlive
                         A UInt32 where a value of 1 means the device is ready and available and 0
-                        means the device is unusable and will most likely go away shortly.
+                        means the device is usable and will most likely go away shortly.
     @constant       kAudioDevicePropertyDeviceIsRunning
                         A UInt32 where a value of 0 means the AudioDevice is not performing IO and
                         a value of 1 means that it is. Note that the device can be running even if

```