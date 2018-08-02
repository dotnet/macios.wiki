#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/4559

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2018-07-04 00:47:39.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2018-07-23 09:35:38.000000000 -0400
@@ -748,8 +748,9 @@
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