#AudioToolbox.framework

``` diff
diff -ruN /Applications/Xcode_13.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode_13.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /Applications/Xcode_13.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2021-11-19 10:25:09.000000000 -0500
+++ /Applications/Xcode_13.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2022-01-25 12:55:48.000000000 -0500
@@ -160,6 +160,9 @@
 	@brief		Block to schedule parameter changes.
 	@discussion
 		Not all parameters are rampable; check the parameter's flags.
+		Note: If the parameter is not rampable, a rampDuration of zero will result in an immediate change to
+		the target value, however, if rampDuration is non-zero, the parameter will not change.
+ 
 	@param eventSampleTime
 		The sample time (timestamp->mSampleTime) at which the parameter is to begin changing. When
 		scheduling parameters during the render cycle (e.g. via a render observer) this time can be

```