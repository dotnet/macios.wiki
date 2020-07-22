#CoreMIDI.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2020-06-06 06:41:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2020-07-17 21:40:39.000000000 -0400
@@ -20,7 +20,9 @@
 
     This is the header file for MIDI Capability Inquiry (MIDI-CI) system services.
 
-<h2>API Overview</h2>
+	API Overview
+	------------
+	
     MIDI-CI is the portion of MIDI 2.0 that allows for the selection of data protocol and the
     advertisement and manipulation of profiles and properties. These three capabilities are
     sometimes referred to as the three P's. MIDI 2.0 (and specifically MIDI-CI) are bidirectional
@@ -35,7 +37,9 @@
     processes that wish to advertise their own profile and property capabilities use the MIDICIResponder
     API, which is capable of sending Responder-originated MIDI-CI messages to Initiators.
 
-<h2>Implementation overview</h2>
+	Implementation overview
+	-----------------------
+	
     With MIDI-CI beta enabled, Universal MIDI System Exclusive (SysEx) messages are filtered from the
     I/O stream and sent to the MIDI-CI subsystem for routing and handling. Other SysEx messages are
     untouched. In the release API, filtering will be on by default, and Universal MIDI SysEx messages
@@ -102,7 +106,7 @@
 #import <stdint.h>
 
 #define MIDICI1_0_AVAILABILITY API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
-#define MIDICI1_1_AVAILABILITY API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+#define MIDICI1_1_AVAILABILITY API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos)
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -126,30 +130,24 @@
 /*!
  	@class		MIDICIDeviceInfo
  	@brief  	An NSObject containing basic information about a MIDI-CI-capable node.
- 
-	@property	manufacturerID
-					The MIDI System Exclusive ID of the device manufacturer, 3 bytes long. One-byte SysEx IDs are padded with trailing
-					zeroes (e.g., Apple's System Exclusive ID, 0x11, would be expressed as 0x110000).
- 
-	@property	family
-					The group of models to which the device belongs, 2 bytes.
- 
-	@property	modelNumber
-					The specific model from the device manufacturer, 2 bytes.
- 
-	@property	revisionLevel
-					The version number of a device model number, 2 bytes.
- 
-    @property    midiDestination
-                    The MIDI destination used by device's MIDI entity for capability inquiries.
- 
 */
 MIDICI1_1_AVAILABILITY
 @interface MIDICIDeviceInfo : NSObject <NSSecureCoding>
+
+/// The MIDI System Exclusive ID of the device manufacturer, 3 bytes long. One-byte SysEx IDs are
+/// padded with trailing zeroes (e.g., Apple's System Exclusive ID, 0x11, would be expressed as 0x110000).
 @property (nonatomic, readonly) NSData *manufacturerID;		// 3 bytes
+
+/// The group of models to which the device belongs, 2 bytes.
 @property (nonatomic, readonly) NSData *family;				// 2 bytes
+
+/// The specific model from the device manufacturer, 2 bytes.
 @property (nonatomic, readonly) NSData *modelNumber;		// 2 bytes
+
+/// The version number of a device model number, 2 bytes.
 @property (nonatomic, readonly) NSData *revisionLevel;		// 4 bytes
+
+/// The MIDI destination used by device's MIDI entity for capability inquiries.
 @property (nonatomic, readonly) MIDIEndpointRef midiDestination;
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -170,17 +168,14 @@
 				Profile ID Byte 3:	Profile Number				Manufacturer SysEx ID 3 Profile
 				Profile ID Byte 4:	Profile Version				Manufacturer-specific Info
 				Profile ID Byte 5:	Profile Level				Manufacturer-specific Info
-				
- 
-	@property	name
-					An NSString describing the profile.
- 
-	@property	profileID
-					The unique 5-byte profile identifier representing the profile.
 */
 MIDICI1_0_AVAILABILITY
 @interface MIDICIProfile : NSObject <NSSecureCoding>
+
+/// An NSString describing the profile.
 @property (nonatomic, readonly) NSString *name;
+
+/// The unique 5-byte profile identifier representing the profile.
 @property (nonatomic, readonly) NSData *profileID;	// always 5 bytes
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2020-06-06 06:41:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2020-07-17 06:24:18.000000000 -0400
@@ -14,12 +14,10 @@
 #ifndef __MIDIDriver_h__
 #define __MIDIDriver_h__
 
