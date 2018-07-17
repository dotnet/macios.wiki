#CoreMIDI.framework
https://github.com/xamarin/xamarin-macios/pull/4453

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDICapabilityInquiry.h	2018-05-31 01:40:25.000000000 -0700
@@ -0,0 +1,181 @@
+/*
+ File:       CoreMIDI/MIDICapabilityInquiry.h
+ 
+ Contains:   API for MIDI Capability Inquiry (MIDI-CI)
+ 
+ Copyright:  (c) 2018 by Apple Inc., all rights reserved.
+ 
+ Bugs?:      For bug reports, consult the following page on
+ the World Wide Web:
+ 
+ http://developer.apple.com/bugreporter/
+ */
+
+// This API requires the modern Objective-C runtime.
+#if !defined(MIDICapabilityInquiry_h) && defined(__OBJC2__)
+#define MIDICapabilityInquiry_h
+
+#import <CoreMIDI/MIDIServices.h>
+#import <Foundation/Foundation.h>
+#import <stdint.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// Forward declarations.
+@class MIDICISession;
+@class MIDICIProfile;
+
+/// MIDI Channel, 0~15 (channels 1 through 16, respectively), or MIDIChannelsWholePort. (Per the specifications, this is always a single byte.)
+typedef uint8_t MIDIChannelNumber;
+
+/// All MIDI-CI methods involving a channel number use 0x7f to mean "the whole port", i.e. all
+/// channels.
+static const MIDIChannelNumber MIDIChannelsWholePort = 0x7f;
+
+/*!
+ 	@struct MIDICIDeviceIdentification
+ 	@brief  Object describing a MIDI-CI device.
+*/
+struct MIDICIDeviceIdentification {
+	uint8_t manufacturer[3];
+	uint8_t family[2];
+	uint8_t modelNumber[2];
+	uint8_t revisionLevel[4];
+	uint8_t reserved[5];		// always zero
+};
+typedef struct MIDICIDeviceIdentification MIDICIDeviceIdentification;
+
+// =================================================================================================
+
+/*!
+ 	@class	MIDICIProfile
+ 	@brief  An NSObject representing Capability Inquiry profile. MIDI-CI profiles describe a mapping
+ 	of MIDI messages to specific sounds and synthesis behaviors, e.g. General MIDI, a drawbar organ,
+ 	etc.
+*/
+OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
+@interface MIDICIProfile : NSObject <NSSecureCoding>
+@property (nonatomic, readonly) NSString *name;
+@property (nonatomic, readonly) NSData *profileID;	// always 5 bytes
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithData:(NSData *)data name:(NSString *)inName;
+@end
+
+// =================================================================================================
+
+/*!
+ 	@class	MIDICIProfileState
+ 	@brief  Lists the enabled and disabled profiles for a device or one of its MIDI channels.
+*/
+OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
+@interface MIDICIProfileState : NSObject <NSSecureCoding>
+@property (nonatomic, readonly) NSArray<MIDICIProfile *> *enabledProfiles;
+@property (nonatomic, readonly) NSArray<MIDICIProfile *> *disabledProfiles;
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithEnabledProfiles:(NSArray<MIDICIProfile *> *)enabled disabledProfiles:(NSArray<MIDICIProfile *> *)disabled;
+@end
+
+// =================================================================================================
+
+/*!
+ 	@fn     MIDICIProfileChangedBlock
+ 	@brief  A block called when a device notifies that a profile has been enabled or disabled.
+*/
+typedef void (^MIDICIProfileChangedBlock)(
+				MIDICISession *session, MIDIChannelNumber channel, MIDICIProfile *profile, BOOL enabled);
+
+/*!
+ 	@fn     MIDICIPropertyChangedBlock
+ 	@brief  A block called when a device notifies that property data has changed.
+*/
+typedef void (^MIDICIPropertyChangedBlock)(
+				MIDICISession *session, MIDIChannelNumber channel, NSData *data);
+
+/*!
+ 	@fn     MIDICIPropertyResponseBlock
+ 	@brief  The Property Exchange methods are asynchronous; this block is called when an entire
+ 	response has been received.
+*/
+typedef void (^MIDICIPropertyResponseBlock)(
+				MIDICISession *session, MIDIChannelNumber channel, NSData *response, NSError *error);
+
+// =================================================================================================
+
+/*!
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
+ 
+*/
+OS_EXPORT API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(tvos, watchos)
+@interface MIDICISession : NSObject
+
+/*!
+	 @brief  Begin a MIDI-CI session with the provided entity (pair of endpoints).
+ 
+	 dataReadyHandler will be called when properties of the session have become available.
+	 Other methods of this class will not return valid/useful information before the dataReadyHandler
+	 is called.
+*/
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithMIDIEntity:(MIDIEntityRef)entity dataReadyHandler:(void (^)(void))handler;
+
+/// The MIDI entity with which the session is communicating.
+@property (nonatomic, readonly) MIDIEntityRef entity;
+
+// After CI session data is ready, indicates whether the entity supports the MIDI-CI profile capability.
+@property (nonatomic, readonly) BOOL supportsProfileCapability;
+
+// After CI session data is ready, indicates whether the entity supports the MIDI-CI property exchange capability.
+@property (nonatomic, readonly) BOOL supportsPropertyCapability;
+
+/// Obtain the device's basic identification. Null before data is ready or if the device does not
+/// support MIDI-CI.
+@property (nonatomic, readonly) MIDICIDeviceIdentification deviceIdentification;
+
+/// Given a MIDI channel number, return the supported profiles. Note that the
+/// arrays will be empty if this property is queried before data is ready.
+- (MIDICIProfileState *)profileStateForChannel:(MIDIChannelNumber)channel;
+
+- (BOOL)enableProfile:(MIDICIProfile *)profile
+			onChannel:(MIDIChannelNumber)channel
+				error:(NSError **)outError;
+
+- (BOOL)disableProfile:(MIDICIProfile *)profile
+			 onChannel:(MIDIChannelNumber)channel
+				 error:(NSError **)outError;
+
+/// A block called when a device signals that a profile has been enabled or disabled.
+@property (nonatomic, nullable) MIDICIProfileChangedBlock profileChangedCallback;
+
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
+
+/// A block called when a device notifies that a property has changed.
+@property (nonatomic, nullable) MIDICIPropertyChangedBlock propertyChangedCallback;
+
+@end // MIDICISession
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MIDICapabilityInquiry_h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2018-04-27 19:52:23.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIDriver.h	2018-05-31 01:41:01.000000000 -0700
@@ -285,7 +285,7 @@
 					
 					New for CoreMIDI 1.1.
 */
