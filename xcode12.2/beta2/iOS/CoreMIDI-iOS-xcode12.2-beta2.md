#CoreMIDI.framework
https://github.com/xamarin/xamarin-macios/pull/9730

``` diff
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h	2020-09-13 14:48:23.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h	2020-09-24 04:09:36.000000000 -0400
@@ -21,7 +21,7 @@
 #include <CoreMIDI/MIDIDriver.h>
 #include <CoreMIDI/MIDIMessages.h>
 
-#if TARGET_OS_IPHONE && __OBJC__
+#if __OBJC__
 #import <CoreMIDI/MIDINetworkSession.h>
 #endif
 
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2020-09-13 14:51:22.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2020-09-24 04:12:24.000000000 -0400
@@ -208,7 +208,7 @@
                  associated MIDI source that responds to capability inquiries.
 */
 MIDICI1_1_AVAILABILITY
-@interface MIDICIDiscoveredNode : NSObject
+@interface MIDICIDiscoveredNode : NSObject <NSSecureCoding>
 @property (nonatomic, readonly) MIDIEntityRef 		destination;
 @property (nonatomic, readonly) MIDICIDeviceInfo *	deviceInfo;
 @property (nonatomic, readonly) BOOL 				supportsProfiles;

```