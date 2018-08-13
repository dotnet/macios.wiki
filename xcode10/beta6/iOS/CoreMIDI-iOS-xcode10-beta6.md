#CoreMIDI.framework

``` diff
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2018-07-28 01:16:14.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2018-08-05 17:19:01.000000000 -0400
@@ -83,7 +83,6 @@
  	@fn     MIDICIProfileChangedBlock
  	@brief  A block called when a device notifies that a profile has been enabled or disabled.
 */
-API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
 typedef void (^MIDICIProfileChangedBlock)(
 				MIDICISession *session, MIDIChannelNumber channel, MIDICIProfile *profile, BOOL enabled);
 
@@ -91,7 +90,6 @@
  	@fn     MIDICIPropertyChangedBlock
  	@brief  A block called when a device notifies that property data has changed.
 */
-API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
 typedef void (^MIDICIPropertyChangedBlock)(
 				MIDICISession *session, MIDIChannelNumber channel, NSData *data);
 
@@ -100,7 +98,6 @@
  	@brief  The Property Exchange methods are asynchronous; this block is called when an entire
  	response has been received.
 */
-API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
 typedef void (^MIDICIPropertyResponseBlock)(
 				MIDICISession *session, MIDIChannelNumber channel, NSData *response, NSError *error);
 

```