-extern const CFStringRef kMIDIDriverPropertyUsesSerial		__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_NA);
+extern const CFStringRef kMIDIDriverPropertyUsesSerial		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos);
 
 
 #ifdef __cplusplus
@@ -321,7 +321,7 @@
 extern OSStatus		MIDIDeviceCreate(MIDIDriverRef __nullable owner,
 							CFStringRef name, CFStringRef manufacturer, 
 							CFStringRef model, MIDIDeviceRef *outDevice)
-																__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+																API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 /*!
@@ -340,7 +340,7 @@
 						The device to be disposed.
 	@result			An OSStatus result code.
 */
-extern OSStatus		MIDIDeviceDispose(MIDIDeviceRef device)		__OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_4_2);
+extern OSStatus		MIDIDeviceDispose(MIDIDeviceRef device)		API_AVAILABLE(macos(10.3), ios(4.2));
 
 // ___________________________________________________________________________________________
 //	MIDIDeviceList
@@ -357,7 +357,7 @@
 	@result			The number of devices in the list, or 0 if an error occurred.
 */
 extern ItemCount		MIDIDeviceListGetNumberOfDevices(MIDIDeviceListRef devList)
-																__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+																API_AVAILABLE(macos(10.0), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -373,7 +373,7 @@
 	@result			A reference to a device, or NULL if an error occurred.
 */
 extern MIDIDeviceRef	MIDIDeviceListGetDevice(MIDIDeviceListRef devList, ItemCount index0)
-																__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+																API_AVAILABLE(macos(10.0), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -388,7 +388,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus		MIDIDeviceListAddDevice(MIDIDeviceListRef devList, MIDIDeviceRef dev)
-																__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+																API_AVAILABLE(macos(10.0), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -401,7 +401,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus		MIDIDeviceListDispose(MIDIDeviceListRef devList)
-																__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+																API_AVAILABLE(macos(10.1), ios(4.2));
 
 
 // ___________________________________________________________________________________________
@@ -435,7 +435,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus		MIDIEndpointSetRefCons(MIDIEndpointRef endpt,
-					void * __nullable ref1, void * __nullable ref2)					__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+					void * __nullable ref1, void * __nullable ref2)					API_AVAILABLE(macos(10.0), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -452,7 +452,8 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus		MIDIEndpointGetRefCons(MIDIEndpointRef endpt, 
-					void * __nonnull * __nullable ref1, void * __nonnull * __nullable ref2)				__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+					void * __nonnull * __nullable ref1, void * __nonnull * __nullable ref2)
+																					API_AVAILABLE(macos(10.0), ios(4.2));
 
 // ___________________________________________________________________________________________
 
@@ -476,7 +477,7 @@
 
 	@result			The CFRunLoopRef of the server's driver I/O thread.
 */
-extern CFRunLoopRef	MIDIGetDriverIORunLoop(void)			__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern CFRunLoopRef	MIDIGetDriverIORunLoop(void)			API_AVAILABLE(macos(10.0), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -494,7 +495,7 @@
 	@result			The requested device list.
 */
 extern MIDIDeviceListRef	MIDIGetDriverDeviceList(MIDIDriverRef __nonnull driver)
-															__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+															API_AVAILABLE(macos(10.1), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -512,7 +513,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus			MIDIDriverEnableMonitoring(MIDIDriverRef __nonnull driver, Boolean enabled)
-															__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_NA);
+															API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos);
 
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDINetworkSession.h	2018-05-31 01:41:01.000000000 -0700
@@ -0,0 +1,131 @@
+/*
+    File:       CoreMIDI/MIDINetworkSession.h
+ 
+    Contains:   Routines for MIDI networking
+ 
+ 	Copyright:  (c) 2010 by Apple Inc., all rights reserved.
+ 
+    Bugs?:      For bug reports, consult the following page on
+                the World Wide Web:
+ 
+                    http://developer.apple.com/bugreporter/
+ 
+*/
+
+#ifndef __MIDINetworkSession_h__
+#define __MIDINetworkSession_h__
+
+#ifdef __OBJC__
+#import <CoreMIDI/MIDIServices.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+#ifndef MIDI_EXPORT
+#define MIDI_EXPORT __attribute__((visibility("default")))
+#endif
+
+/* This is the Bonjour service type. */
+MIDI_EXPORT extern NSString *const MIDINetworkBonjourServiceType API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos);
+
+/*
+	These are NSNotifications posted by MIDINetworkSession objects. 
+
+	MIDINetworkNotificationContactsDidChange signifies that the list of contacts changed.
+	MIDINetworkNotificationSessionDidChange signifies that other aspects of the session changed,
+	such as the connection list, connection policy, etc.
+*/
+MIDI_EXPORT extern NSString *const MIDINetworkNotificationContactsDidChange API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos);
+MIDI_EXPORT extern NSString *const MIDINetworkNotificationSessionDidChange API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos);
+
+
+/* __________________________________________________________________________________________________
+	These are the values of connectionPolicy
+*/
+typedef NS_ENUM(NSUInteger, MIDINetworkConnectionPolicy) {
+	MIDINetworkConnectionPolicy_NoOne				= 0,
+	MIDINetworkConnectionPolicy_HostsInContactList	= 1,
+	MIDINetworkConnectionPolicy_Anyone				= 2
+};
+
+/* __________________________________________________________________________________________________
+	MIDINetworkHost
+	
+	Represents a network address.
+	name: the user's tag for this object.
+	Representations are either:
+	-	address (IP address or hostname) and UDP port
+	-	netServiceName and netServiceDomain
+*/
+MIDI_EXPORT API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos)
+@interface MIDINetworkHost : NSObject {
+@private
+    void *_imp;
+}
++ (instancetype)hostWithName: (NSString *)name address: (NSString *)address port: (NSUInteger)port;
++ (instancetype)hostWithName: (NSString *)name netService: (NSNetService *)netService;
++ (instancetype)hostWithName: (NSString *)name netServiceName: (NSString *)netServiceName netServiceDomain: (NSString *)netServiceDomain;
+- (BOOL)hasSameAddressAs: (MIDINetworkHost *)other;
+
+@property(nonatomic,readonly) NSString *name;				/* user's tag */
+@property(nonatomic,readonly) NSString *address;			/* IP address or hostname */
+@property(nonatomic,readonly) NSUInteger port;						/* UDP port */
+@property(nonatomic,readonly,nullable) NSString *netServiceName;	/* NSNetService name */
+@property(nonatomic,readonly,nullable) NSString *netServiceDomain;	/* NSNetService domain */
+@end
+
+/*__________________________________________________________________________________________________
+	MIDINetworkConnection
+
+	Add a connection to a session to connect to the remote host; remove it to disconnect.
+*/
+MIDI_EXPORT API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos)
+@interface MIDINetworkConnection : NSObject {
+@private
+    void *_imp;
+}
++ (instancetype)connectionWithHost: (MIDINetworkHost *)host;
+@property(nonatomic,readonly) MIDINetworkHost *host;
+@end
+
+/* __________________________________________________________________________________________________
+	MIDINetworkSession
+	
+	A network session represents one CoreMIDI entity (source/destination pair). One session can
+	have any number of connections. Output is broadcast to all connections; input from multiple
+	connections is merged.
+*/
+MIDI_EXPORT API_AVAILABLE(ios(4.2)) API_PROHIBITED(macos, watchos, tvos)
+@interface MIDINetworkSession : NSObject {
+@private
+    void *_imp;
+}
+
++ (MIDINetworkSession *)defaultSession; /* returns the singleton. */
+
+/* Basic attributes of a session */
+@property(nonatomic,getter=isEnabled) BOOL enabled;					/* disabled sessions do not appear on the network and cannot initiate or receive connections. default is NO (disabled). */
+@property(nonatomic,readonly) NSUInteger networkPort;				/* UDP port */
+@property(weak, nonatomic,readonly) NSString *networkName;			/* name by which this session is advertised via Bonjour */
+@property(weak, nonatomic,readonly) NSString *localName;			/* name of this session's CoreMIDI entity (inherited by its endpoints) */
+@property(nonatomic) MIDINetworkConnectionPolicy connectionPolicy;	/* who can connect to this session? see constants above. */
+
+/*	The driver maintains a directory of MIDINetworkHosts, "contacts," for user convenience in initiating 
+	connections, and for controlling incoming connection requests. */
+- (NSSet<MIDINetworkHost *> *)contacts;
+- (BOOL)addContact: (MIDINetworkHost *)contact;
+- (BOOL)removeContact: (MIDINetworkHost *)contact;
+
+- (NSSet<MIDINetworkConnection *> *)connections;
+- (BOOL)addConnection: (MIDINetworkConnection *)connection;
+- (BOOL)removeConnection: (MIDINetworkConnection *)connection;
+
+- (MIDIEndpointRef)sourceEndpoint;
+- (MIDIEndpointRef)destinationEndpoint;
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* __OBJC__ */
+
+#endif /* __MIDINetworkSession_h__ */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2018-04-27 19:24:38.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIServices.h	2018-05-15 12:08:55.000000000 -0700
@@ -113,7 +113,10 @@
 	@constant		kMIDIIDNotUnique
 						Attempt to set a non-unique kMIDIPropertyUniqueID on an object.
     @constant       kMIDINotPermitted