-#include <CoreFoundation/CFPlugIn.h>
+#include <CoreMIDI/MIDIServices.h>
 #if COREFOUNDATION_CFPLUGINCOM_SEPARATE
 #include <CoreFoundation/CFPlugInCOM.h>
 #endif
-#include <CoreFoundation/CFRunLoop.h>
-#include <CoreMIDI/CoreMIDI.h>
 
 CF_ASSUME_NONNULL_BEGIN
 
@@ -30,19 +28,22 @@
 	
 
 	MIDI drivers are CFPlugIns, installed into the following places:
-<pre>
+
+	```
     /System/Library/Extensions      -- not recommended for non-Apple drivers, but
                                     necessary for compatibility with CoreMIDI 1.0
     
     /Library/Audio/MIDI Drivers     -- starting with CoreMIDI 1.1
     
     ~/Library/Audio/MIDI Drivers    -- starting with CoreMIDI 1.1
-</pre>
+	```
+
 	Refer to the CFPlugIn documentation for more information about plug-ins.
 	
 
 	A driver's bundle settings should include settings resembling the following:
-<pre>
+
+	```
     Bundle settings:
         CFBundleIdentifier              String          com.mycompany.midi.driver.mydevice
             (note that this will be the driver's persistent ID in MIDISetup's)
@@ -55,7 +56,7 @@
                 0                       String          [your new factory UUID]
     Build settings:
         WRAPPER_EXTENSION               plugin
-</pre>
+	```
 	
 
 	Drivers have access to most of the CoreMIDI API.  Starting in Mac OS X 10.6, drivers should link
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2020-06-06 06:41:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2020-07-17 21:42:40.000000000 -0400
@@ -19,7 +19,9 @@
 
 	This is the header file for Mac OS X's MIDI system services.
 
-<h2>API Overview</h2>
+	API Overview
+	------------
+	
 	Drivers own and control Devices, e.g. USB interfaces, PCI cards, etc.  A device is defined
 	as a physical object that would be represented by a single icon if there were a graphical
 	view of the studio.
@@ -38,7 +40,9 @@
 	in lists of possible controllers). Other properties are static and could be looked up in a
 	database, using the device's manufacturer and model names as a key.
 
-<h2>Implementation overview</h2>
+	Implementation overview
+	-----------------------
+	
 	The client API is implemented as the CoreMIDI framework, which uses IPC to communicate with
 	a server process, MIDIServer.
 
@@ -52,7 +56,9 @@
 	PCI card drivers will need their MIDI drivers to communicate with a separate kernel
 	extension.
 
-<h2>Note about CoreFoundation data types (CFString, CFData, CFDictionary)</h2>
+	Note about CoreFoundation data types (CFString, CFData, CFDictionary)
+	---------------------------------------------------------------------
+	
 	When passing a CF object to a MIDI function, the MIDI function will never consume a
 	reference to the object; the caller always retains a reference which it is responsible for
 	releasing with CFRelease().
@@ -418,7 +424,7 @@
                         message types, both words must be present in the same packet. The same
                         MIDI message constraints from above apply here.
  
