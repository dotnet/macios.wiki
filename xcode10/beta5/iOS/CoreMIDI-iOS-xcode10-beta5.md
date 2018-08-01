#CoreMIDI.framework
https://github.com/xamarin/xamarin-macios/pull/4550

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2018-07-12 05:48:34.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2018-07-28 01:16:14.000000000 -0400
@@ -53,7 +53,7 @@
  	of MIDI messages to specific sounds and synthesis behaviors, e.g. General MIDI, a drawbar organ,
  	etc.
 */
-OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
+OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
 @interface MIDICIProfile : NSObject <NSSecureCoding>
 @property (nonatomic, readonly) NSString *name;
 @property (nonatomic, readonly) NSData *profileID;	// always 5 bytes
@@ -68,7 +68,7 @@
  	@class	MIDICIProfileState
  	@brief  Lists the enabled and disabled profiles for a device or one of its MIDI channels.
 */
-OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
+OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
 @interface MIDICIProfileState : NSObject <NSSecureCoding>
 @property (nonatomic, readonly) NSArray<MIDICIProfile *> *enabledProfiles;
 @property (nonatomic, readonly) NSArray<MIDICIProfile *> *disabledProfiles;
@@ -83,6 +83,7 @@
  	@fn     MIDICIProfileChangedBlock
  	@brief  A block called when a device notifies that a profile has been enabled or disabled.
 */
+API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
 typedef void (^MIDICIProfileChangedBlock)(
 				MIDICISession *session, MIDIChannelNumber channel, MIDICIProfile *profile, BOOL enabled);
 
@@ -90,6 +91,7 @@
  	@fn     MIDICIPropertyChangedBlock
  	@brief  A block called when a device notifies that property data has changed.
 */
+API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
 typedef void (^MIDICIPropertyChangedBlock)(
 				MIDICISession *session, MIDIChannelNumber channel, NSData *data);
 
@@ -98,6 +100,7 @@
  	@brief  The Property Exchange methods are asynchronous; this block is called when an entire
  	response has been received.
 */
+API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
 typedef void (^MIDICIPropertyResponseBlock)(
 				MIDICISession *session, MIDIChannelNumber channel, NSData *response, NSError *error);
 
@@ -116,7 +119,7 @@
 	and list of currently defined capabilities.
  
 */
-OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
+OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
 @interface MIDICISession : NSObject
 
 /*!
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h	2018-07-12 05:49:10.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h	2018-07-28 01:16:14.000000000 -0400
@@ -19,14 +19,12 @@
 #import <CoreMIDI/MIDIServices.h>
 #import <Foundation/Foundation.h>
 
-NS_ASSUME_NONNULL_BEGIN
+#define MIDINETWORKSESSION_AVAILABLE API_AVAILABLE(ios(4.2)) API_UNAVAILABLE(macos, watchos, tvos)
 
-#ifndef MIDI_EXPORT
-#define MIDI_EXPORT __attribute__((visibility("default")))
-#endif
+NS_ASSUME_NONNULL_BEGIN
 
 /* This is the Bonjour service type. */
-MIDI_EXPORT extern NSString *const MIDINetworkBonjourServiceType API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos);
+OS_EXPORT NSString *const MIDINetworkBonjourServiceType MIDINETWORKSESSION_AVAILABLE;
 
 /*
 	These are NSNotifications posted by MIDINetworkSession objects. 
@@ -35,8 +33,8 @@
 	MIDINetworkNotificationSessionDidChange signifies that other aspects of the session changed,
 	such as the connection list, connection policy, etc.
 */
-MIDI_EXPORT extern NSString *const MIDINetworkNotificationContactsDidChange API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos);
-MIDI_EXPORT extern NSString *const MIDINetworkNotificationSessionDidChange API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos);
+OS_EXPORT NSString *const MIDINetworkNotificationContactsDidChange MIDINETWORKSESSION_AVAILABLE;
+OS_EXPORT NSString *const MIDINetworkNotificationSessionDidChange MIDINETWORKSESSION_AVAILABLE;
 
 
 /* __________________________________________________________________________________________________
@@ -57,7 +55,7 @@
 	-	address (IP address or hostname) and UDP port
 	-	netServiceName and netServiceDomain
 */
-MIDI_EXPORT API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos)
+OS_EXPORT MIDINETWORKSESSION_AVAILABLE
 @interface MIDINetworkHost : NSObject {
 @private
     void *_imp;
@@ -79,7 +77,7 @@
 
 	Add a connection to a session to connect to the remote host; remove it to disconnect.
 */
-MIDI_EXPORT API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos)
+OS_EXPORT MIDINETWORKSESSION_AVAILABLE
 @interface MIDINetworkConnection : NSObject {
 @private
     void *_imp;
@@ -95,7 +93,7 @@
 	have any number of connections. Output is broadcast to all connections; input from multiple
 	connections is merged.
 */
-MIDI_EXPORT API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos)
+OS_EXPORT MIDINETWORKSESSION_AVAILABLE
 @interface MIDINetworkSession : NSObject {
 @private
     void *_imp;

```