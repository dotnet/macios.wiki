#AudioToolbox.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2017-06-10 19:25:01.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2017-06-29 23:32:24.000000000 -0400
@@ -835,7 +835,7 @@
 	@param actionFlags
 		Pointer to action flags.
 	@param timestamp
-		The HAL time at which the input data will be rendered. If there is a sample rate conversion
+		The HAL time at which the input data was captured. If there is a sample rate conversion
 		or time compression/expansion downstream, the sample time will not be valid.
 	@param frameCount
 		The number of sample frames of input available.

```