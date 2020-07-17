#CoreMIDI.framework
https://github.com/xamarin/xamarin-macios/pull/9125

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h	2020-05-02 22:40:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h	2020-06-18 10:43:22.000000000 -0400
@@ -3,7 +3,7 @@
  
  	Contains:   Umbrella header for the CoreMIDI framework.
  
- 	Copyright:  (c) 2000-2018 by Apple Inc., all rights reserved.
+ 	Copyright:  (c) 2000-2020 by Apple Inc., all rights reserved.
  
  	Bugs?:  	For bug reports, consult the following page on
  				the World Wide Web:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2020-05-02 22:40:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2020-06-18 10:42:06.000000000 -0400
@@ -3,7 +3,7 @@
  
  Contains:   API for MIDI Capability Inquiry (MIDI-CI)
  
- Copyright:  (c) 2018 by Apple Inc., all rights reserved.
+ Copyright:  (c) 2018-2020 by Apple Inc., all rights reserved.
  
  Bugs?:      For bug reports, consult the following page on
  the World Wide Web:
@@ -12,20 +12,72 @@
  */
 
 // This API requires the modern Objective-C runtime.
-#if !defined(MIDICapabilityInquiry_h) && defined(__OBJC2__)
+#if !defined(MIDICapabilityInquiry_h)
 #define MIDICapabilityInquiry_h
 
-#import <CoreMIDI/MIDIServices.h>
-#import <Foundation/Foundation.h>
-#import <stdint.h>
+/*!
+    @header MIDICapabilityInquiry.h
 
-NS_ASSUME_NONNULL_BEGIN
+    This is the header file for MIDI Capability Inquiry (MIDI-CI) system services.
 
-// Forward declarations.
-@class MIDICISession;
-@class MIDICIProfile;
+<h2>API Overview</h2>
+    MIDI-CI is the portion of MIDI 2.0 that allows for the selection of data protocol and the
+    advertisement and manipulation of profiles and properties. These three capabilities are
+    sometimes referred to as the three P's. MIDI 2.0 (and specifically MIDI-CI) are bidirectional
+    protocols, unlike MIDI 1.0 which could be unidirectional or bidirectional.
+
+    The two sides of MIDI-CI communication are the Initiator and Responder. Most MIDI-CI messages
+    can only be sent from the Initiator or from the Responder, but a small number of messages could
+    originate from the Initiator or the Responder.
+
+    MIDI client processes playing the Initiator roles of a MIDI-CI connection use the MIDICISession
+    API, which allows for profile and property manipulation on the associated responder. MIDI client
+    processes that wish to advertise their own profile and property capabilities use the MIDICIResponder
+    API, which is capable of sending Responder-originated MIDI-CI messages to Initiators.
+
+<h2>Implementation overview</h2>
+    With MIDI-CI beta enabled, Universal MIDI System Exclusive (SysEx) messages are filtered from the
+    I/O stream and sent to the MIDI-CI subsystem for routing and handling. Other SysEx messages are
+    untouched. In the release API, filtering will be on by default, and Universal MIDI SysEx messages
+    with associated CoreMIDI API will only be received and routed by the MIDI-CI subsystem.
+ 
+    Discovering MIDI-CI capable nodes managed by CoreMIDI is accomplished with MIDICIDiscoveryManager,
+    which sends a MIDI-CI discovery message to all MIDI destinations in the system and aggregates the
+    respondents as MIDICIDiscoveredNode objects.
+        
+    After MIDI-CI discovery has been performed, a MIDI client process may act as Initiator by creating
+    a MIDICISession using a MIDICIDiscoveredNode. The MIDICISession is synchronously returned prior to
+    capability inquiry, and the supplied handler is invoked once the results are received or after
+    timeout. Any available profiles may then be examined/toggled for each channel and the whole port
+    (represented  by MIDI channel 0x7F).
+    
+    No API for protocol negotiation is currently supplied. CoreMIDI is MIDI 2.0-capable system-wide
+    and will not only select the appropriate protocol for connected hardware but will also automatically
+    convert between MIDI 1.0 and MIDI 2.0 protocol as needed. See MIDIServices.h for API guidelines and
+    usage for MIDI 2.0 protocol and Universal MIDI Packets (UMP).
+    
+    Additionally, no explicit property exchange API is provided. However, property exchange can be
+    accomplished by performing first performing MIDI-CI discovery and then sending the appropriate
+    Universal MIDI SysEx messages to the supplied destination and monitoring the MIDICISession's
+    supplied source. Responses to Has Property, Get Property, Set Property, and Subscribe to
+    Property messages are not filtered by the MIDI-CI subsystem and can be received by any MIDI client.
+    However, Property Exchange capabilities must still be discovered using API first since the
+    Inquiry: Property Exchange Capabilities (msg ID 0x30) and Reply to Property Exchange Capabilities
+    (msg ID 0x31) are reserved by CoreMIDI.
+     
+    A MIDI client process may also/instead play the role of responder by creating a MIDICIResponderDelegate
+    and then a MIDICIResponder. Similarly to MIDICISession, a MIDICIResponder may advertise property
+    capabilities, but the details of property exchange rely on the implementation.
+ 
+    Please visit http://www.midi.org/specifications for more information on MIDI Capability Inquiry
+    and a list of currently defined capabilities.
+*/
 
-/// MIDI Channel, 0~15 (channels 1 through 16, respectively), or MIDIChannelsWholePort. (Per the specifications, this is always a single byte.)
+
+#import <CoreMIDI/MIDIServices.h>
+
+/// MIDI Channel, 0~15 (channels 1 through 16, respectively), or MIDIChannelsWholePort.
+/// Per the MIDI-CI specification, this is always a single byte.
 typedef uint8_t MIDIChannelNumber;
 
 /// All MIDI-CI methods involving a channel number use 0x7f to mean "the whole port", i.e. all
@@ -33,32 +85,106 @@
 static const MIDIChannelNumber MIDIChannelsWholePort = 0x7f;
 
 /*!
- 	@struct MIDICIDeviceIdentification
- 	@brief  Object describing a MIDI-CI device.
-*/
+ @struct MIDICIDeviceIdentification
+ @brief  struct describing a MIDI-CI device.
+ */
 struct MIDICIDeviceIdentification {
-	uint8_t manufacturer[3];
-	uint8_t family[2];
-	uint8_t modelNumber[2];
-	uint8_t revisionLevel[4];
-	uint8_t reserved[5];		// always zero
+    uint8_t manufacturer[3];
+    uint8_t family[2];
+    uint8_t modelNumber[2];
+    uint8_t revisionLevel[4];
+    uint8_t reserved[5];		// always zero
 };
 typedef struct MIDICIDeviceIdentification MIDICIDeviceIdentification;
 
+#if defined(__OBJC2__)
+#import <Foundation/Foundation.h>
+#import <stdint.h>
+
+#define MIDICI1_0_AVAILABILITY API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
+#define MIDICI1_1_AVAILABILITY API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+
+NS_ASSUME_NONNULL_BEGIN
+
+// Forward declarations.
+@class MIDICISession;
+@class MIDICIProfile;
+@class MIDICIProfileState;
+@class MIDICIResponder;
+@class MIDICIDiscoveredNode;
+
+//! The unique MIDI-CI negotiation identifier (MUID) used for a MIDICIResponder connection.
+//! Per the MIDI-CI specification, this is a randomly assigned 28-bit integer.
+typedef NSNumber * MIDICIInitiatiorMUID;
+
+//! An array of MIDICIProfileState objects that describes the profile
+//! configuration for all channels for a reachable MIDI-CI node.
+typedef NSArray<MIDICIProfileState *> MIDICIProfileStateList;
+
 // =================================================================================================
 
 /*!
- 	@class	MIDICIProfile
- 	@brief  An NSObject representing Capability Inquiry profile. MIDI-CI profiles describe a mapping
- 	of MIDI messages to specific sounds and synthesis behaviors, e.g. General MIDI, a drawbar organ,
- 	etc.
+ 	@class		MIDICIDeviceInfo
+ 	@brief  	An NSObject containing basic information about a MIDI-CI-capable node.
+ 
+	@property	manufacturerID
+					The MIDI System Exclusive ID of the device manufacturer, 3 bytes long. One-byte SysEx IDs are padded with trailing
+					zeroes (e.g., Apple's System Exclusive ID, 0x11, would be expressed as 0x110000).
+ 
+	@property	family
+					The group of models to which the device belongs, 2 bytes.
+ 
+	@property	modelNumber
+					The specific model from the device manufacturer, 2 bytes.
+ 
+	@property	revisionLevel
+					The version number of a device model number, 2 bytes.
+ 
+    @property    midiDestination
+                    The MIDI destination used by device's MIDI entity for capability inquiries.
+ 
 */
-OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
+MIDICI1_1_AVAILABILITY
+@interface MIDICIDeviceInfo : NSObject <NSSecureCoding>
+@property (nonatomic, readonly) NSData *manufacturerID;		// 3 bytes
+@property (nonatomic, readonly) NSData *family;				// 2 bytes
+@property (nonatomic, readonly) NSData *modelNumber;		// 2 bytes
+@property (nonatomic, readonly) NSData *revisionLevel;		// 4 bytes
+@property (nonatomic, readonly) MIDIEndpointRef midiDestination;
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithDestination:(MIDIEntityRef)midiDestination manufacturer:(NSData *)manufacturer family:(NSData *)family model:(NSData *)modelNumber revision:(NSData *)revisionLevel;
+@end
+
+// =================================================================================================
+
+/*!
+ 	@class		MIDICIProfile
+ 	@abstract  	An NSObject representing Capability Inquiry profile. MIDI-CI profiles describe a mapping
+				of MIDI messages to specific sounds and synthesis behaviors, e.g. General MIDI, a drawbar organ,
+				etc. A MIDI-CI profile may be a standard registered profile or vendor-specific.
+ 
+								Standard Profile				Vendor-Specific Profile
+				Profile ID Byte 1:	0x7E Standard Profile			Manufacturer SysEx ID 1 Profile
+				Profile ID Byte 2:	Profile Bank				Manufacturer SysEx ID 2 Profile
+				Profile ID Byte 3:	Profile Number				Manufacturer SysEx ID 3 Profile
+				Profile ID Byte 4:	Profile Version				Manufacturer-specific Info
+				Profile ID Byte 5:	Profile Level				Manufacturer-specific Info
+				
+ 
+	@property	name
+					An NSString describing the profile.
+ 
+	@property	profileID
+					The unique 5-byte profile identifier representing the profile.
+*/
+MIDICI1_0_AVAILABILITY
 @interface MIDICIProfile : NSObject <NSSecureCoding>
 @property (nonatomic, readonly) NSString *name;
 @property (nonatomic, readonly) NSData *profileID;	// always 5 bytes
 
 - (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithData:(NSData *)data MIDICI1_1_AVAILABILITY;
 - (instancetype)initWithData:(NSData *)data name:(NSString *)inName;
 @end
 
@@ -66,15 +192,35 @@
 
 /*!
  	@class	MIDICIProfileState
- 	@brief  Lists the enabled and disabled profiles for a device or one of its MIDI channels.
+ 	@brief  Lists the enabled and disabled profiles for a MIDI channel or port on a device.
 */
-OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
+MIDICI1_0_AVAILABILITY
 @interface MIDICIProfileState : NSObject <NSSecureCoding>
+@property (nonatomic, readonly) MIDIChannelNumber midiChannel;
 @property (nonatomic, readonly) NSArray<MIDICIProfile *> *enabledProfiles;
 @property (nonatomic, readonly) NSArray<MIDICIProfile *> *disabledProfiles;
 
 - (instancetype)init NS_UNAVAILABLE;
-- (instancetype)initWithEnabledProfiles:(NSArray<MIDICIProfile *> *)enabled disabledProfiles:(NSArray<MIDICIProfile *> *)disabled;
+- (instancetype)initWithChannel:(MIDIChannelNumber)midiChannelNum enabledProfiles:(NSArray<MIDICIProfile *> *)enabled disabledProfiles:(NSArray<MIDICIProfile *> *)disabled MIDICI1_1_AVAILABILITY;
+- (instancetype)initWithEnabledProfiles:(NSArray<MIDICIProfile *> *)enabled disabledProfiles:(NSArray<MIDICIProfile *> *)disabled API_DEPRECATED_WITH_REPLACEMENT("initWithChannel:enabledProfiles:disabledProfiles", macos(10.14, API_TO_BE_DEPRECATED), ios(12.0, API_TO_BE_DEPRECATED));
+@end
+
+// =================================================================================================
+
+/*!
+     @class    MIDICIDiscoveredNode
+     @brief     An object created during MIDI-CI discovery representing a MIDI destination with an
+                 associated MIDI source that responds to capability inquiries.
+*/
+MIDICI1_1_AVAILABILITY
+@interface MIDICIDiscoveredNode : NSObject
+@property (nonatomic, readonly) MIDIEntityRef 		destination;
+@property (nonatomic, readonly) MIDICIDeviceInfo *	deviceInfo;
+@property (nonatomic, readonly) BOOL 				supportsProfiles;
+@property (nonatomic, readonly) BOOL 				supportsProperties;
+@property (nonatomic, readonly) NSNumber *          maximumSysExSize;
+
+-(instancetype)init NS_UNAVAILABLE;
 @end
 
 // =================================================================================================
@@ -87,50 +233,56 @@
 				MIDICISession *session, MIDIChannelNumber channel, MIDICIProfile *profile, BOOL enabled);
 
 /*!
- 	@fn     MIDICIPropertyChangedBlock
- 	@brief  A block called when a device notifies that property data has changed.
+     @fn     MIDICISessionDisconnectBlock
+     @brief  A block called when a MIDICISession has been disconnected. If called, the MIDICISession should be destroyed.
+*/
+typedef void (^MIDICISessionDisconnectBlock)(
+                MIDICISession *session, NSError *error);
+
+/*!
+     @fn     MIDICIProfileSpecificDataBlock
+     @brief  A block called when a MIDICISession or MIDICIResponder receives profile-specific data.
 */
-typedef void (^MIDICIPropertyChangedBlock)(
-				MIDICISession *session, MIDIChannelNumber channel, NSData *data);
+typedef void (^MIDICIProfileSpecificDataBlock)(
+                MIDICISession *session, MIDIChannelNumber channel, MIDICIProfile *profile, NSData *profileSpecificData);
 
 /*!
- 	@fn     MIDICIPropertyResponseBlock
- 	@brief  The Property Exchange methods are asynchronous; this block is called when an entire
- 	response has been received.
+     @fn     MIDICIDiscoveryResponseBlock
+     @brief  A block called when a MIDI-CI node discovery is complete.
 */
-typedef void (^MIDICIPropertyResponseBlock)(
-				MIDICISession *session, MIDIChannelNumber channel, NSData *response, NSError *error);
+typedef void (^MIDICIDiscoveryResponseBlock)(
+                NSArray<MIDICIDiscoveredNode *> *discoveredNodes);
 
 // =================================================================================================
 
 /*!
- 	@class  MIDICISession
- 	@brief  Object representating a MIDI Capability Inquiry session.
- 
- 	A MIDI Capability Inquiry session is a bidirectional communication path between a MIDI process
- 	and a driver entity (i.e., pair of endpoints). Since a driver entity is only able to communicate
- 	with the host via MIDIServer, creating a MIDICISession gives the process access to the shared
- 	communication path.
- 
-	Please visit http://www.midi.org/specifications for more information on MIDI Capability Inquiry
-	and list of currently defined capabilities.
+     @class  MIDICISession
+     @brief  Object representating a MIDI Capability Inquiry session.
  
+     A MIDI Capability Inquiry session is a bidirectional communication path between a MIDI process
+     and a MIDI-CI node (i.e., paired MIDI source and destination) identified using MIDI-CI discovery.
+     A MIDICISession can be used to manipulate MIDI-CI profiles and to discover the MIDI-CI property
+     capability.
 */
-OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
+MIDICI1_0_AVAILABILITY
 @interface MIDICISession : NSObject
 
 /*!
-	 @brief  Begin a MIDI-CI session with the provided entity (pair of endpoints).
+	@brief  Begin a MIDI-CI session with the provided discovered node.
+ 
+	dataReadyHandler will be called when properties of the session have become available.
+	Other methods of this class will not return valid/useful information before the dataReadyHandler
+	is called.
  
-	 dataReadyHandler will be called when properties of the session have become available.
-	 Other methods of this class will not return valid/useful information before the dataReadyHandler
-	 is called.
+	disconnectHandler will be called if the active MIDICISession is disconnected by the Responder
+    or if initial MIDI-CI discovery was unsuccessful.
 */
 - (instancetype)init NS_UNAVAILABLE;
-- (instancetype)initWithMIDIEntity:(MIDIEntityRef)entity dataReadyHandler:(void (^)(void))handler;
 
-/// The MIDI entity with which the session is communicating.
-@property (nonatomic, readonly) MIDIEntityRef entity;
+- (instancetype)initWithDiscoveredNode:(MIDICIDiscoveredNode *)discoveredNode dataReadyHandler:(void (^)(void))handler disconnectHandler:(MIDICISessionDisconnectBlock)disconnectHandler;
+
+/// The MIDI destination with which the session is communicating.
+@property (nonatomic, readonly) MIDIEntityRef midiDestination;
 
 // After CI session data is ready, indicates whether the entity supports the MIDI-CI profile capability.
 @property (nonatomic, readonly) BOOL supportsProfileCapability;
@@ -138,44 +290,114 @@
 // After CI session data is ready, indicates whether the entity supports the MIDI-CI property exchange capability.
 @property (nonatomic, readonly) BOOL supportsPropertyCapability;
 
-/// Obtain the device's basic identification. Null before data is ready or if the device does not
+/// Obtain the device's basic identification. Nil before data is ready or if the device does not
 /// support MIDI-CI.
-@property (nonatomic, readonly) MIDICIDeviceIdentification deviceIdentification;
+@property (nonatomic, readonly) MIDICIDeviceInfo *deviceInfo;
+
+// The maximum MIDI system exclusive size reported by the device during discovery
+@property (nonatomic, readonly) NSNumber *maxSysExSize; // unsigned long
+
+// The maximum number of simultaneous property exchange requests, if supported
+@property (nonatomic, readonly) NSNumber *maxPropertyRequests; // int
 
 /// Given a MIDI channel number, return the supported profiles. Note that the
 /// arrays will be empty if this property is queried before data is ready.
 - (MIDICIProfileState *)profileStateForChannel:(MIDIChannelNumber)channel;
 
+/// Given a MIDI channel number, asynchronously request that the supplied profile be enabled.
+/// The result of this operation is sent to the MIDICIProfileChangedBlock.
+/// Returns YES if the request is valid.
 - (BOOL)enableProfile:(MIDICIProfile *)profile
 			onChannel:(MIDIChannelNumber)channel
 				error:(NSError **)outError;
 
+/// Given a MIDI channel number, asynchronously request that the supplied profile be disabled.
+/// The result of this operation is sent to the MIDICIProfileChangedBlock.
+/// Returnes YES if the request is valid.
 - (BOOL)disableProfile:(MIDICIProfile *)profile
 			 onChannel:(MIDIChannelNumber)channel
 				 error:(NSError **)outError;
 
-/// A block called when a device signals that a profile has been enabled or disabled.
-@property (nonatomic, nullable) MIDICIProfileChangedBlock profileChangedCallback;
+/// Given a MIDI channel number, send profile specific data to the MIDICISession.
+/// Returns YES if the data was successfully sent.
+- (BOOL)sendProfile:(MIDICIProfile *)profile onChannel:(MIDIChannelNumber)channel profileData:(NSData *)profileSpecificData MIDICI1_1_AVAILABILITY;
 
-/// Property exchange. The contents of the data blobs are not yet defined by the standard; here we
-/// only provide basic plumbing.
-- (void)hasProperty:(NSData *)inquiry
-		  onChannel:(MIDIChannelNumber)channel
-	responseHandler:(MIDICIPropertyResponseBlock)handler;
-
-- (void)getProperty:(NSData *)inquiry
-		  onChannel:(MIDIChannelNumber)channel
-	responseHandler:(MIDICIPropertyResponseBlock)handler;
-
-- (void)setProperty:(NSData *)inquiry
-		  onChannel:(MIDIChannelNumber)channel
-	responseHandler:(MIDICIPropertyResponseBlock)handler;
+/// An optional block called when a device signals that a profile has been enabled or disabled.
+@property (nonatomic, copy, nullable) MIDICIProfileChangedBlock profileChangedCallback;
 
