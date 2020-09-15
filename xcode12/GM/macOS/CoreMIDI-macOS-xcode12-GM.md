#CoreMIDI.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h	2020-08-13 09:32:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/CoreMIDI.h	2020-06-06 00:04:48.000000000 -0400
@@ -3,12 +3,12 @@
  
  	Contains:   Umbrella header for the CoreMIDI framework.
  
- 	Copyright:  (c) 2000-2020 by Apple Inc., all rights reserved.
+ 	Copyright:  (c) 2000-2018 by Apple Inc., all rights reserved.
  
  	Bugs?:  	For bug reports, consult the following page on
  				the World Wide Web:
  
- 					http://feedbackassistant.apple.com/
+ 					http://developer.apple.com/bugreporter/
  
 */
 
@@ -19,7 +19,6 @@
 #include <CoreMIDI/MIDISetup.h>
 #include <CoreMIDI/MIDIThruConnection.h>
 #include <CoreMIDI/MIDIDriver.h>
-#include <CoreMIDI/MIDIMessages.h>
 
 #if TARGET_OS_IPHONE && __OBJC__
 #import <CoreMIDI/MIDINetworkSession.h>
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2020-08-21 13:01:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2020-08-10 13:41:01.000000000 -0400
@@ -3,183 +3,62 @@
  
  Contains:   API for MIDI Capability Inquiry (MIDI-CI)
  
- Copyright:  (c) 2018-2020 by Apple Inc., all rights reserved.
+ Copyright:  (c) 2018 by Apple Inc., all rights reserved.
  
  Bugs?:      For bug reports, consult the following page on
  the World Wide Web:
  
- http://feedbackassistant.apple.com/
+ http://developer.apple.com/bugreporter/
  */
 
 // This API requires the modern Objective-C runtime.
-#if !defined(MIDICapabilityInquiry_h)
+#if !defined(MIDICapabilityInquiry_h) && defined(__OBJC2__)
 #define MIDICapabilityInquiry_h
 
-/*!
-    @header MIDICapabilityInquiry.h
-
-    This is the header file for MIDI Capability Inquiry (MIDI-CI) system services.
-
-	API Overview
-	------------
-	
-    MIDI-CI is the portion of MIDI 2.0 that allows for the selection of data protocol and the
-    advertisement and manipulation of profiles and properties. These three capabilities are
-    sometimes referred to as the three P's. MIDI 2.0 (and specifically MIDI-CI) are bidirectional
-    protocols, unlike MIDI 1.0 which could be unidirectional or bidirectional.
-
-    The two sides of MIDI-CI communication are the Initiator and Responder. Most MIDI-CI messages
-    can only be sent from the Initiator or from the Responder, but a small number of messages could
-    originate from the Initiator or the Responder.
-
-    MIDI client processes playing the Initiator roles of a MIDI-CI connection use the MIDICISession
-    API, which allows for profile and property manipulation on the associated responder. MIDI client
-    processes that wish to advertise their own profile and property capabilities use the MIDICIResponder
-    API, which is capable of sending Responder-originated MIDI-CI messages to Initiators.
-
-	Implementation overview
-	-----------------------
-	
-    With MIDI-CI beta enabled, Universal MIDI System Exclusive (SysEx) messages are filtered from the
-    I/O stream and sent to the MIDI-CI subsystem for routing and handling. Other SysEx messages are
-    untouched. In the release API, filtering will be on by default, and Universal MIDI SysEx messages
-    with associated CoreMIDI API will only be received and routed by the MIDI-CI subsystem.
- 
-    Discovering MIDI-CI capable nodes managed by CoreMIDI is accomplished with MIDICIDiscoveryManager,
-    which sends a MIDI-CI discovery message to all MIDI destinations in the system and aggregates the
-    respondents as MIDICIDiscoveredNode objects.
-        
-    After MIDI-CI discovery has been performed, a MIDI client process may act as Initiator by creating
-    a MIDICISession using a MIDICIDiscoveredNode. The MIDICISession is synchronously returned prior to
-    capability inquiry, and the supplied handler is invoked once the results are received or after
-    timeout. Any available profiles may then be examined/toggled for each channel and the whole port
-    (represented  by MIDI channel 0x7F).
-    
-    No API for protocol negotiation is currently supplied. CoreMIDI is MIDI 2.0-capable system-wide
-    and will not only select the appropriate protocol for connected hardware but will also automatically
-    convert between MIDI 1.0 and MIDI 2.0 protocol as needed. See MIDIServices.h for API guidelines and
-    usage for MIDI 2.0 protocol and Universal MIDI Packets (UMP).
-    
-    Additionally, no explicit property exchange API is provided. However, property exchange can be
-    accomplished by performing first performing MIDI-CI discovery and then sending the appropriate
-    Universal MIDI SysEx messages to the supplied destination and monitoring the MIDICISession's
-    supplied source. Responses to Has Property, Get Property, Set Property, and Subscribe to
-    Property messages are not filtered by the MIDI-CI subsystem and can be received by any MIDI client.
-    However, Property Exchange capabilities must still be discovered using API first since the
-    Inquiry: Property Exchange Capabilities (msg ID 0x30) and Reply to Property Exchange Capabilities
-    (msg ID 0x31) are reserved by CoreMIDI.
-     
-    A MIDI client process may also/instead play the role of responder by creating a MIDICIResponderDelegate
-    and then a MIDICIResponder. Similarly to MIDICISession, a MIDICIResponder may advertise property
-    capabilities, but the details of property exchange rely on the implementation.
- 
-    Please visit http://www.midi.org/specifications for more information on MIDI Capability Inquiry
-    and a list of currently defined capabilities.
-*/
-
-
 #import <CoreMIDI/MIDIServices.h>
-
-/// MIDI Channel, 0~15 (channels 1 through 16, respectively), or MIDIChannelsWholePort.
-/// Per the MIDI-CI specification, this is always a single byte.
-typedef uint8_t MIDIChannelNumber;
-
-/// All MIDI-CI methods involving a channel number use 0x7f to mean "the whole port", i.e. all
-/// channels.
-static const MIDIChannelNumber MIDIChannelsWholePort = 0x7f;
-
-/*!
- @struct MIDICIDeviceIdentification
- @brief  struct describing a MIDI-CI device.
- */
-struct MIDICIDeviceIdentification {
-    uint8_t manufacturer[3];
-    uint8_t family[2];
-    uint8_t modelNumber[2];
-    uint8_t revisionLevel[4];
-    uint8_t reserved[5];		// always zero
-};
-typedef struct MIDICIDeviceIdentification MIDICIDeviceIdentification;
-
-#if defined(__OBJC2__)
 #import <Foundation/Foundation.h>
 #import <stdint.h>
 
-#define MIDICI1_0_AVAILABILITY API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
-#define MIDICI1_1_AVAILABILITY API_AVAILABLE(macos(11.0), ios(14.0)) API_UNAVAILABLE(watchos, tvos)
-
 NS_ASSUME_NONNULL_BEGIN
 
 // Forward declarations.
 @class MIDICISession;
 @class MIDICIProfile;
-@class MIDICIProfileState;
-@class MIDICIResponder;
-@class MIDICIDiscoveredNode;
-
-//! The unique MIDI-CI negotiation identifier (MUID) used for a MIDICIResponder connection.
-//! Per the MIDI-CI specification, this is a randomly assigned 28-bit integer.
-typedef NSNumber * MIDICIInitiatiorMUID;
-
-//! An array of MIDICIProfileState objects that describes the profile
-//! configuration for all channels for a reachable MIDI-CI node.
-typedef NSArray<MIDICIProfileState *> MIDICIProfileStateList;
 
-// =================================================================================================
+/// MIDI Channel, 0~15 (channels 1 through 16, respectively), or MIDIChannelsWholePort. (Per the specifications, this is always a single byte.)
+typedef uint8_t MIDIChannelNumber;
+
+/// All MIDI-CI methods involving a channel number use 0x7f to mean "the whole port", i.e. all
+/// channels.
+static const MIDIChannelNumber MIDIChannelsWholePort = 0x7f;
 
 /*!
- 	@class		MIDICIDeviceInfo
- 	@brief  	An NSObject containing basic information about a MIDI-CI-capable node.
+ 	@struct MIDICIDeviceIdentification
+ 	@brief  Object describing a MIDI-CI device.
 */
-MIDICI1_1_AVAILABILITY
-@interface MIDICIDeviceInfo : NSObject <NSSecureCoding>
-
-/// The MIDI System Exclusive ID of the device manufacturer, 3 bytes long. One-byte SysEx IDs are
-/// padded with trailing zeroes (e.g., Apple's System Exclusive ID, 0x11, would be expressed as 0x110000).
-@property (nonatomic, readonly) NSData *manufacturerID;		// 3 bytes
-
-/// The group of models to which the device belongs, 2 bytes.
-@property (nonatomic, readonly) NSData *family;				// 2 bytes
-
-/// The specific model from the device manufacturer, 2 bytes.
-@property (nonatomic, readonly) NSData *modelNumber;		// 2 bytes
-
-/// The version number of a device model number, 2 bytes.
-@property (nonatomic, readonly) NSData *revisionLevel;		// 4 bytes
-
-/// The MIDI destination used by device's MIDI entity for capability inquiries.
-@property (nonatomic, readonly) MIDIEndpointRef midiDestination;
-
-- (instancetype)init NS_UNAVAILABLE;
-- (instancetype)initWithDestination:(MIDIEntityRef)midiDestination manufacturer:(NSData *)manufacturer family:(NSData *)family model:(NSData *)modelNumber revision:(NSData *)revisionLevel;
-@end
+struct MIDICIDeviceIdentification {
+	uint8_t manufacturer[3];
+	uint8_t family[2];
+	uint8_t modelNumber[2];
+	uint8_t revisionLevel[4];
+	uint8_t reserved[5];		// always zero
+};
+typedef struct MIDICIDeviceIdentification MIDICIDeviceIdentification;
 
 // =================================================================================================
 
 /*!
- 	@class		MIDICIProfile
- 	@abstract  	An NSObject representing Capability Inquiry profile. MIDI-CI profiles describe a mapping
-				of MIDI messages to specific sounds and synthesis behaviors, e.g. General MIDI, a drawbar organ,
-				etc. A MIDI-CI profile may be a standard registered profile or vendor-specific.
- 
-								Standard Profile				Vendor-Specific Profile
-				Profile ID Byte 1:	0x7E Standard Profile			Manufacturer SysEx ID 1 Profile
-				Profile ID Byte 2:	Profile Bank				Manufacturer SysEx ID 2 Profile
-				Profile ID Byte 3:	Profile Number				Manufacturer SysEx ID 3 Profile
-				Profile ID Byte 4:	Profile Version				Manufacturer-specific Info
-				Profile ID Byte 5:	Profile Level				Manufacturer-specific Info
+ 	@class	MIDICIProfile
+ 	@brief  An NSObject representing Capability Inquiry profile. MIDI-CI profiles describe a mapping
+ 	of MIDI messages to specific sounds and synthesis behaviors, e.g. General MIDI, a drawbar organ,
+ 	etc.
 */
-MIDICI1_0_AVAILABILITY
+OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
 @interface MIDICIProfile : NSObject <NSSecureCoding>
-
-/// An NSString describing the profile.
 @property (nonatomic, readonly) NSString *name;
-
-/// The unique 5-byte profile identifier representing the profile.
 @property (nonatomic, readonly) NSData *profileID;	// always 5 bytes
 
 - (instancetype)init NS_UNAVAILABLE;
-- (instancetype)initWithData:(NSData *)data MIDICI1_1_AVAILABILITY;
 - (instancetype)initWithData:(NSData *)data name:(NSString *)inName;
 @end
 
@@ -187,35 +66,15 @@
 
 /*!
  	@class	MIDICIProfileState
- 	@brief  Lists the enabled and disabled profiles for a MIDI channel or port on a device.
+ 	@brief  Lists the enabled and disabled profiles for a device or one of its MIDI channels.
 */
-MIDICI1_0_AVAILABILITY
+OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
 @interface MIDICIProfileState : NSObject <NSSecureCoding>
-@property (nonatomic, readonly) MIDIChannelNumber midiChannel;
 @property (nonatomic, readonly) NSArray<MIDICIProfile *> *enabledProfiles;
 @property (nonatomic, readonly) NSArray<MIDICIProfile *> *disabledProfiles;
 
 - (instancetype)init NS_UNAVAILABLE;