-                        (This is declared to be 256 bytes in length so clients don't have to
+                        (This is declared to be 64 words in length so clients don't have to
                         create custom data structures in simple situations.)
 */
 struct MIDIEventPacket
@@ -432,21 +438,21 @@
 /*!
 	@struct			MIDIEventList
 	@abstract		A variable-length list of MIDIEventPackets.
-	@discussion
-		The timestamps in the list must be in ascending order.
 
-		Note that the packets in the list, while defined as an array, may not be
-		accessed as an array, since they are variable-length.  To iterate through
-		the packets in an event list, use a loop such as:
-<pre>
-@textblock
-  MIDIEventPacket *packet = &packetList->packet[0];
-  for (int i = 0; i < packetList->numPackets; ++i) {
-	...
-	packet = MIDIEventPacketNext(packet);
-  }
-@/textblock
-</pre>
+	The timestamps in the list must be in ascending order.
+
+	Note that the packets in the list, while defined as an array, may not be
+	accessed as an array, since they are variable-length.  To iterate through
+	the packets in an event list, use a loop such as:
+
+	```
+	MIDIEventPacket *packet = &packetList->packet[0];
+	for (unsigned i = 0; i < packetList->numPackets; ++i) {
+		...
+		packet = MIDIEventPacketNext(packet);
+	}
+	```
+
 	@field	protocol
  				The MIDI protocol variant of the events in the list.
 	@field	numPackets
@@ -500,26 +506,25 @@
 	@struct			MIDIPacketList
 	@abstract		A list of MIDI events being received from, or being sent to,
 					one endpoint.
-	@discussion
-					The timestamps in the packet list must be in ascending order.
- 
-					Note that the packets in the list, while defined as an array, may not be
-					accessed as an array, since they are variable-length.  To iterate through
-					the packets in a packet list, use a loop such as:
-<pre>
-@textblock
-  MIDIPacket *packet = &packetList->packet[0];
-  for (int i = 0; i < packetList->numPackets; ++i) {
-    ...
-    packet = MIDIPacketNext(packet);
-  }
-@/textblock
-</pre>
- 
-					The MIDIPacketNext macro is especially important when considering that
-					the alignment requirements of MIDIPacket may differ between CPU architectures.
-					On Intel and PowerPC, MIDIPacket is unaligned. On ARM, MIDIPacket must be
-					4-byte aligned.
+
+	The timestamps in the packet list must be in ascending order.
+
+	Note that the packets in the list, while defined as an array, may not be
+	accessed as an array, since they are variable-length.  To iterate through
+	the packets in a packet list, use a loop such as:
+	
+	```
+	MIDIPacket *packet = &packetList->packet[0];
+	for (unsigned i = 0; i < packetList->numPackets; ++i) {
+		...
+		packet = MIDIPacketNext(packet);
+	}
+	```
+	
+	The MIDIPacketNext macro is especially important when considering that
+	the alignment requirements of MIDIPacket may differ between CPU architectures.
+	On Intel and PowerPC, MIDIPacket is unaligned. On ARM, MIDIPacket must be
+	4-byte aligned.
  
 	@field			numPackets
 						The number of MIDIPackets in the list.
@@ -537,6 +542,10 @@
 	@struct			MIDISysexSendRequest
 	@abstract		A request to transmit a system-exclusive event.
  
+	@discussion
+		This represents a request to send a single system-exclusive MIDI event to
+		a MIDI destination asynchronously.
+
 	@field			destination
 						The endpoint to which the event is to be sent.
 	@field			data
@@ -555,10 +564,6 @@
 						has set complete to true.
 	@field			completionRefCon
 						Passed as a refCon to completionProc.
-
-	@discussion
-		This represents a request to send a single system-exclusive MIDI event to
-		a MIDI destination asynchronously.
 */
 struct MIDISysexSendRequest
 {
@@ -575,22 +580,24 @@
 	@enum		MIDINotificationMessageID
 	@abstract	Signifies the type of a MIDINotification.
 
-	@constant	kMIDIMsgSetupChanged	Some aspect of the current MIDISetup
-										has changed.  No data.  Should ignore this
-										message if messages 2-6 are handled.
-	@constant	kMIDIMsgObjectAdded		A device, entity or endpoint was added.
-										Structure is MIDIObjectAddRemoveNotification.
-										New in Mac OS X 10.2.
-	@constant	kMIDIMsgObjectRemoved	A device, entity or endpoint was removed.
-										Structure is MIDIObjectAddRemoveNotification.
-										New in Mac OS X 10.2.
-	@constant	kMIDIMsgPropertyChanged	An object's property was changed.
-										Structure is MIDIObjectPropertyChangeNotification.
-										New in Mac OS X 10.2.
-	@constant	kMIDIMsgThruConnectionsChanged	A persistent MIDI Thru connection was created
-										or destroyed.  No data.  New in Mac OS X 10.2.
-	@constant	kMIDIMsgSerialPortOwnerChanged	No data.  New in Mac OS X 10.2.
-	@constant	kMIDIMsgIOError			A driver I/O error occurred.
+	@constant	kMIDIMsgSetupChanged
+		Some aspect of the current MIDISetup has changed.  No data.  Should ignore this message if
+		messages 2-6 are handled.
+	@constant	kMIDIMsgObjectAdded
+		A device, entity or endpoint was added. Structure is MIDIObjectAddRemoveNotification. New in
+		Mac OS X 10.2.
+	@constant	kMIDIMsgObjectRemoved
+		A device, entity or endpoint was removed. Structure is MIDIObjectAddRemoveNotification. New
+		in Mac OS X 10.2.
+	@constant	kMIDIMsgPropertyChanged
+		An object's property was changed. Structure is MIDIObjectPropertyChangeNotification. New in
+		Mac OS X 10.2.
+	@constant	kMIDIMsgThruConnectionsChanged
+		A persistent MIDI Thru connection was created or destroyed.  No data.  New in Mac OS X 10.2.
+	@constant	kMIDIMsgSerialPortOwnerChanged
+		No data.  New in Mac OS X 10.2.
+	@constant	kMIDIMsgIOError
+		A driver I/O error occurred.
 */
 typedef CF_ENUM(SInt32, MIDINotificationMessageID) {
 	kMIDIMsgSetupChanged			= 1,
@@ -1239,13 +1246,10 @@
 		negotiation, by setting this property on the endpoint. Clients can observe changes to
 		this property.
 */
-extern const CFStringRef	kMIDIPropertyProtocolID					API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+extern const CFStringRef	kMIDIPropertyProtocolID					API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 //==================================================================================================
 #pragma mark	Clients
-/*!
-	@functiongroup	Clients
-*/
 
 /*!
 	@function		MIDIClientCreate
@@ -1321,9 +1325,6 @@
 
 //==================================================================================================
 #pragma mark	Ports
-/*!
-	@functiongroup	Ports
-*/
 
 /*!
 	@function		MIDIInputPortCreateWithProtocol
@@ -1357,7 +1358,7 @@
 								CFStringRef		portName,
 								MIDIProtocolID	protocol,
 								MIDIPortRef *	outPort,
-								MIDIReceiveBlock receiveBlock )	API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+								MIDIReceiveBlock receiveBlock )	API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
 	@function		MIDIInputPortCreate
@@ -1513,9 +1514,6 @@
 
 //==================================================================================================
 #pragma mark	Devices
-/*!
-	@functiongroup	Devices
-*/
 
 /*!
 	@function		MIDIGetNumberOfDevices
@@ -1591,9 +1589,6 @@
 
 //==================================================================================================
 #pragma mark	Entities
-/*!
-	@functiongroup	Entities
-*/
 
 /*!
 	@function		MIDIEntityGetNumberOfSources
@@ -1673,9 +1668,6 @@
 
 //==================================================================================================
 #pragma mark	Endpoints
-/*!
-	@functiongroup	Endpoints
-*/
 
 /*!
 	@function		MIDIGetNumberOfSources
@@ -1785,7 +1777,7 @@
 									CFStringRef  		name,
 									MIDIProtocolID		protocol,
 									MIDIEndpointRef *	outDest,
-									MIDIReceiveBlock	readBlock ) API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+									MIDIReceiveBlock	readBlock ) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
 	@function		MIDIDestinationCreate
@@ -1905,7 +1897,7 @@
 MIDISourceCreateWithProtocol(	MIDIClientRef 		client,
 								CFStringRef  		name,
 								MIDIProtocolID		protocol,
-								MIDIEndpointRef * 	outSrc ) API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+								MIDIEndpointRef * 	outSrc ) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
 	@function		MIDISourceCreate
@@ -1956,9 +1948,7 @@
 
 //==================================================================================================
 #pragma mark	External Devices
-/*!
-	@functiongroup	External Devices
-*/
+
 /*!
 	@function		MIDIGetNumberOfExternalDevices
 
@@ -1993,9 +1983,6 @@
 
 //==================================================================================================
 #pragma mark	Objects and Properties
-/*!
-	@functiongroup	Objects and Properties
-*/
 
 /*!
 	@function		MIDIObjectGetIntegerProperty
@@ -2237,9 +2224,6 @@
 
 //==================================================================================================
 #pragma mark	MIDI I/O
-/*!
-	@functiongroup	I/O
-*/
 
 /*!
 	@function		MIDISendEventList
@@ -2261,7 +2245,7 @@
 extern OSStatus
 MIDISendEventList(	MIDIPortRef 				port,
 					MIDIEndpointRef 			dest,
-					const MIDIEventList *		evtlist )	API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+					const MIDIEventList *		evtlist )	API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
 	@function		MIDISend
@@ -2325,7 +2309,7 @@
 */
 extern OSStatus
 MIDIReceivedEventList(	MIDIEndpointRef			src,
-						const MIDIEventList *	evtlist )	API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+						const MIDIEventList *	evtlist )	API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
 	@function		MIDIReceived
@@ -2389,10 +2373,6 @@
 //==================================================================================================
 #pragma mark Event Lists
 
-/*!
-	@functiongroup	Event Lists
-*/
-
 #ifdef CF_INLINE
     /*!
      @function		MIDIEventPacketNext
@@ -2424,7 +2404,7 @@
 */
 extern MIDIEventPacket *
 MIDIEventListInit(	MIDIEventList *evtlist,
-					MIDIProtocolID protocol)			API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+					MIDIProtocolID protocol)			API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
 	@function		MIDIEventListAdd
@@ -2462,15 +2442,11 @@
 					MIDIEventPacket *	curPacket,
 					MIDITimeStamp		time,
 					ByteCount			wordCount,
-					const UInt32 *		words)			API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+					const UInt32 *		words)			API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 //==================================================================================================
 #pragma mark Packet Lists (Deprecated in favor of Event Lists)
 