-	                    The process does not have privileges for the requested operation.						
+	                    The process does not have privileges for the requested operation.
+	@constant       kMIDIUnknownError
+ 						Internal error; unable to perform the requested operation.
+
 */
 CF_ENUM(OSStatus) {
 	kMIDIInvalidClient		= -10830,
@@ -130,7 +133,8 @@
 	kMIDIWrongThread		= -10841,
 	kMIDIObjectNotFound		= -10842,
 	kMIDIIDNotUnique		= -10843,
-	kMIDINotPermitted       = -10844
+	kMIDINotPermitted       = -10844,
+	kMIDIUnknownError		= -10845
 };
 
 //=============================================================================
@@ -599,7 +603,7 @@
 		A setup editor may allow the user to set the names of both driver-owned and external
 		devices.
 */
-extern const CFStringRef	kMIDIPropertyName					__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyName					API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyManufacturer
@@ -612,7 +616,7 @@
 
 		Creators of virtual endpoints may set this property on their endpoints.
 */
-extern const CFStringRef	kMIDIPropertyManufacturer			__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyManufacturer			API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyModel
@@ -625,7 +629,7 @@
 
 		Creators of virtual endpoints may set this property on their endpoints.
 */
-extern const CFStringRef	kMIDIPropertyModel					__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyModel					API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyUniqueID
@@ -636,7 +640,7 @@
 		this property on their endpoints, though doing so may fail if the chosen ID is not
 		unique.
 */
-extern const CFStringRef	kMIDIPropertyUniqueID				__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyUniqueID				API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyDeviceID
@@ -649,7 +653,7 @@
 
 		Setup editors may allow the user to set this property on external devices.
 */
-extern const CFStringRef	kMIDIPropertyDeviceID				__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyDeviceID				API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyReceiveChannels
@@ -665,7 +669,7 @@
 
 		Virtual destination may set this property on their endpoints.
 */
-extern const CFStringRef	kMIDIPropertyReceiveChannels		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyReceiveChannels		API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyTransmitChannels
@@ -675,7 +679,7 @@
 		The value is a bitmap of channels on which the object transmits: 1=ch 1, 2=ch 2, 4=ch 3
 		... 0x8000=ch 16.
 */
-extern const CFStringRef	kMIDIPropertyTransmitChannels		__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyTransmitChannels		API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyMaxSysExSpeed
@@ -686,7 +690,7 @@
 		The value is the maximum rate, in bytes/second, at which sysex messages may
 		be sent reliably to this object. (The default value is 3125, as with MIDI 1.0)
 */
-extern const CFStringRef	kMIDIPropertyMaxSysExSpeed			__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyMaxSysExSpeed			API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 /*!
@@ -708,7 +712,7 @@
 		time, it receives timestamped messages as soon as they are sent, and must do its own
 		internal scheduling of received events.
 */
-extern const CFStringRef	kMIDIPropertyAdvanceScheduleTimeMuSec	__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyAdvanceScheduleTimeMuSec	API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyIsEmbeddedEntity
@@ -717,7 +721,7 @@
 
 		0 if there are external MIDI connectors, 1 if not.
 */
-extern const CFStringRef	kMIDIPropertyIsEmbeddedEntity			__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyIsEmbeddedEntity			API_AVAILABLE(macos(10.1), ios(4.2));
 
 
 /*!
@@ -728,7 +732,7 @@
 		1 if the endpoint broadcasts messages to all of the other endpoints in the device, 0 if
 		not.  Set by the owning driver; should not be touched by other clients.
 */