-- (instancetype)initWithChannel:(MIDIChannelNumber)midiChannelNum enabledProfiles:(NSArray<MIDICIProfile *> *)enabled disabledProfiles:(NSArray<MIDICIProfile *> *)disabled MIDICI1_1_AVAILABILITY;
-- (instancetype)initWithEnabledProfiles:(NSArray<MIDICIProfile *> *)enabled disabledProfiles:(NSArray<MIDICIProfile *> *)disabled API_DEPRECATED_WITH_REPLACEMENT("initWithChannel:enabledProfiles:disabledProfiles", macos(10.14, API_TO_BE_DEPRECATED), ios(12.0, API_TO_BE_DEPRECATED));
-@end
-
-// =================================================================================================
-
-/*!
-     @class    MIDICIDiscoveredNode
-     @brief     An object created during MIDI-CI discovery representing a MIDI destination with an
-                 associated MIDI source that responds to capability inquiries.
-*/
-MIDICI1_1_AVAILABILITY
-@interface MIDICIDiscoveredNode : NSObject
-@property (nonatomic, readonly) MIDIEntityRef 		destination;
-@property (nonatomic, readonly) MIDICIDeviceInfo *	deviceInfo;
-@property (nonatomic, readonly) BOOL 				supportsProfiles;
-@property (nonatomic, readonly) BOOL 				supportsProperties;
-@property (nonatomic, readonly) NSNumber *          maximumSysExSize;
-
--(instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithEnabledProfiles:(NSArray<MIDICIProfile *> *)enabled disabledProfiles:(NSArray<MIDICIProfile *> *)disabled;
 @end
 
 // =================================================================================================
@@ -228,56 +87,50 @@
 				MIDICISession *session, MIDIChannelNumber channel, MIDICIProfile *profile, BOOL enabled);
 
 /*!
-     @fn     MIDICISessionDisconnectBlock
-     @brief  A block called when a MIDICISession has been disconnected. If called, the MIDICISession should be destroyed.
-*/
-typedef void (^MIDICISessionDisconnectBlock)(
-                MIDICISession *session, NSError *error);
-
-/*!
-     @fn     MIDICIProfileSpecificDataBlock
-     @brief  A block called when a MIDICISession or MIDICIResponder receives profile-specific data.
+ 	@fn     MIDICIPropertyChangedBlock
+ 	@brief  A block called when a device notifies that property data has changed.
 */
-typedef void (^MIDICIProfileSpecificDataBlock)(
-                MIDICISession *session, MIDIChannelNumber channel, MIDICIProfile *profile, NSData *profileSpecificData);
+typedef void (^MIDICIPropertyChangedBlock)(
+				MIDICISession *session, MIDIChannelNumber channel, NSData *data);
 
 /*!
-     @fn     MIDICIDiscoveryResponseBlock
-     @brief  A block called when a MIDI-CI node discovery is complete.
+ 	@fn     MIDICIPropertyResponseBlock
+ 	@brief  The Property Exchange methods are asynchronous; this block is called when an entire
+ 	response has been received.
 */
-typedef void (^MIDICIDiscoveryResponseBlock)(
-                NSArray<MIDICIDiscoveredNode *> *discoveredNodes);
+typedef void (^MIDICIPropertyResponseBlock)(
+				MIDICISession *session, MIDIChannelNumber channel, NSData *response, NSError *error);
 
 // =================================================================================================
 
 /*!
-     @class  MIDICISession
-     @brief  Object representating a MIDI Capability Inquiry session.
+ 	@class  MIDICISession
+ 	@brief  Object representating a MIDI Capability Inquiry session.
+ 
+ 	A MIDI Capability Inquiry session is a bidirectional communication path between a MIDI process
+ 	and a driver entity (i.e., pair of endpoints). Since a driver entity is only able to communicate
+ 	with the host via MIDIServer, creating a MIDICISession gives the process access to the shared
+ 	communication path.
+ 
+	Please visit http://www.midi.org/specifications for more information on MIDI Capability Inquiry
+	and list of currently defined capabilities.
  
-     A MIDI Capability Inquiry session is a bidirectional communication path between a MIDI process
-     and a MIDI-CI node (i.e., paired MIDI source and destination) identified using MIDI-CI discovery.
-     A MIDICISession can be used to manipulate MIDI-CI profiles and to discover the MIDI-CI property
-     capability.
 */
-MIDICI1_0_AVAILABILITY
+OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_UNAVAILABLE(watchos, tvos)
 @interface MIDICISession : NSObject
 
 /*!
-	@brief  Begin a MIDI-CI session with the provided discovered node.
- 
-	dataReadyHandler will be called when properties of the session have become available.
-	Other methods of this class will not return valid/useful information before the dataReadyHandler
-	is called.
+	 @brief  Begin a MIDI-CI session with the provided entity (pair of endpoints).
  
-	disconnectHandler will be called if the active MIDICISession is disconnected by the Responder
-    or if initial MIDI-CI discovery was unsuccessful.
+	 dataReadyHandler will be called when properties of the session have become available.
+	 Other methods of this class will not return valid/useful information before the dataReadyHandler
+	 is called.
 */
 - (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithMIDIEntity:(MIDIEntityRef)entity dataReadyHandler:(void (^)(void))handler;
 
-- (instancetype)initWithDiscoveredNode:(MIDICIDiscoveredNode *)discoveredNode dataReadyHandler:(void (^)(void))handler disconnectHandler:(MIDICISessionDisconnectBlock)disconnectHandler;
-
-/// The MIDI destination with which the session is communicating.
-@property (nonatomic, readonly) MIDIEntityRef midiDestination;
+/// The MIDI entity with which the session is communicating.
+@property (nonatomic, readonly) MIDIEntityRef entity;
 
 // After CI session data is ready, indicates whether the entity supports the MIDI-CI profile capability.
 @property (nonatomic, readonly) BOOL supportsProfileCapability;
@@ -285,114 +138,44 @@
 // After CI session data is ready, indicates whether the entity supports the MIDI-CI property exchange capability.
 @property (nonatomic, readonly) BOOL supportsPropertyCapability;
 
-/// Obtain the device's basic identification. Nil before data is ready or if the device does not
+/// Obtain the device's basic identification. Null before data is ready or if the device does not
 /// support MIDI-CI.
-@property (nonatomic, readonly) MIDICIDeviceInfo *deviceInfo;
-
-// The maximum MIDI system exclusive size reported by the device during discovery
-@property (nonatomic, readonly) NSNumber *maxSysExSize; // unsigned long
-
-// The maximum number of simultaneous property exchange requests, if supported
-@property (nonatomic, readonly) NSNumber *maxPropertyRequests; // int
+@property (nonatomic, readonly) MIDICIDeviceIdentification deviceIdentification;
 
 /// Given a MIDI channel number, return the supported profiles. Note that the
 /// arrays will be empty if this property is queried before data is ready.
 - (MIDICIProfileState *)profileStateForChannel:(MIDIChannelNumber)channel;
 
-/// Given a MIDI channel number, asynchronously request that the supplied profile be enabled.
-/// The result of this operation is sent to the MIDICIProfileChangedBlock.
-/// Returns YES if the request is valid.
 - (BOOL)enableProfile:(MIDICIProfile *)profile
 			onChannel:(MIDIChannelNumber)channel
 				error:(NSError **)outError;
 
-/// Given a MIDI channel number, asynchronously request that the supplied profile be disabled.
-/// The result of this operation is sent to the MIDICIProfileChangedBlock.
-/// Returnes YES if the request is valid.
 - (BOOL)disableProfile:(MIDICIProfile *)profile
 			 onChannel:(MIDIChannelNumber)channel
 				 error:(NSError **)outError;
 
-/// Given a MIDI channel number, send profile specific data to the MIDICISession.
-/// Returns YES if the data was successfully sent.
-- (BOOL)sendProfile:(MIDICIProfile *)profile onChannel:(MIDIChannelNumber)channel profileData:(NSData *)profileSpecificData MIDICI1_1_AVAILABILITY;
+/// A block called when a device signals that a profile has been enabled or disabled.
+@property (nonatomic, nullable) MIDICIProfileChangedBlock profileChangedCallback;
 
-/// An optional block called when a device signals that a profile has been enabled or disabled.
-@property (nonatomic, copy, nullable) MIDICIProfileChangedBlock profileChangedCallback;
+/// Property exchange. The contents of the data blobs are not yet defined by the standard; here we
+/// only provide basic plumbing.
+- (void)hasProperty:(NSData *)inquiry
+		  onChannel:(MIDIChannelNumber)channel
+	responseHandler:(MIDICIPropertyResponseBlock)handler;
+
+- (void)getProperty:(NSData *)inquiry
+		  onChannel:(MIDIChannelNumber)channel
+	responseHandler:(MIDICIPropertyResponseBlock)handler;
+
+- (void)setProperty:(NSData *)inquiry
+		  onChannel:(MIDIChannelNumber)channel
+	responseHandler:(MIDICIPropertyResponseBlock)handler;
 
-/// An optional block called when a device sends profile-specific data to the session.
-@property (nonatomic, copy, nullable) MIDICIProfileSpecificDataBlock profileSpecificDataHandler;
+/// A block called when a device notifies that a property has changed.
+@property (nonatomic, nullable) MIDICIPropertyChangedBlock propertyChangedCallback;
 
 @end // MIDICISession
 
-// =================================================================================================
-
-/*!
-     @class  MIDICIDiscoveryManager
-     @brief  Singleton object that performs system-wide MIDI Capability Inquiry discovery
- 
-     MIDICIDiscoveryManager is used to retrieve information about nodes in the MIDI subsystem
-     that are MIDI-CI capable. Only MIDI destinations discovered via this API can be used to
-     create MIDICISessions.
-*/
-MIDICI1_1_AVAILABILITY
-@interface MIDICIDiscoveryManager : NSObject
-+ (MIDICIDiscoveryManager *)sharedInstance;
-- (void)discoverWithHandler:(MIDICIDiscoveryResponseBlock)completedHandler;
-@end
-
-// =================================================================================================
-
-/*!
-     @protocol  MIDICIProfileResponderDelegate
-     @brief     Protocol for an NSObject that constructs and issues responses for a MIDICIResponder.
-                A MIDICIProfileResponderDelegate is required to construct a MIDICIResponder.
-*/
-MIDICI1_1_AVAILABILITY
-@protocol MIDICIProfileResponderDelegate <NSObject>
-
-@required
-// Allow a new MIDI-CI Initiator to create a session or reject the connection attempt
-- (BOOL)connectInitiator:(MIDICIInitiatiorMUID)initiatorMUID withDeviceInfo:(MIDICIDeviceInfo *)deviceInfo;
-// Called when an initiator terminates its MIDI-CI connection
-- (void)initiatorDisconnected:(MIDICIInitiatiorMUID)initiatorMUID;
-
-@optional
-// These methods must be implemented if the associated responder implements MIDI-CI profiles.
-- (BOOL)willSetProfile:(MIDICIProfile *)aProfile onChannel:(MIDIChannelNumber)channel enabled:(BOOL)shouldEnable;
-- (void)handleDataForProfile:(MIDICIProfile *)aProfile onChannel:(MIDIChannelNumber)channel data:(NSData *)inData;
-@end // MIDICIProfileResponderDelegate
-
-// =================================================================================================
-
-/*!
-     @class     MIDICIResponder
-     @brief     Responds to MIDI-CI inquiries from an initiator on behalf of a MIDIClient and handles profile and property change
-                operations for the Responder role.
-*/
-MIDICI1_1_AVAILABILITY
-@interface MIDICIResponder : NSObject
-@property (nonatomic, readonly) NSArray<MIDICIInitiatiorMUID> *initiators;
-@property (nonatomic, readonly, retain) id<MIDICIProfileResponderDelegate>profileDelegate;
-@property (nonatomic, readonly) MIDICIDeviceInfo *deviceInfo;
-
-- (instancetype)init NS_UNAVAILABLE;
-- (instancetype)initWithDeviceInfo:(MIDICIDeviceInfo *)deviceInfo profileDelegate:(id<MIDICIProfileResponderDelegate>)delegate profileStates:(MIDICIProfileStateList *)profileList supportProperties:(BOOL)propertiesSupported;
-
-// Spontaneously enable or disable a profile and notify all connected Initiators
-- (BOOL)notifyProfile:(MIDICIProfile *)aProfile onChannel:(MIDIChannelNumber)channel isEnabled:(BOOL)enabledState;
-
-// Send profile-specific data for a profile to all connected Initiators
-- (BOOL)sendProfile:(MIDICIProfile *)aProfile onChannel:(MIDIChannelNumber)channel profileData:(NSData *)profileSpecificData;
-
-// Begin receiving Initiator requests
-- (BOOL)start;
-// Stop receiving Initiator requests and disconnect all connected Initiators
-- (void)stop;
-
-@end // MIDICIResponder
-
 NS_ASSUME_NONNULL_END
 
-#endif /* if defined(__OBJC2__) */
 #endif /* MIDICapabilityInquiry_h */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2020-08-10 13:41:01.000000000 -0400
@@ -8,16 +8,18 @@
      Bugs?:      For bug reports, consult the following page on
                  the World Wide Web:
  
-                     http://feedbackassistant.apple.com/
+                     http://developer.apple.com/bugreporter/
 */
 
 #ifndef __MIDIDriver_h__
 #define __MIDIDriver_h__
 
-#include <CoreMIDI/MIDIServices.h>
+#include <CoreFoundation/CFPlugIn.h>
 #if COREFOUNDATION_CFPLUGINCOM_SEPARATE
 #include <CoreFoundation/CFPlugInCOM.h>
 #endif
+#include <CoreFoundation/CFRunLoop.h>
+#include <CoreMIDI/CoreMIDI.h>
 
 CF_ASSUME_NONNULL_BEGIN
 
@@ -28,22 +30,19 @@
 	
 
 	MIDI drivers are CFPlugIns, installed into the following places:
-
-	```
+<pre>
     /System/Library/Extensions      -- not recommended for non-Apple drivers, but
                                     necessary for compatibility with CoreMIDI 1.0
     
     /Library/Audio/MIDI Drivers     -- starting with CoreMIDI 1.1
     
     ~/Library/Audio/MIDI Drivers    -- starting with CoreMIDI 1.1
-	```
-
+</pre>
 	Refer to the CFPlugIn documentation for more information about plug-ins.
 	
 
 	A driver's bundle settings should include settings resembling the following:
-
-	```
+<pre>
     Bundle settings:
         CFBundleIdentifier              String          com.mycompany.midi.driver.mydevice
             (note that this will be the driver's persistent ID in MIDISetup's)
@@ -56,7 +55,7 @@
                 0                       String          [your new factory UUID]
     Build settings:
         WRAPPER_EXTENSION               plugin
-	```
+</pre>
 	
 
 	Drivers have access to most of the CoreMIDI API.  Starting in Mac OS X 10.6, drivers should link
@@ -71,7 +70,7 @@
 	i386, and x86_64), with the ppc and i386 slices linking against CoreMIDIServer, and the x86_64
 	slice linking against CoreMIDI.
 