-/*!
-	@functiongroup	Packet Lists
-*/
-
 #ifdef CF_INLINE
 /*!
 	@function		MIDIPacketNext
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h	2020-06-06 06:41:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h	2020-07-17 21:42:39.000000000 -0400
@@ -223,7 +223,7 @@
 MIDIDeviceNewEntity(MIDIDeviceRef device, CFStringRef name, MIDIProtocolID protocol,
 					Boolean embedded, ItemCount numSourceEndpoints,
 					ItemCount numDestinationEndpoints, MIDIEntityRef *newEntity)
-															API_AVAILABLE(macos(10.16), ios(14.0));
+															API_AVAILABLE(macos(11.0), ios(14.0));
 
 //  -----------------------------------------------------------------------------
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h	2020-06-06 06:41:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h	2020-07-17 06:24:18.000000000 -0400
@@ -37,17 +37,13 @@
 */
 //  -----------------------------------------------------------------------------
 
-/*!
-    @typedef        MIDIThruConnectionRef
-    
-    @discussion     An opaque reference to a play-through connection.
-*/
+/// An opaque reference to a play-through connection.
 typedef MIDIObjectRef MIDIThruConnectionRef;
 
 /*!
     @struct         MIDIValueMap
     
-    @discussion     A custom mapping function to transform MIDI 7-bit values,
+    @abstract       A custom mapping function to transform MIDI 7-bit values,
                     as contained in note numbers, velocities, control values,
                     etc.  y = value[x], where x is the input MIDI value, y the
                     output.
@@ -60,7 +56,7 @@
 /*!
     @enum           MIDITransformType
     
-    @brief          Values specifying a type of MIDI transformation, as found in the transform member of MIDITransform.
+    @abstract       Values specifying a type of MIDI transformation, as found in the transform member of MIDITransform.
     
     @constant   kMIDITransform_None
         no transformation (param unused)
@@ -97,7 +93,8 @@
 /*!
     @enum       MIDITransformControlType
     
-    @discussion Specifies how control numbers are interpreted.
+    @abstract   Specifies how control numbers are interpreted.
+
     @constant   kMIDIControlType_7Bit
         control numbers may be 0-127
     @constant   kMIDIControlType_14Bit
@@ -120,7 +117,9 @@
 /*!
     @struct     MIDITransform
     @abstract   Describes how a single type of MIDI event is transformed.
-    @discussion This structure controls the transformation of various MIDI events other than control changes.
+
+	This structure controls the transformation of various MIDI events other than control changes.
+
     @field      transform   The type of transformation to be applied to the event values.
     @field      param       An argument to the transformation method (see description of MIDITransformType).
 */
