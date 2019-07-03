#CoreBluetooth.framework
https://github.com/xamarin/xamarin-macios/pull/6475

``` diff
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBAdvertisementData.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2019-06-28 06:30:57.000000000 -0400
@@ -70,7 +70,7 @@
  *  @see        startAdvertising:
  *
  */
-CB_EXTERN NSString * const CBAdvertisementDataOverflowServiceUUIDsKey API_AVAILABLE(macos(10.9), ios(6.0));
+CB_EXTERN NSString * const CBAdvertisementDataOverflowServiceUUIDsKey NS_AVAILABLE(10_9, 6_0);
 
 
 /*!
@@ -80,7 +80,7 @@
  *				whether or not a peripheral is connectable in that instant.
  *
  */
-CB_EXTERN NSString * const CBAdvertisementDataIsConnectable API_AVAILABLE(macos(10.9), ios(7.0));
+CB_EXTERN NSString * const CBAdvertisementDataIsConnectable NS_AVAILABLE(10_9, 7_0);
 
 
 /*!
@@ -89,6 +89,6 @@
  *  @discussion A list of one or more <code>CBUUID</code> objects, representing <code>CBService</code> UUIDs.
  *
  */
-CB_EXTERN NSString * const CBAdvertisementDataSolicitedServiceUUIDsKey API_AVAILABLE(macos(10.9), ios(7.0));
+CB_EXTERN NSString * const CBAdvertisementDataSolicitedServiceUUIDsKey NS_AVAILABLE(10_9, 7_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBCentralManager.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBCentralManager.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h	2019-06-28 06:36:30.000000000 -0400
@@ -93,7 +93,7 @@
  *  @discussion Whether or not the central is currently scanning.
  *
  */
-@property(nonatomic, assign, readonly) BOOL isScanning API_AVAILABLE(macos(10.13), ios(9.0));
+@property(nonatomic, assign, readonly) BOOL isScanning NS_AVAILABLE(10_13, 9_0);
 
 /*!
  *  @method supportsFeatures
@@ -136,7 +136,7 @@
  */
 - (instancetype)initWithDelegate:(nullable id<CBCentralManagerDelegate>)delegate
 						   queue:(nullable dispatch_queue_t)queue
-						 options:(nullable NSDictionary<NSString *, id> *)options API_AVAILABLE(macos(10.9), ios(7.0)) NS_DESIGNATED_INITIALIZER;
+						 options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE(10_9, 7_0) NS_DESIGNATED_INITIALIZER;
 
 /*!
  *  @method retrievePeripheralsWithIdentifiers:
@@ -148,7 +148,7 @@
  *	@return				A list of <code>CBPeripheral</code> objects.
  *
  */
-- (NSArray<CBPeripheral *> *)retrievePeripheralsWithIdentifiers:(NSArray<NSUUID *> *)identifiers API_AVAILABLE(macos(10.9), ios(7.0));
+- (NSArray<CBPeripheral *> *)retrievePeripheralsWithIdentifiers:(NSArray<NSUUID *> *)identifiers NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @method retrieveConnectedPeripheralsWithServices
@@ -160,7 +160,7 @@
  *	@return		A list of <code>CBPeripheral</code> objects.
  *
  */
-- (NSArray<CBPeripheral *> *)retrieveConnectedPeripheralsWithServices:(NSArray<CBUUID *> *)serviceUUIDs API_AVAILABLE(macos(10.9), ios(7.0));
+- (NSArray<CBPeripheral *> *)retrieveConnectedPeripheralsWithServices:(NSArray<CBUUID *> *)serviceUUIDs NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @method scanForPeripheralsWithServices:options:
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2019-06-28 09:41:00.000000000 -0400
@@ -19,7 +19,7 @@
  *  @see		initWithDelegate:queue:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerOptionShowPowerAlertKey API_AVAILABLE(macos(10.9), ios(7.0));
+CB_EXTERN NSString * const CBCentralManagerOptionShowPowerAlertKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const  CBCentralManagerOptionRestoreIdentifierKey
@@ -32,7 +32,7 @@
  *  @seealso	centralManager:willRestoreState:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerOptionRestoreIdentifierKey API_AVAILABLE(macos(10.13), ios(7.0));
+CB_EXTERN NSString * const CBCentralManagerOptionRestoreIdentifierKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const CBCentralManagerScanOptionAllowDuplicatesKey
@@ -56,7 +56,7 @@
  *  @see        scanForPeripheralsWithServices:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerScanOptionSolicitedServiceUUIDsKey API_AVAILABLE(macos(10.9), ios(7.0));
+CB_EXTERN NSString * const CBCentralManagerScanOptionSolicitedServiceUUIDsKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const CBConnectPeripheralOptionNotifyOnConnectionKey
@@ -70,7 +70,7 @@
  *  @see        connectPeripheral:
  *
  */
-CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnConnectionKey API_AVAILABLE(macos(10.13), ios(6.0));
+CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnConnectionKey NS_AVAILABLE(10_13, 6_0);
 
 /*!
  *  @const CBConnectPeripheralOptionNotifyOnDisconnectionKey
@@ -98,7 +98,7 @@
  *  @see        connectPeripheral:
  *
  */
-CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnNotificationKey API_AVAILABLE(macos(10.13), ios(6.0));
+CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnNotificationKey NS_AVAILABLE(10_13, 6_0);
 
 
 /*!
@@ -109,7 +109,7 @@
  *  @see        connectPeripheral:
  *
  */
-CB_EXTERN NSString * const CBConnectPeripheralOptionStartDelayKey API_AVAILABLE(macos(10.13), ios(6.0));
+CB_EXTERN NSString * const CBConnectPeripheralOptionStartDelayKey NS_AVAILABLE(10_13, 6_0);
 
 /*!
  *  @const CBConnectPeripheralOptionEnableTransportBridgingKey
@@ -142,7 +142,7 @@
  *	@seealso	connectPeripheral:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStatePeripheralsKey API_AVAILABLE(macos(10.13), ios(7.0));
+CB_EXTERN NSString * const CBCentralManagerRestoredStatePeripheralsKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const  CBCentralManagerRestoredStateScanServicesKey
@@ -153,7 +153,7 @@
  *	@seealso	scanForPeripheralsWithServices:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStateScanServicesKey API_AVAILABLE(macos(10.13), ios(7.0));
+CB_EXTERN NSString * const CBCentralManagerRestoredStateScanServicesKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const  CBCentralManagerRestoredStateScanOptionsKey
@@ -164,7 +164,7 @@
  *	@seealso	scanForPeripheralsWithServices:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStateScanOptionsKey API_AVAILABLE(macos(10.13), ios(7.0));
+CB_EXTERN NSString * const CBCentralManagerRestoredStateScanOptionsKey NS_AVAILABLE(10_13, 7_0);
 
 
 typedef NSString * CBConnectionEventMatchingOption NS_TYPED_ENUM;
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBCharacteristic.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCharacteristic.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBCharacteristic.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCharacteristic.h	2019-06-28 09:41:00.000000000 -0400
@@ -40,8 +40,8 @@
 	CBCharacteristicPropertyIndicate												= 0x20,
 	CBCharacteristicPropertyAuthenticatedSignedWrites								= 0x40,
 	CBCharacteristicPropertyExtendedProperties										= 0x80,
-	CBCharacteristicPropertyNotifyEncryptionRequired API_AVAILABLE(macos(10.9), ios(6.0))	= 0x100,
-	CBCharacteristicPropertyIndicateEncryptionRequired API_AVAILABLE(macos(10.9), ios(6.0))	= 0x200
+	CBCharacteristicPropertyNotifyEncryptionRequired NS_ENUM_AVAILABLE(10_9, 6_0)	= 0x100,
+	CBCharacteristicPropertyIndicateEncryptionRequired NS_ENUM_AVAILABLE(10_9, 6_0)	= 0x200
 };
 
 
@@ -128,7 +128,7 @@
 	CBAttributePermissionsWriteable					= 0x02,
 	CBAttributePermissionsReadEncryptionRequired	= 0x04,
 	CBAttributePermissionsWriteEncryptionRequired	= 0x08
-} API_AVAILABLE(macos(10.9), ios(6.0));
+} NS_ENUM_AVAILABLE(10_9, 6_0);
 
 
 /*!
@@ -159,7 +159,7 @@
  *
  *  @discussion For notifying characteristics, the set of currently subscribed centrals.
  */
-@property(retain, readonly, nullable) NSArray<CBCentral *> *subscribedCentrals API_AVAILABLE(macos(10.9), ios(7.0));
+@property(retain, readonly, nullable) NSArray<CBCentral *> *subscribedCentrals NS_AVAILABLE(10_9, 7_0);
 
 @property(assign, readwrite, nonatomic) CBCharacteristicProperties properties;
 @property(retain, readwrite, nullable) NSData *value;
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBError.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBError.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h	2019-06-28 06:30:57.000000000 -0400
@@ -26,27 +26,27 @@
  */
 typedef NS_ENUM(NSInteger, CBError) {
 	CBErrorUnknown												= 0,
-	CBErrorInvalidParameters API_AVAILABLE(macos(10.9), ios(6.0))		= 1,
-	CBErrorInvalidHandle API_AVAILABLE(macos(10.9), ios(6.0))			= 2,
-	CBErrorNotConnected API_AVAILABLE(macos(10.9), ios(6.0))			= 3,
-	CBErrorOutOfSpace API_AVAILABLE(macos(10.9), ios(6.0))				= 4,
-	CBErrorOperationCancelled API_AVAILABLE(macos(10.9), ios(6.0))		= 5,
-	CBErrorConnectionTimeout API_AVAILABLE(macos(10.9), ios(6.0))		= 6,
-	CBErrorPeripheralDisconnected API_AVAILABLE(macos(10.9), ios(6.0))	= 7,
-	CBErrorUUIDNotAllowed API_AVAILABLE(macos(10.9), ios(6.0))			= 8,
-	CBErrorAlreadyAdvertising API_AVAILABLE(macos(10.9), ios(6.0))		= 9,
-	CBErrorConnectionFailed API_AVAILABLE(macos(10.13), ios(7.1))		= 10,
-	CBErrorConnectionLimitReached API_AVAILABLE(macos(10.13), ios(9.0))	= 11,
+	CBErrorInvalidParameters NS_ENUM_AVAILABLE(10_9, 6_0)		= 1,
+	CBErrorInvalidHandle NS_ENUM_AVAILABLE(10_9, 6_0)			= 2,
+	CBErrorNotConnected NS_ENUM_AVAILABLE(10_9, 6_0)			= 3,
+	CBErrorOutOfSpace NS_ENUM_AVAILABLE(10_9, 6_0)				= 4,
+	CBErrorOperationCancelled NS_ENUM_AVAILABLE(10_9, 6_0)		= 5,
+	CBErrorConnectionTimeout NS_ENUM_AVAILABLE(10_9, 6_0)		= 6,
+	CBErrorPeripheralDisconnected NS_ENUM_AVAILABLE(10_9, 6_0)	= 7,
+	CBErrorUUIDNotAllowed NS_ENUM_AVAILABLE(10_9, 6_0)			= 8,
+	CBErrorAlreadyAdvertising NS_ENUM_AVAILABLE(10_9, 6_0)		= 9,
+	CBErrorConnectionFailed NS_ENUM_AVAILABLE(10_13, 7_1)		= 10,
+	CBErrorConnectionLimitReached NS_ENUM_AVAILABLE(10_13, 9_0)	= 11,
 	CBErrorUnkownDevice NS_ENUM_DEPRECATED(10_13, 10_15, 9_0, 13_0, "Use CBErrorUnknownDevice instead") = 12,
-	CBErrorUnknownDevice API_AVAILABLE(macos(10.14), ios(12.0))			= 12,
-	CBErrorOperationNotSupported API_AVAILABLE(macos(10.14), ios(12.0))	= 13,
+	CBErrorUnknownDevice NS_ENUM_AVAILABLE(10_14, 12_0)			= 12,
+	CBErrorOperationNotSupported NS_ENUM_AVAILABLE(10_14, 12_0)	= 13,
 
 };
 
 CB_EXTERN NSString * const CBATTErrorDomain;
 
 typedef NS_ENUM(NSInteger, CBATTError) {
-	CBATTErrorSuccess API_AVAILABLE(macos(10.9), ios(6.0))	= 0x00,
+	CBATTErrorSuccess NS_ENUM_AVAILABLE(10_9, 6_0)	= 0x00,
 	CBATTErrorInvalidHandle							= 0x01,
 	CBATTErrorReadNotPermitted						= 0x02,
 	CBATTErrorWriteNotPermitted						= 0x03,
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBManager.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBManager.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	2019-06-28 06:30:57.000000000 -0400
@@ -36,7 +36,7 @@
 	CBManagerStateUnauthorized,
 	CBManagerStatePoweredOff,
 	CBManagerStatePoweredOn,
-} API_AVAILABLE(macos(10.13), ios(10.0));
+} NS_ENUM_AVAILABLE(10_13, 10_0);
 
 /*!
  *  @property state
@@ -64,7 +64,7 @@
 	CBManagerAuthorizationRestricted,
 	CBManagerAuthorizationDenied,
 	CBManagerAuthorizationAllowedAlways
-} API_AVAILABLE(macos(10.15), ios(13.0));
+} NS_ENUM_AVAILABLE(10_15, 13_0);
 
 /*!
  *  @property authorization
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBPeer.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeer.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBPeer.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeer.h	2019-06-28 06:30:57.000000000 -0400
@@ -21,7 +21,7 @@
  *
  *  @discussion The unique, persistent identifier associated with the peer.
  */
-@property(readonly, nonatomic) NSUUID *identifier API_AVAILABLE(macos(10.13), ios(7.0));
+@property(readonly, nonatomic) NSUUID *identifier NS_AVAILABLE(10_13, 7_0);
 
 @end
 
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBPeripheral.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBPeripheral.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h	2019-06-28 09:41:00.000000000 -0400
@@ -29,8 +29,8 @@
 	CBPeripheralStateDisconnected = 0,
 	CBPeripheralStateConnecting,
 	CBPeripheralStateConnected,
-	CBPeripheralStateDisconnecting API_AVAILABLE(macos(10.13), ios(9.0)),
-} API_AVAILABLE(macos(10.9), ios(7.0));
+	CBPeripheralStateDisconnecting NS_AVAILABLE(10_13, 9_0),
+} NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @enum CBCharacteristicWriteType
@@ -98,7 +98,7 @@
  *				the value will be set to YES after the current writes have been flushed, and
  *				<link>peripheralIsReadyToSendWriteWithoutResponse:</link> will be called.
  */
-@property(readonly) BOOL canSendWriteWithoutResponse API_AVAILABLE(macos(10.13), ios(11.0));
+@property(readonly) BOOL canSendWriteWithoutResponse NS_AVAILABLE(10_13, 11_0);
 
 /*!
  *  @property ancsAuthorized
@@ -174,7 +174,7 @@
  *
  *  @see		writeValue:forCharacteristic:type:
  */
-- (NSUInteger)maximumWriteValueLengthForType:(CBCharacteristicWriteType)type API_AVAILABLE(macos(10.12), ios(9.0));
+- (NSUInteger)maximumWriteValueLengthForType:(CBCharacteristicWriteType)type NS_AVAILABLE(10_12, 9_0);
 
 /*!
  *  @method writeValue:forCharacteristic:type:
@@ -257,7 +257,7 @@
  *
  *  @see				peripheral:didWriteValueForCharacteristic:error:
  */
-- (void)openL2CAPChannel:(CBL2CAPPSM)PSM API_AVAILABLE(macos(10.14), ios(11.0));
+- (void)openL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(10_14, 11_0);
 @end
 
 
@@ -279,7 +279,7 @@
  *
  *  @discussion			This method is invoked when the @link name @/link of <i>peripheral</i> changes.
  */
-- (void)peripheralDidUpdateName:(CBPeripheral *)peripheral API_AVAILABLE(macos(10.9), ios(6.0));
+- (void)peripheralDidUpdateName:(CBPeripheral *)peripheral NS_AVAILABLE(10_9, 6_0);
 
 /*!
  *  @method peripheral:didModifyServices:
@@ -291,7 +291,7 @@
  *						At this point, the designated <code>CBService</code> objects have been invalidated.
  *						Services can be re-discovered via @link discoverServices: @/link.
  */
-- (void)peripheral:(CBPeripheral *)peripheral didModifyServices:(NSArray<CBService *> *)invalidatedServices API_AVAILABLE(macos(10.9), ios(7.0));
+- (void)peripheral:(CBPeripheral *)peripheral didModifyServices:(NSArray<CBService *> *)invalidatedServices NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @method peripheralDidUpdateRSSI:error:
@@ -314,7 +314,7 @@
  *
  *  @discussion			This method returns the result of a @link readRSSI: @/link call.
  */
-- (void)peripheral:(CBPeripheral *)peripheral didReadRSSI:(NSNumber *)RSSI error:(nullable NSError *)error API_AVAILABLE(macos(10.13), ios(8.0));
+- (void)peripheral:(CBPeripheral *)peripheral didReadRSSI:(NSNumber *)RSSI error:(nullable NSError *)error NS_AVAILABLE(10_13, 8_0);
 
 /*!
  *  @method peripheral:didDiscoverServices:
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBPeripheralManager.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBPeripheralManager.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h	2019-06-28 09:41:00.000000000 -0400
@@ -75,7 +75,7 @@
 	CBPeripheralManagerConnectionLatencyLow = 0,
 	CBPeripheralManagerConnectionLatencyMedium,
 	CBPeripheralManagerConnectionLatencyHigh
-} API_AVAILABLE(macos(10.9), ios(6.0));
+} NS_ENUM_AVAILABLE(10_9, 6_0);
 
 @class CBCentral, CBService, CBMutableService, CBCharacteristic, CBMutableCharacteristic, CBATTRequest;
 @protocol CBPeripheralManagerDelegate;
@@ -159,7 +159,7 @@
  */
 - (instancetype)initWithDelegate:(nullable id<CBPeripheralManagerDelegate>)delegate
 						   queue:(nullable dispatch_queue_t)queue
-						 options:(nullable NSDictionary<NSString *, id> *)options API_AVAILABLE(macos(10.9), ios(7.0)) NS_DESIGNATED_INITIALIZER __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+						 options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE(10_9, 7_0) NS_DESIGNATED_INITIALIZER __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
 
 /*!
  *  @method startAdvertising:
@@ -285,7 +285,7 @@
  *					responsibility to handle PSM discovery on the client.
  *
  */
-- (void)publishL2CAPChannelWithEncryption:(BOOL)encryptionRequired API_AVAILABLE(macos(10.14), ios(11.0));
+- (void)publishL2CAPChannelWithEncryption:(BOOL)encryptionRequired NS_AVAILABLE(10_14, 11_0);
 
 /*!
  *  @method unpublishL2CAPChannel:
@@ -296,7 +296,7 @@
  *					using this PSM will be closed.
  *
  */
-- (void)unpublishL2CAPChannel:(CBL2CAPPSM)PSM API_AVAILABLE(macos(10.14), ios(11.0));
+- (void)unpublishL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(10_14, 11_0);
 
 @end
 
@@ -464,17 +464,22 @@
 - (void)peripheralManager:(CBPeripheralManager *)peripheral didUnpublishL2CAPChannel:(CBL2CAPPSM)PSM error:(nullable NSError *)error;
 
 /*!
- *  @method peripheralManager:didOpenL2CAPChannel:error:
+ *  @method peripheral:didOpenL2CAPChannel:error:
  *
- *  @param peripheral   The peripheral manager requesting this information.
- *  @param requests     A list of one or more <code>CBATTRequest</code> objects.
+ *  @param peripheral		The peripheral providing this information.
+ *  @param channel			A <code>CBL2CAPChannel</code> object.
+ *	@param error			If an error occurred, the cause of the failure.
  *
- *  @discussion         This method is invoked when <i>peripheral</i> receives an ATT request or command for one or more characteristics with a dynamic value.
- *                      For every invocation of this method, @link respondToRequest:withResult: @/link should be called exactly once. If <i>requests</i> contains
- *                      multiple requests, they must be treated as an atomic unit. If the execution of one of the requests would cause a failure, the request
- *                      and error reason should be provided to <code>respondToRequest:withResult:</code> and none of the requests should be executed.
+ *  @discussion				This method returns the result of a @link openL2CAPChannel: @link call.
+ */
+/*!
+ *  @method peripheralManager:didOpenL2CAPChannel:error:
  *
- *  @see                CBATTRequest
+ *  @param peripheral   	The peripheral manager requesting this information.
+ *  @param channel	      	A <code>CBL2CAPChannel</code> object.
+ *	@param error		If an error occurred, the cause of the failure.
+ *
+ *  @discussion			This method returns the result of establishing an incoming L2CAP channel , following publishing a channel using @link publishL2CAPChannel: @link call.
  *
  */
 - (void)peripheralManager:(CBPeripheralManager *)peripheral didOpenL2CAPChannel:(nullable CBL2CAPChannel *)channel error:(nullable NSError *)error;
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2019-06-28 06:30:56.000000000 -0400
@@ -19,7 +19,7 @@
  *  @see		initWithDelegate:queue:options:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerOptionShowPowerAlertKey API_AVAILABLE(macos(10.9), ios(7.0));
+CB_EXTERN NSString * const CBPeripheralManagerOptionShowPowerAlertKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const  CBPeripheralManagerOptionRestoreIdentifierKey
@@ -32,7 +32,7 @@
  *  @seealso	centralManager:willRestoreState:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerOptionRestoreIdentifierKey API_AVAILABLE(macos(10.9), ios(7.0));
+CB_EXTERN NSString * const CBPeripheralManagerOptionRestoreIdentifierKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const  CBPeripheralManagerRestoredStateServicesKey
@@ -45,7 +45,7 @@
  *  @seealso	addService:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerRestoredStateServicesKey API_AVAILABLE(macos(10.9), ios(7.0));
+CB_EXTERN NSString * const CBPeripheralManagerRestoredStateServicesKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const  CBPeripheralManagerRestoredStateAdvertisementDataKey
@@ -56,6 +56,6 @@
  *  @seealso	startAdvertising:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerRestoredStateAdvertisementDataKey API_AVAILABLE(macos(10.9), ios(7.0));
+CB_EXTERN NSString * const CBPeripheralManagerRestoredStateAdvertisementDataKey NS_AVAILABLE(10_9, 7_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/1499-6498/CoreBluetooth.framework/Headers/CBUUID.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h
--- /tmp/1499-6498/CoreBluetooth.framework/Headers/CBUUID.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h	2019-06-28 06:30:57.000000000 -0400
@@ -65,7 +65,7 @@
  *				containing this characteristic.  Servers can publish this characteristic with the UUID
  *				ABDD3056-28FA-441D-A470-55A75A52553A
  */
-CB_EXTERN NSString * const CBUUIDL2CAPPSMCharacteristicString API_AVAILABLE(macos(10.13), ios(11.0));
+CB_EXTERN NSString * const CBUUIDL2CAPPSMCharacteristicString NS_AVAILABLE(10_13, 11_0);
 
 /*!
  * @class CBUUID
@@ -94,7 +94,7 @@
  *      The UUID as NSString.
  *
  */
-@property(nonatomic, readonly) NSString *UUIDString API_AVAILABLE(macos(10.10), ios(7.1));
+@property(nonatomic, readonly) NSString *UUIDString NS_AVAILABLE(10_10, 7_1);
 
 /*!
  * @method UUIDWithString:
@@ -131,7 +131,7 @@
  *      Creates a CBUUID with an NSUUID.
  *
  */
-+ (CBUUID *)UUIDWithNSUUID:(NSUUID *)theUUID API_AVAILABLE(macos(10.9), ios(7.0));
++ (CBUUID *)UUIDWithNSUUID:(NSUUID *)theUUID NS_AVAILABLE(10_9, 7_0);
 
 @end
 

```