-	Unlike applications, drivers communicate with the server directly, not through Mach messaging.
+	Unlike applications, drivers communicate with the server directly, not through Mach messaging. 
 	This necessitates some limitations on the contexts from which a driver may call the server.
 	
 	The MIDI I/O functions MIDISend and MIDIReceived may be called from any thread.
@@ -101,25 +100,25 @@
 typedef MIDIObjectRef MIDIDeviceListRef;
 
 /*!
-	@struct		MIDIDriverInterface
+	@interface		MIDIDriverInterface
 	
 	@abstract		The COM-style interface to a MIDI driver.
 	
 	@discussion
-		This is the function table interface to a MIDI driver.  Version 1 and 2 drivers use
+		This is the function table interface to a MIDI driver.  Both version 1 and 2 drivers use
 		this same table of function pointers (except as noted).
 
-		Drivers which support multiple version interfaces can tell which version
-		of the server is running by checking to see whether kMIDIDriverInterface2ID
-        or kMIDIDriverInterfaceID is passed to the factory function. If the version 1 interface is
-        requested, the driver should behave as if it is a version 1 driver.
+		Drivers which support both the version 1 and version 2 interfaces can tell which version
+		of the server is running by checking to see whether kMIDIDriverInterface2ID or
+		kMIDIDriverInterfaceID is passed to the factory function.  If the version 1 interface is
+		requested, the driver should behave as if it is a version 1 driver.
 */
 struct MIDIDriverInterface
 {
 	IUNKNOWN_C_GUTS;
 
 	/*!
-		@fn FindDevices
+		@function FindDevices
 		@discussion
 			This is only called for version 1 drivers.  The server is requesting that the driver
 			detect the devices which are present.  For each device present, the driver should
@@ -128,11 +127,11 @@
 			MIDIDeviceListAddDevice.
 
 			The driver should not retain any references to the created devices and entities.
-	*/
+	*/	
 	OSStatus	(*FindDevices)(MIDIDriverRef __nonnull self, MIDIDeviceListRef devList);
 
 	/*!
-		@fn Start
+		@function Start
 		@discussion
 			The server is telling the driver to begin MIDI I/O.
 
@@ -161,11 +160,11 @@
 			The provided device list remains owned by the system and can be assumed to contain
 			only devices owned by this driver.  The driver may retain references to the devices
 			in this list and any it creates while running.
-	*/
+	*/					
 	OSStatus	(*Start)(MIDIDriverRef __nonnull self, MIDIDeviceListRef devList);
 
 	/*!
-		@fn Stop
+		@function Stop
 		@discussion
 			The server is telling the driver to terminate MIDI I/O.  All I/O operations that
 			were begun in Start, or as a result of a subsequent IOKit notification, should be
@@ -174,14 +173,14 @@
 	OSStatus	(*Stop)(MIDIDriverRef __nonnull self);
 	
 	/*!
-		@fn Configure
+		@function Configure
 		@discussion
 			not currently used
 	*/
 	OSStatus	(*Configure)(MIDIDriverRef __nonnull self, MIDIDeviceRef device);
 
 	/*!
-		@fn Send
+		@function Send
 		@discussion
 			Send a MIDIPacketList to the destination endpoint whose refCons are being passed as
 			arguments.
@@ -189,7 +188,7 @@
 	OSStatus	(*Send)(MIDIDriverRef __nonnull self, const MIDIPacketList *pktlist, void *destRefCon1, void *destRefCon2);
 	
 	/*!
-		@fn EnableSource
+		@function EnableSource
 		@discussion
 			A client has opened or closed a connection, and now the server is telling the driver
 			that input from a particular source either does or does not have any listeners in
@@ -200,7 +199,7 @@
 	OSStatus	(*EnableSource)(MIDIDriverRef __nonnull self, MIDIEndpointRef src, Boolean enabled);
 	
 	/*!
-		@fn Flush
+		@function Flush
 		@discussion
 			Only for version 2 drivers (new for CoreMIDI 1.1).
 
@@ -211,7 +210,7 @@
 	OSStatus	(*Flush)(MIDIDriverRef __nonnull self, MIDIEndpointRef dest, void * __nullable destRefCon1, void * __nullable destRefCon2);
 
 	/*!
-		@fn Monitor
+		@function Monitor		
 		@discussion
 			Only for version 2 drivers (new for CoreMIDI 1.1).
 
@@ -223,26 +222,6 @@
 			facilities.
 	*/
 	OSStatus	(*Monitor)(MIDIDriverRef __nonnull self, MIDIEndpointRef dest, const MIDIPacketList *pktlist);
-    
-	/*!
-		@fn SendPackets
-		@discussion
-	 		Only for provisional drivers.
-	 
-			Send a MIDIEventList to the destination endpoint whose refCons are being passed as
-			arguments.
-	*/
-	OSStatus	(*SendPackets)(MIDIDriverRef __nonnull self, const MIDIEventList *pktlist, void *destRefCon1, void *destRefCon2);
-    
-    /*!
-		@fn MonitorEvents
-		@discussion
-			Only for provisional drivers.
-
-			Same as Monitor but uses MIDEventList, whose protocol may vary from MIDI 1.0.
-	*/
-	OSStatus	(*MonitorEvents)(MIDIDriverRef __nonnull self, MIDIEndpointRef dest, const MIDIEventList *pktlist);
-
 };
 
 
@@ -294,25 +273,9 @@
 /* 43C98C3C-306C-11D5-AF73-003065A8301E */
 
 /*!
-	@define			kMIDIDriverInterfaceXID
- 
-	@abstract		The UUID for a provisional MIDI driver interface.
- 
-	@discussion		See the description of the MIDIDriverInterface structure for
-					information about different versions of the MIDI driver interface.
- 
-					This provisional driver interface is provided for the purpose of
-                    prototyping MIDI 2.0 driver support. This driver interface will be replaced
-                    in the future when transport specifications are defined.
-*/
-#define kMIDIDriverInterfaceXID \
-	CFUUIDGetConstantUUIDWithBytes(NULL, 0x2F, 0xD9, 0x4D, 0x0F, 0x8C, 0x2A, 0x48, 0x2A, 0x8A, 0xD8, 0x7D, 0x9E, 0xA3, 0x81, 0xC9, 0xC1)
-/* 2FD94D0F-8C2A-482A-8AD8-7D9EA381C9C1 */
-
-/*!
 	@constant		kMIDIDriverPropertyUsesSerial
 	
-	@discussion		This constant, "MIDIDriverUsesSerial", when defined to "YES" in a driver's
+	@discussion		This constant, "MIDIDriverUsesSerial", when defined to "YES" in a driver's 
 					bundle, tells MIDIServer that the driver uses serial ports and is eligible to
 					have serial ports assigned to it.
 					
@@ -356,7 +319,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus		MIDIDeviceCreate(MIDIDriverRef __nullable owner,
-							CFStringRef name, CFStringRef manufacturer,
+							CFStringRef name, CFStringRef manufacturer, 
 							CFStringRef model, MIDIDeviceRef *outDevice)
 																API_AVAILABLE(macos(10.0), ios(4.2));
 
@@ -457,7 +420,7 @@
 					These refCons are passed back to the driver in its Send() and Flush()
 					methods.
 					
-					RefCons are not persistent (i.e. they are not saved as part of a
+					RefCons are not persistent (i.e. they are not saved as part of a 
 					MIDISetup).  They need to be re-initialized in each call to Start().
 					
 					A typical use is to use one refCon to refer to a device, and a second
@@ -478,7 +441,7 @@
 /*!
 	@function		MIDIEndpointGetRefCons
 
-	@discussion		Obtain the refCons assigned to the endpoints
+	@discussion		Obtain the refCons assigned to the endpoints 
 	
 	@param			endpt
 						The endpoint whose refCons are to be return
@@ -488,7 +451,7 @@
 						On exit, the second refCon.
 	@result			An OSStatus result code.
 */