-extern const CFStringRef	kMIDIPropertyIsBroadcast				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyIsBroadcast				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertySingleRealtimeEntity
@@ -743,7 +747,7 @@
 		entity on which incoming realtime messages from the device will appear to have
 		originated from.
 */
-extern const CFStringRef	kMIDIPropertySingleRealtimeEntity		__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertySingleRealtimeEntity		API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyConnectionUniqueID
@@ -764,7 +768,7 @@
 		signifies a MIDI Thru connection to another external device/entity/endpoint (again,
 		it is strongly recommended that it be an endpoint).
 */
-extern const CFStringRef	kMIDIPropertyConnectionUniqueID			__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyConnectionUniqueID			API_AVAILABLE(macos(10.1), ios(4.2));
 
 
 /*!
@@ -776,7 +780,7 @@
 		the device; should not be touched by other clients. Property is inherited from the
 		device by its entities and endpoints.
 */
-extern const CFStringRef	kMIDIPropertyOffline					__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyOffline					API_AVAILABLE(macos(10.1), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyPrivate
@@ -787,7 +791,7 @@
 		but they will still appear in the API; only affects whether the owned endpoints are
 		hidden.
 */
-extern const CFStringRef	kMIDIPropertyPrivate					__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyPrivate					API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyDriverOwner
@@ -798,7 +802,7 @@
 		not be touched by other clients. Property is inherited from the device by its entities
 		and endpoints.
 */
-extern const CFStringRef	kMIDIPropertyDriverOwner				__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyDriverOwner				API_AVAILABLE(macos(10.1), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyFactoryPatchNameFile
@@ -810,7 +814,7 @@
 		Added in CoreMIDI 1.1 (Mac OS X 10.1).  DEPRECATED as of CoreMIDI 1.3. Use
 		kMIDIPropertyNameConfiguration instead.
 */
-extern const CFStringRef	kMIDIPropertyFactoryPatchNameFile		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1, __MAC_10_2, __IPHONE_NA, __IPHONE_NA);
+extern const CFStringRef	kMIDIPropertyFactoryPatchNameFile		API_DEPRECATED_WITH_REPLACEMENT("kMIDIPropertyNameConfiguration", macos(10.1, 10.2)) API_UNAVAILABLE(ios, tvos);
 
 
 /*!
@@ -823,7 +827,7 @@
 		Added in CoreMIDI 1.1 (Mac OS X 10.1).  DEPRECATED as of CoreMIDI 1.3. Use
 		kMIDIPropertyNameConfiguration instead.
 */
-extern const CFStringRef	kMIDIPropertyUserPatchNameFile			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1, __MAC_10_2, __IPHONE_NA, __IPHONE_NA);
+extern const CFStringRef	kMIDIPropertyUserPatchNameFile			API_DEPRECATED_WITH_REPLACEMENT("kMIDIPropertyNameConfiguration", macos(10.1, 10.2)) API_UNAVAILABLE(ios, tvos);
 
 /*!
 	@constant		kMIDIPropertyNameConfiguration
@@ -860,7 +864,7 @@
 		other than the ones they are interested in changing, and to properly structure the
 		dictionary.
 */
-extern const CFStringRef	kMIDIPropertyNameConfiguration			__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyNameConfiguration			API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyImage
@@ -874,7 +878,7 @@
 
 		A studio setup editor should allow the user to choose icons for external devices.
 */
-extern const CFStringRef	kMIDIPropertyImage						__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyImage						API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyDriverVersion
@@ -883,7 +887,7 @@
 		driver (only for driver- owned devices).  Drivers need not set this property;
 		applications should not write to it.
 */
-extern const CFStringRef	kMIDIPropertyDriverVersion				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyDriverVersion				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertySupportsGeneralMIDI
@@ -891,7 +895,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity implements
 		the General MIDI specification.
 */
-extern const CFStringRef	kMIDIPropertySupportsGeneralMIDI		__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertySupportsGeneralMIDI		API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertySupportsMMC
@@ -899,7 +903,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity implements
 		the MIDI Machine Control portion of the MIDI specification.
 */
-extern const CFStringRef	kMIDIPropertySupportsMMC				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertySupportsMMC				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyCanRoute
@@ -908,7 +912,7 @@
 		MIDI messages to or from other external MIDI devices (as with MIDI patch bays). This
 		should NOT be set on devices which are controlled by drivers.
 */
-extern const CFStringRef	kMIDIPropertyCanRoute					__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyCanRoute					API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyReceivesClock
@@ -916,7 +920,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity  responds
 		to MIDI beat clock messages.
 */
-extern const CFStringRef	kMIDIPropertyReceivesClock				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyReceivesClock				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyReceivesMTC
@@ -924,7 +928,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity responds
 		to MIDI Time Code messages.
 */
-extern const CFStringRef	kMIDIPropertyReceivesMTC				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyReceivesMTC				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyReceivesNotes
@@ -932,7 +936,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity responds
 		to MIDI Note On messages.
 */
-extern const CFStringRef	kMIDIPropertyReceivesNotes				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyReceivesNotes				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyReceivesProgramChanges
@@ -940,7 +944,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity responds
 		to MIDI program change messages.
 */
-extern const CFStringRef	kMIDIPropertyReceivesProgramChanges		__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyReceivesProgramChanges		API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyReceivesBankSelectMSB
@@ -948,7 +952,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity responds
 		to MIDI bank select MSB messages (control 0).
 */
-extern const CFStringRef	kMIDIPropertyReceivesBankSelectMSB		__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyReceivesBankSelectMSB		API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyReceivesBankSelectLSB
@@ -956,7 +960,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity responds
 		to MIDI bank select LSB messages (control 32).
 */
-extern const CFStringRef	kMIDIPropertyReceivesBankSelectLSB		__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyReceivesBankSelectLSB		API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyTransmitsClock
@@ -964,7 +968,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI beat clock messages.
 */
-extern const CFStringRef	kMIDIPropertyTransmitsClock				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyTransmitsClock				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyTransmitsMTC
@@ -972,7 +976,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI Time Code messages.
 */
-extern const CFStringRef	kMIDIPropertyTransmitsMTC				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyTransmitsMTC				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyTransmitsNotes
@@ -980,7 +984,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI note messages.
 */
