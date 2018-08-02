#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/4559

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2018-06-14 00:57:07.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2018-06-29 12:41:40.000000000 -0400
@@ -16,12 +16,6 @@
 #import <CoreAudio/AudioHardwareBase.h>
 #endif
 
-#if __has_include(<CoreMIDI/MIDICapabilityInquiry.h>)
-  #import <CoreMIDI/MIDICapabilityInquiry.h>
-#else
-    typedef uint8_t MIDIChannelNumber;
-#endif // __has_include(<CoreMIDI/MIDICapabilityInquiry.h>)
-
 NS_ASSUME_NONNULL_BEGIN
 
 // forward declarations
@@ -31,6 +25,7 @@
 @class AUAudioUnitPreset;
 @class MIDICIProfile;
 @class MIDICIProfileState;
+typedef uint8_t MIDIChannelNumber;
 
 @protocol AUAudioUnitFactory;
 

```