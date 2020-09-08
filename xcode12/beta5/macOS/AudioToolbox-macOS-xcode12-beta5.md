#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/9603

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h	2020-07-30 08:14:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h	2020-08-13 13:16:37.000000000 -0400
@@ -659,10 +659,10 @@
 
 	@abstract		Allow received sync messages to start the clock.
 
-	If a clock is slaved to an external transport (e.g. MIDI Time Code), 
-	call this to indicate that the client is ready to start its transport in response
-	to the external transport having started.
-	
+	If a clock is following and being controlled by an external transport
+	(e.g. MIDI Time Code), call this to indicate that the client is ready to
+	start its transport in response to the external transport having started.
+
 	The external time source will set the clock's start position and start
 	the clock.
 						

```