-extern const CFStringRef	kMIDIPropertyTransmitsNotes				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyTransmitsNotes				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyTransmitsProgramChanges
@@ -988,7 +992,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI program change messages.
 */
-extern const CFStringRef	kMIDIPropertyTransmitsProgramChanges	__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyTransmitsProgramChanges	API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyTransmitsBankSelectMSB
@@ -996,7 +1000,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI bank select MSB messages (control 0).
 */
-extern const CFStringRef	kMIDIPropertyTransmitsBankSelectMSB		__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyTransmitsBankSelectMSB		API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyTransmitsBankSelectLSB
@@ -1004,7 +1008,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity transmits
 		MIDI bank select LSB messages (control 32).
 */
-extern const CFStringRef	kMIDIPropertyTransmitsBankSelectLSB		__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyTransmitsBankSelectLSB		API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyPanDisruptsStereo
@@ -1013,7 +1017,7 @@
 		10), when sent to the device or entity, cause undesirable effects when playing stereo
 		sounds (e.g. converting the signal to mono).
 */
-extern const CFStringRef	kMIDIPropertyPanDisruptsStereo			__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyPanDisruptsStereo			API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyIsSampler
@@ -1021,7 +1025,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity plays
 		audio samples in response to MIDI note messages.
 */
-extern const CFStringRef	kMIDIPropertyIsSampler					__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyIsSampler					API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyIsDrumMachine
@@ -1029,7 +1033,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity's sound
 		presets tend to be collections of non-transposable samples (e.g. drum kits).
 */
-extern const CFStringRef	kMIDIPropertyIsDrumMachine				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyIsDrumMachine				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyIsMixer
@@ -1037,7 +1041,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity mixes
 		external audio signals, controlled by MIDI messages.
 */
-extern const CFStringRef	kMIDIPropertyIsMixer					__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyIsMixer					API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyIsEffectUnit
@@ -1045,7 +1049,7 @@
 		device/entity property, integer (0/1). Indicates whether the device or entity is
 		primarily a MIDI-controlled audio effect unit (i.e. does not generate sound on its own).
 */
-extern const CFStringRef	kMIDIPropertyIsEffectUnit				__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyIsEffectUnit				API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyMaxReceiveChannels
@@ -1056,7 +1060,7 @@
 		(fully multitimbral devices). Other values are possible, for example devices which are
 		multi-timbral but have fewer than 16 "parts".
 */
-extern const CFStringRef	kMIDIPropertyMaxReceiveChannels			__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyMaxReceiveChannels			API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyMaxTransmitChannels
@@ -1065,7 +1069,7 @@
 		which a device may simultaneously transmit MIDI Channel Messages. Common values are 0, 1
 		and 16.
 */
-extern const CFStringRef	kMIDIPropertyMaxTransmitChannels		__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyMaxTransmitChannels		API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyDriverDeviceEditorApp
@@ -1074,7 +1078,7 @@
 		configure this driver-owned devices. Drivers may set this property on their owned
 		devices. Applications must not write to it.
 */
-extern const CFStringRef	kMIDIPropertyDriverDeviceEditorApp		__OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyDriverDeviceEditorApp		API_AVAILABLE(macos(10.3), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertySupportsShowControl
@@ -1082,7 +1086,7 @@
 		device/entity property, integer (0/1). Indicates whether the device implements the MIDI
 		Show Control specification.
 */
-extern const CFStringRef	kMIDIPropertySupportsShowControl		__OSX_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertySupportsShowControl		API_AVAILABLE(macos(10.4), ios(4.2));
 
 /*!
 	@constant		kMIDIPropertyDisplayName
@@ -1094,7 +1098,7 @@
 
 		For objects other than endpoints, the display name is the same as the name.
 */
-extern const CFStringRef	kMIDIPropertyDisplayName				__OSX_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_4_2);
+extern const CFStringRef	kMIDIPropertyDisplayName				API_AVAILABLE(macos(10.4), ios(4.2));
 
 //==================================================================================================
 #pragma mark	Clients
@@ -1127,7 +1131,7 @@
 MIDIClientCreate(	CFStringRef					name,
 					MIDINotifyProc __nullable	notifyProc,
 					void * __nullable			notifyRefCon,
-					MIDIClientRef *				outClient )				__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+					MIDIClientRef *				outClient )				API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIClientCreateWithBlock
@@ -1151,7 +1155,7 @@
 MIDIClientCreateWithBlock(
 					CFStringRef					name,
 					MIDIClientRef *				outClient,
-					MIDINotifyBlock __nullable	notifyBlock )			__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+					MIDINotifyBlock __nullable	notifyBlock )			API_AVAILABLE(macos(10.11), ios(9.0));
 
 
 /*!
@@ -1168,7 +1172,7 @@
 		dispose all MIDIClients when an application terminates.
 */
 extern OSStatus
-MIDIClientDispose(	MIDIClientRef client )					__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIClientDispose(	MIDIClientRef client )					API_AVAILABLE(macos(10.0), ios(4.2));
 
 //==================================================================================================
 #pragma mark	Ports
@@ -1207,7 +1211,7 @@
 						CFStringRef			portName,
 						MIDIReadProc		readProc,
 						void * __nullable	refCon,
-						MIDIPortRef * 		outPort )			__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+						MIDIPortRef * 		outPort )			API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIInputPortCreateWithBlock
@@ -1237,7 +1241,7 @@
 MIDIInputPortCreateWithBlock(	MIDIClientRef	client,
 								CFStringRef		portName,
 								MIDIPortRef *	outPort,
-								MIDIReadBlock	readBlock )	__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+								MIDIReadBlock	readBlock )	API_AVAILABLE(macos(10.11), ios(9.0));
 
 
 /*!
@@ -1266,7 +1270,7 @@
 extern OSStatus
 MIDIOutputPortCreate(	MIDIClientRef	client, 
 						CFStringRef		portName,
-						MIDIPortRef *	outPort )			__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+						MIDIPortRef *	outPort )			API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIPortDispose
@@ -1283,7 +1287,7 @@
 		client's ports are automatically disposed at that time.
 */
 extern OSStatus