-extern OSStatus		MIDIEndpointGetRefCons(MIDIEndpointRef endpt,
+extern OSStatus		MIDIEndpointGetRefCons(MIDIEndpointRef endpt, 
 					void * __nonnull * __nullable ref1, void * __nonnull * __nullable ref2)
 																					API_AVAILABLE(macos(10.0), ios(4.2));
 
@@ -499,7 +462,7 @@
 	@function		MIDIGetDriverIORunLoop
 
 	@discussion		Drivers typically need to receive asynchronous I/O completion callbacks
-					on a high-priority thread.  To save drivers from the trouble of
+					on a high-priority thread.  To save drivers from the trouble of 
 					creating their own threads for this purpose, and to make efficient
 					use of system resources, the MIDIServer provides a thread which
 					drivers may use.
@@ -508,8 +471,8 @@
 					just dequeueing and encoding output packets, and decoding input packets
 					into MIDIPacketLists to be passed to MIDIReceived.
 	
-					This is a realtime-priority thread and shouldn't be used for anything other
-					than I/O.  For lower-priority tasks, drivers can use the runloop which
+					This is a realtime-priority thread and shouldn't be used for anything other 
+					than I/O.  For lower-priority tasks, drivers can use the runloop which 
 					was current when they were constructed.
 
 	@result			The CFRunLoopRef of the server's driver I/O thread.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIMessages.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIMessages.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIMessages.h	2020-08-21 12:53:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIMessages.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,265 +0,0 @@
-/*
- 	File:   	CoreMIDI/MIDIMessages.h
- 
- 	Contains:   Constants, structures, and helper functions for Universal MIDI Packet and MIDI 2.0 messages.
- 
- 	Copyright:  (c) 2018-2020 by Apple Inc., all rights reserved.
- 
- 	Bugs?:  	For bug reports, consult the following page on
- 				the World Wide Web:
- 
- 					http://feedbackassistant.apple.com/
- 
-*/
-
-#ifndef CoreMIDI_MIDIMessage_h
-#define CoreMIDI_MIDIMessage_h
-
-#include <CoreFoundation/CFBase.h>
-
-//==================================================================================================
-#pragma mark -
-#pragma mark MIDI message constants
-
-// MIDI Universal Packet message type nibbles.
-typedef CF_ENUM(unsigned int, MIDIMessageType) {
-	kMIDIMessageTypeUtility	        =   0x0,	// 1 word
-	kMIDIMessageTypeSystem          =   0x1,	// 1 word
-	kMIDIMessageTypeChannelVoice1   =   0x2,	// 1 word - MIDI 1.0
-	kMIDIMessageTypeSysEx           =   0x3,	// 2 words (Data, but primarily SysEx)
-	kMIDIMessageTypeChannelVoice2   =   0x4,	// 2 words - MIDI 2.0
-	kMIDIMessageTypeData128         =   0x5		// 4 words
-	
-	// Sizes of undefined message types:
-	// 6: 1 word
-	// 7: 1 word
-	// 8: 2 words
-	// 9: 2 words
-	// A: 2 words
-	// B: 3 words
-	// C: 3 words
-	// D: 4 words
-	// E: 4 words
-	// F: 4 words
-};
-
-// kMIDIMessageTypeChannelVoice1 / kMIDIMessageTypeChannelVoice2 status nibbles.
-typedef CF_ENUM(unsigned int, MIDICVStatus) {
-	// MIDI 1.0
-	kMIDICVStatusNoteOff			=	0x8,
-	kMIDICVStatusNoteOn				=	0x9,
-	kMIDICVStatusPolyPressure		=	0xA,
-	kMIDICVStatusControlChange		=	0xB,
-	kMIDICVStatusProgramChange		=	0xC,
-	kMIDICVStatusChannelPressure	=	0xD,
-	kMIDICVStatusPitchBend			=	0xE,
-
-	// MIDI 2.0
-	kMIDICVStatusRegisteredPNC			= 	0x0, // Per-Note Controller
-	kMIDICVStatusAssignablePNC			=	0x1,
-	kMIDICVStatusRegisteredControl		=	0x2, // Registered Parameter Number (RPN)
-	kMIDICVStatusAssignableControl		=	0x3, // Non-Registered Parameter Number (NRPN)
-	kMIDICVStatusRelRegisteredControl	= 	0x4, // Relative
-	kMIDICVStatusRelAssignableControl	=	0x5, // Relative
-	kMIDICVStatusPerNotePitchBend		=	0x6,
-	kMIDICVStatusPerNoteMgmt			=	0xF
-};
-
-// kMIDIMessageTypeSystem status bytes.
-typedef CF_ENUM(unsigned int, MIDISystemStatus) {
-	// MIDI 1.0 only
-	kMIDIStatusStartOfExclusive		= 0xF0,
-	kMIDIStatusEndOfExclusive		= 0xF7,
-	
-	// MIDI 1.0 and 2.0
-	kMIDIStatusMTC					= 0xF1,
-	kMIDIStatusSongPosPointer		= 0xF2,
-	kMIDIStatusSongSelect			= 0xF3,
-	kMIDIStatusTuneRequest			= 0xF6,
-	
-	kMIDIStatusTimingClock			= 0xF8,
-	kMIDIStatusStart				= 0xFA,
-	kMIDIStatusContinue				= 0xFB,
-	kMIDIStatusStop					= 0xFC,
-	kMIDIStatusActiveSending		= 0xFE,
-	kMIDIStatusSystemReset			= 0xFF
-};
-
-// kMIDIMessageTypeSysEx / Data (MT=3) message status nibbles.
-typedef CF_ENUM(unsigned int, MIDISysExStatus) {
-	kMIDISysExStatusComplete        = 0x0,
-	kMIDISysExStatusStart           = 0x1,
-	kMIDISysExStatusContinue        = 0x2,
-	kMIDISysExStatusEnd             = 0x3
-};
-
-// MIDI 2.0 Note On/Off Message Attribute Types
-enum {
-	kMIDINoteAttributeNone					= 0x0,	// no attribute data
-	kMIDINoteAttributeManufacturerSpecific	= 0x1,	// Manufacturer-specific = unknown
-	kMIDINoteAttributeProfileSpecific		= 0x2,	// MIDI-CI profile-specific data
-	kMIDINoteAttributePitch					= 0x3	// Pitch 7.9
-};
-
-
-//==================================================================================================
-#pragma mark -
-#pragma mark Universal MIDI Packet structs
-
-#pragma pack(push, 4)
-
-typedef UInt32 MIDIMessage_32;
-
-typedef struct MIDIMessage_64 {
-	UInt32 word0;
-	UInt32 word1;
-} MIDIMessage_64;
-
-typedef struct MIDIMessage_96 {
-	UInt32 word0;
-	UInt32 word1;
-	UInt32 word2;
-} MIDIMessage_96;
-
-typedef struct MIDIMessage_128 {
-	UInt32 word0;
-	UInt32 word1;
-	UInt32 word2;
-	UInt32 word3;
-} MIDIMessage_128;
-
-#pragma pack(pop)
-
-//==================================================================================================
-#pragma mark -
-#pragma mark Univerval MIDI Packet message helper functions
-
-CF_INLINE MIDIMessageType MIDIMessageTypeForUPWord(const UInt32 word) { return (MIDIMessageType)(word >> 28 & 0x7F); }
-
-/*
-	MIDI 1.0 Universal MIDI Packet (MIDI-1UP) Channel Voice Message generalized structure
-	
-	Word0: [aaaa][bbbb][cccc][dddd][0eeeeeee][0fffffff]
-	
-	a: Universal MIDI Packet Message Type (0x2 for all voice messages)
-	b: Channel group number
-	c: MIDI status
-	d: MIDI channel
-	e: MIDI note number
-	f: Velocity
-	
-	The following set of functions will correctly construct voice channel messages as MIDI-1UP.
-*/
-
-CF_INLINE MIDIMessage_32 MIDI1UPChannelVoiceMessage(UInt8 group, UInt8 status, UInt8 channel, UInt8 data1, UInt8 data2) {
-    return (MIDIMessage_32)( (UInt32)((kMIDIMessageTypeChannelVoice1 << 4) | (group & 0xF)) << 24 | (UInt32)(status << 4 | (channel & 0xF)) << 16 | (UInt32)(data1 & 0x7F) << 8 | (UInt32)(data2 & 0x7F));
-}
-
-CF_INLINE MIDIMessage_32 MIDI1UPNoteOff(UInt8 group, UInt8 channel, UInt8 noteNumber, UInt8 velocity) {
-    return MIDI1UPChannelVoiceMessage(group, kMIDICVStatusNoteOff, channel, noteNumber, velocity);
-}
-
-CF_INLINE MIDIMessage_32 MIDI1UPNoteOn(UInt8 group, UInt8 channel, UInt8 noteNumber, UInt8 velocity) {
-    return MIDI1UPChannelVoiceMessage(group, kMIDICVStatusNoteOn, channel, noteNumber, velocity);
-}
-
-CF_INLINE MIDIMessage_32 MIDI1UPControlChange(UInt8 group, UInt8 channel, UInt8 index, UInt8 data) {
-    return MIDI1UPChannelVoiceMessage(group, kMIDICVStatusControlChange, channel, index, data);
-}
-
-CF_INLINE MIDIMessage_32 MIDI1UPPitchBend(UInt8 group, UInt8 channel, UInt8 lsb, UInt8 msb) {
-    return MIDI1UPChannelVoiceMessage(group, kMIDICVStatusPitchBend, channel, lsb, msb);
-}
-
-CF_INLINE MIDIMessage_32 MIDI1UPSystemCommon(UInt8 group, UInt8 status, UInt8 byte1, UInt8 byte2) {
-    return (MIDIMessage_32)((UInt32)((kMIDIMessageTypeSystem << 4) | (group & 0xF)) << 24 | (UInt32)(status) << 16 | (UInt32)(byte1 & 0x7F) << 8 | (UInt32)(byte2 & 0x7F));
-}
-
-//==================================================================================================
-#pragma mark -
-#pragma mark MIDI 2.0 Message helper functions
-
-/*
-	MIDI 2.0 Channel Voice Message generalized structure
-	
-	Word0: [aaaa][bbbb][cccc][dddd][eeeeeeeeeeeeeeee]
-	Word1: [nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn]
-	
-	a: Message Type (type 1 for all voice messages)
-	b: Channel group number
-	c: MIDI status
-	d: MIDI channel
-	e: "Index" -- the contents of this field vary based on message type
-	n: Data payload
-	
-	The following set of functions will correctly construct voice channel messages as two 32-bit words.
-*/
-
-CF_INLINE MIDIMessage_64 MIDI2ChannelVoiceMessage(UInt8 group, UInt8 status, UInt8 channel, UInt16 index, UInt32 value) {
-	return (MIDIMessage_64){ (UInt32)((group & 0xF) | 0x40) << 24 | (UInt32)((channel & 0xF) | (UInt8)(status) << 4) << 16 | (UInt32)(index), value};
-}
-
-CF_INLINE MIDIMessage_64 MIDI2NoteOn(UInt8 group, UInt8 channel, UInt8 noteNumber, UInt8 attributeType, UInt16 attributeData, UInt16 velocity) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusNoteOn, channel, (UInt16)(noteNumber) << 8 | (UInt16)(attributeType), (UInt32)(velocity) << 16 | (UInt32)(attributeData));
-}
-
-CF_INLINE MIDIMessage_64 MIDI2NoteOff(UInt8 group, UInt8 channel, UInt8 noteNumber, UInt8 attributeType, UInt16 attributeData, UInt16 velocity) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusNoteOff, channel, (UInt16)(noteNumber) << 8 | (UInt16)(attributeType), (UInt32)(velocity) << 16 | (UInt32)(attributeData));
-}
-
-CF_INLINE MIDIMessage_64 MIDI2PolyPressure(UInt8 group, UInt8 channel, UInt8 noteNumber, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusPolyPressure, channel, (UInt16)(noteNumber) << 8, value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2RegisteredPNC(UInt8 group, UInt8 channel, UInt8 noteNumber, UInt8 index, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusRegisteredPNC, channel, (UInt16)(noteNumber) << 8 | (UInt16)(index), value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2AssignablePNC(UInt8 group, UInt8 channel, UInt8 noteNumber, UInt8 index, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusAssignablePNC, channel, (UInt16)(noteNumber) << 8 | (UInt16)(index), value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2PerNoteManagment(UInt8 group, UInt8 channel, UInt8 noteNumber, bool detachPNCs, bool resetPNCsToDefault) {
-	UInt16 option_flags = (UInt16)(detachPNCs ? 1 : 0) << 1 | (UInt16)(resetPNCsToDefault ? 1: 0);
-    return MIDI2ChannelVoiceMessage(group, kMIDICVStatusPerNoteMgmt, channel, (UInt16)(noteNumber) << 8 | option_flags, 0);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2ControlChange(UInt8 group, UInt8 channel, UInt8 index, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusControlChange, channel, (UInt16)(index) << 8, value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2RegisteredControl(UInt8 group, UInt8 channel, UInt8 bank, UInt8 index, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusRegisteredControl, channel, (UInt16)(bank) << 8 | (UInt16)(index), value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2AssignableControl(UInt8 group, UInt8 channel, UInt8 bank, UInt8 index, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusAssignableControl, channel, (UInt16)(bank) << 8 | (UInt16)(index), value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2RelRegisteredControl(UInt8 group, UInt8 channel, UInt8 bank, UInt8 index, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusRelRegisteredControl, channel, (UInt16)(bank) << 8 | (UInt16)(index), value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2RelAssignableControl(UInt8 group, UInt8 channel, UInt8 bank, UInt8 index, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusRelAssignableControl, channel, (UInt16)(bank) << 8 | (UInt16)(index), value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2ProgramChange(UInt8 group, UInt8 channel, bool bankIsValid, UInt8 program, UInt8 bank_msb, UInt8 bank_lsb) {
-	UInt16 option_flags = (UInt16)(bankIsValid ? 1 : 0);
-	UInt32 value = ((UInt32)(program) << 24) | ((UInt32)(bank_msb) << 8) | ((UInt32)(bank_lsb));
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusProgramChange, channel, option_flags, value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2ChannelPressure(UInt8 group, UInt8 channel, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusChannelPressure, channel, 0, value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2PitchBend(UInt8 group, UInt8 channel, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusPitchBend, channel, 0, value);
-}
-
-CF_INLINE MIDIMessage_64 MIDI2PerNotePitchBend(UInt8 group, UInt8 channel, UInt8 noteNumber, UInt32 value) {
-	return MIDI2ChannelVoiceMessage(group, kMIDICVStatusPerNotePitchBend, channel, (UInt16)(noteNumber) << 8, value);
-}
-
-#endif // CoreMIDI_MIDIMessage_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h	2020-08-21 12:57:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h	2020-08-10 13:41:01.000000000 -0400
@@ -8,7 +8,7 @@
     Bugs?:      For bug reports, consult the following page on
                 the World Wide Web:
  
-                    http://feedbackassistant.apple.com/
+                    http://developer.apple.com/bugreporter/
  
 */
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2020-08-21 13:01:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2020-08-10 13:41:01.000000000 -0400
@@ -1,16 +1,17 @@
 /*
  	File:   	CoreMIDI/MIDIServices.h
  
- 	Contains:   API for communicating with MIDI hardware with Universal MIDI Packets (UMP).
+ 	Contains:   API for communicating with MIDI hardware
  
- 	Copyright:  (c) 2000-2020 by Apple Inc., all rights reserved.
+ 	Copyright:  (c) 2000-2015 by Apple Inc., all rights reserved.
  
  	Bugs?:  	For bug reports, consult the following page on
  				the World Wide Web:
  
- 					http://feedbackassistant.apple.com/
+ 					http://developer.apple.com/bugreporter/
  
 */
+
 #ifndef __MIDIServices_h__
 #define __MIDIServices_h__
 
@@ -19,9 +20,7 @@
 
 	This is the header file for Mac OS X's MIDI system services.
 
-	API Overview
-	------------
-	
+<h2>API Overview</h2>
 	Drivers own and control Devices, e.g. USB interfaces, PCI cards, etc.  A device is defined
 	as a physical object that would be represented by a single icon if there were a graphical
 	view of the studio.
@@ -29,7 +28,7 @@
 	Devices may have multiple logically distinct sub-components, e.g. a MIDI synthesizer and a
 	pair of MIDI ports, both addressable via a USB port. These are called Entities.
 
-	Entities have any number of Endpoints, sources and destinations of 16-channel MIDI streams.
+	Entities have any number of Endpoints, sources and destinations of 16-channel MIDI streams. 
 	By grouping a device's endpoints into entities, the system has enough information for an
 	application to make reasonable default assumptions about how to communicate in a
 	bi-directional manner with each entity, as is necessary in MIDI librarian applications.
@@ -40,9 +39,7 @@
 	in lists of possible controllers). Other properties are static and could be looked up in a
 	database, using the device's manufacturer and model names as a key.
 
-	Implementation overview
-	-----------------------
-	
+<h2>Implementation overview</h2>
 	The client API is implemented as the CoreMIDI framework, which uses IPC to communicate with
 	a server process, MIDIServer.
 
@@ -56,9 +53,7 @@
 	PCI card drivers will need their MIDI drivers to communicate with a separate kernel
 	extension.
 
-	Note about CoreFoundation data types (CFString, CFData, CFDictionary)
-	---------------------------------------------------------------------
-	
+<h2>Note about CoreFoundation data types (CFString, CFData, CFDictionary)</h2>
 	When passing a CF object to a MIDI function, the MIDI function will never consume a
 	reference to the object; the caller always retains a reference which it is responsible for
 	releasing with CFRelease().
@@ -87,7 +82,7 @@
     @abstract       The error constants unique to Core MIDI.
     @discussion     These are the error constants that are unique to Core MIDI. Note that Core MIDI
                     functions may return other codes that are not listed here.
- 
+	
 	@constant		kMIDIInvalidClient
 						An invalid MIDIClientRef was passed.
 	@constant		kMIDIInvalidPort
@@ -233,7 +228,7 @@
 
 		Since MIDI applications will tend to do a fair amount of math with the times of events,
 		it's more convenient to use a UInt64 than an AbsoluteTime.
- 
+		
 		See CoreAudio/HostTime.h.
 */
 typedef UInt64							MIDITimeStamp;
@@ -270,22 +265,9 @@
 	kMIDIInvalidUniqueID = 0
 };
 
-/*!
-	@enum		MIDIProtocolID
-	@abstract	Specifies a MIDI protocol variant.
-	@var		kMIDIProtocol_1_0
-					MIDI 1.0.
-	@var		kMIDIProtocol_2_0
-					MIDI 2.0.
-*/
-typedef CF_ENUM(SInt32, MIDIProtocolID) {
-	kMIDIProtocol_1_0 = 1,
-	kMIDIProtocol_2_0 = 2,
-};
 
 // forward structure declarations
-typedef struct MIDIEventList			MIDIEventList;			// Universal MIDI Packet
-typedef struct MIDIPacketList			MIDIPacketList;			// Legacy MIDI 1.0 Packets (deprecated)
+typedef struct MIDIPacketList			MIDIPacketList;
 typedef struct MIDISysexSendRequest		MIDISysexSendRequest;
 typedef struct MIDINotification			MIDINotification;
 
@@ -299,7 +281,7 @@
 		This callback function is called when some aspect of the current MIDI setup changes. It
 		is called on the runloop (thread) on which MIDIClientCreate was first called.
 
-	@param			message
+	@param			message	
 						A structure containing information about what changed.
 	@param			refCon
 						The client's refCon passed to MIDIClientCreate.
@@ -315,33 +297,13 @@
 		is called on an arbitrary thread chosen by the implementation; thread-safety
 		is the responsibility of the block.
 
-	@param			message
+	@param			message	
 						A structure containing information about what changed.
 */
 typedef void
 (^MIDINotifyBlock)(const MIDINotification *message);
 
 /*!
-	@typedef		MIDIReceiveBlock
-	@abstract		A block receiving MIDI input.
-	@discussion
-		This is a callback block through which a client receives incoming MIDI messages.
-
-		A MIDIReceiveBlock is passed to the MIDIInputPortCreateWithProtocol and
-		MIDIDestinationCreateWithProtocol functions.  The CoreMIDI framework will create a
-		high-priority receive thread on your client's behalf, and from that thread, your
-		MIDIReceiveBlock will be called when incoming MIDI messages arrive.
-
-	@param			evtlist
-						The incoming MIDI message(s).
-	@param			srcConnRefCon
-						A refCon you passed to MIDIPortConnectSource, which
-						identifies the source of the data.
-*/
-typedef void
-(^MIDIReceiveBlock)(const MIDIEventList *evtlist, void * __nullable srcConnRefCon);
-
-/*!
 	@typedef		MIDIReadProc
 	@abstract		A function receiving MIDI input.
 	@discussion
@@ -354,7 +316,7 @@
 
 	@param			pktlist
 						The incoming MIDI message(s).
-	@param			readProcRefCon
+	@param			readProcRefCon	
 						The refCon you passed to MIDIInputPortCreate or
 						MIDIDestinationCreate
 	@param			srcConnRefCon
@@ -389,7 +351,7 @@
 	@abstract		A function called when a system-exclusive event has been completely sent.
 	@discussion
 		Callback function to notify the client of the completion of a call to MIDISendSysex.
- 
+	
 	@param			request
 						The MIDISysexSendRequest which has completed, or been
 						aborted.
@@ -402,82 +364,15 @@
 
 #pragma pack(push, 4)
 /*!
-	@struct			MIDIEventPacket
-	@abstract		A series of simultaneous MIDI events in UMP format.
- 
-	@field			timeStamp
-						The time at which the events occurred, if receiving MIDI,
-						or, if sending MIDI, the time at which the events are to
-						be played.  Zero means "now."  The time stamp applies
-						to the first byte or word in the packet.
-	@field			wordCount
-						The number of valid MIDI 32-bit words which follow, in data. (It
-						may be larger than 64 words if the packet is dynamically
-						allocated.)
-	@field			words
-						A variable-length stream of native-endian 32-bit Universal MIDI Packets.
-                        Running status is not allowed.  In the case of system-exclusive
-                        messages, a packet may only contain a single message, or portion
-                        of one, with no other MIDI events.
- 
-                        Messages must always be syntactically complete; for example, for 64-bit
-                        message types, both words must be present in the same packet. The same
-                        MIDI message constraints from above apply here.
- 
-                        (This is declared to be 64 words in length so clients don't have to
-                        create custom data structures in simple situations.)
-*/
-struct MIDIEventPacket
-{
-	MIDITimeStamp timeStamp;
-	UInt32 wordCount;
-	UInt32 words[64];
-};
-typedef struct MIDIEventPacket		MIDIEventPacket;
-
-/*!
-	@struct			MIDIEventList
-	@abstract		A variable-length list of MIDIEventPackets.
-
-	The timestamps in the list must be in ascending order.
-
-	Note that the packets in the list, while defined as an array, may not be
-	accessed as an array, since they are variable-length.  To iterate through
-	the packets in an event list, use a loop such as:
-
-	```
-	MIDIEventPacket *packet = &packetList->packet[0];
-	for (unsigned i = 0; i < packetList->numPackets; ++i) {
-		...
-		packet = MIDIEventPacketNext(packet);
-	}
-	```
-
-	@field	protocol
- 				The MIDI protocol variant of the events in the list.
-	@field	numPackets
-				The number of MIDIEventPacket structs in the list.
-	@field	packet
-				An open-ended array of variable-length MIDIEventPacket structs.
-*/
-struct MIDIEventList
-{
-	MIDIProtocolID protocol;
-	UInt32 numPackets;
-	MIDIEventPacket packet[1];
-};
-typedef struct MIDIEventList MIDIEventList;
-
-/*!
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
@@ -486,7 +381,7 @@
 						is not allowed.  In the case of system-exclusive
 						messages, a packet may only contain a single message, or
 						portion of one, with no other MIDI events.
- 
+						
 						The MIDI messages in the packet must always be complete,
 						except for system-exclusive.
 
@@ -506,26 +401,27 @@
 	@struct			MIDIPacketList
 	@abstract		A list of MIDI events being received from, or being sent to,
 					one endpoint.
-
-	The timestamps in the packet list must be in ascending order.
-
-	Note that the packets in the list, while defined as an array, may not be
-	accessed as an array, since they are variable-length.  To iterate through
-	the packets in a packet list, use a loop such as:
-	
-	```
-	MIDIPacket *packet = &packetList->packet[0];
-	for (unsigned i = 0; i < packetList->numPackets; ++i) {
-		...
-		packet = MIDIPacketNext(packet);
-	}
-	```
-	
-	The MIDIPacketNext macro is especially important when considering that
-	the alignment requirements of MIDIPacket may differ between CPU architectures.
-	On Intel and PowerPC, MIDIPacket is unaligned. On ARM, MIDIPacket must be
-	4-byte aligned.
- 
+	@discussion
+					The timestamps in the packet list must be in ascending order.
+					
+					Note that the packets in the list, while defined as an array, may not be
+					accessed as an array, since they are variable-length.  To iterate through
+					the packets in a packet list, use a loop such as:
+<pre>
+@textblock
+  MIDIPacket *packet = &packetList->packet[0];
+  for (int i = 0; i < packetList->numPackets; ++i) {
+    ...
+    packet = MIDIPacketNext(packet);
+  }
+@/textblock
+</pre>
+	
+					The MIDIPacketNext macro is especially important when considering that
+					the alignment requirements of MIDIPacket may differ between CPU architectures.
+					On Intel and PowerPC, MIDIPacket is unaligned. On ARM, MIDIPacket must be
+					4-byte aligned.
+	
 	@field			numPackets
 						The number of MIDIPackets in the list.
 	@field			packet
@@ -533,7 +429,7 @@
 */
 struct MIDIPacketList
 {
-	UInt32  			numPackets;
+	UInt32  			numPackets;	
 	MIDIPacket  		packet[1];
 };
 #pragma pack(pop)
@@ -541,11 +437,7 @@
 /*!
 	@struct			MIDISysexSendRequest
 	@abstract		A request to transmit a system-exclusive event.
- 
-	@discussion
-		This represents a request to send a single system-exclusive MIDI event to
-		a MIDI destination asynchronously.
-
+	
 	@field			destination
 						The endpoint to which the event is to be sent.
 	@field			data
@@ -564,6 +456,10 @@
 						has set complete to true.
 	@field			completionRefCon
 						Passed as a refCon to completionProc.
+
+	@discussion
+		This represents a request to send a single system-exclusive MIDI event to
+		a MIDI destination asynchronously.
 */
 struct MIDISysexSendRequest
 {
@@ -580,24 +476,23 @@
 	@enum		MIDINotificationMessageID
 	@abstract	Signifies the type of a MIDINotification.
 
-	@constant	kMIDIMsgSetupChanged
-		Some aspect of the current MIDISetup has changed.  No data.  Should ignore this message if
-		messages 2-6 are handled.
-	@constant	kMIDIMsgObjectAdded
-		A device, entity or endpoint was added. Structure is MIDIObjectAddRemoveNotification. New in
-		Mac OS X 10.2.
-	@constant	kMIDIMsgObjectRemoved
-		A device, entity or endpoint was removed. Structure is MIDIObjectAddRemoveNotification. New
-		in Mac OS X 10.2.
-	@constant	kMIDIMsgPropertyChanged
-		An object's property was changed. Structure is MIDIObjectPropertyChangeNotification. New in
-		Mac OS X 10.2.
-	@constant	kMIDIMsgThruConnectionsChanged
-		A persistent MIDI Thru connection was created or destroyed.  No data.  New in Mac OS X 10.2.
-	@constant	kMIDIMsgSerialPortOwnerChanged
-		No data.  New in Mac OS X 10.2.
-	@constant	kMIDIMsgIOError
-		A driver I/O error occurred.
+	@constant	kMIDIMsgSetupChanged	Some aspect of the current MIDISetup
+										has changed.  No data.  Should ignore this
+										message if messages 2-6 are handled.
+	@constant	kMIDIMsgObjectAdded		A device, entity or endpoint was added.
+										Structure is MIDIObjectAddRemoveNotification.
+										New in Mac OS X 10.2.
+	@constant	kMIDIMsgObjectRemoved	A device, entity or endpoint was removed.
+										Structure is MIDIObjectAddRemoveNotification.
+										New in Mac OS X 10.2.
+	@constant	kMIDIMsgPropertyChanged	An object's property was changed.
+										Structure is MIDIObjectPropertyChangeNotification.
+										New in Mac OS X 10.2.
+	@constant	kMIDIMsgThruConnectionsChanged	A persistent MIDI Thru connection was created
+										or destroyed.  No data.  New in Mac OS X 10.2.
+	@constant	kMIDIMsgSerialPortOwnerChanged	A persistent MIDI Thru connection was created
+										or destroyed.  No data.  New in Mac OS X 10.2.
+	@constant	kMIDIMsgIOError			A driver I/O error occurred.
 */
 typedef CF_ENUM(SInt32, MIDINotificationMessageID) {
 	kMIDIMsgSetupChanged			= 1,
@@ -605,7 +500,7 @@
 	kMIDIMsgObjectRemoved			= 3,
 	kMIDIMsgPropertyChanged			= 4,
 	kMIDIMsgThruConnectionsChanged	= 5,
-	kMIDIMsgSerialPortOwnerChanged	= 6,
+	kMIDIMsgSerialPortOwnerChanged	= 6, 
 	kMIDIMsgIOError					= 7
 };
 
@@ -616,7 +511,7 @@
 	@discussion
 		A MIDINotification is a structure passed to a MIDINotifyProc or MIDINotifyBlock, when
 		CoreMIDI wishes to inform a client of a change in the state of the system.
- 
+	
 	@field			messageID
 						type of message
 	@field			messageSize
@@ -633,7 +528,7 @@
 /*!
 	@struct			MIDIObjectAddRemoveNotification
 	@abstract		A message describing the addition or removal of an object.
- 
+	
 	@field			messageID
 						type of message
 	@field			messageSize
@@ -661,7 +556,7 @@
 /*!
 	@struct			MIDIObjectPropertyChangeNotification
 	@abstract		A message describing the addition or removal of an object.
- 
+	
 	@field			messageID
 						type of message
 	@field			messageSize
@@ -700,7 +595,7 @@
 	@constant		kMIDIPropertyName
 	@discussion
 		device/entity/endpoint property, string
- 
+	
 		Devices, entities, and endpoints may all have names.  The recommended way to display an
 		endpoint's name is to ask for the endpoint name, and display only that name if it is
 		unique.  If it is non-unique, prepend the device name.
@@ -864,7 +759,7 @@
 		connected devices to devices).
 
 		The property is non-existant or 0 if there is no connection.
- 
+		
 		Beginning with CoreMIDI 1.3 (Mac OS X 10.2), this property may also be a CFDataRef containing an array of
 		big-endian SInt32's, to allow specifying that a driver object connects to multiple
 		external objects (via MIDI thru-ing or splitting).
@@ -948,7 +843,7 @@
 
 		key "master" maps to a CFDataRef containing an AliasHandle referring to the device's
 		master name document. This is deprecated as of Mac OS X 10.10.
- 
+		
 		key "masterDocumentPath" maps to a CFStringRef containing the filesystem path to the device's
 		master name document. (This is new as of Mac OS X 10.10, but since the CoreMIDI
 		implementation does not parse this dictionary, the convention can be safely ported
@@ -1237,19 +1132,11 @@
 */
 extern const CFStringRef	kMIDIPropertyDisplayName				API_AVAILABLE(macos(10.4), ios(4.2), tvos(12.0));
 
-/*!
-	constant		kMIDIPropertyProtocolID
-	@discussion
-		device/entity/endpoint property, MIDIProtocolID. Indicates the native protocol in which
-		the endpoint communicates. The value is set by the system on endpoints, when they are
-		created. Drivers may dynamically change the protocol of an endpoint as a result of a MIDI-CI
-		negotiation, by setting this property on the endpoint. Clients can observe changes to
-		this property.
-*/
-extern const CFStringRef	kMIDIPropertyProtocolID					API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
 //==================================================================================================
 #pragma mark	Clients
+/*!
+	@functiongroup	Clients
+*/
 
 /*!
 	@function		MIDIClientCreate
@@ -1258,19 +1145,19 @@
 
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
@@ -1285,13 +1172,13 @@
 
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
@@ -1307,58 +1194,23 @@
 	@function   	MIDIClientDispose
 
 	@abstract   	Disposes a MIDIClient object.
- 
+	
 	@param  		client
 						The client to dispose.
 	@result			An OSStatus result code.
 
 	@discussion
 		It is not essential to call this function; the CoreMIDI framework will automatically
-		dispose all MIDIClients when an application terminates. However, if this method is
-		called to dispose the last/only MIDIClient owned by an application, the MIDI server may
-		exit if there are no other MIDIClients remaining in the system, causing all subsequent calls
-		to MIDIClientCreate and MIDIClientCreateWithBlock by that application to fail. For this reason,
-		disposing all of an application's MIDIClients is strongly discouraged.
+		dispose all MIDIClients when an application terminates.
 */
 extern OSStatus
 MIDIClientDispose(	MIDIClientRef client )					API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 //==================================================================================================
 #pragma mark	Ports
-
 /*!
-	@function		MIDIInputPortCreateWithProtocol
-
-	@abstract 		Creates an input port through which the client may receive
-					incoming MIDI messages from any MIDI source.
-
-	@param			client
-						The client to own the newly-created port.
-	@param			portName
-						The name of the port.
-	@param			protocol
- 						The MIDI protocol variant to be delivered to this port. The system
-						will automatically convert to this protocol as needed.
-	@param			outPort
-						On successful return, points to the newly-created
-						MIDIPort.
-	@param			receiveBlock
-						The MIDIReceiveBlock which will be called with incoming MIDI, from sources
-						connected to this port.
-	@result			An OSStatus result code.
-
-	@discussion
-		After creating a port, use MIDIPortConnectSource to establish an input connection from
-		any number of sources to your port.
- 
-		readBlock will be called on a separate high-priority thread owned by CoreMIDI.
+	@functiongroup	Ports
 */
-extern OSStatus
-MIDIInputPortCreateWithProtocol(MIDIClientRef	client,
-								CFStringRef		portName,
-								MIDIProtocolID	protocol,
-								MIDIPortRef *	outPort,
-								MIDIReceiveBlock receiveBlock )	API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
 	@function		MIDIInputPortCreate
@@ -1383,17 +1235,15 @@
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
-						MIDIPortRef * 		outPort )
-				API_DEPRECATED_WITH_REPLACEMENT("MIDIInputPortCreateWithProtocol",
-												macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
+						MIDIPortRef * 		outPort )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIInputPortCreateWithBlock
@@ -1416,16 +1266,15 @@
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
-								MIDIReadBlock	readBlock )
-					API_DEPRECATED_WITH_REPLACEMENT("MIDIInputPortCreateWithProtocol",
-													macos(10.11, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
+								MIDIReadBlock	readBlock )	API_AVAILABLE(macos(10.11), ios(9.0), tvos(12.0));
+
 
 /*!
 	@function		MIDIOutputPortCreate
@@ -1451,7 +1300,7 @@
 		multiple simultaneous MIDI streams to the same destination.
 */
 extern OSStatus
-MIDIOutputPortCreate(	MIDIClientRef	client,
+MIDIOutputPortCreate(	MIDIClientRef	client, 
 						CFStringRef		portName,
 						MIDIPortRef *	outPort )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
@@ -1483,21 +1332,23 @@
 						readProc is called with incoming MIDI from the source.
 	@param			source
 						The source from which to create the connection.
-	@param			connRefCon
+	@param			connRefCon	
 						This refCon is passed to the port's MIDIReadProc or MIDIReadBlock, as a way to
 						identify the source.
 	@result			An OSStatus result code.
+
+	@discussion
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
@@ -1506,21 +1357,26 @@
 						The source from which to close a connection to the
 						specified port.
 	@result			An OSStatus result code.
+
+	@discussion
 */
 extern OSStatus
-MIDIPortDisconnectSource(	MIDIPortRef		port,
+MIDIPortDisconnectSource(	MIDIPortRef		port, 
 							MIDIEndpointRef	source )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 //==================================================================================================
 #pragma mark	Devices
+/*!
+	@functiongroup	Devices
+*/
 
 /*!
 	@function		MIDIGetNumberOfDevices
 
 	@abstract 		Returns the number of devices in the system.
 
-	@result			The number of devices in the system, or 0 if an error
+	@result			The number of devices in the system, or 0 if an error 
 					occurred.
 */
 extern ItemCount
@@ -1560,21 +1416,21 @@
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
@@ -1589,12 +1445,15 @@
 
 //==================================================================================================
 #pragma mark	Entities
+/*!
+	@functiongroup	Entities
+*/
 
 /*!
 	@function		MIDIEntityGetNumberOfSources
- 
+	
 	@abstract 		Returns the number of sources in a given entity.
- 
+	
 	@param			entity
 						The entity being queried
 
@@ -1608,7 +1467,7 @@
 	@function		MIDIEntityGetSource
 
 	@abstract 		Returns one of a given entity's sources.
- 
+	
 	@param			entity
 						The entity being queried.
 	@param			sourceIndex0
@@ -1618,14 +1477,14 @@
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
 
@@ -1639,7 +1498,7 @@
 	@function		MIDIEntityGetDestination
 
 	@abstract 		Returns one of a given entity's destinations.
- 
+	
 	@param			entity
 						The entity being queried.
 	@param			destIndex0
@@ -1656,7 +1515,7 @@
 	@function		MIDIEntityGetDevice
 
 	@abstract 		Returns an entity's device.
- 
+	
 	@param			inEntity
 						The entity being queried.
 	@param			outDevice
@@ -1668,6 +1527,9 @@
 
 //==================================================================================================
 #pragma mark	Endpoints
+/*!
+	@functiongroup	Endpoints
+*/
 
 /*!
 	@function		MIDIGetNumberOfSources
@@ -1686,7 +1548,7 @@
 
 	@abstract 		Returns one of the sources in the system.
 
-	@param			sourceIndex0
+	@param			sourceIndex0	
 						The index (0...MIDIGetNumberOfSources()-1) of the source
 						to return
 	@result			A reference to a source, or NULL if an error occurred.
@@ -1700,7 +1562,7 @@
 
 	@abstract 		Returns the number of destinations in the system.
 
-	@result			The number of destinations in the system, or 0 if an error
+	@result			The number of destinations in the system, or 0 if an error 
 					occurred.
 */
 extern ItemCount
@@ -1712,7 +1574,7 @@
 
 	@abstract 		Returns one of the destinations in the system.
 
-	@param			destIndex0
+	@param			destIndex0	
 						The index (0...MIDIGetNumberOfDestinations()-1) of the
 						destination to return
 	@result			A reference to a destination, or NULL if an error occurred.
@@ -1724,12 +1586,12 @@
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
@@ -1738,48 +1600,6 @@
 							MIDIEntityRef * __nullable		outEntity)	API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 /*!
-	@function		MIDIDestinationCreateWithProtocol
-
-	@abstract 		Creates a virtual destination in a client.
-
-	@param			client
-						The client owning the virtual destination.
-	@param			name
-						The name of the virtual destination.
-	@param			protocol
- 						The MIDI protocol variant to be delivered to this destination. The system
-						will automatically convert to this protocol as needed.
-	@param			outDest
-						On successful return, a pointer to the newly-created
-						destination.
-	@param			readBlock
-						The MIDIReceiveBlock to be called when a client sends MIDI to the virtual
-						destination.
-	@result			An OSStatus result code.
-
-	@discussion
-		The specified readBlock gets called when clients send MIDI to your virtual destination.
-
-		Drivers need not call this; when they create devices and entities, sources and
-		destinations are created at that time.
- 
-		After creating a virtual destination, it's a good idea to assign it the same unique ID
-		it had the last time your application created it. (Although you should be prepared for
-		this to fail in the unlikely event of a collision.) This will permit other clients
-		to retain persistent references to your virtual destination more easily.
- 
-		See the discussion of kMIDIPropertyAdvanceScheduleTimeMuSec for notes about the
-		relationship between when a sender sends MIDI to the destination and when it is
-		received.
-*/
-extern OSStatus
-MIDIDestinationCreateWithProtocol(	MIDIClientRef 	client,
-									CFStringRef  		name,
-									MIDIProtocolID		protocol,
-									MIDIEndpointRef *	outDest,
-									MIDIReceiveBlock	readBlock ) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/*!
 	@function		MIDIDestinationCreate
 
 	@abstract 		Creates a virtual destination in a client.
@@ -1803,24 +1623,22 @@
 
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
-						MIDIEndpointRef *	outDest )
-				API_DEPRECATED_WITH_REPLACEMENT("MIDIDestinationCreateWithProtocol",
-												macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
+						MIDIEndpointRef *	outDest )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 /*!
 	@function		MIDIDestinationCreateWithBlock
@@ -1844,12 +1662,12 @@
 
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
@@ -1858,46 +1676,7 @@
 MIDIDestinationCreateWithBlock(	MIDIClientRef 		client,
 								CFStringRef  		name,
 								MIDIEndpointRef * 	outDest,
-								MIDIReadBlock 		readBlock )
-					API_DEPRECATED_WITH_REPLACEMENT("MIDIDestinationCreateWithProtocol",
-													macos(10.11, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
-
-/*!
-	@function		MIDISourceCreateWithProtocol
-	 
-	@abstract 		Creates a virtual source in a client.
-	 
-	@param			client
-	 					The client owning the virtual source.
-	@param			name
-						The name of the virtual source.
- 	@param			protocol
- 						The MIDI protocol variant to be sent from this source. The system
- 						will automatically convert from this protocol to the protocol of
- 						the destination as needed.
-	@param			outSrc
-	 					On successful return, a pointer to the newly-created
-	 					source.
-	@result			An OSStatus result code.
-	 
-	@discussion
-	Drivers need not call this; when they create devices and entities, sources and
-	destinations are created at that time.
-	 
-	After creating a virtual source, use MIDIReceivedEventList to transmit MIDI messages from your
-	virtual source to any clients connected to the virtual source.
-	 
-	After creating a virtual source, it's a good idea to assign it the same unique ID it had
-	the last time your application created it. (Although you should be prepared for this to
-	fail in the unlikely event of a collision.) This will permit other clients to retain
-	persistent references to your virtual source more easily.
-*/
-	
-extern OSStatus
-MIDISourceCreateWithProtocol(	MIDIClientRef 		client,
-								CFStringRef  		name,
-								MIDIProtocolID		protocol,
-								MIDIEndpointRef * 	outSrc ) API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+								MIDIReadBlock 		readBlock ) API_AVAILABLE(macos(10.11), ios(9.0), tvos(12.0));
 
 /*!
 	@function		MIDISourceCreate
@@ -1926,11 +1705,10 @@
 		persistent references to your virtual source more easily.
 */
 extern OSStatus
-MIDISourceCreate(	MIDIClientRef 		client,
+MIDISourceCreate(	MIDIClientRef 		client, 
 					CFStringRef  		name,
-					MIDIEndpointRef * 	outSrc )
-			API_DEPRECATED_WITH_REPLACEMENT("MIDISourceCreateWithProtocol",
-											macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
+					MIDIEndpointRef * 	outSrc )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
+
 
 /*!
 	@function		MIDIEndpointDispose
@@ -1948,13 +1726,15 @@
 
 //==================================================================================================
 #pragma mark	External Devices
-
+/*!
+	@functiongroup	External Devices
+*/
 /*!
 	@function		MIDIGetNumberOfExternalDevices
 
 	@abstract 		Returns the number of external MIDI devices in the system.
- 
-	@result			The number of external devices in the system, or 0 if an error
+					
+	@result			The number of external devices in the system, or 0 if an error 
 					occurred.
 
 	@discussion
@@ -1983,12 +1763,15 @@
 
 //==================================================================================================
 #pragma mark	Objects and Properties
+/*!
+	@functiongroup	Objects and Properties
+*/
 
 /*!
 	@function		MIDIObjectGetIntegerProperty
 
 	@abstract 		Gets an object's integer-type property.
- 
+	
 	@param			obj
 						The object whose property is to be returned.
 	@param			propertyID
@@ -2001,7 +1784,7 @@
 		(See the MIDIObjectRef documentation for information about properties.)
 */
 extern OSStatus
-MIDIObjectGetIntegerProperty(	MIDIObjectRef	obj,
+MIDIObjectGetIntegerProperty(	MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
 								SInt32 *		outValue )	API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
@@ -2009,7 +1792,7 @@
 	@function		MIDIObjectSetIntegerProperty
 
 	@abstract 		Sets an object's integer-type property.
- 
+	
 	@param			obj
 						The object whose property is to be altered.
 	@param			propertyID
@@ -2022,7 +1805,7 @@
 		(See the MIDIObjectRef documentation for information about properties.)
 */
 extern OSStatus
-MIDIObjectSetIntegerProperty(	MIDIObjectRef	obj,
+MIDIObjectSetIntegerProperty(	MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
 								SInt32			value )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
@@ -2051,7 +1834,7 @@
 	@function		MIDIObjectSetStringProperty
 
 	@abstract 		Sets an object's string-type property.
- 
+	
 	@param			obj
 						The object whose property is to be altered.
 	@param			propertyID
@@ -2064,7 +1847,7 @@
 		(See the MIDIObjectRef documentation for information about properties.)
 */
 extern OSStatus
-MIDIObjectSetStringProperty(	MIDIObjectRef	obj,
+MIDIObjectSetStringProperty(	MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
 								CFStringRef		str )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
@@ -2076,7 +1859,7 @@
 	@discussion
 (See the MIDIObjectRef documentation for information
 					about properties.)
- 
+		
 	@param			obj
 						The object whose property is to be returned.
 	@param			propertyID
@@ -2094,7 +1877,7 @@
 	@function		MIDIObjectSetDataProperty
 
 	@abstract 		Sets an object's data-type property.
- 
+	
 	@param			obj
 						The object whose property is to be altered.
 	@param			propertyID
@@ -2107,7 +1890,7 @@
 		(See the MIDIObjectRef documentation for information about properties.)
 */
 extern OSStatus
-MIDIObjectSetDataProperty(		MIDIObjectRef	obj,
+MIDIObjectSetDataProperty(		MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
 								CFDataRef		data )		API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
@@ -2137,7 +1920,7 @@
 	@function		MIDIObjectSetDictionaryProperty
 
 	@abstract 		Sets an object's dictionary-type property.
- 
+	
 	@param			obj
 						The object whose property is to be altered.
 	@param			propertyID
@@ -2150,13 +1933,13 @@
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
@@ -2176,13 +1959,13 @@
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
@@ -2190,9 +1973,11 @@
 	@param			propertyID
 						The property to be removed.
 	@result			An OSStatus result code.
+
+	@discussion
 */
 extern OSStatus
-MIDIObjectRemoveProperty(		MIDIObjectRef 		obj,
+MIDIObjectRemoveProperty(		MIDIObjectRef 		obj, 
 								CFStringRef			propertyID )
 															API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
@@ -2215,37 +2000,21 @@
 						if none found.
 	@result			An OSStatus error code, including kMIDIObjectNotFound if there
 					is no object with the specified uniqueID.
+
+	@discussion
 */
 extern OSStatus
 MIDIObjectFindByUniqueID(	MIDIUniqueID 		inUniqueID,
 							MIDIObjectRef * __nullable outObject,
 							MIDIObjectType * __nullable outObjectType)
+							
 															API_AVAILABLE(macos(10.2), ios(4.2), tvos(12.0));
 
 //==================================================================================================
 #pragma mark	MIDI I/O
-
 /*!
-	@function		MIDISendEventList
-
-	@abstract 		Sends MIDI to a destination.
-
-	@param			port
-						The output port through which the MIDI is to be sent.
-	@param			dest
-						The destination to receive the events.
-	@param			evtlist
-						The MIDI events to be sent.
-	@result			An OSStatus result code.
-
-	@discussion
-		Events with future timestamps are scheduled for future delivery.  CoreMIDI performs
-		any needed MIDI merging.
+	@functiongroup	I/O
 */
-extern OSStatus
-MIDISendEventList(	MIDIPortRef 				port,
-					MIDIEndpointRef 			dest,
-					const MIDIEventList *		evtlist )	API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /*!
 	@function		MIDISend
@@ -2265,53 +2034,26 @@
 		any needed MIDI merging.
 */
 extern OSStatus
-MIDISend(	MIDIPortRef 			port,
-			MIDIEndpointRef 		dest,
-			const MIDIPacketList *	pktlist )
-	API_DEPRECATED_WITH_REPLACEMENT("MIDISendEventList",
-									macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
-    
+MIDISend(	MIDIPortRef 			port, 
+			MIDIEndpointRef 		dest, 
+			const MIDIPacketList *	pktlist )				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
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
-	@function		MIDIReceivedEventList
-
-	@abstract 		Distributes incoming MIDI from a source to the client input ports
-					which are connected to that source.
-
-	@param			src
-						The source which is transmitting MIDI.
-	@param			evtlist
-						The MIDI events to be transmitted.
-	@result			An OSStatus result code.
-
-	@discussion
-		Drivers should call this function when receiving MIDI from a source.
-
-		Clients which have created virtual sources, using MIDISourceCreateWithProtocol, should call this
-		function when the source is generating MIDI.
- 
-		Unlike MIDISendEventList(), a timestamp of 0 is not equivalent to "now"; the driver or virtual
-		source is responsible for putting proper timestamps in the packets.
-*/
-extern OSStatus
-MIDIReceivedEventList(	MIDIEndpointRef			src,
-						const MIDIEventList *	evtlist )	API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/*!
 	@function		MIDIReceived
 
 	@abstract 		Distributes incoming MIDI from a source to the client input ports
@@ -2328,21 +2070,19 @@
 
 		Clients which have created virtual sources, using MIDISourceCreate, should call this
 		function when the source is generating MIDI.
- 
+		
 		Unlike MIDISend(), a timestamp of 0 is not equivalent to "now"; the driver or virtual
 		source is responsible for putting proper timestamps in the packets.
 */
-extern OSStatus
-MIDIReceived(	MIDIEndpointRef			src,
-				const MIDIPacketList * 	pktlist )
-		API_DEPRECATED_WITH_REPLACEMENT("MIDIReceivedEventList",
-										macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
+extern OSStatus 
+MIDIReceived(	MIDIEndpointRef			src, 
+				const MIDIPacketList * 	pktlist )			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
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
@@ -2359,10 +2099,10 @@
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
@@ -2371,87 +2111,17 @@
 
 
 //==================================================================================================
-#pragma mark Event Lists
-
-#ifdef CF_INLINE
-    /*!
-     @function		MIDIEventPacketNext
-     
-     @abstract 		Advances a MIDIEventPacket pointer to the MIDIEventPacket which immediately follows it
-					in memory if it is part of a MIDIEventList.
-     
-     @param			pkt
-						A pointer to a MIDIPacket in a MIDIPacketList.
-     @result		The subsequent packet in the MIDIPacketList.
-*/
-CF_INLINE MIDIEventPacket *MIDIEventPacketNext(const MIDIEventPacket *pkt)
-{
-	return	(MIDIEventPacket *)(&pkt->words[pkt->wordCount]);
-}
-#else
-	#define MIDIEventPacketNext(pkt)	(MIDIEventPacket *)(&pkt->words[pkt->wordCount])
-#endif
+#pragma mark Packet Lists
 
 /*!
-	@function		MIDIEventListInit
-
-	@abstract 		Prepares a MIDIEventList to be built up dynamically.
- 
-	@param			evtlist
-						The event list to be initialized.
-
-	@result			A pointer to the first MIDIEventPacket in the event list.
-*/
-extern MIDIEventPacket *
-MIDIEventListInit(	MIDIEventList *evtlist,
-					MIDIProtocolID protocol)			API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/*!
-	@function		MIDIEventListAdd
-
-	@abstract 		Adds a MIDI event to a MIDIEventList.
- 
-	@param			evtlist
-						The event list to which the event is to be added.
-	@param			listSize
-						The capacity, in bytes, of the event list.
-	@param			curPacket
-						A packet pointer returned by a previous call to
-						MIDIEventListInit or MIDIEventListAdd for this packet
-						list.
-	@param			time
-						The new event's time.
-	@param			wordCount
-						The number of valid MIDI 32-bit words which follow, in data.
-	@param			words
-						The new event.  May be a single MIDI event, or a partial
-						sys-ex event.  Running status is <b>not</b> permitted.
-	@result			Returns null if there was not room in the packet for the
-					event; otherwise returns a packet pointer which should be
-					passed as curPacket in a subsequent call to this function.
-
-	@discussion
-		The maximum size of a event list is 65536 bytes. Large sysex messages must be sent in
-		smaller event lists.
- 
-		Note that events must use the same protocol as was passed to MIDIEventListInit().
+	@functiongroup	Packet Lists
 */
-extern MIDIEventPacket *
-MIDIEventListAdd(	MIDIEventList *		evtlist,
-					ByteCount			listSize,
-					MIDIEventPacket *	curPacket,
-					MIDITimeStamp		time,
-					ByteCount			wordCount,
-					const UInt32 *		words)			API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-//==================================================================================================
-#pragma mark Packet Lists (Deprecated in favor of Event Lists)
 
 #ifdef CF_INLINE
 /*!
 	@function		MIDIPacketNext
 
-	@abstract 		Advances a MIDIPacket pointer to the MIDIPacket which immediately follows it
+	@abstract 		Advances a MIDIPacket pointer to the MIDIPacket which immediately follows it 
 					in memory if it is part of a MIDIPacketList.
 
 	@param			pkt
@@ -2481,22 +2151,21 @@
 	@function		MIDIPacketListInit
 
 	@abstract 		Prepares a MIDIPacketList to be built up dynamically.
- 
+	
 	@param			pktlist
 						The packet list to be initialized.
 
 	@result			A pointer to the first MIDIPacket in the packet list.
 */
 extern MIDIPacket *
-MIDIPacketListInit(	MIDIPacketList *pktlist )
-			API_DEPRECATED_WITH_REPLACEMENT("MIDIEventListInit",
-											macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
+MIDIPacketListInit(	MIDIPacketList *pktlist )				API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
+
 
 /*!
 	@function		MIDIPacketListAdd
 
 	@abstract 		Adds a MIDI event to a MIDIPacketList.
- 
+	
 	@param			pktlist
 						The packet list to which the event is to be added.
 	@param			listSize
@@ -2526,9 +2195,7 @@
 					MIDIPacket *		curPacket,
 					MIDITimeStamp		time,
 					ByteCount			nData,
-					const Byte *		data)
-			API_DEPRECATED_WITH_REPLACEMENT("MIDIEventListAdd",
-											macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED), tvos(12.0, API_TO_BE_DEPRECATED));
+					const Byte *		data)			API_AVAILABLE(macos(10.0), ios(4.2), tvos(12.0));
 
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h	2020-08-10 13:41:01.000000000 -0400
@@ -8,7 +8,7 @@
  	Bugs?:  	For bug reports, consult the following page on
  				the World Wide Web:
  
- 					http://feedbackassistant.apple.com/
+ 					http://developer.apple.com/bugreporter/
  
 */
 
@@ -192,47 +192,12 @@
 
 //  -----------------------------------------------------------------------------
 /*!
-	@function		MIDIDeviceNewEntity
-
-	@discussion		Drivers call this function to specify one of the entities that
-					comprise a device.
-					
-					Non-drivers may call this function as of macOS 10.16 & iOS 14 to
-					add entities to external devices.
-	
-	@param			device
-						The device to which an entity is to be added.
-	@param			name
-						The name of the new entity.
-	@param			protocol
-						The MIDI protocol variant used by the sources and
-						destinations that comprise this entity.
-	@param			embedded
-						True if this entity is inside the device, false if the
-						entity simply consists of external connectors to which
-						other devices can be attached.
-	@param			numSourceEndpoints
-						The number of source endpoints the entity has.
-	@param			numDestinationEndpoints
-						The number of destination endpoints the entity has.
-	@param			newEntity
-						On successful return, points to the newly-created entity.
-	@result			An OSStatus result code.
-*/
-extern OSStatus
-MIDIDeviceNewEntity(MIDIDeviceRef device, CFStringRef name, MIDIProtocolID protocol,
-					Boolean embedded, ItemCount numSourceEndpoints,
-					ItemCount numDestinationEndpoints, MIDIEntityRef *newEntity)
-															API_AVAILABLE(macos(11.0), ios(14.0));
-
-//  -----------------------------------------------------------------------------
-/*!
 	@function		MIDIDeviceAddEntity
 
 	@discussion		Drivers call this function to specify one of the entities that 
 					comprise a device.
 					
-					Non-drivers may call this function as of CoreMIDI 1.1 to
+					Non-drivers may call this function as of CoreMIDI 1.1, to
 					add entities to external devices.
 	
 	@param			device
@@ -255,7 +220,7 @@
 MIDIDeviceAddEntity(MIDIDeviceRef device, CFStringRef name, 
 					Boolean embedded, ItemCount numSourceEndpoints,
 					ItemCount numDestinationEndpoints, MIDIEntityRef *newEntity)
-				API_DEPRECATED_WITH_REPLACEMENT("MIDIDeviceNewEntity", macos(10.0, API_TO_BE_DEPRECATED), ios(4.2, API_TO_BE_DEPRECATED));
+																API_AVAILABLE(macos(10.0), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -284,9 +249,6 @@
 					or remove an entity's endpoints.
 					
 					New for CoreMIDI 1.3.
-
-					The MIDIProtocolID of new endpoints is initially the same as that of
-					the entity.
 	
 	@param			entity
 						The entity whose endpoints are to be manipulated.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h	2020-08-21 12:57:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h	2020-08-10 13:41:01.000000000 -0400
@@ -8,7 +8,7 @@
     Bugs?:      For bug reports, consult the following page on
                 the World Wide Web:
  
-                    http://feedbackassistant.apple.com/
+                    http://developer.apple.com/bugreporter/
  
 */
 
@@ -37,13 +37,17 @@
 */
 //  -----------------------------------------------------------------------------
 
-/// An opaque reference to a play-through connection.
+/*!
+    @typedef        MIDIThruConnectionRef
+    
+    @discussion     An opaque reference to a play-through connection.
+*/
 typedef MIDIObjectRef MIDIThruConnectionRef;
 
 /*!
     @struct         MIDIValueMap
     
-    @abstract       A custom mapping function to transform MIDI 7-bit values,
+    @discussion     A custom mapping function to transform MIDI 7-bit values,
                     as contained in note numbers, velocities, control values,
                     etc.  y = value[x], where x is the input MIDI value, y the
                     output.
@@ -56,7 +60,7 @@
 /*!
     @enum           MIDITransformType
     
-    @abstract       Values specifying a type of MIDI transformation, as found in the transform member of MIDITransform.
+    @brief          Values specifying a type of MIDI transformation, as found in the transform member of MIDITransform.
     
     @constant   kMIDITransform_None
         no transformation (param unused)
@@ -93,8 +97,7 @@
 /*!
     @enum       MIDITransformControlType
     
-    @abstract   Specifies how control numbers are interpreted.
-
+    @discussion Specifies how control numbers are interpreted.
     @constant   kMIDIControlType_7Bit
         control numbers may be 0-127
     @constant   kMIDIControlType_14Bit
@@ -117,9 +120,7 @@
 /*!
     @struct     MIDITransform
     @abstract   Describes how a single type of MIDI event is transformed.
-
-	This structure controls the transformation of various MIDI events other than control changes.
-
+    @discussion This structure controls the transformation of various MIDI events other than control changes.
     @field      transform   The type of transformation to be applied to the event values.
     @field      param       An argument to the transformation method (see description of MIDITransformType).
 */
@@ -133,28 +134,27 @@
     @struct     MIDIControlTransform
     @abstract   Describes a transformation of MIDI control change events.
 
-	A single MIDIThruConnectionParams may describe any number of transformations to control
-	events. It is important that multiple transformations are ordered correctly: filter out,
-	remap, then alter values.
-	
-	All transformations are done internally using 14-bit values, so for example, when doing
-	an add/min/max transform on a 7-bit control value, the parameter must be a 14-bit value.
-	For example, to add 10 to a control value, param must be (10 << 7) = 1280.
-
-	As per the MIDI specification, a number of controls are interpreted specially:
-
-	Control | Function
-	--------|---------
-	32-63   | the LSBs of 0-31
-	6/38    | data entry
-	96, 97  | data increment, decrement
-	98-101  | NRPN/RPN
-
     @field  controlType         The type of control specified by controlNumber
     @field  remappedControlType If transform is kMIDITransform_MapControl, the output control type
     @field  controlNumber       The control number to be affected.
     @field  transform           The type of transformation to be applied to the event values.
     @field  param               An argument to the transformation method (see description of MIDITransformType).
+
+    @discussion
+        A single MIDIThruConnectionParams may describe any number of transformations to control
+        events. It is important that multiple transformations are ordered correctly: filter out,
+        remap, then alter values.
+        
+        All transformations are done internally using 14-bit values, so for example, when doing
+        an add/min/max transform on a 7-bit control value, the parameter must be a 14-bit value.
+        For example, to add 10 to a control value, param must be (10 << 7) = 1280.
+
+        As per the MIDI specification, a number of controls are interpreted specially:
+
+        32-63 are the LSBs of 0-31
+        6/38 is data entry
+        96,97 are data increment, decrement
+        98-101 are NRPN/RPN
 */
 struct MIDIControlTransform {
     MIDITransformControlType    controlType;
@@ -168,15 +168,14 @@
 /*!
     @struct     MIDIThruConnectionEndpoint
     @abstract   Describes a source or destination in a MIDIThruConnection.
-
-	When creating one of these, you can leave uniqueID 0 if the endpoint exists and you are passing
-	its MIDIEndpointRef.
-	
-	When obtaining one of these from CoreMIDI, endpointRef may be NULL if it doesn't exist, but the
-	uniqueID will always be non-zero.
-
     @field  endpointRef     The endpoint specified as a MIDIEndpointRef.
     @field  uniqueID        The endpoint specified by its uniqueID.
+    @discussion
+        When creating one of these, you can leave uniqueID 0 if the endpoint exists and you are passing
+        its MIDIEndpointRef.
+        
+        When obtaining one of these from CoreMIDI, endpointRef may be NULL if it doesn't exist, but the
+        uniqueID will always be non-zero.
 */
 struct MIDIThruConnectionEndpoint {
     MIDIEndpointRef         endpointRef;
@@ -187,10 +186,6 @@
 /*!
     @struct     MIDIThruConnectionParams
     @abstract   Describes a set of MIDI routings and transformations.
-
-	The remainder of the structure is variably-sized. It contains numControlTransform instances of
-	MIDIControlTransform, followed by numMaps instances of MIDIValueMap.
-
     @field      version     Version of this structure; must be 0.
     @field      numSources  The number of valid sources in the following array.
     @field      sources     All MIDI generated by these sources is routed into this connection for processing
@@ -222,6 +217,10 @@
     @field      numControlTransforms    The number of control transformations in the variable-length portion of the struct.
     @field      numMaps                 The number of MIDIValueMaps in the variable-length portion of the struct.
     @field      reserved3       Must be 0.
+    
+    @discussion
+        The remainder of the structure is variably-sized. It contains numControlTransform instances of 
+        MIDIControlTransform, followed by numMaps instances of MIDIValueMap.
 */
 struct MIDIThruConnectionParams {
     UInt32                      version;
@@ -261,9 +260,8 @@
 /*!
     @defined    MIDIThruConnectionParamsSize
     @abstract   Returns the size of a MIDIThruConnectionParams.
-
-	Accounts for the variable-length elements in the structure and returns its true
-	size in bytes.
+    @discussion Accounts for the variable-length elements in the structure and returns its true
+                size in bytes.
 */
 CF_INLINE size_t MIDIThruConnectionParamsSize(const MIDIThruConnectionParams *ptr)
 {
@@ -279,15 +277,16 @@
 #ifdef __cplusplus
 extern "C" {
 #endif
-
 /*!
     @function   MIDIThruConnectionParamsInitialize
     @abstract   Fills a MIDIThruConnectionParams with default values.
     @param      inConnectionParams  The struct to be initialized.
-
-	This convenience function fills the connection structure with default values: no endpoints,
-	no transformations (mostly zeroes except for the channel map). Then, just filling in the
-	source and adding one destination will create a simple, unmodified thru connection.
+    @result     An OSStatus result code.
+    @discussion
+        This convenience function fills the connection structure with default values:
+no endpoints, no transformations (mostly zeroes except for the channel map).
+Then, just filling in the source and adding one destination will create a simple, 
+unmodified thru connection.
 */
 extern void
 MIDIThruConnectionParamsInitialize(
@@ -306,6 +305,7 @@
     @param      outConnection
                     On successful return, a reference to the newly-created connection.
     @result     An OSStatus result code.
+    @discussion
 */
 extern OSStatus
 MIDIThruConnectionCreate(   CFStringRef __nullable          inPersistentOwnerID,
@@ -319,6 +319,7 @@
     @param      connection
                     The connection to be disposed
     @result     An OSStatus result code.
+    @discussion
 */
 extern OSStatus
 MIDIThruConnectionDispose(  MIDIThruConnectionRef           connection )
@@ -332,9 +333,9 @@
     @param      outConnectionParams
                     On successful return, the connection's MIDIThruConnectionParams in a CFDataRef
     @result     An OSStatus result code.
-
-	The returned CFDataRef contains a MIDIThruConnectionParams structure. The caller is responsible
-	for releasing it.
+    @discussion
+        The returned CFDataRef contains a MIDIThruConnectionParams structure. The caller is responsible
+        for releasing it.
 */
 extern OSStatus
 MIDIThruConnectionGetParams(MIDIThruConnectionRef           connection,
@@ -349,6 +350,7 @@
     @param      inConnectionParams
                     The connection's new MIDIThruConnectionParams in a CFDataRef
     @result     An OSStatus result code.
+    @discussion
 */
 extern OSStatus
 MIDIThruConnectionSetParams(MIDIThruConnectionRef           connection,
@@ -363,6 +365,7 @@
     @param      outConnectionList
                     On successful return, a CFDataRef containing an array of MIDIThruConnectionRef's.
     @result     An OSStatus result code.
+    @discussion
 */
 extern OSStatus
 MIDIThruConnectionFind(     CFStringRef                     inPersistentOwnerID,

```