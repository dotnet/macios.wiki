#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/4559

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2018-06-10 01:11:32.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2018-06-27 00:15:45.000000000 -0400
@@ -14,12 +14,6 @@
 // for AudioObjectID for setDeviceID:error:
 #import <CoreAudio/AudioHardwareBase.h>
 
-#if __has_include(<CoreMIDI/MIDICapabilityInquiry.h>)
-  #import <CoreMIDI/MIDICapabilityInquiry.h>
-#else
-    typedef uint8_t MIDIChannelNumber;
-#endif // __has_include(<CoreMIDI/MIDICapabilityInquiry.h>)
-
 NS_ASSUME_NONNULL_BEGIN
 
 // forward declarations
@@ -29,6 +23,7 @@
 @class AUAudioUnitPreset;
 @class MIDICIProfile;
 @class MIDICIProfileState;
+typedef uint8_t MIDIChannelNumber;
 
 @protocol AUAudioUnitFactory;
 

```