-/// A block called when a device notifies that a property has changed.
-@property (nonatomic, nullable) MIDICIPropertyChangedBlock propertyChangedCallback;
+/// An optional block called when a device sends profile-specific data to the session.
+@property (nonatomic, copy, nullable) MIDICIProfileSpecificDataBlock profileSpecificDataHandler;
 
 @end // MIDICISession
 
+// =================================================================================================
+
+/*!
+     @class  MIDICIDiscoveryManager
+     @brief  Singleton object that performs system-wide MIDI Capability Inquiry discovery
+ 
+     MIDICIDiscoveryManager is used to retrieve information about nodes in the MIDI subsystem
+     that are MIDI-CI capable. Only MIDI destinations discovered via this API can be used to
+     create MIDICISessions.
+*/
+MIDICI1_1_AVAILABILITY
+@interface MIDICIDiscoveryManager : NSObject
++ (MIDICIDiscoveryManager *)sharedInstance;
+- (void)discoverWithHandler:(MIDICIDiscoveryResponseBlock)completedHandler;
+@end
+
+// =================================================================================================
+
+/*!
+     @protocol  MIDICIProfileResponderDelegate
+     @brief     Protocol for an NSObject that constructs and issues responses for a MIDICIResponder.
+                A MIDICIProfileResponderDelegate is required to construct a MIDICIResponder.
+*/
+MIDICI1_1_AVAILABILITY
+@protocol MIDICIProfileResponderDelegate <NSObject>
+
+@required
+// Allow a new MIDI-CI Initiator to create a session or reject the connection attempt
+- (BOOL)connectInitiator:(MIDICIInitiatiorMUID)initiatorMUID withDeviceInfo:(MIDICIDeviceInfo *)deviceInfo;
+// Called when an initiator terminates its MIDI-CI connection
+- (void)initiatorDisconnected:(MIDICIInitiatiorMUID)initiatorMUID;
+
+@optional
+// These methods must be implemented if the associated responder implements MIDI-CI profiles.
+- (BOOL)willSetProfile:(MIDICIProfile *)aProfile onChannel:(MIDIChannelNumber)channel enabled:(BOOL)shouldEnable;
+- (void)handleDataForProfile:(MIDICIProfile *)aProfile onChannel:(MIDIChannelNumber)channel data:(NSData *)inData;
+@end // MIDICIProfileResponderDelegate
+
+// =================================================================================================
+
+/*!
+     @class     MIDICIResponder
+     @brief     Responds to MIDI-CI inquiries from an initiator on behalf of a MIDIClient and handles profile and property change
+                operations for the Responder role.
+*/
+MIDICI1_1_AVAILABILITY
+@interface MIDICIResponder : NSObject
+@property (nonatomic, readonly) NSArray<MIDICIInitiatiorMUID> *initiators;
+@property (nonatomic, readonly, retain) id<MIDICIProfileResponderDelegate>profileDelegate;
+@property (nonatomic, readonly) MIDICIDeviceInfo *deviceInfo;
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithDeviceInfo:(MIDICIDeviceInfo *)deviceInfo profileDelegate:(id<MIDICIProfileResponderDelegate>)delegate profileStates:(MIDICIProfileStateList *)profileList supportProperties:(BOOL)propertiesSupported;
+
+// Spontaneously enable or disable a profile and notify all connected Initiators
+- (BOOL)notifyProfile:(MIDICIProfile *)aProfile onChannel:(MIDIChannelNumber)channel isEnabled:(BOOL)enabledState;
+
+// Send profile-specific data for a profile to all connected Initiators
+- (BOOL)sendProfile:(MIDICIProfile *)aProfile onChannel:(MIDIChannelNumber)channel profileData:(NSData *)profileSpecificData;
+
+// Begin receiving Initiator requests
+- (BOOL)start;
+// Stop receiving Initiator requests and disconnect all connected Initiators
+- (void)stop;
+
+@end // MIDICIResponder
+
 NS_ASSUME_NONNULL_END
 
+#endif /* if defined(__OBJC2__) */
 #endif /* MIDICapabilityInquiry_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2020-02-29 03:19:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2020-06-18 10:43:22.000000000 -0400
@@ -70,7 +70,7 @@
 	i386, and x86_64), with the ppc and i386 slices linking against CoreMIDIServer, and the x86_64
 	slice linking against CoreMIDI.
 
-	Unlike applications, drivers communicate with the server directly, not through Mach messaging. 
+	Unlike applications, drivers communicate with the server directly, not through Mach messaging.
 	This necessitates some limitations on the contexts from which a driver may call the server.
 	
 	The MIDI I/O functions MIDISend and MIDIReceived may be called from any thread.
@@ -100,25 +100,25 @@
 typedef MIDIObjectRef MIDIDeviceListRef;
 
 /*!
-	@interface		MIDIDriverInterface
+	@struct		MIDIDriverInterface
 	
 	@abstract		The COM-style interface to a MIDI driver.
 	
 	@discussion
-		This is the function table interface to a MIDI driver.  Both version 1 and 2 drivers use
+		This is the function table interface to a MIDI driver.  Version 1 and 2 drivers use
 		this same table of function pointers (except as noted).
 
-		Drivers which support both the version 1 and version 2 interfaces can tell which version
-		of the server is running by checking to see whether kMIDIDriverInterface2ID or
-		kMIDIDriverInterfaceID is passed to the factory function.  If the version 1 interface is
-		requested, the driver should behave as if it is a version 1 driver.
+		Drivers which support multiple version interfaces can tell which version
+		of the server is running by checking to see whether kMIDIDriverInterface2ID
+        or kMIDIDriverInterfaceID is passed to the factory function. If the version 1 interface is
+        requested, the driver should behave as if it is a version 1 driver.
 */
 struct MIDIDriverInterface
 {
 	IUNKNOWN_C_GUTS;
 
 	/*!
-		@function FindDevices
+		@fn FindDevices
 		@discussion
 			This is only called for version 1 drivers.  The server is requesting that the driver
 			detect the devices which are present.  For each device present, the driver should
@@ -127,11 +127,11 @@
 			MIDIDeviceListAddDevice.
 
 			The driver should not retain any references to the created devices and entities.
-	*/	
+	*/
 	OSStatus	(*FindDevices)(MIDIDriverRef __nonnull self, MIDIDeviceListRef devList);
 
 	/*!
-		@function Start
+		@fn Start
 		@discussion
 			The server is telling the driver to begin MIDI I/O.
 
@@ -160,11 +160,11 @@
 			The provided device list remains owned by the system and can be assumed to contain
 			only devices owned by this driver.  The driver may retain references to the devices
 			in this list and any it creates while running.
-	*/					
+	*/
 	OSStatus	(*Start)(MIDIDriverRef __nonnull self, MIDIDeviceListRef devList);
 
 	/*!
-		@function Stop
+		@fn Stop
 		@discussion
 			The server is telling the driver to terminate MIDI I/O.  All I/O operations that
 			were begun in Start, or as a result of a subsequent IOKit notification, should be
@@ -173,14 +173,14 @@
 	OSStatus	(*Stop)(MIDIDriverRef __nonnull self);
 	
 	/*!
-		@function Configure
+		@fn Configure
 		@discussion
 			not currently used
 	*/
 	OSStatus	(*Configure)(MIDIDriverRef __nonnull self, MIDIDeviceRef device);
 
 	/*!
-		@function Send
+		@fn Send
 		@discussion
 			Send a MIDIPacketList to the destination endpoint whose refCons are being passed as
 			arguments.
@@ -188,7 +188,7 @@
 	OSStatus	(*Send)(MIDIDriverRef __nonnull self, const MIDIPacketList *pktlist, void *destRefCon1, void *destRefCon2);
 	
 	/*!
-		@function EnableSource
+		@fn EnableSource
 		@discussion
 			A client has opened or closed a connection, and now the server is telling the driver
 			that input from a particular source either does or does not have any listeners in
@@ -199,7 +199,7 @@
 	OSStatus	(*EnableSource)(MIDIDriverRef __nonnull self, MIDIEndpointRef src, Boolean enabled);
 	
 	/*!
-		@function Flush
+		@fn Flush
 		@discussion
 			Only for version 2 drivers (new for CoreMIDI 1.1).
 
@@ -210,7 +210,7 @@
 	OSStatus	(*Flush)(MIDIDriverRef __nonnull self, MIDIEndpointRef dest, void * __nullable destRefCon1, void * __nullable destRefCon2);
 
 	/*!
-		@function Monitor		
+		@fn Monitor
 		@discussion
 			Only for version 2 drivers (new for CoreMIDI 1.1).
 
@@ -222,6 +222,26 @@
 			facilities.
 	*/
 	OSStatus	(*Monitor)(MIDIDriverRef __nonnull self, MIDIEndpointRef dest, const MIDIPacketList *pktlist);
+    
+	/*!
+		@fn SendPackets
+		@discussion
+	 		Only for provisional drivers.
+	 
+			Send a MIDIEventList to the destination endpoint whose refCons are being passed as
+			arguments.
+	*/
+	OSStatus	(*SendPackets)(MIDIDriverRef __nonnull self, const MIDIEventList *pktlist, void *destRefCon1, void *destRefCon2);
+    
+    /*!
+		@fn MonitorEvents
+		@discussion
+			Only for provisional drivers.
+
+			Same as Monitor but uses MIDEventList, whose protocol may vary from MIDI 1.0.
+	*/
+	OSStatus	(*MonitorEvents)(MIDIDriverRef __nonnull self, MIDIEndpointRef dest, const MIDIEventList *pktlist);
+
 };
 
 