-MIDIPortDispose(	MIDIPortRef port )						__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIPortDispose(	MIDIPortRef port )						API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 /*!
@@ -1306,7 +1310,7 @@
 extern OSStatus
 MIDIPortConnectSource(	MIDIPortRef		port, 
 						MIDIEndpointRef	source, 
-						void * __nullable			connRefCon )		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+						void * __nullable			connRefCon )		API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 /*!
@@ -1326,7 +1330,7 @@
 */
 extern OSStatus
 MIDIPortDisconnectSource(	MIDIPortRef		port, 
-							MIDIEndpointRef	source )		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+							MIDIEndpointRef	source )		API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 //==================================================================================================
@@ -1344,7 +1348,7 @@
 					occurred.
 */
 extern ItemCount
-MIDIGetNumberOfDevices(void)								__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIGetNumberOfDevices(void)								API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 /*!
@@ -1374,7 +1378,7 @@
 		entities to locate endpoints.
 */
 extern MIDIDeviceRef
-MIDIGetDevice(	ItemCount deviceIndex0 )					__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIGetDevice(	ItemCount deviceIndex0 )					API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIDeviceGetNumberOfEntities
@@ -1388,7 +1392,7 @@
 					error occurred.
 */
 extern ItemCount 
-MIDIDeviceGetNumberOfEntities(	MIDIDeviceRef device )		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIDeviceGetNumberOfEntities(	MIDIDeviceRef device )		API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIDeviceGetEntity
@@ -1405,7 +1409,7 @@
 */
 extern MIDIEntityRef
 MIDIDeviceGetEntity(	MIDIDeviceRef	device,
-						ItemCount		entityIndex0 )		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+						ItemCount		entityIndex0 )		API_AVAILABLE(macos(10.0), ios(4.2));
 
 //==================================================================================================
 #pragma mark	Entities
@@ -1425,7 +1429,7 @@
 					error occurred.
 */
 extern ItemCount
-MIDIEntityGetNumberOfSources(	MIDIEntityRef entity )		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIEntityGetNumberOfSources(	MIDIEntityRef entity )		API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIEntityGetSource
@@ -1442,7 +1446,7 @@
 */
 extern MIDIEndpointRef
 MIDIEntityGetSource(	MIDIEntityRef entity, 
-						ItemCount sourceIndex0 )			__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+						ItemCount sourceIndex0 )			API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIEntityGetNumberOfDestinations
@@ -1456,7 +1460,7 @@
 					if an error occurred.
 */
 extern ItemCount
-MIDIEntityGetNumberOfDestinations(	MIDIEntityRef entity )	__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIEntityGetNumberOfDestinations(	MIDIEntityRef entity )	API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIEntityGetDestination
@@ -1473,7 +1477,7 @@
 */
 extern MIDIEndpointRef
 MIDIEntityGetDestination(	MIDIEntityRef	entity,
-							ItemCount		destIndex0 )	__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+							ItemCount		destIndex0 )	API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIEntityGetDevice
@@ -1487,7 +1491,7 @@
 */
 extern OSStatus
 MIDIEntityGetDevice(		MIDIEntityRef		inEntity,
-							MIDIDeviceRef * __nullable		outDevice)	__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+							MIDIDeviceRef * __nullable		outDevice)	API_AVAILABLE(macos(10.2), ios(4.2));
 
 //==================================================================================================
 #pragma mark	Endpoints
@@ -1504,7 +1508,7 @@
 					occurred.
 */
 extern ItemCount
-MIDIGetNumberOfSources(void)								__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIGetNumberOfSources(void)								API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 /*!
@@ -1518,7 +1522,7 @@
 	@result			A reference to a source, or NULL if an error occurred.
 */
 extern MIDIEndpointRef
-MIDIGetSource(	ItemCount sourceIndex0 )					__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIGetSource(	ItemCount sourceIndex0 )					API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 /*!
@@ -1530,7 +1534,7 @@
 					occurred.
 */
 extern ItemCount
-MIDIGetNumberOfDestinations(void)							__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIGetNumberOfDestinations(void)							API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 /*!
@@ -1544,7 +1548,7 @@
 	@result			A reference to a destination, or NULL if an error occurred.
 */
 extern MIDIEndpointRef
-MIDIGetDestination(	ItemCount destIndex0 )					__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIGetDestination(	ItemCount destIndex0 )					API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIEndpointGetEntity
@@ -1561,7 +1565,7 @@
 */
 extern OSStatus
 MIDIEndpointGetEntity(		MIDIEndpointRef		inEndpoint,
-							MIDIEntityRef * __nullable		outEntity)	__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+							MIDIEntityRef * __nullable		outEntity)	API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@function		MIDIDestinationCreate
@@ -1602,7 +1606,7 @@
 						CFStringRef  		name,
 						MIDIReadProc 		readProc,
 						void * __nullable	refCon,
-						MIDIEndpointRef *	outDest )		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+						MIDIEndpointRef *	outDest )		API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIDestinationCreateWithBlock
@@ -1640,7 +1644,7 @@
 MIDIDestinationCreateWithBlock(	MIDIClientRef 		client,
 								CFStringRef  		name,
 								MIDIEndpointRef * 	outDest,
-								MIDIReadBlock 		readBlock ) __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+								MIDIReadBlock 		readBlock ) API_AVAILABLE(macos(10.11), ios(9.0));
 
 /*!
 	@function		MIDISourceCreate
@@ -1671,7 +1675,7 @@
 extern OSStatus
 MIDISourceCreate(	MIDIClientRef 		client, 
 					CFStringRef  		name,
-					MIDIEndpointRef * 	outSrc )			__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+					MIDIEndpointRef * 	outSrc )			API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 /*!
@@ -1685,7 +1689,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus
-MIDIEndpointDispose(	MIDIEndpointRef endpt )				__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIEndpointDispose(	MIDIEndpointRef endpt )				API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 //==================================================================================================
@@ -1707,7 +1711,7 @@
 		adds them.
 */
 extern ItemCount
-MIDIGetNumberOfExternalDevices(void)						__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+MIDIGetNumberOfExternalDevices(void)						API_AVAILABLE(macos(10.1), ios(4.2));
 
 /*!
 	@function		MIDIGetExternalDevice
@@ -1723,7 +1727,7 @@
 		Use this to enumerate the external devices in the system.
 */
 extern MIDIDeviceRef
-MIDIGetExternalDevice(	ItemCount deviceIndex0 )			__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+MIDIGetExternalDevice(	ItemCount deviceIndex0 )			API_AVAILABLE(macos(10.1), ios(4.2));
 
 //==================================================================================================
 #pragma mark	Objects and Properties
