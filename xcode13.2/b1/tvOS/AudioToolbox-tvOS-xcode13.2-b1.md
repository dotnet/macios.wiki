#AudioToolbox.framework

``` diff
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2021-09-10 05:44:13.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2021-10-21 17:40:28.000000000 -0400
@@ -792,7 +792,7 @@
 
     @constant        kAudioUnitProperty_MIDIOutputEventListCallback
 						Scope:                Global
-						Value Type:         block: void (^)(AUEventSampleTime, const struct MIDIEventList *)
+						Value Type:         AUMIDIEventListBlock
 						Access:               write
 
 						The host sets this property on the Audio Unit with the callback set appropriately.
@@ -805,6 +805,7 @@
 						The Audio Unit in the callback provides:
 						    - the AUEventSampleTime that was provided to the audio unit for this particular call of
 						    AudioUnitRender
+						    - the output number to associate this MIDI data with
 						    - a MIDIEventList containing MIDI data. The time stamp values contained within the
 						    MIDIEventPacket in this list are **sample offsets*** from the AudioTimeStamp provided.
 						    This allows MIDI data to be time-stamped with a sample offset that is directly associated
@@ -815,8 +816,10 @@
 						- Set kAudioUnitProperty_MIDIOutputEventListCallback
 						- Initialize the Audio Unit
  
-						Note: kAudioUnitProperty_HostMIDIProtocol can not be changed while the Audio Unit is initialized.
- 
+						Notes:
+							- kAudioUnitProperty_HostMIDIProtocol can not be changed while the Audio Unit is initialized.
+							- The Audio Unit takes ownership of the provided block.
+
 						There is no implied or expected association between the number (or position) of an audio unit's
 						audio or MIDI outputs.
  

```