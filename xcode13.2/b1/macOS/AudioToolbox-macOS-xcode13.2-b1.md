#AudioToolbox.framework

``` diff
diff -ruN /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2021-09-18 08:43:02.000000000 -0400
+++ /Applications/Xcode_13.2.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2021-10-21 17:40:28.000000000 -0400
@@ -816,8 +816,10 @@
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