@@ -1750,7 +1754,7 @@
 extern OSStatus
 MIDIObjectGetIntegerProperty(	MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
-								SInt32 *		outValue )	__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+								SInt32 *		outValue )	API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIObjectSetIntegerProperty
@@ -1771,7 +1775,7 @@
 extern OSStatus
 MIDIObjectSetIntegerProperty(	MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
-								SInt32			value )		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+								SInt32			value )		API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIObjectGetStringProperty
@@ -1792,7 +1796,7 @@
 extern OSStatus
 MIDIObjectGetStringProperty(	MIDIObjectRef			obj,
 								CFStringRef				propertyID,
-								CFStringRef __nullable * __nonnull str )		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+								CFStringRef __nullable * __nonnull str )		API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIObjectSetStringProperty
@@ -1813,7 +1817,7 @@
 extern OSStatus
 MIDIObjectSetStringProperty(	MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
-								CFStringRef		str )		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+								CFStringRef		str )		API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIObjectGetDataProperty
@@ -1835,7 +1839,7 @@
 extern OSStatus
 MIDIObjectGetDataProperty(		MIDIObjectRef			obj,
 								CFStringRef				propertyID,
-								CFDataRef __nullable * __nonnull outData )	__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+								CFDataRef __nullable * __nonnull outData )	API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIObjectSetDataProperty
@@ -1856,7 +1860,7 @@
 extern OSStatus
 MIDIObjectSetDataProperty(		MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
-								CFDataRef		data )		__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+								CFDataRef		data )		API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIObjectGetDictionaryProperty
@@ -1878,7 +1882,7 @@
 MIDIObjectGetDictionaryProperty(	MIDIObjectRef					obj,
 									CFStringRef						propertyID,
 									CFDictionaryRef __nullable * __nonnull outDict )
-															__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+															API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@function		MIDIObjectSetDictionaryProperty
@@ -1899,7 +1903,7 @@
 extern OSStatus
 MIDIObjectSetDictionaryProperty(MIDIObjectRef	obj, 
 								CFStringRef		propertyID,
-								CFDictionaryRef dict )		__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+								CFDictionaryRef dict )		API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@function		MIDIObjectGetProperties
@@ -1925,7 +1929,7 @@
 extern OSStatus
 MIDIObjectGetProperties(		MIDIObjectRef 		obj, 
 								CFPropertyListRef __nullable * __nonnull outProperties,
-								Boolean				deep )	__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+								Boolean				deep )	API_AVAILABLE(macos(10.1), ios(4.2));
 
 /*!
 	@function		MIDIObjectRemoveProperty
@@ -1943,7 +1947,7 @@
 extern OSStatus
 MIDIObjectRemoveProperty(		MIDIObjectRef 		obj, 
 								CFStringRef			propertyID )
-															__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+															API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
 	@function		MIDIObjectFindByUniqueID
@@ -1972,7 +1976,7 @@
 							MIDIObjectRef * __nullable outObject,
 							MIDIObjectType * __nullable outObjectType)
 							
-															__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+															API_AVAILABLE(macos(10.2), ios(4.2));
 
 //==================================================================================================
 #pragma mark	MIDI I/O
@@ -2000,7 +2004,7 @@
 extern OSStatus
 MIDISend(	MIDIPortRef 			port, 
 			MIDIEndpointRef 		dest, 
-			const MIDIPacketList *	pktlist )				__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+			const MIDIPacketList *	pktlist )				API_AVAILABLE(macos(10.0), ios(4.2));
 				
 /*!
 	@function		MIDISendSysex
@@ -2015,7 +2019,7 @@
 		request->data must point to a single MIDI system-exclusive message, or portion thereof.
 */
 extern OSStatus 
-MIDISendSysex(	MIDISysexSendRequest *request )				__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDISendSysex(	MIDISysexSendRequest *request )				API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIReceived
@@ -2040,7 +2044,7 @@
 */
 extern OSStatus 
 MIDIReceived(	MIDIEndpointRef			src, 
-				const MIDIPacketList * 	pktlist )			__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+				const MIDIPacketList * 	pktlist )			API_AVAILABLE(macos(10.0), ios(4.2));
 
 /*!
 	@function		MIDIFlushOutput
@@ -2057,7 +2061,7 @@
 		scheduled for future delivery.
 */
 extern OSStatus
-MIDIFlushOutput(	MIDIEndpointRef		dest )				__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+MIDIFlushOutput(	MIDIEndpointRef		dest )				API_AVAILABLE(macos(10.1), ios(4.2));
 
 /*!
 	@function		MIDIRestart
@@ -2070,7 +2074,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus
-MIDIRestart(void)											__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+MIDIRestart(void)											API_AVAILABLE(macos(10.1), ios(4.2));
 
 
 
@@ -2122,7 +2126,7 @@
 	@result			A pointer to the first MIDIPacket in the packet list.
 */
 extern MIDIPacket *
-MIDIPacketListInit(	MIDIPacketList *pktlist )				__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+MIDIPacketListInit(	MIDIPacketList *pktlist )				API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 /*!
@@ -2159,7 +2163,7 @@
 					MIDIPacket *		curPacket,
 					MIDITimeStamp		time,
 					ByteCount			nData,
-					const Byte *		data)			__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+					const Byte *		data)			API_AVAILABLE(macos(10.0), ios(4.2));
 
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h	2018-04-27 19:52:23.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDISetup.h	2018-05-31 01:41:01.000000000 -0700
@@ -78,7 +78,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus
-MIDISetupCreate(	MIDISetupRef *outSetup )					__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+MIDISetupCreate(	MIDISetupRef *outSetup )					API_DEPRECATED("No longer supported", macos(10.0, 10.6)) API_UNAVAILABLE(ios, tvos);
 
 
 //  -----------------------------------------------------------------------------
@@ -96,7 +96,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus
-MIDISetupDispose(	MIDISetupRef setup )						__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+MIDISetupDispose(	MIDISetupRef setup )						API_DEPRECATED("No longer supported", macos(10.0, 10.6)) API_UNAVAILABLE(ios, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -120,7 +120,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus
-MIDISetupInstall(	MIDISetupRef setup )						__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+MIDISetupInstall(	MIDISetupRef setup )						API_DEPRECATED("No longer supported", macos(10.0, 10.6)) API_UNAVAILABLE(ios, tvos);
 
 
 //  -----------------------------------------------------------------------------
@@ -141,7 +141,7 @@
 	@result			An OSStatus result code.
 */
 extern OSStatus