@@ -273,9 +293,25 @@
 /* 43C98C3C-306C-11D5-AF73-003065A8301E */
 
 /*!
+	@define			kMIDIDriverInterfaceXID
+ 
+	@abstract		The UUID for a provisional MIDI driver interface.
+ 
+	@discussion		See the description of the MIDIDriverInterface structure for
+					information about different versions of the MIDI driver interface.
+ 
+					This provisional driver interface is provided for the purpose of
+                    prototyping MIDI 2.0 driver support. This driver interface will be replaced
+                    in the future when transport specifications are defined.
+*/
+#define kMIDIDriverInterfaceXID \
+	CFUUIDGetConstantUUIDWithBytes(NULL, 0x2F, 0xD9, 0x4D, 0x0F, 0x8C, 0x2A, 0x48, 0x2A, 0x8A, 0xD8, 0x7D, 0x9E, 0xA3, 0x81, 0xC9, 0xC1)
+/* 2FD94D0F-8C2A-482A-8AD8-7D9EA381C9C1 */
+
+/*!
 	@constant		kMIDIDriverPropertyUsesSerial
 	
-	@discussion		This constant, "MIDIDriverUsesSerial", when defined to "YES" in a driver's 
+	@discussion		This constant, "MIDIDriverUsesSerial", when defined to "YES" in a driver's
 					bundle, tells MIDIServer that the driver uses serial ports and is eligible to
 					have serial ports assigned to it.
 					
@@ -319,7 +355,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus		MIDIDeviceCreate(MIDIDriverRef __nullable owner,
-							CFStringRef name, CFStringRef manufacturer, 
+							CFStringRef name, CFStringRef manufacturer,
 							CFStringRef model, MIDIDeviceRef *outDevice)
 																API_AVAILABLE(macos(10.0), ios(4.2));
 
@@ -420,7 +456,7 @@
 					These refCons are passed back to the driver in its Send() and Flush()
 					methods.
 					
-					RefCons are not persistent (i.e. they are not saved as part of a 
+					RefCons are not persistent (i.e. they are not saved as part of a
 					MIDISetup).  They need to be re-initialized in each call to Start().
 					
 					A typical use is to use one refCon to refer to a device, and a second
@@ -441,7 +477,7 @@
 /*!
 	@function		MIDIEndpointGetRefCons
 
-	@discussion		Obtain the refCons assigned to the endpoints 
+	@discussion		Obtain the refCons assigned to the endpoints
 	
 	@param			endpt
 						The endpoint whose refCons are to be return
@@ -451,7 +487,7 @@
 						On exit, the second refCon.
 	@result			An OSStatus result code.
 */
-extern OSStatus		MIDIEndpointGetRefCons(MIDIEndpointRef endpt, 
+extern OSStatus		MIDIEndpointGetRefCons(MIDIEndpointRef endpt,
 					void * __nonnull * __nullable ref1, void * __nonnull * __nullable ref2)
 																					API_AVAILABLE(macos(10.0), ios(4.2));
 
@@ -462,7 +498,7 @@
 	@function		MIDIGetDriverIORunLoop
 
 	@discussion		Drivers typically need to receive asynchronous I/O completion callbacks
-					on a high-priority thread.  To save drivers from the trouble of 
+					on a high-priority thread.  To save drivers from the trouble of
 					creating their own threads for this purpose, and to make efficient
 					use of system resources, the MIDIServer provides a thread which
 					drivers may use.
@@ -471,8 +507,8 @@
 					just dequeueing and encoding output packets, and decoding input packets
 					into MIDIPacketLists to be passed to MIDIReceived.
 	
-					This is a realtime-priority thread and shouldn't be used for anything other 
-					than I/O.  For lower-priority tasks, drivers can use the runloop which 
+					This is a realtime-priority thread and shouldn't be used for anything other
+					than I/O.  For lower-priority tasks, drivers can use the runloop which
 					was current when they were constructed.
 
 	@result			The CFRunLoopRef of the server's driver I/O thread.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2020-05-02 22:37:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2020-06-18 10:43:22.000000000 -0400
@@ -1,9 +1,9 @@
 /*
  	File:   	CoreMIDI/MIDIServices.h
  
- 	Contains:   API for communicating with MIDI hardware
+ 	Contains:   API for communicating with MIDI hardware with Universal MIDI Packets (UMP).
  
- 	Copyright:  (c) 2000-2015 by Apple Inc., all rights reserved.
+ 	Copyright:  (c) 2000-2020 by Apple Inc., all rights reserved.
  
  	Bugs?:  	For bug reports, consult the following page on
  				the World Wide Web:
@@ -11,7 +11,6 @@
  					http://developer.apple.com/bugreporter/
  
 */
-
 #ifndef __MIDIServices_h__
 #define __MIDIServices_h__
 
@@ -28,7 +27,7 @@
 	Devices may have multiple logically distinct sub-components, e.g. a MIDI synthesizer and a
 	pair of MIDI ports, both addressable via a USB port. These are called Entities.
 
-	Entities have any number of Endpoints, sources and destinations of 16-channel MIDI streams. 
+	Entities have any number of Endpoints, sources and destinations of 16-channel MIDI streams.
 	By grouping a device's endpoints into entities, the system has enough information for an
 	application to make reasonable default assumptions about how to communicate in a
 	bi-directional manner with each entity, as is necessary in MIDI librarian applications.
@@ -82,7 +81,7 @@
     @abstract       The error constants unique to Core MIDI.
     @discussion     These are the error constants that are unique to Core MIDI. Note that Core MIDI
                     functions may return other codes that are not listed here.
-	
+ 
 	@constant		kMIDIInvalidClient
 						An invalid MIDIClientRef was passed.
 	@constant		kMIDIInvalidPort
@@ -228,7 +227,7 @@
 
 		Since MIDI applications will tend to do a fair amount of math with the times of events,
 		it's more convenient to use a UInt64 than an AbsoluteTime.
-		
+ 
 		See CoreAudio/HostTime.h.
 */
 typedef UInt64							MIDITimeStamp;
@@ -265,9 +264,22 @@
 	kMIDIInvalidUniqueID = 0
 };
 
+/*!
+	@enum		MIDIProtocolID
+	@abstract	Specifies a MIDI protocol variant.
+	@var		kMIDIProtocol_1_0
+					MIDI 1.0.
+	@var		kMIDIProtocol_2_0
+					MIDI 2.0.
+*/
+typedef CF_ENUM(SInt32, MIDIProtocolID) {
+	kMIDIProtocol_1_0 = 1,
+	kMIDIProtocol_2_0 = 2,
+};
 
 // forward structure declarations
-typedef struct MIDIPacketList			MIDIPacketList;
+typedef struct MIDIEventList			MIDIEventList;			// Universal MIDI Packet
+typedef struct MIDIPacketList			MIDIPacketList;			// Legacy MIDI 1.0 Packets (deprecated)
 typedef struct MIDISysexSendRequest		MIDISysexSendRequest;
 typedef struct MIDINotification			MIDINotification;
 
@@ -281,7 +293,7 @@
 		This callback function is called when some aspect of the current MIDI setup changes. It
 		is called on the runloop (thread) on which MIDIClientCreate was first called.
 
-	@param			message	
+	@param			message
 						A structure containing information about what changed.
 	@param			refCon
 						The client's refCon passed to MIDIClientCreate.
@@ -297,13 +309,33 @@
 		is called on an arbitrary thread chosen by the implementation; thread-safety
 		is the responsibility of the block.
 
-	@param			message	
+	@param			message
 						A structure containing information about what changed.
 */
 typedef void
 (^MIDINotifyBlock)(const MIDINotification *message);
 
 /*!
+	@typedef		MIDIReceiveBlock
+	@abstract		A block receiving MIDI input.
+	@discussion
+		This is a callback block through which a client receives incoming MIDI messages.
+
+		A MIDIReceiveBlock is passed to the MIDIInputPortCreateWithProtocol and
+		MIDIDestinationCreateWithProtocol functions.  The CoreMIDI framework will create a
+		high-priority receive thread on your client's behalf, and from that thread, your
+		MIDIReceiveBlock will be called when incoming MIDI messages arrive.
+
+	@param			evtlist
+						The incoming MIDI message(s).
+	@param			srcConnRefCon
+						A refCon you passed to MIDIPortConnectSource, which
+						identifies the source of the data.
+*/
+typedef void
+(^MIDIReceiveBlock)(const MIDIEventList *evtlist, void * __nullable srcConnRefCon);
+
+/*!
 	@typedef		MIDIReadProc
 	@abstract		A function receiving MIDI input.
 	@discussion
@@ -316,7 +348,7 @@
 
 	@param			pktlist
 						The incoming MIDI message(s).
-	@param			readProcRefCon	
+	@param			readProcRefCon
 						The refCon you passed to MIDIInputPortCreate or
 						MIDIDestinationCreate
 	@param			srcConnRefCon
@@ -351,7 +383,7 @@
 	@abstract		A function called when a system-exclusive event has been completely sent.
 	@discussion
 		Callback function to notify the client of the completion of a call to MIDISendSysex.
-	
+ 
 	@param			request
 						The MIDISysexSendRequest which has completed, or been
 						aborted.
@@ -364,15 +396,82 @@
 
 #pragma pack(push, 4)
 /*!
+	@struct			MIDIEventPacket
+	@abstract		A series of simultaneous MIDI events in UMP format.
+ 
+	@field			timeStamp
+						The time at which the events occurred, if receiving MIDI,
+						or, if sending MIDI, the time at which the events are to
+						be played.  Zero means "now."  The time stamp applies
+						to the first byte or word in the packet.
+	@field			wordCount
+						The number of valid MIDI 32-bit words which follow, in data. (It
+						may be larger than 64 words if the packet is dynamically
+						allocated.)
+	@field			words
+						A variable-length stream of native-endian 32-bit Universal MIDI Packets.
+                        Running status is not allowed.  In the case of system-exclusive
+                        messages, a packet may only contain a single message, or portion
+                        of one, with no other MIDI events.
+ 
+                        Messages must always be syntactically complete; for example, for 64-bit
+                        message types, both words must be present in the same packet. The same
+                        MIDI message constraints from above apply here.
+ 
+                        (This is declared to be 256 bytes in length so clients don't have to
+                        create custom data structures in simple situations.)
+*/
+struct MIDIEventPacket
+{
+	MIDITimeStamp timeStamp;
+	UInt32 wordCount;
+	UInt32 words[64];
+};
+typedef struct MIDIEventPacket		MIDIEventPacket;
+
+/*!
+	@struct			MIDIEventList
+	@abstract		A variable-length list of MIDIEventPackets.
+	@discussion
+		The timestamps in the list must be in ascending order.
+
+		Note that the packets in the list, while defined as an array, may not be
+		accessed as an array, since they are variable-length.  To iterate through
+		the packets in an event list, use a loop such as:
+<pre>
+@textblock
+  MIDIEventPacket *packet = &packetList->packet[0];
+  for (int i = 0; i < packetList->numPackets; ++i) {
+	...
+	packet = MIDIEventPacketNext(packet);
+  }
+@/textblock
+</pre>
+	@field	protocol
+ 				The MIDI protocol variant of the events in the list.
+	@field	numPackets
+				The number of MIDIEventPacket structs in the list.
+	@field	packet
+				An open-ended array of variable-length MIDIEventPacket structs.
+*/
+struct MIDIEventList
+{
+	MIDIProtocolID protocol;
+	UInt32 numPackets;
+	MIDIEventPacket packet[1];
+};
+typedef struct MIDIEventList MIDIEventList;
+
+/*!
 	@struct			MIDIPacket
 	@abstract		A collection of simultaneous MIDI events.
-	
+ 
 	@field			timeStamp
 						The time at which the events occurred, if receiving MIDI,
 						or, if sending MIDI, the time at which the events are to
 						be played.  Zero means "now."  The time stamp applies
 						to the first MIDI byte in the packet.
-	@field			length		
+	@field			length
 						The number of valid MIDI bytes which follow, in data. (It
 						may be larger than 256 bytes if the packet is dynamically
 						allocated.)
@@ -381,7 +480,7 @@
 						is not allowed.  In the case of system-exclusive
 						messages, a packet may only contain a single message, or
 						portion of one, with no other MIDI events.
-						
+ 
 						The MIDI messages in the packet must always be complete,
 						except for system-exclusive.
 
@@ -403,7 +502,7 @@
 					one endpoint.
 	@discussion
 					The timestamps in the packet list must be in ascending order.
-					
+ 
 					Note that the packets in the list, while defined as an array, may not be
 					accessed as an array, since they are variable-length.  To iterate through
 					the packets in a packet list, use a loop such as:
@@ -416,12 +515,12 @@
   }
 @/textblock
 </pre>
-	
+ 
 					The MIDIPacketNext macro is especially important when considering that
 					the alignment requirements of MIDIPacket may differ between CPU architectures.
 					On Intel and PowerPC, MIDIPacket is unaligned. On ARM, MIDIPacket must be
 					4-byte aligned.
-	
+ 
 	@field			numPackets
 						The number of MIDIPackets in the list.
 	@field			packet
@@ -429,7 +528,7 @@
 */
 struct MIDIPacketList
 {
-	UInt32  			numPackets;	
+	UInt32  			numPackets;
 	MIDIPacket  		packet[1];
 };
 #pragma pack(pop)
