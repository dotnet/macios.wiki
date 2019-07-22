#CoreBluetooth.framework

``` diff
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBAdvertisementData.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2019-07-08 19:11:29.000000000 -0500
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
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBCentralManager.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBCentralManager.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h	2019-07-11 10:28:51.000000000 -0500
@@ -67,7 +67,7 @@
  *  @discussion Whether or not the central is currently scanning.
  *
  */
-@property(nonatomic, assign, readonly) BOOL isScanning API_AVAILABLE(macos(10.13), ios(9.0));
+@property(nonatomic, assign, readonly) BOOL isScanning NS_AVAILABLE(10_13, 9_0);
 
 - (instancetype)init;
 
@@ -100,7 +100,7 @@
  */
 - (instancetype)initWithDelegate:(nullable id<CBCentralManagerDelegate>)delegate
 						   queue:(nullable dispatch_queue_t)queue
-						 options:(nullable NSDictionary<NSString *, id> *)options API_AVAILABLE(macos(10.9), ios(7.0)) NS_DESIGNATED_INITIALIZER;
+						 options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE(10_9, 7_0) NS_DESIGNATED_INITIALIZER;
 
 /*!
  *  @method retrievePeripheralsWithIdentifiers:
@@ -112,7 +112,7 @@
  *	@return				A list of <code>CBPeripheral</code> objects.
  *
  */
-- (NSArray<CBPeripheral *> *)retrievePeripheralsWithIdentifiers:(NSArray<NSUUID *> *)identifiers API_AVAILABLE(macos(10.9), ios(7.0));
+- (NSArray<CBPeripheral *> *)retrievePeripheralsWithIdentifiers:(NSArray<NSUUID *> *)identifiers NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @method retrieveConnectedPeripheralsWithServices
@@ -124,7 +124,7 @@
  *	@return		A list of <code>CBPeripheral</code> objects.
  *
  */
-- (NSArray<CBPeripheral *> *)retrieveConnectedPeripheralsWithServices:(NSArray<CBUUID *> *)serviceUUIDs API_AVAILABLE(macos(10.9), ios(7.0));
+- (NSArray<CBPeripheral *> *)retrieveConnectedPeripheralsWithServices:(NSArray<CBUUID *> *)serviceUUIDs NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @method scanForPeripheralsWithServices:options:
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2019-07-08 19:12:01.000000000 -0500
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
  *  @const  CBCentralManagerRestoredStatePeripheralsKey
@@ -122,7 +122,7 @@
  *	@seealso	connectPeripheral:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStatePeripheralsKey API_AVAILABLE(macos(10.13), ios(7.0));
+CB_EXTERN NSString * const CBCentralManagerRestoredStatePeripheralsKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const  CBCentralManagerRestoredStateScanServicesKey
@@ -133,7 +133,7 @@
  *	@seealso	scanForPeripheralsWithServices:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStateScanServicesKey API_AVAILABLE(macos(10.13), ios(7.0));
+CB_EXTERN NSString * const CBCentralManagerRestoredStateScanServicesKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const  CBCentralManagerRestoredStateScanOptionsKey
@@ -144,6 +144,6 @@
  *	@seealso	scanForPeripheralsWithServices:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStateScanOptionsKey API_AVAILABLE(macos(10.13), ios(7.0));
+CB_EXTERN NSString * const CBCentralManagerRestoredStateScanOptionsKey NS_AVAILABLE(10_13, 7_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBCharacteristic.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCharacteristic.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBCharacteristic.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCharacteristic.h	2019-05-05 19:53:07.000000000 -0500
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
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBError.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBError.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h	2019-07-08 19:11:29.000000000 -0500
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
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBManager.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBManager.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	2019-07-08 19:11:29.000000000 -0500
@@ -35,7 +35,7 @@
 	CBManagerStateUnauthorized,
 	CBManagerStatePoweredOff,
 	CBManagerStatePoweredOn,
-} API_AVAILABLE(macos(10.13), ios(10.0));
+} NS_ENUM_AVAILABLE(10_13, 10_0);
 
 /*!
  *  @property state
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBPeer.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeer.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBPeer.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeer.h	2019-07-08 19:11:29.000000000 -0500
@@ -21,7 +21,7 @@
  *
  *  @discussion The unique, persistent identifier associated with the peer.
  */
-@property(readonly, nonatomic) NSUUID *identifier API_AVAILABLE(macos(10.13), ios(7.0));
+@property(readonly, nonatomic) NSUUID *identifier NS_AVAILABLE(10_13, 7_0);
 
 @end
 
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBPeripheral.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBPeripheral.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h	2019-07-11 10:28:12.000000000 -0500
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
@@ -165,7 +165,7 @@
  *
  *  @see		writeValue:forCharacteristic:type:
  */
-- (NSUInteger)maximumWriteValueLengthForType:(CBCharacteristicWriteType)type API_AVAILABLE(macos(10.12), ios(9.0));
+- (NSUInteger)maximumWriteValueLengthForType:(CBCharacteristicWriteType)type NS_AVAILABLE(10_12, 9_0);
 
 /*!
  *  @method writeValue:forCharacteristic:type:
@@ -248,7 +248,7 @@
  *
  *  @see				peripheral:didWriteValueForCharacteristic:error:
  */
-- (void)openL2CAPChannel:(CBL2CAPPSM)PSM API_AVAILABLE(macos(10.14), ios(11.0));
+- (void)openL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(10_14, 11_0);
 @end
 
 
@@ -270,7 +270,7 @@
  *
  *  @discussion			This method is invoked when the @link name @/link of <i>peripheral</i> changes.
  */
-- (void)peripheralDidUpdateName:(CBPeripheral *)peripheral API_AVAILABLE(macos(10.9), ios(6.0));
+- (void)peripheralDidUpdateName:(CBPeripheral *)peripheral NS_AVAILABLE(10_9, 6_0);
 
 /*!
  *  @method peripheral:didModifyServices:
@@ -282,7 +282,7 @@
  *						At this point, the designated <code>CBService</code> objects have been invalidated.
  *						Services can be re-discovered via @link discoverServices: @/link.
  */
-- (void)peripheral:(CBPeripheral *)peripheral didModifyServices:(NSArray<CBService *> *)invalidatedServices API_AVAILABLE(macos(10.9), ios(7.0));
+- (void)peripheral:(CBPeripheral *)peripheral didModifyServices:(NSArray<CBService *> *)invalidatedServices NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @method peripheralDidUpdateRSSI:error:
@@ -305,7 +305,7 @@
  *
  *  @discussion			This method returns the result of a @link readRSSI: @/link call.
  */
-- (void)peripheral:(CBPeripheral *)peripheral didReadRSSI:(NSNumber *)RSSI error:(nullable NSError *)error API_AVAILABLE(macos(10.13), ios(8.0));
+- (void)peripheral:(CBPeripheral *)peripheral didReadRSSI:(NSNumber *)RSSI error:(nullable NSError *)error NS_AVAILABLE(10_13, 8_0);
 
 /*!
  *  @method peripheral:didDiscoverServices:
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBPeripheralManager.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBPeripheralManager.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h	2019-07-08 17:05:19.000000000 -0500
@@ -37,7 +37,7 @@
 	CBPeripheralManagerAuthorizationStatusRestricted,
 	CBPeripheralManagerAuthorizationStatusDenied,
 	CBPeripheralManagerAuthorizationStatusAuthorized,		
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @enum CBPeripheralManagerState
@@ -75,7 +75,7 @@
 	CBPeripheralManagerConnectionLatencyLow = 0,
 	CBPeripheralManagerConnectionLatencyMedium,
 	CBPeripheralManagerConnectionLatencyHigh
-} API_AVAILABLE(macos(10.9), ios(6.0));
+} NS_ENUM_AVAILABLE(10_9, 6_0);
 
 @class CBCentral, CBService, CBMutableService, CBCharacteristic, CBMutableCharacteristic, CBATTRequest;
 @protocol CBPeripheralManagerDelegate;
@@ -125,7 +125,7 @@
  *
  *  @see		CBPeripheralManagerAuthorizationStatus
  */
-+ (CBPeripheralManagerAuthorizationStatus)authorizationStatus API_AVAILABLE(macos(10.9), ios(7.0));
++ (CBPeripheralManagerAuthorizationStatus)authorizationStatus NS_AVAILABLE(10_9, 7_0);
 
 - (instancetype)init;
 
@@ -158,7 +158,7 @@
  */
 - (instancetype)initWithDelegate:(nullable id<CBPeripheralManagerDelegate>)delegate
 						   queue:(nullable dispatch_queue_t)queue
-						 options:(nullable NSDictionary<NSString *, id> *)options API_AVAILABLE(macos(10.9), ios(7.0)) NS_DESIGNATED_INITIALIZER __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+						 options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE(10_9, 7_0) NS_DESIGNATED_INITIALIZER __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
 
 /*!
  *  @method startAdvertising:
@@ -284,7 +284,7 @@
  *					responsibility to handle PSM discovery on the client.
  *
  */
-- (void)publishL2CAPChannelWithEncryption:(BOOL)encryptionRequired API_AVAILABLE(macos(10.14), ios(11.0));
+- (void)publishL2CAPChannelWithEncryption:(BOOL)encryptionRequired NS_AVAILABLE(10_14, 11_0);
 
 /*!
  *  @method unpublishL2CAPChannel:
@@ -295,7 +295,7 @@
  *					using this PSM will be closed.
  *
  */
-- (void)unpublishL2CAPChannel:(CBL2CAPPSM)PSM API_AVAILABLE(macos(10.14), ios(11.0));
+- (void)unpublishL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(10_14, 11_0);
 
 @end
 
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2019-07-08 19:11:29.000000000 -0500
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
diff -ruN /tmp/33810-18733/CoreBluetooth.framework/Headers/CBUUID.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h
--- /tmp/33810-18733/CoreBluetooth.framework/Headers/CBUUID.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h	2019-05-05 19:53:07.000000000 -0500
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