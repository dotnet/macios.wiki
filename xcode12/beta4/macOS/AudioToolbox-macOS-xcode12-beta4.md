#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/9603

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2020-07-17 06:22:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2020-07-30 08:14:04.000000000 -0400
@@ -332,10 +332,17 @@
 /// The parameter's current value.
 @property (NS_NONATOMIC_IOSONLY) AUValue value;
 
-/// Set the parameter's value, avoiding redundant notifications to the originator.
+///
+/*!	@brief	Set the parameter's value, avoiding redundant notifications to the originator.
+	@discussion
+			Bridged to the v2 function AudioUnitSetParameter.
+*/
 - (void)setValue:(AUValue)value originator:(AUParameterObserverToken __nullable)originator;
 
-/// Convenience for setValue:originator:atHostTime:eventType:
+/*!	@brief	Convenience for setValue:originator:atHostTime:eventType:
+	@discussion
+			Bridged to the v2 function AudioUnitSetParameter.
+*/
 - (void)setValue:(AUValue)value originator:(AUParameterObserverToken __nullable)originator atHostTime:(uint64_t)hostTime;
 
 /*!	@brief	Set the parameter's value, preserving the host time of the gesture that initiated the
@@ -348,6 +355,8 @@
 
 		From an audio playback engine, a host should schedule automated parameter changes through
 		AUAudioUnit's scheduleParameterBlock.
+ 
+		Bridged to the v2 function AudioUnitSetParameter.
 */
 - (void)setValue:(AUValue)value originator:(AUParameterObserverToken __nullable)originator atHostTime:(uint64_t)hostTime eventType:(AUParameterAutomationEventType)eventType API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 

```