@@ -437,7 +536,7 @@
 /*!
 	@struct			MIDISysexSendRequest
 	@abstract		A request to transmit a system-exclusive event.
-	
+ 
 	@field			destination
 						The endpoint to which the event is to be sent.
 	@field			data
@@ -490,8 +589,7 @@
 										New in Mac OS X 10.2.
 	@constant	kMIDIMsgThruConnectionsChanged	A persistent MIDI Thru connection was created
 										or destroyed.  No data.  New in Mac OS X 10.2.
-	@constant	kMIDIMsgSerialPortOwnerChanged	A persistent MIDI Thru connection was created
-										or destroyed.  No data.  New in Mac OS X 10.2.
+	@constant	kMIDIMsgSerialPortOwnerChanged	No data.  New in Mac OS X 10.2.
 	@constant	kMIDIMsgIOError			A driver I/O error occurred.
 */
 typedef CF_ENUM(SInt32, MIDINotificationMessageID) {
@@ -500,7 +598,7 @@
 	kMIDIMsgObjectRemoved			= 3,
 	kMIDIMsgPropertyChanged			= 4,
 	kMIDIMsgThruConnectionsChanged	= 5,
-	kMIDIMsgSerialPortOwnerChanged	= 6, 
+	kMIDIMsgSerialPortOwnerChanged	= 6,
 	kMIDIMsgIOError					= 7
 };
 
@@ -511,7 +609,7 @@
 	@discussion
 		A MIDINotification is a structure passed to a MIDINotifyProc or MIDINotifyBlock, when
 		CoreMIDI wishes to inform a client of a change in the state of the system.
-	
+ 
 	@field			messageID
 						type of message
 	@field			messageSize
@@ -528,7 +626,7 @@
 /*!
 	@struct			MIDIObjectAddRemoveNotification
 	@abstract		A message describing the addition or removal of an object.
-	
+ 
 	@field			messageID
 						type of message
 	@field			messageSize
@@ -556,7 +654,7 @@
 /*!
 	@struct			MIDIObjectPropertyChangeNotification
 	@abstract		A message describing the addition or removal of an object.
-	
+ 
 	@field			messageID
 						type of message
 	@field			messageSize
@@ -595,7 +693,7 @@
 	@constant		kMIDIPropertyName
 	@discussion
 		device/entity/endpoint property, string
-	
+ 
 		Devices, entities, and endpoints may all have names.  The recommended way to display an
 		endpoint's name is to ask for the endpoint name, and display only that name if it is
 		unique.  If it is non-unique, prepend the device name.
@@ -759,7 +857,7 @@
 		connected devices to devices).
 
 		The property is non-existant or 0 if there is no connection.
-		
+ 
 		Beginning with CoreMIDI 1.3 (Mac OS X 10.2), this property may also be a CFDataRef containing an array of
 		big-endian SInt32's, to allow specifying that a driver object connects to multiple
 		external objects (via MIDI thru-ing or splitting).
@@ -843,7 +941,7 @@
 
 		key "master" maps to a CFDataRef containing an AliasHandle referring to the device's
 		master name document. This is deprecated as of Mac OS X 10.10.
-		
+ 
 		key "masterDocumentPath" maps to a CFStringRef containing the filesystem path to the device's
 		master name document. (This is new as of Mac OS X 10.10, but since the CoreMIDI
 		implementation does not parse this dictionary, the convention can be safely ported
@@ -1132,6 +1230,17 @@
 */
 extern const CFStringRef	kMIDIPropertyDisplayName				API_AVAILABLE(macos(10.4), ios(4.2), tvos(12.0));
 
