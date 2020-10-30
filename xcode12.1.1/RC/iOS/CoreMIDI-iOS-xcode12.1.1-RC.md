#CoreMIDI.framework

``` diff
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h	2020-09-30 21:15:04.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h	2020-10-13 08:40:20.000000000 -0400
@@ -21,7 +21,7 @@
 #include <CoreMIDI/MIDIDriver.h>
 #include <CoreMIDI/MIDIMessages.h>
 
-#if TARGET_OS_IPHONE && __OBJC__
+#if __OBJC__
 #import <CoreMIDI/MIDINetworkSession.h>
 #endif
 
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2020-09-30 21:17:46.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2020-10-13 08:43:00.000000000 -0400
@@ -208,7 +208,7 @@
                  associated MIDI source that responds to capability inquiries.
 */
 MIDICI1_1_AVAILABILITY
-@interface MIDICIDiscoveredNode : NSObject
+@interface MIDICIDiscoveredNode : NSObject <NSSecureCoding>
 @property (nonatomic, readonly) MIDIEntityRef 		destination;
 @property (nonatomic, readonly) MIDICIDeviceInfo *	deviceInfo;
 @property (nonatomic, readonly) BOOL 				supportsProfiles;
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2020-09-30 21:17:46.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2020-10-13 08:45:04.000000000 -0400
@@ -2381,8 +2381,8 @@
 					in memory if it is part of a MIDIEventList.
      
      @param			pkt
-						A pointer to a MIDIPacket in a MIDIPacketList.
-     @result		The subsequent packet in the MIDIPacketList.
+						A pointer to a MIDIEventPacket in a MIDIEventList.
+     @result		The subsequent packet in the MIDIEventList.
 */
 CF_INLINE MIDIEventPacket *MIDIEventPacketNext(const MIDIEventPacket *pkt)
 {

```