@@ -134,27 +133,28 @@
     @struct     MIDIControlTransform
     @abstract   Describes a transformation of MIDI control change events.
 
+	A single MIDIThruConnectionParams may describe any number of transformations to control
+	events. It is important that multiple transformations are ordered correctly: filter out,
+	remap, then alter values.
+	
+	All transformations are done internally using 14-bit values, so for example, when doing
+	an add/min/max transform on a 7-bit control value, the parameter must be a 14-bit value.
+	For example, to add 10 to a control value, param must be (10 << 7) = 1280.
+
+	As per the MIDI specification, a number of controls are interpreted specially:
+
+	Control | Function
+	--------|---------
+	32-63   | the LSBs of 0-31
+	6/38    | data entry
+	96, 97  | data increment, decrement
+	98-101  | NRPN/RPN
+
     @field  controlType         The type of control specified by controlNumber
     @field  remappedControlType If transform is kMIDITransform_MapControl, the output control type
     @field  controlNumber       The control number to be affected.
     @field  transform           The type of transformation to be applied to the event values.
     @field  param               An argument to the transformation method (see description of MIDITransformType).
-
-    @discussion
-        A single MIDIThruConnectionParams may describe any number of transformations to control
-        events. It is important that multiple transformations are ordered correctly: filter out,
-        remap, then alter values.
-        
-        All transformations are done internally using 14-bit values, so for example, when doing
-        an add/min/max transform on a 7-bit control value, the parameter must be a 14-bit value.
-        For example, to add 10 to a control value, param must be (10 << 7) = 1280.
-
-        As per the MIDI specification, a number of controls are interpreted specially:
-
-        32-63 are the LSBs of 0-31
-        6/38 is data entry
-        96,97 are data increment, decrement
-        98-101 are NRPN/RPN
 */
 struct MIDIControlTransform {
     MIDITransformControlType    controlType;
@@ -168,14 +168,15 @@
 /*!
     @struct     MIDIThruConnectionEndpoint
     @abstract   Describes a source or destination in a MIDIThruConnection.
+
+	When creating one of these, you can leave uniqueID 0 if the endpoint exists and you are passing
+	its MIDIEndpointRef.
+	
+	When obtaining one of these from CoreMIDI, endpointRef may be NULL if it doesn't exist, but the
+	uniqueID will always be non-zero.
+
     @field  endpointRef     The endpoint specified as a MIDIEndpointRef.
     @field  uniqueID        The endpoint specified by its uniqueID.
-    @discussion
-        When creating one of these, you can leave uniqueID 0 if the endpoint exists and you are passing
-        its MIDIEndpointRef.
-        
-        When obtaining one of these from CoreMIDI, endpointRef may be NULL if it doesn't exist, but the
-        uniqueID will always be non-zero.
 */
 struct MIDIThruConnectionEndpoint {
     MIDIEndpointRef         endpointRef;
@@ -186,6 +187,10 @@
 /*!
     @struct     MIDIThruConnectionParams
     @abstract   Describes a set of MIDI routings and transformations.
+
+	The remainder of the structure is variably-sized. It contains numControlTransform instances of
+	MIDIControlTransform, followed by numMaps instances of MIDIValueMap.
+
     @field      version     Version of this structure; must be 0.
     @field      numSources  The number of valid sources in the following array.
     @field      sources     All MIDI generated by these sources is routed into this connection for processing
@@ -217,10 +222,6 @@
     @field      numControlTransforms    The number of control transformations in the variable-length portion of the struct.
     @field      numMaps                 The number of MIDIValueMaps in the variable-length portion of the struct.
     @field      reserved3       Must be 0.
-    
-    @discussion
-        The remainder of the structure is variably-sized. It contains numControlTransform instances of 
-        MIDIControlTransform, followed by numMaps instances of MIDIValueMap.
 */
 struct MIDIThruConnectionParams {
     UInt32                      version;
@@ -260,8 +261,9 @@
 /*!
     @defined    MIDIThruConnectionParamsSize
     @abstract   Returns the size of a MIDIThruConnectionParams.
-    @discussion Accounts for the variable-length elements in the structure and returns its true
-                size in bytes.
+
+	Accounts for the variable-length elements in the structure and returns its true
+	size in bytes.
 */
 CF_INLINE size_t MIDIThruConnectionParamsSize(const MIDIThruConnectionParams *ptr)
 {
@@ -277,15 +279,15 @@
 #ifdef __cplusplus
 extern "C" {
 #endif
+
 /*!
     @function   MIDIThruConnectionParamsInitialize
     @abstract   Fills a MIDIThruConnectionParams with default values.
     @param      inConnectionParams  The struct to be initialized.
-    @discussion
-        This convenience function fills the connection structure with default values:
-no endpoints, no transformations (mostly zeroes except for the channel map).
-Then, just filling in the source and adding one destination will create a simple, 
-unmodified thru connection.
+
+	This convenience function fills the connection structure with default values: no endpoints,
+	no transformations (mostly zeroes except for the channel map). Then, just filling in the
+	source and adding one destination will create a simple, unmodified thru connection.
 */
 extern void
 MIDIThruConnectionParamsInitialize(
@@ -330,9 +332,9 @@
     @param      outConnectionParams
                     On successful return, the connection's MIDIThruConnectionParams in a CFDataRef
     @result     An OSStatus result code.
-    @discussion
-        The returned CFDataRef contains a MIDIThruConnectionParams structure. The caller is responsible
-        for releasing it.
+
+	The returned CFDataRef contains a MIDIThruConnectionParams structure. The caller is responsible
+	for releasing it.
 */
 extern OSStatus
 MIDIThruConnectionGetParams(MIDIThruConnectionRef           connection,

```