+/*!
+	constant		kMIDIPropertyProtocolID
+	@discussion
+		device/entity/endpoint property, MIDIProtocolID. Indicates the native protocol in which
+		the endpoint communicates. The value is set by the system on endpoints, when they are
+		created. Drivers may dynamically change the protocol of an endpoint as a result of a MIDI-CI
+		negotiation, by setting this property on the endpoint. Clients can observe changes to
+		this property.
+*/
+extern const CFStringRef	kMIDIPropertyProtocolID					API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
 //==================================================================================================
 #pragma mark	Clients
 /*!
@@ -1145,19 +1254,19 @@
 
 	@param			name
 						The client's name.
-	@param			notifyProc	
+	@param			notifyProc
 						An optional (may be NULL) callback function through which the client
 						will receive notifications of changes to the system.
-	@param			notifyRefCon 
+	@param			notifyRefCon
 						A refCon passed back to notifyRefCon
-	@param			outClient	
+	@param			outClient
 						On successful return, points to the newly-created MIDIClientRef.
 	@result			An OSStatus result code.
-	
+ 
 	@discussion
 		Note that notifyProc will always be called on the run loop which was current when
 		MIDIClientCreate was first called.
-	
+ 
 */
 extern OSStatus
 MIDIClientCreate(	CFStringRef					name,
@@ -1172,13 +1281,13 @@
 
 	@param			name
 						The client's name.
-	@param			outClient	
+	@param			outClient
 						On successful return, points to the newly-created MIDIClientRef.
 	@param			notifyBlock
 						An optional (may be NULL) block via which the client
 						will receive notifications of changes to the system.
 	@result			An OSStatus result code.
-	
+ 
 	@discussion
 		Note that notifyBlock is called on a thread chosen by the implementation.
 		Thread-safety is the block's responsibility.
@@ -1194,14 +1303,18 @@
 	@function   	MIDIClientDispose
 
 	@abstract   	Disposes a MIDIClient object.
-	
+ 
 	@param  		client
 						The client to dispose.
 	@result			An OSStatus result code.
 
 	@discussion
 		It is not essential to call this function; the CoreMIDI framework will automatically
-		dispose all MIDIClients when an application terminates.
+		dispose all MIDIClients when an application terminates. However, if this method is
+		called to dispose the last/only MIDIClient owned by an application, the MIDI server may
+		exit if there are no other MIDIClients remaining in the system, causing all subsequent calls
+		to MIDIClientCreate and MIDIClientCreateWithBlock by that application to fail. For this reason,
+		disposing all of an application's MIDIClients is strongly discouraged.
 */
 extern OSStatus
 MIDIClientDispose(	MIDIClientRef client )					API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
@@ -1213,6 +1326,40 @@
 */
 
 /*!
+	@function		MIDIInputPortCreateWithProtocol
+
+	@abstract 		Creates an input port through which the client may receive
+					incoming MIDI messages from any MIDI source.
+
+	@param			client
+						The client to own the newly-created port.
+	@param			portName
+						The name of the port.
+	@param			protocol
+ 						The MIDI protocol variant to be delivered to this port. The system
+						will automatically convert to this protocol as needed.
+	@param			outPort
+						On successful return, points to the newly-created
+						MIDIPort.
+	@param			receiveBlock
+						The MIDIReceiveBlock which will be called with incoming MIDI, from sources
+						connected to this port.
+	@result			An OSStatus result code.
+
+	@discussion
+		After creating a port, use MIDIPortConnectSource to establish an input connection from
+		any number of sources to your port.
+ 
+		readBlock will be called on a separate high-priority thread owned by CoreMIDI.
+*/
+extern OSStatus
+MIDIInputPortCreateWithProtocol(MIDIClientRef	client,
+								CFStringRef		portName,
+								MIDIProtocolID	protocol,
+								MIDIPortRef *	outPort,
+								MIDIReceiveBlock receiveBlock )	API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+/*!
 	@function		MIDIInputPortCreate
 
 	@abstract 		Creates an input port through which the client may receive
@@ -1235,15 +1382,17 @@
 	@discussion
 		After creating a port, use MIDIPortConnectSource to establish an input connection from
 		any number of sources to your port.
-		
+ 
 		readProc will be called on a separate high-priority thread owned by CoreMIDI.
 */
-extern OSStatus 
+extern OSStatus
 MIDIInputPortCreate(	MIDIClientRef		client,
 						CFStringRef			portName,
 						MIDIReadProc		readProc,
 						void * __nullable	refCon,
-						MIDIPortRef * 		outPort )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
+						MIDIPortRef * 		outPort )
+				API_DEPRECATED_WITH_REPLACEMENT("MIDIInputPortCreateWithProtocol",
+												macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
 
 /*!
 	@function		MIDIInputPortCreateWithBlock
@@ -1266,15 +1415,16 @@
 	@discussion
 		After creating a port, use MIDIPortConnectSource to establish an input connection from
 		any number of sources to your port.
-		
+ 
 		readBlock will be called on a separate high-priority thread owned by CoreMIDI.
 */
 extern OSStatus
 MIDIInputPortCreateWithBlock(	MIDIClientRef	client,
 								CFStringRef		portName,
 								MIDIPortRef *	outPort,
-								MIDIReadBlock	readBlock )	API_AVAILABLE(macos(10.11), ios(9.0), tvos(12.0));
-
+								MIDIReadBlock	readBlock )
+					API_DEPRECATED_WITH_REPLACEMENT("MIDIInputPortCreateWithProtocol",
+													macos(10.11, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
 
 /*!
 	@function		MIDIOutputPortCreate
@@ -1300,7 +1450,7 @@
 		multiple simultaneous MIDI streams to the same destination.
 */
 extern OSStatus
-MIDIOutputPortCreate(	MIDIClientRef	client, 
+MIDIOutputPortCreate(	MIDIClientRef	client,
 						CFStringRef		portName,
 						MIDIPortRef *	outPort )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
@@ -1332,23 +1482,21 @@
 						readProc is called with incoming MIDI from the source.
 	@param			source
 						The source from which to create the connection.
-	@param			connRefCon	
+	@param			connRefCon
 						This refCon is passed to the port's MIDIReadProc or MIDIReadBlock, as a way to
 						identify the source.
 	@result			An OSStatus result code.
-
-	@discussion
 */
 extern OSStatus
-MIDIPortConnectSource(	MIDIPortRef		port, 
-						MIDIEndpointRef	source, 
+MIDIPortConnectSource(	MIDIPortRef		port,
+						MIDIEndpointRef	source,
 						void * __nullable			connRefCon )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 /*!
 	@function		MIDIPortDisconnectSource
-	
-	@abstract 		Closes a previously-established source-to-input port 
+ 
+	@abstract 		Closes a previously-established source-to-input port
 					connection.
 
 	@param			port
@@ -1357,11 +1505,9 @@
 						The source from which to close a connection to the
 						specified port.
 	@result			An OSStatus result code.
-
-	@discussion
 */
 extern OSStatus
-MIDIPortDisconnectSource(	MIDIPortRef		port, 
+MIDIPortDisconnectSource(	MIDIPortRef		port,
 							MIDIEndpointRef	source )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
@@ -1376,7 +1522,7 @@
 
 	@abstract 		Returns the number of devices in the system.
 
-	@result			The number of devices in the system, or 0 if an error 
+	@result			The number of devices in the system, or 0 if an error
 					occurred.
 */
 extern ItemCount
@@ -1416,21 +1562,21 @@
 	@function		MIDIDeviceGetNumberOfEntities
 
 	@abstract 		Returns the number of entities in a given device.
-	
+ 
 	@param			device
 						The device being queried.
 
 	@result			The number of entities the device contains, or 0 if an
 					error occurred.
 */
-extern ItemCount 
+extern ItemCount
 MIDIDeviceGetNumberOfEntities(	MIDIDeviceRef device )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIDeviceGetEntity
 
 	@abstract 		Returns one of a given device's entities.
-	
+ 
 	@param			device
 						The device being queried.
 	@param			entityIndex0
@@ -1451,9 +1597,9 @@
 
 /*!
 	@function		MIDIEntityGetNumberOfSources
-	
+ 
 	@abstract 		Returns the number of sources in a given entity.
-	
+ 
 	@param			entity
 						The entity being queried
 
@@ -1467,7 +1613,7 @@
 	@function		MIDIEntityGetSource
 
 	@abstract 		Returns one of a given entity's sources.
-	
+ 
 	@param			entity
 						The entity being queried.
 	@param			sourceIndex0
@@ -1477,14 +1623,14 @@
 	@result			A reference to a source, or NULL if an error occurred.
 */
 extern MIDIEndpointRef
-MIDIEntityGetSource(	MIDIEntityRef entity, 
+MIDIEntityGetSource(	MIDIEntityRef entity,
 						ItemCount sourceIndex0 )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIEntityGetNumberOfDestinations
 
 	@abstract 		Returns the number of destinations in a given entity.
-	
+ 
 	@param			entity
 						The entity being queried
 
@@ -1498,7 +1644,7 @@
 	@function		MIDIEntityGetDestination
 
 	@abstract 		Returns one of a given entity's destinations.
-	
+ 
 	@param			entity
 						The entity being queried.
 	@param			destIndex0
@@ -1515,7 +1661,7 @@
 	@function		MIDIEntityGetDevice
 
 	@abstract 		Returns an entity's device.
-	
+ 
 	@param			inEntity
 						The entity being queried.
 	@param			outDevice
@@ -1548,7 +1694,7 @@
 
 	@abstract 		Returns one of the sources in the system.
 
-	@param			sourceIndex0	
+	@param			sourceIndex0
 						The index (0...MIDIGetNumberOfSources()-1) of the source
 						to return
 	@result			A reference to a source, or NULL if an error occurred.
@@ -1562,7 +1708,7 @@
 
 	@abstract 		Returns the number of destinations in the system.
 
-	@result			The number of destinations in the system, or 0 if an error 
+	@result			The number of destinations in the system, or 0 if an error
 					occurred.
 */
 extern ItemCount
@@ -1574,7 +1720,7 @@
 
 	@abstract 		Returns one of the destinations in the system.
 
-	@param			destIndex0	
+	@param			destIndex0
 						The index (0...MIDIGetNumberOfDestinations()-1) of the
 						destination to return
 	@result			A reference to a destination, or NULL if an error occurred.
@@ -1586,12 +1732,12 @@
 	@function		MIDIEndpointGetEntity
 
 	@abstract 		Returns an endpoint's entity.
-	
+ 
 	@param			inEndpoint
 						The endpoint being queried.
 	@param			outEntity
 						On exit, the endpoint's owning entity, or NULL if none.
-	
+ 
 	@discussion
 		Virtual sources and destinations don't have entities.
 */
@@ -1600,6 +1746,48 @@
 							MIDIEntityRef * __nullable		outEntity)	API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
+	@function		MIDIDestinationCreateWithProtocol
+
+	@abstract 		Creates a virtual destination in a client.
+
+	@param			client
+						The client owning the virtual destination.
+	@param			name
+						The name of the virtual destination.
+	@param			protocol
+ 						The MIDI protocol variant to be delivered to this destination. The system
+						will automatically convert to this protocol as needed.
+	@param			outDest
+						On successful return, a pointer to the newly-created
+						destination.
+	@param			readBlock
+						The MIDIReceiveBlock to be called when a client sends MIDI to the virtual
+						destination.
+	@result			An OSStatus result code.
+
+	@discussion
+		The specified readBlock gets called when clients send MIDI to your virtual destination.
+
+		Drivers need not call this; when they create devices and entities, sources and
+		destinations are created at that time.
+ 
+		After creating a virtual destination, it's a good idea to assign it the same unique ID
+		it had the last time your application created it. (Although you should be prepared for
+		this to fail in the unlikely event of a collision.) This will permit other clients
+		to retain persistent references to your virtual destination more easily.
+ 
+		See the discussion of kMIDIPropertyAdvanceScheduleTimeMuSec for notes about the
+		relationship between when a sender sends MIDI to the destination and when it is
+		received.
+*/
+extern OSStatus
+MIDIDestinationCreateWithProtocol(	MIDIClientRef 	client,
+									CFStringRef  		name,
+									MIDIProtocolID		protocol,
+									MIDIEndpointRef *	outDest,
+									MIDIReceiveBlock	readBlock ) API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+/*!
 	@function		MIDIDestinationCreate
 
 	@abstract 		Creates a virtual destination in a client.
@@ -1623,22 +1811,24 @@
 
 		Drivers need not call this; when they create devices and entities, sources and
 		destinations are created at that time.
-		
+ 
 		After creating a virtual destination, it's a good idea to assign it the same unique ID
 		it had the last time your application created it. (Although you should be prepared for
 		this to fail in the unlikely event of a collision.) This will permit other clients
 		to retain persistent references to your virtual destination more easily.
-		
+ 
 		See the discussion of kMIDIPropertyAdvanceScheduleTimeMuSec for notes about the
 		relationship between when a sender sends MIDI to the destination and when it is
 		received.
 */
 extern OSStatus
-MIDIDestinationCreate(	MIDIClientRef 		client, 
+MIDIDestinationCreate(	MIDIClientRef 		client,
 						CFStringRef  		name,
 						MIDIReadProc 		readProc,
 						void * __nullable	refCon,
-						MIDIEndpointRef *	outDest )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
+						MIDIEndpointRef *	outDest )
+				API_DEPRECATED_WITH_REPLACEMENT("MIDIDestinationCreateWithProtocol",
+												macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
 
 /*!
 	@function		MIDIDestinationCreateWithBlock
@@ -1662,12 +1852,12 @@
 
 		Drivers need not call this; when they create devices and entities, sources and
 		destinations are created at that time.
-		
+ 
 		After creating a virtual destination, it's a good idea to assign it the same unique ID
 		it had the last time your application created it. (Although you should be prepared for
 		this to fail in the unlikely event of a collision.) This will permit other clients
 		to retain persistent references to your virtual destination more easily.
-		
+ 
 		See the discussion of kMIDIPropertyAdvanceScheduleTimeMuSec for notes about the
 		relationship between when a sender sends MIDI to the destination and when it is
 		received.
@@ -1676,7 +1866,46 @@
 MIDIDestinationCreateWithBlock(	MIDIClientRef 		client,
 								CFStringRef  		name,
 								MIDIEndpointRef * 	outDest,
-								MIDIReadBlock 		readBlock ) API_AVAILABLE(macos(10.11), ios(9.0), tvos(12.0));
+								MIDIReadBlock 		readBlock )
+					API_DEPRECATED_WITH_REPLACEMENT("MIDIDestinationCreateWithProtocol",
+													macos(10.11, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
+
+/*!
+	@function		MIDISourceCreateWithProtocol
+	 
+	@abstract 		Creates a virtual source in a client.
+	 
+	@param			client
+	 					The client owning the virtual source.
+	@param			name
+						The name of the virtual source.
+ 	@param			protocol
+ 						The MIDI protocol variant to be sent from this source. The system
+ 						will automatically convert from this protocol to the protocol of
+ 						the destination as needed.
+	@param			outSrc
+	 					On successful return, a pointer to the newly-created
+	 					source.
+	@result			An OSStatus result code.
+	 
+	@discussion
+	Drivers need not call this; when they create devices and entities, sources and
+	destinations are created at that time.
+	 
+	After creating a virtual source, use MIDIReceivedEventList to transmit MIDI messages from your
+	virtual source to any clients connected to the virtual source.
+	 
+	After creating a virtual source, it's a good idea to assign it the same unique ID it had
+	the last time your application created it. (Although you should be prepared for this to
+	fail in the unlikely event of a collision.) This will permit other clients to retain
+	persistent references to your virtual source more easily.
+*/
+	
+extern OSStatus
+MIDISourceCreateWithProtocol(	MIDIClientRef 		client,
+								CFStringRef  		name,
+								MIDIProtocolID		protocol,
+								MIDIEndpointRef * 	outSrc ) API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
 
 /*!
 	@function		MIDISourceCreate
@@ -1705,10 +1934,11 @@
 		persistent references to your virtual source more easily.
 */
 extern OSStatus
-MIDISourceCreate(	MIDIClientRef 		client, 
+MIDISourceCreate(	MIDIClientRef 		client,
 					CFStringRef  		name,
-					MIDIEndpointRef * 	outSrc )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
-
+					MIDIEndpointRef * 	outSrc )
+			API_DEPRECATED_WITH_REPLACEMENT("MIDISourceCreateWithProtocol",
+											macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
 
 /*!
 	@function		MIDIEndpointDispose
@@ -1733,8 +1963,8 @@
 	@function		MIDIGetNumberOfExternalDevices
 
 	@abstract 		Returns the number of external MIDI devices in the system.
-					
-	@result			The number of external devices in the system, or 0 if an error 
+ 
+	@result			The number of external devices in the system, or 0 if an error
 					occurred.
 
 	@discussion
@@ -1771,7 +2001,7 @@
 	@function		MIDIObjectGetIntegerProperty
 
 	@abstract 		Gets an object's integer-type property.
-	
+ 
 	@param			obj
 						The object whose property is to be returned.
 	@param			propertyID
@@ -1784,7 +2014,7 @@
 		(See the MIDIObjectRef documentation for information about properties.)
 */
 extern OSStatus
-MIDIObjectGetIntegerProperty(	MIDIObjectRef	obj, 
+MIDIObjectGetIntegerProperty(	MIDIObjectRef	obj,
 								CFStringRef		propertyID,
 								SInt32 *		outValue )	API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
@@ -1792,7 +2022,7 @@
 	@function		MIDIObjectSetIntegerProperty
 
 	@abstract 		Sets an object's integer-type property.
-	
+ 
 	@param			obj
 						The object whose property is to be altered.
 	@param			propertyID
@@ -1805,7 +2035,7 @@
 		(See the MIDIObjectRef documentation for information about properties.)
 */
 extern OSStatus
-MIDIObjectSetIntegerProperty(	MIDIObjectRef	obj, 
+MIDIObjectSetIntegerProperty(	MIDIObjectRef	obj,
 								CFStringRef		propertyID,
 								SInt32			value )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
@@ -1834,7 +2064,7 @@
 	@function		MIDIObjectSetStringProperty
 
 	@abstract 		Sets an object's string-type property.
-	
+ 
 	@param			obj
 						The object whose property is to be altered.
 	@param			propertyID
@@ -1847,7 +2077,7 @@
 		(See the MIDIObjectRef documentation for information about properties.)
 */
 extern OSStatus
-MIDIObjectSetStringProperty(	MIDIObjectRef	obj, 
+MIDIObjectSetStringProperty(	MIDIObjectRef	obj,
 								CFStringRef		propertyID,
 								CFStringRef		str )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
@@ -1859,7 +2089,7 @@
 	@discussion
 (See the MIDIObjectRef documentation for information
 					about properties.)
-		
+ 
 	@param			obj
 						The object whose property is to be returned.
 	@param			propertyID
@@ -1877,7 +2107,7 @@
 	@function		MIDIObjectSetDataProperty
 
 	@abstract 		Sets an object's data-type property.
-	
+ 
 	@param			obj
 						The object whose property is to be altered.
 	@param			propertyID
@@ -1890,7 +2120,7 @@
 		(See the MIDIObjectRef documentation for information about properties.)
 */
 extern OSStatus
-MIDIObjectSetDataProperty(		MIDIObjectRef	obj, 
+MIDIObjectSetDataProperty(		MIDIObjectRef	obj,
 								CFStringRef		propertyID,
 								CFDataRef		data )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
@@ -1920,7 +2150,7 @@
 	@function		MIDIObjectSetDictionaryProperty
 
 	@abstract 		Sets an object's dictionary-type property.
-	
+ 
 	@param			obj
 						The object whose property is to be altered.
 	@param			propertyID
@@ -1933,13 +2163,13 @@
 		(See the MIDIObjectRef documentation for information about properties.)
 */
 extern OSStatus
-MIDIObjectSetDictionaryProperty(MIDIObjectRef	obj, 
+MIDIObjectSetDictionaryProperty(MIDIObjectRef	obj,
 								CFStringRef		propertyID,
 								CFDictionaryRef dict )		API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectGetProperties
-	
+ 
 	@abstract		Gets all of an object's properties.
 
 	@param			obj
@@ -1959,13 +2189,13 @@
 		Properties which an object inherits from its owning object (if any) are not included.
 */
 extern OSStatus
-MIDIObjectGetProperties(		MIDIObjectRef 		obj, 
+MIDIObjectGetProperties(		MIDIObjectRef 		obj,
 								CFPropertyListRef __nullable * __nonnull outProperties,
 								Boolean				deep )	API_AVAILABLE(macos(10.1), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIObjectRemoveProperty
-	
+ 
 	@abstract		Removes an object's property.
 
 	@param			obj
@@ -1973,11 +2203,9 @@
 	@param			propertyID
 						The property to be removed.
 	@result			An OSStatus result code.
-
-	@discussion
 */
 extern OSStatus
-MIDIObjectRemoveProperty(		MIDIObjectRef 		obj, 
+MIDIObjectRemoveProperty(		MIDIObjectRef 		obj,
 								CFStringRef			propertyID )
 															API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
@@ -2000,14 +2228,11 @@
 						if none found.
 	@result			An OSStatus error code, including kMIDIObjectNotFound if there
 					is no object with the specified uniqueID.
-
-	@discussion
 */
 extern OSStatus
 MIDIObjectFindByUniqueID(	MIDIUniqueID 		inUniqueID,
 							MIDIObjectRef * __nullable outObject,
 							MIDIObjectType * __nullable outObjectType)
-							
 															API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 //==================================================================================================
@@ -2017,6 +2242,28 @@
 */
 
 /*!
+	@function		MIDISendEventList
+
+	@abstract 		Sends MIDI to a destination.
+
+	@param			port
+						The output port through which the MIDI is to be sent.
+	@param			dest
+						The destination to receive the events.
+	@param			evtlist
+						The MIDI events to be sent.
+	@result			An OSStatus result code.
+
+	@discussion
+		Events with future timestamps are scheduled for future delivery.  CoreMIDI performs
+		any needed MIDI merging.
+*/
+extern OSStatus
+MIDISendEventList(	MIDIPortRef 				port,
+					MIDIEndpointRef 			dest,
+					const MIDIEventList *		evtlist )	API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+/*!
 	@function		MIDISend
 
 	@abstract 		Sends MIDI to a destination.
@@ -2034,26 +2281,53 @@
 		any needed MIDI merging.
 */
 extern OSStatus
-MIDISend(	MIDIPortRef 			port, 
-			MIDIEndpointRef 		dest, 
-			const MIDIPacketList *	pktlist )				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
-				
+MIDISend(	MIDIPortRef 			port,
+			MIDIEndpointRef 		dest,
+			const MIDIPacketList *	pktlist )
+	API_DEPRECATED_WITH_REPLACEMENT("MIDISendEventList",
+									macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
+    
 /*!
 	@function		MIDISendSysex
 
 	@abstract 		Sends a single system-exclusive event, asynchronously.
 
-	@param			request	
+	@param			request
 						Contains the destination, and a pointer to the MIDI data to be sent.
 	@result			An OSStatus result code.
 
 	@discussion
 		request->data must point to a single MIDI system-exclusive message, or portion thereof.
 */
-extern OSStatus 
+extern OSStatus
 MIDISendSysex(	MIDISysexSendRequest *request )				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
+	@function		MIDIReceivedEventList
+
+	@abstract 		Distributes incoming MIDI from a source to the client input ports
+					which are connected to that source.
+
+	@param			src
+						The source which is transmitting MIDI.
+	@param			evtlist
+						The MIDI events to be transmitted.
+	@result			An OSStatus result code.
+
+	@discussion
+		Drivers should call this function when receiving MIDI from a source.
+
+		Clients which have created virtual sources, using MIDISourceCreateWithProtocol, should call this
+		function when the source is generating MIDI.
+ 
+		Unlike MIDISendEventList(), a timestamp of 0 is not equivalent to "now"; the driver or virtual
+		source is responsible for putting proper timestamps in the packets.
+*/
+extern OSStatus
+MIDIReceivedEventList(	MIDIEndpointRef			src,
+						const MIDIEventList *	evtlist )	API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+/*!
 	@function		MIDIReceived
 
 	@abstract 		Distributes incoming MIDI from a source to the client input ports
@@ -2070,19 +2344,21 @@
 
 		Clients which have created virtual sources, using MIDISourceCreate, should call this
 		function when the source is generating MIDI.
-		
+ 
 		Unlike MIDISend(), a timestamp of 0 is not equivalent to "now"; the driver or virtual
 		source is responsible for putting proper timestamps in the packets.
 */
-extern OSStatus 
-MIDIReceived(	MIDIEndpointRef			src, 
-				const MIDIPacketList * 	pktlist )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
+extern OSStatus
+MIDIReceived(	MIDIEndpointRef			src,
+				const MIDIPacketList * 	pktlist )
+		API_DEPRECATED_WITH_REPLACEMENT("MIDIReceivedEventList",
+										macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
 
 /*!
 	@function		MIDIFlushOutput
-	
+ 
 	@abstract		Unschedules previously-sent packets.
-					
+ 
 	@param			dest
 						All pending events scheduled to be sent to this destination
 						are unscheduled.  If NULL, the operation applies to
@@ -2099,10 +2375,10 @@
 	@function		MIDIRestart
 
 	@abstract 		Stops and restarts MIDI I/O.
-	
+ 
 	@discussion
 		This is useful for forcing CoreMIDI to ask its drivers to rescan for hardware.
-	
+ 
 	@result			An OSStatus result code.
 */
 extern OSStatus
@@ -2111,7 +2387,85 @@
 
 
 //==================================================================================================
-#pragma mark Packet Lists
+#pragma mark Event Lists
+
+/*!
+	@functiongroup	Event Lists
+*/
+
+#ifdef CF_INLINE
+    /*!
+     @function		MIDIEventPacketNext
+     
+     @abstract 		Advances a MIDIEventPacket pointer to the MIDIEventPacket which immediately follows it
+					in memory if it is part of a MIDIEventList.
+     
+     @param			pkt
+						A pointer to a MIDIPacket in a MIDIPacketList.
+     @result		The subsequent packet in the MIDIPacketList.
+*/
+CF_INLINE MIDIEventPacket *MIDIEventPacketNext(const MIDIEventPacket *pkt)
+{
+	return	(MIDIEventPacket *)(&pkt->words[pkt->wordCount]);
+}
+#else
+	#define MIDIEventPacketNext(pkt)	(MIDIEventPacket *)(&pkt->words[pkt->wordCount])
+#endif
+
+/*!
+	@function		MIDIEventListInit
+
+	@abstract 		Prepares a MIDIEventList to be built up dynamically.
+ 
+	@param			evtlist
+						The event list to be initialized.
+
+	@result			A pointer to the first MIDIEventPacket in the event list.
+*/
+extern MIDIEventPacket *
+MIDIEventListInit(	MIDIEventList *evtlist,
+					MIDIProtocolID protocol)			API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+/*!
+	@function		MIDIEventListAdd
+
+	@abstract 		Adds a MIDI event to a MIDIEventList.
+ 
+	@param			evtlist
+						The event list to which the event is to be added.
+	@param			listSize
+						The capacity, in bytes, of the event list.
+	@param			curPacket
+						A packet pointer returned by a previous call to
+						MIDIEventListInit or MIDIEventListAdd for this packet
+						list.
+	@param			time
+						The new event's time.
+	@param			wordCount
+						The number of valid MIDI 32-bit words which follow, in data.
+	@param			words
+						The new event.  May be a single MIDI event, or a partial
+						sys-ex event.  Running status is <b>not</b> permitted.
+	@result			Returns null if there was not room in the packet for the
+					event; otherwise returns a packet pointer which should be
+					passed as curPacket in a subsequent call to this function.
+
+	@discussion
+		The maximum size of a event list is 65536 bytes. Large sysex messages must be sent in
+		smaller event lists.
+ 
+		Note that events must use the same protocol as was passed to MIDIEventListInit().
+*/
+extern MIDIEventPacket *
+MIDIEventListAdd(	MIDIEventList *		evtlist,
+					ByteCount			listSize,
+					MIDIEventPacket *	curPacket,
+					MIDITimeStamp		time,
+					ByteCount			wordCount,
+					const UInt32 *		words)			API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+//==================================================================================================
+#pragma mark Packet Lists (Deprecated in favor of Event Lists)
 
 /*!
 	@functiongroup	Packet Lists
@@ -2121,7 +2475,7 @@
 /*!
 	@function		MIDIPacketNext
 
-	@abstract 		Advances a MIDIPacket pointer to the MIDIPacket which immediately follows it 
+	@abstract 		Advances a MIDIPacket pointer to the MIDIPacket which immediately follows it
 					in memory if it is part of a MIDIPacketList.
 
 	@param			pkt
@@ -2151,21 +2505,22 @@
 	@function		MIDIPacketListInit
 
 	@abstract 		Prepares a MIDIPacketList to be built up dynamically.
-	
+ 
 	@param			pktlist
 						The packet list to be initialized.
 
 	@result			A pointer to the first MIDIPacket in the packet list.
 */
 extern MIDIPacket *
-MIDIPacketListInit(	MIDIPacketList *pktlist )				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
-
+MIDIPacketListInit(	MIDIPacketList *pktlist )
+			API_DEPRECATED_WITH_REPLACEMENT("MIDIEventListInit",
+											macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
 
 /*!
 	@function		MIDIPacketListAdd
 
 	@abstract 		Adds a MIDI event to a MIDIPacketList.
-	
+ 
 	@param			pktlist
 						The packet list to which the event is to be added.
 	@param			listSize
@@ -2195,7 +2550,9 @@
 					MIDIPacket *		curPacket,
 					MIDITimeStamp		time,
 					ByteCount			nData,
-					const Byte *		data)			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
+					const Byte *		data)
+			API_DEPRECATED_WITH_REPLACEMENT("MIDIEventListAdd",
+											macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
 
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h	2020-05-02 22:37:43.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h	2020-06-18 10:42:06.000000000 -0400
@@ -192,12 +192,47 @@
 
 //  -----------------------------------------------------------------------------
 /*!
+	@function		MIDIDeviceNewEntity
+
+	@discussion		Drivers call this function to specify one of the entities that
+					comprise a device.
+					
+					Non-drivers may call this function as of macOS 10.16 & iOS 14 to
+					add entities to external devices.
+	
+	@param			device
+						The device to which an entity is to be added.
+	@param			name
+						The name of the new entity.
+	@param			protocol
+						The MIDI protocol variant used by the sources and
+						destinations that comprise this entity.
+	@param			embedded
+						True if this entity is inside the device, false if the
+						entity simply consists of external connectors to which
+						other devices can be attached.
+	@param			numSourceEndpoints
+						The number of source endpoints the entity has.
+	@param			numDestinationEndpoints
+						The number of destination endpoints the entity has.
+	@param			newEntity
+						On successful return, points to the newly-created entity.
+	@result			An OSStatus result code.
+*/
+extern OSStatus
+MIDIDeviceNewEntity(MIDIDeviceRef device, CFStringRef name, MIDIProtocolID protocol,
+					Boolean embedded, ItemCount numSourceEndpoints,
+					ItemCount numDestinationEndpoints, MIDIEntityRef *newEntity)
+															API_AVAILABLE(macos(10.16), ios(14.0));
+
+//  -----------------------------------------------------------------------------
+/*!
 	@function		MIDIDeviceAddEntity
 
 	@discussion		Drivers call this function to specify one of the entities that 
 					comprise a device.
 					
-					Non-drivers may call this function as of CoreMIDI 1.1, to
+					Non-drivers may call this function as of CoreMIDI 1.1 to
 					add entities to external devices.
 	
 	@param			device
@@ -220,7 +255,7 @@
 MIDIDeviceAddEntity(MIDIDeviceRef device, CFStringRef name, 
 					Boolean embedded, ItemCount numSourceEndpoints,
 					ItemCount numDestinationEndpoints, MIDIEntityRef *newEntity)
-																API_AVAILABLE(macos(10.0), ios(4.2));
+				API_DEPRECATED_WITH_REPLACEMENT("MIDIDeviceNewEntity", macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -249,6 +284,9 @@
 					or remove an entity's endpoints.
 					
 					New for CoreMIDI 1.3.
+
+					The MIDIProtocolID of new endpoints is initially the same as that of
+					the entity.
 	
 	@param			entity
 						The entity whose endpoints are to be manipulated.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h	2020-05-02 22:40:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h	2020-06-18 10:42:06.000000000 -0400
@@ -281,7 +281,6 @@
     @function   MIDIThruConnectionParamsInitialize
     @abstract   Fills a MIDIThruConnectionParams with default values.
     @param      inConnectionParams  The struct to be initialized.
-    @result     An OSStatus result code.
     @discussion
         This convenience function fills the connection structure with default values:
 no endpoints, no transformations (mostly zeroes except for the channel map).
@@ -305,7 +304,6 @@
     @param      outConnection
                     On successful return, a reference to the newly-created connection.
     @result     An OSStatus result code.
-    @discussion
 */
 extern OSStatus
 MIDIThruConnectionCreate(   CFStringRef __nullable          inPersistentOwnerID,
@@ -319,7 +317,6 @@
     @param      connection
                     The connection to be disposed
     @result     An OSStatus result code.
-    @discussion
 */
 extern OSStatus
 MIDIThruConnectionDispose(  MIDIThruConnectionRef           connection )
@@ -350,7 +347,6 @@
     @param      inConnectionParams
                     The connection's new MIDIThruConnectionParams in a CFDataRef
     @result     An OSStatus result code.
-    @discussion
 */
 extern OSStatus
 MIDIThruConnectionSetParams(MIDIThruConnectionRef           connection,
@@ -365,7 +361,6 @@
     @param      outConnectionList
                     On successful return, a CFDataRef containing an array of MIDIThruConnectionRef's.
     @result     An OSStatus result code.
-    @discussion
 */
 extern OSStatus
 MIDIThruConnectionFind(     CFStringRef                     inPersistentOwnerID,

```