-MIDISetupGetCurrent(	MIDISetupRef *outSetup )				__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+MIDISetupGetCurrent(	MIDISetupRef *outSetup )				API_DEPRECATED("No longer supported", macos(10.0, 10.6)) API_UNAVAILABLE(ios, tvos);
 
 
 //  -----------------------------------------------------------------------------
@@ -165,7 +165,7 @@
 */
 extern OSStatus
 MIDISetupToData(	MIDISetupRef	setup,
-					CFDataRef __nullable * __nonnull outData )					__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+					CFDataRef __nullable * __nonnull outData )	API_DEPRECATED("No longer supported", macos(10.0, 10.6)) API_UNAVAILABLE(ios, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -188,7 +188,7 @@
 */
 extern OSStatus
 MIDISetupFromData(	CFDataRef 		data, 
-					MIDISetupRef *	outSetup)					__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+					MIDISetupRef *	outSetup)					API_DEPRECATED("No longer supported", macos(10.0, 10.6)) API_UNAVAILABLE(ios, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -220,7 +220,7 @@
 MIDIDeviceAddEntity(MIDIDeviceRef device, CFStringRef name, 
 					Boolean embedded, ItemCount numSourceEndpoints,
 					ItemCount numDestinationEndpoints, MIDIEntityRef *newEntity)
-																__OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_4_2);
+																API_AVAILABLE(macos(10.0), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -239,7 +239,7 @@
 */
 extern OSStatus
 MIDIDeviceRemoveEntity(MIDIDeviceRef device, MIDIEntityRef entity)
-																__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+																API_AVAILABLE(macos(10.1), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -260,7 +260,7 @@
 */
 extern OSStatus
 MIDIEntityAddOrRemoveEndpoints(MIDIEntityRef entity, ItemCount numSourceEndpoints,
-					ItemCount numDestinationEndpoints)			__OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+					ItemCount numDestinationEndpoints)			API_AVAILABLE(macos(10.2), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -277,7 +277,7 @@
 						The device to be added.
 */
 extern OSStatus
-MIDISetupAddDevice(		MIDIDeviceRef device )					__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+MIDISetupAddDevice(		MIDIDeviceRef device )					API_AVAILABLE(macos(10.1), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -299,7 +299,7 @@
 						The device to be added.
 */
 extern OSStatus
-MIDISetupRemoveDevice(	MIDIDeviceRef device )				__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+MIDISetupRemoveDevice(	MIDIDeviceRef device )				API_AVAILABLE(macos(10.1), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -313,7 +313,7 @@
 						The device to be added.
 */
 extern OSStatus
-MIDISetupAddExternalDevice(	MIDIDeviceRef device )			__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+MIDISetupAddExternalDevice(	MIDIDeviceRef device )			API_AVAILABLE(macos(10.1), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -327,7 +327,7 @@
 						The device to be removed.
 */
 extern OSStatus
-MIDISetupRemoveExternalDevice( MIDIDeviceRef device )		__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+MIDISetupRemoveExternalDevice( MIDIDeviceRef device )		API_AVAILABLE(macos(10.1), ios(4.2));
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -357,7 +357,7 @@
 */
 extern OSStatus
 MIDIGetSerialPortOwner(	CFStringRef			portName, 
-						CFStringRef __nullable * __nonnull outDriverName )	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+						CFStringRef __nullable * __nonnull outDriverName )	API_DEPRECATED("No longer supported", macos(10.1, 10.6)) API_UNAVAILABLE(ios, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -380,7 +380,7 @@
 */
 extern OSStatus
 MIDISetSerialPortOwner(	CFStringRef			portName, 
-						CFStringRef			driverName )	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+						CFStringRef			driverName )	API_DEPRECATED("No longer supported", macos(10.1, 10.6)) API_UNAVAILABLE(ios, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -402,7 +402,7 @@
 	@result			An OSStatus result code.	
 */
 extern OSStatus
-MIDIGetSerialPortDrivers(	CFArrayRef __nullable * __nonnull outDriverNames )	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+MIDIGetSerialPortDrivers(	CFArrayRef __nullable * __nonnull outDriverNames )	API_DEPRECATED("No longer supported", macos(10.1, 10.6)) API_UNAVAILABLE(ios, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -429,7 +429,7 @@
 extern OSStatus		
 MIDIExternalDeviceCreate(CFStringRef name, CFStringRef manufacturer, 
 							CFStringRef model, MIDIDeviceRef *outDevice)
-															__OSX_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_4_2);
+															API_AVAILABLE(macos(10.1), ios(4.2));
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h	2017-10-06 19:55:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreMIDI.framework/Headers/MIDIThruConnection.h	2018-05-31 01:40:25.000000000 -0700
@@ -291,7 +291,7 @@
 extern void
 MIDIThruConnectionParamsInitialize(
                             MIDIThruConnectionParams *      inConnectionParams )
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+                                                                API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
     @function   MIDIThruConnectionCreate
@@ -311,7 +311,7 @@
 MIDIThruConnectionCreate(   CFStringRef __nullable          inPersistentOwnerID,
                             CFDataRef                       inConnectionParams,
                             MIDIThruConnectionRef *         outConnection )
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+                                                                API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
     @function   MIDIThruConnectionDispose
@@ -323,7 +323,7 @@
 */
 extern OSStatus
 MIDIThruConnectionDispose(  MIDIThruConnectionRef           connection )
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+                                                                API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
     @function   MIDIThruConnectionGetParams
@@ -340,7 +340,7 @@
 extern OSStatus
 MIDIThruConnectionGetParams(MIDIThruConnectionRef           connection,
                             CFDataRef __nonnull * __nonnull outConnectionParams )
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+                                                                API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
     @function   MIDIThruConnectionSetParams
@@ -355,7 +355,7 @@
 extern OSStatus
 MIDIThruConnectionSetParams(MIDIThruConnectionRef           connection,
                             CFDataRef                       inConnectionParams )
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+                                                                API_AVAILABLE(macos(10.2), ios(4.2));
 
 /*!
     @function   MIDIThruConnectionFind
@@ -370,7 +370,7 @@
 extern OSStatus
 MIDIThruConnectionFind(     CFStringRef                     inPersistentOwnerID,
                             CFDataRef __nonnull * __nonnull outConnectionList )
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_4_2);
+                                                                API_AVAILABLE(macos(10.2), ios(4.2));
 
 #ifdef __cplusplus
 }

```