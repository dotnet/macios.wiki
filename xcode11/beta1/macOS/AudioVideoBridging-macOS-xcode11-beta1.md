#AudioVideoBridging.framework

``` diff
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221ACMPInterface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221ACMPInterface.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221ACMPInterface.h	2019-06-05 16:02:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221ACMPInterface.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,7 +2,7 @@
 //  AVB17221ACMPInterface.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2011-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2019 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -58,13 +58,9 @@
 				It provides callbacks per entity EntityID via a handler object implementing the AVB17221ACMPClient protocol. AVB17221ACMPInterface objects
 				are typically not created directly but are created indirectly and accessed via the acmp property of the AVBInterface object.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221ACMPInterface : AVB1722ControlInterface
 {
-#if AVB_LEGACY_OBJC_RUNTIME
-@private
-	void *_implACMPInterface;
-#endif
 }
 
 /*!
@@ -90,33 +86,19 @@
 + (AVB17221ACMPInterface *)ACMPInterfaceWithInterfaceNamed:(NSString *)anInterfaceName;
 
 /*!
-	@method		setHandler:forGUID:
-	@abstract	Add an object implementing the AVB17221ACMPClient protocol as a handler for messages to or from a specified GUID.
-	@param		handler	The object which will handle all of the commands and responses.
-	@param		targetGUID	The GUID of the entity the messages are to or from.
-	@result		YES if the handler was added, NO if there is already a handler or if the routing ID couldn't be added.
- */
-- (BOOL)setHandler:(id<AVB17221ACMPClient>)handler forGUID:(uint64_t)targetGUID  NS_DEPRECATED(10_8, 10_9, NA, NA);
-/*!
 	@method		setHandler:forEntityID:
 	@abstract	Add an object implementing the AVB17221ACMPClient protocol as a handler for messages to or from a specified EntityID.
 	@param		handler	The object which will handle all of the commands and responses.
 	@param		targetEntityID	The EntityID of the entity the messages are to or from.
 	@result		YES if the handler was added, NO if there is already a handler or if the routing ID couldn't be added.
  */
-- (BOOL)setHandler:(id<AVB17221ACMPClient>)handler forEntityID:(uint64_t)targetEntityID NS_AVAILABLE(10_9, NA);
-/*!
-	@method		removeHandlerForGUID:
-	@abstract	Removed a handler  for messages to or from a specified GUID.
-	@param		targetGUID	The GUID of the entity the messages are to or from.
- */
-- (void)removeHandlerForGUID:(uint64_t)targetGUID NS_DEPRECATED(10_8, 10_9, NA, NA);
+- (BOOL)setHandler:(id<AVB17221ACMPClient>)handler forEntityID:(uint64_t)targetEntityID API_AVAILABLE(macos(10.9));
 /*!
 	@method		removeHandlerForEntityID:
 	@abstract	Removed a handler  for messages to or from a specified EntityID.
 	@param		targetEntityID	The EntityID of the entity the messages are to or from.
  */
-- (void)removeHandlerForEntityID:(uint64_t)targetEntityID NS_AVAILABLE(10_9, NA);
+- (void)removeHandlerForEntityID:(uint64_t)targetEntityID API_AVAILABLE(macos(10.9));
 
 /*!
 	@method		sendACMPResponseMessage:
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221ACMPMessage.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221ACMPMessage.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221ACMPMessage.h	2019-06-05 16:02:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221ACMPMessage.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,7 +2,7 @@
 //  AVB17221ACMPMessage.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2011-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2019 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -16,28 +16,8 @@
 	@abstract	AVB17221ACMPMessage encapsulates an IEEE Std 1722.1™-2013 AVDECC Connection Management Protocol message.
 	@discussion	AVB17221ACMPMessage encapsulates an IEEE Std 1722.1™-2013 AVDECC Connection Management Protocol (ACMP) message.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221ACMPMessage : NSObject <NSCopying>
-#if AVB_LEGACY_OBJC_RUNTIME
-{
-	@private
-	AVB17221ACMPMessageType messageType;
-	AVB17221ACMPStatusCode status;
-	uint64_t streamID;
-	uint64_t controllerEntityID;
-	uint64_t talkerEntityID;
-	uint64_t listenerEntityID;
-	uint16_t talkerUniqueID;
-	uint16_t listenerUniqueID;
-	uint16_t connectionCount;
-	uint16_t sequenceID;
-	AVB17221ACMPFlags flags;
-	uint16_t vlanID;
-	
-	AVBMACAddress *sourceMAC;
-	AVBMACAddress *destinationMAC;
-}
-#endif
 
 /*!
 	@property	messageType
@@ -56,34 +36,19 @@
 @property (assign) uint64_t streamID;
 /*!
 	@property	controllerGUID
-	@abstract	The controller_guid field of the ACMP message.
- */
-@property (assign) uint64_t controllerGUID NS_DEPRECATED(10_8, 10_9, NA, NA);
-/*!
-	@property	controllerGUID
 	@abstract	The controller_entity_id field of the ACMP message.
  */
-@property (assign) uint64_t controllerEntityID NS_AVAILABLE(10_9, NA);
-/*!
-	@property	talkerGUID
-	@abstract	The talker_guid field of the ACMP message.
- */
-@property (assign) uint64_t talkerGUID NS_DEPRECATED(10_8, 10_9, NA, NA);
+@property (assign) uint64_t controllerEntityID API_AVAILABLE(macos(10.9));
 /*!
 	@property	talkerEntityID
 	@abstract	The talker_entity_id field of the ACMP message.
  */
-@property (assign) uint64_t talkerEntityID NS_AVAILABLE(10_9, NA);
-/*!
-	@property	listenerGUID
-	@abstract	The listener_guid field of the ACMP message.
- */
-@property (assign) uint64_t listenerGUID NS_DEPRECATED(10_8, 10_9, NA, NA);
+@property (assign) uint64_t talkerEntityID API_AVAILABLE(macos(10.9));
 /*!
 	@property	listenerEntityID
 	@abstract	The listener_entity_id field of the ACMP message.
  */
-@property (assign) uint64_t listenerEntityID NS_AVAILABLE(10_9, NA);
+@property (assign) uint64_t listenerEntityID API_AVAILABLE(macos(10.9));
 /*!
 	@property	talkerUniqueID
 	@abstract	The talker_unique_id field of the ACMP message.
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221AECPInterface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221AECPInterface.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221AECPInterface.h	2019-06-05 16:02:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221AECPInterface.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,11 +2,15 @@
 //  AVB17221AECPInterface.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2011-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2019 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 
+#if AVB_TAPI
+#import "AVB1722ControlInterface.h"
+#endif
+
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -59,14 +63,8 @@
 				It provides callbacks per entity EntityID via a handler object implementing the AVB17221AECPClient protocol. AVB17221AECPInterface objects
 				are typically not created directly but are created indirectly and accessed via the aecp property of the AVBInterface object.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221AECPInterface : AVB1722ControlInterface
-{
-#if AVB_LEGACY_OBJC_RUNTIME
-@private
-	void *_implAECPInterface;
-#endif
-}
 
 
 /*!
@@ -85,48 +83,19 @@
 + (nullable AVB17221AECPInterface *)AECPInterfaceWithInterfaceNamed:(NSString *)anInterfaceName;
 
 /*!
-	@method		setHandler:forGUID:
-	@abstract	Add an object implementing the AVB17221AECPClient protocol as a handler for messages to or from a specified GUID.
-	@param		handler	The object which will handle all of the commands and responses.
-	@param		targetGUID	The GUID of the entity the messages are to or from.
-	@result		YES if the handler was added, NO if there is already a handler or if the routing ID couldn't be added.
- */
-- (BOOL)setHandler:(id<AVB17221AECPClient>)handler forGUID:(uint64_t)targetGUID NS_DEPRECATED(10_8, 10_9, NA, NA);
-/*!
-	@method		setHandler:forEntityID:
-	@abstract	Add an object implementing the AVB17221AECPClient protocol as a handler for messages to or from a specified Entity ID.
-	@param		handler	The object which will handle all of the commands and responses.
-	@param		targetEntityID	The EntityID of the entity the messages are to or from.
-	@result		YES if the handler was added, NO if there is already a handler or if the routing ID couldn't be added.
- */
-- (BOOL)setHandler:(id<AVB17221AECPClient>)handler forEntityID:(uint64_t)targetEntityID NS_DEPRECATED(10_9, 10_11, NA, NA, "Use -setCommandHandler:forEntityID: and -setResponseHandler:forControllerEntityID: instead.");
-/*!
-	@method		removeHandlerForGUID:
-	@abstract	Removed a handler for messages to or from a specified GUID.
-	@param		targetGUID	The GUID of the entity the messages are to or from.
- */
-- (void)removeHandlerForGUID:(uint64_t)targetGUID NS_DEPRECATED(10_8, 10_9, NA, NA);
-/*!
-	@method		removeHandlerForEntityID:
-	@abstract	Removed a handler  for messages to or from a specified EntityID.
-	@param		targetEntityID	The EntityID of the entity the messages are to or from.
- */
-- (void)removeHandlerForEntityID:(uint64_t)targetEntityID NS_DEPRECATED(10_9, 10_11, NA, NA, "Use -removeCommandHandlerForEntityID: or -removeResponseHandlerForControllerEntityID: instead.");
-
-/*!
 	@method		setCommandHandler:forEntityID:
 	@abstract	Add an object implementing the AVB17221AECPClient protocol as a handler for command messages to a specified Entity ID.
 	@param		handler	The object which will handle all of the commands.
 	@param		targetEntityID	The Entity ID of the entity the messages are to.
 	@result		YES if the handler was added, NO if there is already a handler or if the routing ID couldn't be added.
  */
-- (BOOL)setCommandHandler:(id<AVB17221AECPClient>)handler forEntityID:(uint64_t)targetEntityID NS_AVAILABLE(10_11, NA);
+- (BOOL)setCommandHandler:(id<AVB17221AECPClient>)handler forEntityID:(uint64_t)targetEntityID API_AVAILABLE(macos(10.11));
 /*!
 	@method		removeCommandHandlerForEntityID:
 	@abstract	Removed a handler for command messages to or from a specified EntityID.
 	@param		targetEntityID	The EntityID of the entity the messages are to.
  */
-- (void)removeCommandHandlerForEntityID:(uint64_t)targetEntityID NS_AVAILABLE(10_11, NA);
+- (void)removeCommandHandlerForEntityID:(uint64_t)targetEntityID API_AVAILABLE(macos(10.11));
 
 /*!
 	@method		setResponseHandler:forControllerEntityID:
@@ -135,13 +104,13 @@
 	@param		controllerEntityID	The Entity ID of the controller the messages are for.
 	@result		YES if the handler was added, NO if there is already a handler or if the routing ID couldn't be added.
  */
-- (BOOL)setResponseHandler:(id<AVB17221AECPClient>)handler forControllerEntityID:(uint64_t)controllerEntityID NS_AVAILABLE(10_11, NA);
+- (BOOL)setResponseHandler:(id<AVB17221AECPClient>)handler forControllerEntityID:(uint64_t)controllerEntityID API_AVAILABLE(macos(10.11));
 /*!
 	@method		removeResponseHandlerForControllerEntityID:
 	@abstract	Removed a handler for response messages to or from a specified EntityID.
 	@param		controllerEntityID	The EntityID of the controller the messages are for.
  */
-- (void)removeResponseHandlerForControllerEntityID:(uint64_t)controllerEntityID NS_AVAILABLE(10_11, NA);
+- (void)removeResponseHandlerForControllerEntityID:(uint64_t)controllerEntityID API_AVAILABLE(macos(10.11));
 
 /*!
 	@method		sendCommand:toMACAddress:completionHandler:
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221AECPMessage.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221AECPMessage.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221AECPMessage.h	2019-06-05 16:02:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221AECPMessage.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,11 +2,15 @@
 //  AVB17221AECPMessage.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2011-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2019 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 
+#if AVB_TAPI
+#import "AVBConstants.h"
+#endif
+
 NS_ASSUME_NONNULL_BEGIN
 
 @class AVBMACAddress;
@@ -18,20 +22,8 @@
 				This class is a abstract class providing the support for the common format shared between the different
 				AECP message types.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221AECPMessage : NSObject <NSCopying>
-#if AVB_LEGACY_OBJC_RUNTIME
-{
-@private
-	AVB17221AECPMessageType messageType;
-	AVB17221AECPStatusCode status;
-	uint64_t targetEntityID;
-	uint64_t controllerEntityID;
-	uint16_t sequenceID;
-	
-	AVBMACAddress *sourceMAC;
-}
-#endif
 
 /*!
 	@property	messageType
@@ -44,25 +36,15 @@
  */
 @property (assign) AVB17221AECPStatusCode status;
 /*!
-	@property	targetGUID
-	@abstract	The target_guid field of the AECP message.
- */
-@property (assign) uint64_t targetGUID NS_DEPRECATED(10_8, 10_9, NA, NA);
-/*!
 	@property	targetEntityID
 	@abstract	The target_entity_id field of the AECP message.
  */
-@property (assign) uint64_t targetEntityID NS_AVAILABLE(10_9, NA);
-/*!
-	@property	controllerGUID
-	@abstract	The controller_guid field of the AECP message.
- */
-@property (assign) uint64_t controllerGUID NS_DEPRECATED(10_8, 10_9, NA, NA);
+@property (assign) uint64_t targetEntityID API_AVAILABLE(macos(10.9));
 /*!
 	@property	controllerEntityID
 	@abstract	The controller_entity_id field of the AECP message.
  */
-@property (assign) uint64_t controllerEntityID NS_AVAILABLE(10_9, NA);
+@property (assign) uint64_t controllerEntityID API_AVAILABLE(macos(10.9));
 /*!
 	@property	sequenceID
 	@abstract	The sequence_id field of the AECP message.
@@ -104,15 +86,11 @@
  @discussion	AVB17221AECPAEMMessage encapsulates an IEEE Std 1722.1™-2013 AVDECC Enumeration and Control Protocol (AECP), AVDECC Entity Model (AEM) message.
  This class is a concrete subclass of AVB17221AECPMessage which provides support for the AEM messages.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221AECPAEMMessage : AVB17221AECPMessage
 {
 @private
 	uint16_t rawCommandType;
-	
-#if AVB_LEGACY_OBJC_RUNTIME
-	NSData *commandSpecificData;
-#endif
 }
 
 /*!
@@ -129,7 +107,7 @@
  @property	controllerRequest
  @abstract	The cr field of the AECP AEM message.
  */
-@property (assign, getter=isControllerRequest) BOOL controllerRequest NS_AVAILABLE(10_9, NA);
+@property (assign, getter=isControllerRequest) BOOL controllerRequest API_AVAILABLE(macos(10.9));
 
 /*!
 	@property	commandSpecificData
@@ -164,14 +142,8 @@
 	@discussion	AVB17221AECPAddressAccessMessage encapsulates an IEEE Std 1722.1™-2013 AVDECC Enumeration and Control Protocol (AECP), Address Access message.
 				This class is a concrete subclass of AVB17221AECPMessage which provides support for the Address Access messages.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221AECPAddressAccessMessage : AVB17221AECPMessage
-#if AVB_LEGACY_OBJC_RUNTIME
-{
-@private
-	NSArray *tlvs;
-}
-#endif
 
 /*!
 	@property	tlvs
@@ -205,16 +177,8 @@
 	@abstract	AVB17221AECPAddressAccessTLV encapsulates a TLV from an IEEE Std 1722.1™-2013 AVDECC Enumeration and Control Protocol, Address Access message.
 	@discussion	AVB17221AECPAddressAccessTLV encapsulates a TLV from an IEEE Std 1722.1™-2013 AVDECC Enumeration and Control Protocol (AECP), Address Access message.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221AECPAddressAccessTLV : NSObject
-#if AVB_LEGACY_OBJC_RUNTIME
-{
-@private
-	AVB17221AECPAddressAccessTLVMode mode;
-	uint64_t address;
-	NSData *memoryData;
-}
-#endif
 
 /*!
 	@property	mode
@@ -245,14 +209,8 @@
 	@discussion	AVB17221AECPAVCMessage encapsulates an IEEE Std 1722.1™-2013 AVDECC Enumeration and Control Protocol (AECP), Legacy AV/C message.
 				This class is a concrete subclass of AVB17221AECPMessage which provides support for the Legacy AV/C messages.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221AECPAVCMessage : AVB17221AECPMessage
-#if AVB_LEGACY_OBJC_RUNTIME
-{
-@private
-	NSData *commandResponse;
-}
-#endif
 
 /*!
 	@property	commandResponse
@@ -273,15 +231,8 @@
 	@discussion	AVB17221AECPVendorMessage encapsulates an IEEE Std 1722.1™-2013 AVDECC Enumeration and Control Protocol (AECP), Vendor Unique message.
 				This class is a concrete subclass of AVB17221AECPMessage which provides support for the AEM messages.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221AECPVendorMessage : AVB17221AECPMessage
-#if AVB_LEGACY_OBJC_RUNTIME
-{
-@private
-	uint64_t protocolID;
-	NSData *protocolSpecificData;
-}
-#endif
 
 /*!
 	@property	protocolID
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221Entity.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221Entity.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221Entity.h	2019-06-05 16:02:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221Entity.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,7 +2,7 @@
 //  AVB17221Entity.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2010-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2010-2019 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -27,39 +27,10 @@
 				Changes include an entity being added, removed or rediscovered. Entities register themselves to receive
 				automatic updates when any of the discovery values change.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221Entity : NSObject
 {
 	@private
-#if AVB_LEGACY_OBJC_RUNTIME
-	BOOL localEntity;
-	
-	uint8_t timeToLive;
-	uint64_t entityID;
-	uint64_t entityModelID;
-	AVB17221ADPEntityCapabilities entityCapabilities;
-	uint16_t talkerStreamSources;
-	AVB17221ADPTalkerCapabilities talkerCapabilities;
-	uint16_t listenerStreamSinks;
-	AVB17221ADPListenerCapabilities listenerCapabilities;
-	AVB17221ADPControllerCapabilities controllerCapabilities;
-	uint32_t availableIndex;
-	uint64_t gPTPGrandmasterID;
-	uint64_t associationID;
-	
-	NSArray *macAddresses;
-	
-	AVB17221EntityDiscovery *entityDiscovery;
-	
-	id<AVB17221EntityPublisher> entityPublisher;
-	
-	uint32_t lastAvailableIndex;
-	
-	uint16_t identifyControlIndex;
-	uint8_t gPTPDomainNumber;
-	uint16_t interfaceIndex;
-#endif
-	
 	io_service_t service;
 	io_object_t interestNotficiation;
 	IONotificationPortRef notificationPort;
@@ -77,30 +48,15 @@
  */
 @property (assign) uint8_t timeToLive;
 /*!
-	@property	guid
-	@abstract	The Globally Unique Identifier (entity_guid) of the entity.
- */
-@property (assign) uint64_t guid NS_DEPRECATED(10_8, 10_9, NA, NA);
-/*!
 	@property	entityID
 	@abstract	The Unique Identifier (entity_id) of the entity.
  */
-@property (assign) uint64_t entityID NS_AVAILABLE(10_9, NA);
-/*!
-	@property	vendorID
-	@abstract	The vendor_id of the entity. This is equivalent to the 32 most significant bits of <code>entityModelID</code>.
- */
-@property (assign) uint32_t vendorID NS_DEPRECATED(10_8, 10_9, NA, NA);
-/*!
-	@property	modelID
-	@abstract	The model_id of the entity. This is equivalent to the 32 least significant bits of <code>entityModelID</code>.
- */
-@property (assign) uint32_t modelID NS_DEPRECATED(10_8, 10_9, NA, NA);
+@property (assign) uint64_t entityID API_AVAILABLE(macos(10.9));
 /*!
 	@property	entityModelID
 	@abstract	The Entity Model Unique Identifier (entity_model_id) of the entity.
  */
-@property (assign) uint64_t entityModelID NS_AVAILABLE(10_9, NA);
+@property (assign) uint64_t entityModelID API_AVAILABLE(macos(10.9));
 /*!
 	@property	entityCapabilities
 	@abstract	The entity_capabilities of the entity.
@@ -137,30 +93,25 @@
  */
 @property (assign) uint32_t availableIndex;
 /*!
-	@property	asGrandmasterID
-	@abstract	The clock identifier of the IEEE Std 802.1AS-2011 grandmaster of the entity.
- */
-@property (assign) uint64_t asGrandmasterID NS_DEPRECATED(10_8, 10_9, NA, NA);
-/*!
 	@property	gPTPGrandmasterID
 	@abstract	The clock identifier of the IEEE Std 802.1AS-2011 grandmaster of the entity.
  */
-@property (assign) uint64_t gPTPGrandmasterID NS_AVAILABLE(10_9, NA);
+@property (assign) uint64_t gPTPGrandmasterID API_AVAILABLE(macos(10.9));
 /*!
 	@property	gPTPDomainNumber
 	@abstract	The domain number of the IEEE Std 802.1AS-2011 grandmaster of the entity.
  */
-@property (assign) uint8_t gPTPDomainNumber NS_AVAILABLE(10_9, NA);
+@property (assign) uint8_t gPTPDomainNumber API_AVAILABLE(macos(10.9));
 /*!
 	@property	identifyControlIndex
 	@abstract	The descriptor_index of the CONTROL which implements the IDENTIFY for the entity if supported.
  */
-@property (assign) uint16_t identifyControlIndex NS_AVAILABLE(10_9, NA);
+@property (assign) uint16_t identifyControlIndex API_AVAILABLE(macos(10.9));
 /*!
 	@property	interfaceIndex
 	@abstract	The descriptor_index of the AVB_INTERFACE descriptor which is associated with this entity.
  */
-@property (assign) uint16_t interfaceIndex NS_AVAILABLE(10_9, NA);
+@property (assign) uint16_t interfaceIndex API_AVAILABLE(macos(10.9));
 /*!
 	@property	associationID
 	@abstract	The association_id of the entity.
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221EntityDiscovery.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221EntityDiscovery.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221EntityDiscovery.h	2019-06-05 16:02:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221EntityDiscovery.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,7 +2,7 @@
 //  AVB17221EntityDiscovery.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2010-2018 Apple Inc. All rights reserved.
+//  Copyright (c) 2010-2019 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -28,19 +28,12 @@
 				the discoveryDelegate should be set and the primeIterators method should be called. Until 
 				primeIterators is called, no entities will be discovered.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB17221EntityDiscovery : NSObject
 {
 	@private
 	io_connect_t connection;
 	
-#if AVB_LEGACY_OBJC_RUNTIME
-	NSString *interfaceName;
-	AVBInterface *interface;
-	
-	id <AVB17221EntityDiscoveryDelegate> discoveryDelegate;
-#endif
-	
 	IONotificationPortRef notificationPort;
 	
 	dispatch_queue_t callbackQueue;
@@ -124,16 +117,6 @@
 - (BOOL)removeLocalEntity:(uint64_t)guid error:(NSError **)error;
 
 /*!
-	@method		changeEntityWithGUID:toNewASGrandmasterID:
-	@abstract	Change the as_grandmaster_id value of the entity when the grandmaster changes.
-	@param		entityGUID		The GUID of the entity to change.
-	@param		asGrandmasterID	The new IEEE Std 802.1AS grandmaster ID.
-	@param		error			If the request couldn't be completed, on return it contains an instance of NSError that describes the reason why.
-	@result		A boolean indicating if the entity was updated.
- */
-- (BOOL)changeEntityWithGUID:(uint64_t)entityGUID toNewASGrandmasterID:(uint64_t)asGrandmasterID error:(NSError **)error NS_DEPRECATED(10_8, 10_9, NA, NA);
-
-/*!
 	@method		changeEntityWithEntityID:toNewGPTPGrandmasterID:
 	@abstract	Change the gptp_grandmaster_id value of the entity when the grandmaster changes.
 	@param		entityID		The entity_id of the entity to change.
@@ -141,7 +124,7 @@
 	@param		error			If the request couldn't be completed, on return it contains an instance of NSError that describes the reason why.
 	@result		A boolean indicating if the entity was updated.
  */
-- (BOOL)changeEntityWithEntityID:(uint64_t)entityID toNewGPTPGrandmasterID:(uint64_t)gPTPGrandmasterID error:(NSError **)error NS_AVAILABLE(10_9, NA);
+- (BOOL)changeEntityWithEntityID:(uint64_t)entityID toNewGPTPGrandmasterID:(uint64_t)gPTPGrandmasterID error:(NSError **)error API_AVAILABLE(macos(10.9));
 
 @end
 
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221EntityDiscoveryDelegate.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221EntityDiscoveryDelegate.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB17221EntityDiscoveryDelegate.h	2019-06-05 16:02:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB17221EntityDiscoveryDelegate.h	2019-05-18 18:58:36.000000000 -0700
@@ -29,7 +29,7 @@
 	@constant	AVB17221EntityPropertyChangedEntityID
 	@abstract	The entityID property of the entity has changed.
  */
-	AVB17221EntityPropertyChangedEntityID NS_ENUM_AVAILABLE(10_9, NA)	=					0x00000002,
+	AVB17221EntityPropertyChangedEntityID API_AVAILABLE(macos(10.9))	=					0x00000002,
 /*!
 	@constant	AVB17221EntityPropertyChangedVendorID
 	@abstract	The vendor ID property of the entity has changed.
@@ -84,7 +84,7 @@
 	@constant	AVB17221EntityPropertyChangedGPTPGrandmasterID
 	@abstract	The gPTP grandmaster ID property of the entity has changed.
  */
-	AVB17221EntityPropertyChangedGPTPGrandmasterID NS_ENUM_AVAILABLE(10_9, NA) =			0x00000800,
+	AVB17221EntityPropertyChangedGPTPGrandmasterID API_AVAILABLE(macos(10.9)) =			0x00000800,
 /*!
 	@constant	AVB17221EntityPropertyChangedMACAddress
 	@abstract	The MAC address property of the entity has changed.
@@ -104,18 +104,18 @@
 	@constant	AVB17221EntityPropertyChangedIdentifyControlIndex
 	@abstract	The identify control index property of the entity has changed.
  */
-	AVB17221EntityPropertyChangedIdentifyControlIndex NS_ENUM_AVAILABLE(10_9, NA) =			0x00020000,
+	AVB17221EntityPropertyChangedIdentifyControlIndex API_AVAILABLE(macos(10.9)) =			0x00020000,
 /*!
 	@constant	AVB17221EntityPropertyChangedInterfaceIndex
 	@abstract	The interface index property of the entity has changed.
  */
-	AVB17221EntityPropertyChangedInterfaceIndex NS_ENUM_AVAILABLE(10_9, NA) =				0x00040000,
+	AVB17221EntityPropertyChangedInterfaceIndex API_AVAILABLE(macos(10.9)) =				0x00040000,
 /*!
 	@constant	AVB17221EntityPropertyChangedGPTPDomainNumber
 	@abstract	The gPTP domain property of the entity has changed.
  */
-	AVB17221EntityPropertyChangedGPTPDomainNumber NS_ENUM_AVAILABLE(10_9, NA) =				0x00080000,
-} NS_ENUM_AVAILABLE(10_8, NA);
+	AVB17221EntityPropertyChangedGPTPDomainNumber API_AVAILABLE(macos(10.9)) =				0x00080000,
+} API_AVAILABLE(macos(10.8));
 
 
 /*!
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB1722ControlInterface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB1722ControlInterface.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVB1722ControlInterface.h	2019-06-05 16:02:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVB1722ControlInterface.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,7 +2,7 @@
 //  AVB1722ControlInterface.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2010-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2010-2019 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -19,13 +19,9 @@
 	@discussion	AVB1722ControlInterface is an abstract class providing the common API for utilizing control services based on IEEE 1722-2011 control frames.
 				It provides the API for the basic IOKit interactions to talk to the kernel driver.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVB1722ControlInterface : NSObject
 {
-#if AVB_LEGACY_OBJC_RUNTIME
-@private
-	void *_implControlInterface;
-#endif
 }
 
 @property (readonly, copy) NSString *interfaceName;
@@ -43,7 +39,7 @@
 	@param		anInterfaceName	The BSD name of the interface on which to create the object.
 	@result		The initialized receiver.
  */
-- (nullable instancetype)initWithInterfaceName:(NSString *)anInterfaceName NS_AVAILABLE(10_9, NA);
+- (nullable instancetype)initWithInterfaceName:(NSString *)anInterfaceName API_AVAILABLE(macos(10.9));
 
 /*!
 	@method		initWithInterface:
@@ -51,7 +47,7 @@
 	@param		anInterface	The AVBInterface object of the interface on which to create the object.
 	@result		The initialized receiver.
  */
-- (nullable instancetype)initWithInterface:(AVBInterface *)anInterface NS_AVAILABLE(10_11, NA);
+- (nullable instancetype)initWithInterface:(AVBInterface *)anInterface API_AVAILABLE(macos(10.11));
 
 @end
 
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVBCentralManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBCentralManager.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVBCentralManager.h	2019-06-05 16:02:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBCentralManager.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,7 +2,7 @@
 //  AVBCentralManager.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2013-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2013-2019 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -25,13 +25,9 @@
 				with the Thunderbolt Ethernet Adapter.
  
  */
-NS_CLASS_AVAILABLE(10_10, NA)
+API_AVAILABLE(macos(10.10))
 @interface AVBCentralManager : NSObject
 {
-#if AVB_LEGACY_OBJC_RUNTIME
-	@private
-	void *_impl;
-#endif
 }
 
 
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVBConstants.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBConstants.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVBConstants.h	2019-06-05 16:02:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBConstants.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,7 +2,7 @@
 //  AVBConstants.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2011-2015 Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2019 Apple Inc. All rights reserved.
 //
 
 #ifndef AudioVideoBridging_AVBConstants_h
@@ -12,19 +12,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#if !defined(_LP64)
-
-#define AVB_LEGACY_OBJC_RUNTIME	1
-#define AVB_MODERN_OBJC_RUNTIME	0
-
-#else
-
-#define AVB_LEGACY_OBJC_RUNTIME	0
-#define AVB_MODERN_OBJC_RUNTIME	1
-
-#endif
-
-
 #define AVBMACAddressSize												6
 
 #pragma mark Entity Capability Flags
@@ -42,7 +29,7 @@
 		@constant	AVB17221ADPEntityCapabilitiesEFUMode
 		@abstract	The IEEE Std 1722.1™-2013 entity supports firmware upgrade mode.
 	 */
-	AVB17221ADPEntityCapabilitiesEFUMode NS_ENUM_AVAILABLE(10_9, NA)						= 0x00000001,
+	AVB17221ADPEntityCapabilitiesEFUMode API_AVAILABLE(macos(10.9))						= 0x00000001,
 	/*!
 		@constant	AVB17221ADPEntityCapabilitiesAddressAccessSupported
 		@abstract	The IEEE Std 1722.1™-2013 entity supports using address access commands and responses.
@@ -97,43 +84,43 @@
 		@constant	AVB17221ADPEntityCapabilitiesGPTPSupported
 		@abstract	The IEEE Std 1722.1™-2013 entity supports IEEE Std 802.1AS-2011.
 	 */
-	AVB17221ADPEntityCapabilitiesGPTPSupported NS_ENUM_AVAILABLE(10_9, NA)					= 0x00000400,
+	AVB17221ADPEntityCapabilitiesGPTPSupported API_AVAILABLE(macos(10.9))					= 0x00000400,
 	/*!
 		 @constant	AVB17221ADPEntityCapabilitiesAEMAuthenticationSupported
 		 @abstract	The IEEE Std 1722.1™-2013 entity supports using AEM authentication.
 	 */
-	AVB17221ADPEntityCapabilitiesAEMAuthenticationSupported NS_ENUM_AVAILABLE(10_9, NA)		= 0x00000800,
+	AVB17221ADPEntityCapabilitiesAEMAuthenticationSupported API_AVAILABLE(macos(10.9))		= 0x00000800,
 	/*!
 		 @constant	AVB17221ADPEntityCapabilitiesAEMAuthenticationRequired
 		 @abstract	The IEEE Std 1722.1™-2013 entity requires a controller to authenticate.
 	 */
-	AVB17221ADPEntityCapabilitiesAEMAuthenticationRequired NS_ENUM_AVAILABLE(10_9, NA)		= 0x00001000,
+	AVB17221ADPEntityCapabilitiesAEMAuthenticationRequired API_AVAILABLE(macos(10.9))		= 0x00001000,
 	/*!
 		 @constant	AVB17221ADPEntityCapabilitiesAEMPersistentAcquireSupported
 		 @abstract	The IEEE Std 1722.1™-2013 entity supports being persistentlty aquired.
 	 */
-	AVB17221ADPEntityCapabilitiesAEMPersistentAcquireSupported NS_ENUM_AVAILABLE(10_9, NA)	= 0x00002000,
+	AVB17221ADPEntityCapabilitiesAEMPersistentAcquireSupported API_AVAILABLE(macos(10.9))	= 0x00002000,
 	/*!
 		 @constant	AVB17221ADPEntityCapabilitiesAEMIdenitifyControlIndexValid
 		 @abstract	The IEEE Std 1722.1™-2013 entity has an idenitfy control and the identify_control_index field contains a valid index.
 	 */
-	AVB17221ADPEntityCapabilitiesAEMIdenitifyControlIndexValid NS_ENUM_AVAILABLE(10_9, NA)	= 0x00004000,
+	AVB17221ADPEntityCapabilitiesAEMIdenitifyControlIndexValid API_AVAILABLE(macos(10.9))	= 0x00004000,
 	/*!
 		 @constant	AVB17221ADPEntityCapabilitiesAEMInterfaceIndexValid
 		 @abstract	The IEEE Std 1722.1™-2013 entity has the interface_index field set to a valid index.
 	 */
-	AVB17221ADPEntityCapabilitiesAEMInterfaceIndexValid NS_ENUM_AVAILABLE(10_9, NA)			= 0x00008000,
+	AVB17221ADPEntityCapabilitiesAEMInterfaceIndexValid API_AVAILABLE(macos(10.9))			= 0x00008000,
 	/*!
 		 @constant	AVB17221ADPEntityCapabilitiesGeneralControllerIgnore
 		 @abstract	The IEEE Std 1722.1™-2013 entity should be ignored by general controllers.
 	 */
-	AVB17221ADPEntityCapabilitiesGeneralControllerIgnore NS_ENUM_AVAILABLE(10_9, NA)		= 0x00010000,
+	AVB17221ADPEntityCapabilitiesGeneralControllerIgnore API_AVAILABLE(macos(10.9))		= 0x00010000,
 	/*!
 		 @constant	AVB17221ADPEntityCapabilitiesEntityNotReady
 		 @abstract	The IEEE Std 1722.1™-2013 entity is not ready to be enumerated or connected by a controller.
 	 */
-	AVB17221ADPEntityCapabilitiesEntityNotReady NS_ENUM_AVAILABLE(10_9, NA)					= 0x00020000,
-} NS_ENUM_AVAILABLE(10_8, NA);
+	AVB17221ADPEntityCapabilitiesEntityNotReady API_AVAILABLE(macos(10.9))					= 0x00020000,
+} API_AVAILABLE(macos(10.8));
 
 //Talker Specific Capabilities
 typedef NS_OPTIONS(uint16_t, AVB17221ADPTalkerCapabilities)
@@ -178,7 +165,7 @@
 		@abstract	The IEEE Std 1722.1™-2013 entity has stream sources which source a stream with video data (and optionally embedded audio data).
 	 */
 	AVB17221ADPTalkerCapabilitiesHasVideoSource							= 0x8000,
-} NS_ENUM_AVAILABLE(10_8, NA);
+} API_AVAILABLE(macos(10.8));
 
 //Listener Specific Capabilities
 typedef NS_OPTIONS(uint16_t, AVB17221ADPListenerCapabilities)
@@ -223,7 +210,7 @@
 		@abstract	The IEEE Std 1722.1™-2013 entity has stream sinks which sink a stream with video data (and optionally embedded audio data).
 	 */
 	AVB17221ADPListenerCapabilitiesHasVideoSink							= 0x8000,
-} NS_ENUM_AVAILABLE(10_8, NA);
+} API_AVAILABLE(macos(10.8));
 
 //Controller Specific Capabilities
 typedef NS_OPTIONS(uint32_t, AVB17221ADPControllerCapabilities)
@@ -238,7 +225,7 @@
 		@abstract	The IEEE Std 1722.1™-2013 entity has a layer 3 to layer 2 proxy implementation.
 	 */
 	AVB17221ADPControllerCapabilitiesHasLayer3Proxy						= 0x00000002,
-} NS_ENUM_AVAILABLE(10_8, NA);
+} API_AVAILABLE(macos(10.8));
 
 typedef NS_ENUM(uint8_t, AVB17221AECPMessageType)
 {
@@ -282,7 +269,7 @@
 		@abstract	The IEEE Std 1722.1™-2013 AECP vendor unique response message.
 	 */
 	AVB17221AECPMessageTypeVendorUniqueResponse							= 0x7,
-} NS_ENUM_AVAILABLE(10_8, NA);
+} API_AVAILABLE(macos(10.8));
 
 typedef NS_ENUM(uint8_t, AVB17221AECPStatusCode)
 {
@@ -389,7 +376,7 @@
 		@abstract	The IEEE Std 1722.1™-2013 AECP AVC FAILURE status code.
 	 */
 	AVB17221AECPStatusAVCFailure										= 0x02,
-} NS_ENUM_AVAILABLE(10_8, NA);
+} API_AVAILABLE(macos(10.8));
 
 typedef NS_ENUM(uint8_t, AVB17221ACMPMessageType)
 {
@@ -463,7 +450,7 @@
 		@abstract	The IEEE Std 1722.1™-2013 ACMP GET_TX_CONNECTION_RESPONSE message type.
 	 */
 	AVB17221ACMPMessageTypeGetTXConnectionResponse						= 0xD,
-} NS_ENUM_AVAILABLE(10_8, NA);
+} API_AVAILABLE(macos(10.8));
 
 typedef NS_ENUM(uint8_t, AVB17221ACMPStatusCode)
 {
@@ -562,7 +549,7 @@
 		@abstract	The IEEE Std 1722.1™-2013 ACMP NOT_SUPPORTED status code.
 	 */
 	AVB17221ACMPStatusNotSupported										= 0x1f,
-} NS_ENUM_AVAILABLE(10_8, NA);
+} API_AVAILABLE(macos(10.8));
 
 typedef NS_OPTIONS(uint16_t, AVB17221ACMPFlags)
 {
@@ -606,7 +593,7 @@
 	 @abstract	The IEEE Std 1722.1™-2013 ACMP TALKER_FAILED flag.
 	 */
 	AVB17221ACMPFlagsStreamingTalkerFailed								= 0x0040,
-} NS_ENUM_AVAILABLE(10_8, NA);
+} API_AVAILABLE(macos(10.8));
 
 typedef NS_ENUM(uint16_t, AVB17221AEMCommandType)
 {
@@ -985,7 +972,7 @@
 		@abstract	The command code for the IEEE Std 1722.1™-2013 AEM GET_STREAM_BACKUP command.
 	 */
 	AVB17221AEMCommandTypeGetStreamBackup								= 0x004a,
-} NS_ENUM_AVAILABLE(10_8, NA);
+} API_AVAILABLE(macos(10.8));
 
 
 typedef NS_ENUM(uint8_t, AVB17221AECPAddressAccessTLVMode)
@@ -1005,7 +992,7 @@
 	 @abstract	The IEEE Std 1722.1™-2013 ACMP TALKER_UNKNOWN_ID status code.
 	 */
 	AVB17221AECPAddressAccessTLVModeExecute									= 0x02,
-} NS_ENUM_AVAILABLE(10_9, NA);
+} API_AVAILABLE(macos(10.9));
 
 /*!
 	@constant	AVBErrorDomain
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVBEthernetInterface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBEthernetInterface.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVBEthernetInterface.h	2019-06-05 16:02:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBEthernetInterface.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,7 +2,7 @@
 //  AVBEthernetInterface.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2010-2014 Apple Inc. All rights reserved.
+//  Copyright (c) 2010-2019 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -15,13 +15,9 @@
 				AVBEthernetInterface objects should be created for an IEEE 802.3 ethernet based interface on which AVB functionality 
 				is being used.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVBEthernetInterface : AVBInterface
 {
-#if AVB_LEGACY_OBJC_RUNTIME
-@private
-	void *_ethernetInterfaceImpl;
-#endif
 }
 
 @end
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVBInterface.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBInterface.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVBInterface.h	2019-06-05 16:02:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBInterface.h	2019-05-18 18:58:36.000000000 -0700
@@ -2,7 +2,7 @@
 //  AVBInterface.h
 //  AudioVideoBridging
 //
-//  Copyright (c) 2010-2015 Apple Inc. All rights reserved.
+//  Copyright (c) 2010-2019 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -28,13 +28,9 @@
 				AVBInterface objects should not be directly created as they cannot provide full functionality, instead a concrete
 				subclass should be instantiated.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVBInterface : NSObject
 {
-#if AVB_LEGACY_OBJC_RUNTIME
-@private
-	void *_interfaceImpl;
-#endif
 }
 
 /*!
@@ -101,13 +97,6 @@
 - (nullable instancetype)initWithInterfaceName:(NSString *)anInterfaceName NS_DESIGNATED_INITIALIZER;
 
 /*!
- @method		myGUID
- @abstract	This method returns the GUID which is used by the built-in controller functionality of Mac OS X. This is either the FireWire GUID or an EUI64 based on the first found ethernet type interface (may be an ethernet port, USB ethernet adapter, PCI Express adapter or the AirPort card).
- @result		The GUID which is used by the OS.
- */
-+ (uint64_t)myGUID NS_DEPRECATED(10_8, 10_10, NA, NA);
-
-/*!
  @method		myEntityID
  @abstract	This method returns the EntityID which is used by the built-in controller functionality of Mac OS X. This is either the FireWire GUID or an EUI64 based on the first found ethernet type interface (may be an ethernet port, USB ethernet adapter, PCI Express adapter or the AirPort card).
  @result		The EntityID which is used by the OS.
diff -ruN /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVBMACAddress.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBMACAddress.h
--- /tmp/59329-18111/AudioVideoBridging.framework/Headers/AVBMACAddress.h	2019-06-05 16:02:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioVideoBridging.framework/Headers/AVBMACAddress.h	2019-05-18 18:58:36.000000000 -0700
@@ -13,7 +13,7 @@
 	@class		AVBMACAddress
 	@abstract	AVBMACAddress is a class for holding and representing an Ethernet MAC Address.
  */
-NS_CLASS_AVAILABLE(10_8, NA)
+API_AVAILABLE(macos(10.8))
 @interface AVBMACAddress : NSObject <NSCopying>
 {
 	@private

```