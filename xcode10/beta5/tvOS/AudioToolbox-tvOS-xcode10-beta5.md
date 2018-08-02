#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/4559

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2018-07-12 05:48:30.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2018-07-28 01:16:10.000000000 -0400
@@ -807,8 +807,9 @@
 	kAudioUnitErr_Initialized				= -10849,
 	kAudioUnitErr_InvalidOfflineRender		= -10848,
 	kAudioUnitErr_Unauthorized				= -10847,
-    kAudioUnitErr_MIDIOutputBufferFull		= -66753,
-    kAudioComponentErr_InstanceInvalidated  = -66749,
+	kAudioUnitErr_MIDIOutputBufferFull		= -66753,
+	kAudioComponentErr_InstanceTimedOut     = -66754,
+	kAudioComponentErr_InstanceInvalidated  = -66749,
 	kAudioUnitErr_RenderTimeout				= -66745,
 	kAudioUnitErr_ExtensionNotFound			= -66744,
 	kAudioUnitErr_InvalidParameterValue		= -66743,

```