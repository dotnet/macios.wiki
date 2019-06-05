#CoreBluetooth.framework

``` diff
diff -ruN /tmp/59329-18111/CoreBluetooth.framework/Headers/CBAdvertisementData.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h
--- /tmp/59329-18111/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2019-06-05 16:02:11.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2019-05-18 17:18:56.000000000 -0700
@@ -70,7 +70,7 @@
  *  @see        startAdvertising:
  *
  */
-CB_EXTERN NSString * const CBAdvertisementDataOverflowServiceUUIDsKey API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CB_EXTERN NSString * const CBAdvertisementDataOverflowServiceUUIDsKey NS_AVAILABLE(10_9, 6_0);
 
 
 /*!
@@ -80,7 +80,7 @@
  *				whether or not a peripheral is connectable in that instant.
  *
  */
-CB_EXTERN NSString * const CBAdvertisementDataIsConnectable API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CB_EXTERN NSString * const CBAdvertisementDataIsConnectable NS_AVAILABLE(10_9, 7_0);
 
 
 /*!
@@ -89,6 +89,6 @@
  *  @discussion A list of one or more <code>CBUUID</code> objects, representing <code>CBService</code> UUIDs.
  *
  */
-CB_EXTERN NSString * const CBAdvertisementDataSolicitedServiceUUIDsKey API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CB_EXTERN NSString * const CBAdvertisementDataSolicitedServiceUUIDsKey NS_AVAILABLE(10_9, 7_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59329-18111/CoreBluetooth.framework/Headers/CBCentralManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h
--- /tmp/59329-18111/CoreBluetooth.framework/Headers/CBCentralManager.h	2019-06-05 16:02:11.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h	2019-06-01 13:40:15.000000000 -0700
@@ -41,6 +41,32 @@
 	CBCentralManagerStatePoweredOn = CBManagerStatePoweredOn,
 } NS_DEPRECATED(10_7, 10_13, 5_0, 10_0, "Use CBManagerState instead");
 
+/*!
+ *  @enum CBConnectionEvent
+ *
+ *  @discussion Represents the connection state of a peer.
+ *
+ *  @constant CBConnectionEventPeerDisconnected	Peer is disconnected.
+ *  @constant CBConnectionEventPeerConnected	Peer is connected.
+ *
+ */
+typedef NS_ENUM(NSInteger, CBConnectionEvent) {
+	CBConnectionEventPeerDisconnected = 0,
+	CBConnectionEventPeerConnected	= 1,
+};
+
+/*!
+ *  @enum CBCentralManagerFeature
+ *
+ *  @discussion The set of device specific features.
+ *
+ *	@constant CBCentralManagerFeatureExtendedScanAndConnect      The hardware supports extended scans and enhanced connection creation
+ *
+ */
+typedef NS_OPTIONS(NSUInteger, CBCentralManagerFeature) {
+	CBCentralManagerFeatureExtendedScanAndConnect = 1UL << 0,
+} NS_ENUM_AVAILABLE_IOS(13_0) NS_SWIFT_NAME(CBCentralManager.Feature);
+
 @protocol CBCentralManagerDelegate;
 @class CBUUID, CBPeripheral;
 
@@ -67,7 +93,17 @@
  *  @discussion Whether or not the central is currently scanning.
  *
  */
-@property(nonatomic, assign, readonly) BOOL isScanning API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+@property(nonatomic, assign, readonly) BOOL isScanning NS_AVAILABLE(10_13, 9_0);
+
+/*!
+ *  @method supportsFeatures
+ *
+ *  @param features	One or more features you would like to check if supported.
+ *
+ *  @discussion     Returns a boolean value representing the support for the provided features.
+ *
+ */
++ (BOOL)supportsFeatures:(CBCentralManagerFeature)features NS_AVAILABLE_IOS(13_0) NS_SWIFT_NAME(supports(_:));
 
 - (instancetype)init;
 
@@ -100,7 +136,7 @@
  */
 - (instancetype)initWithDelegate:(nullable id<CBCentralManagerDelegate>)delegate
 						   queue:(nullable dispatch_queue_t)queue
-						 options:(nullable NSDictionary<NSString *, id> *)options API_AVAILABLE(mac(10.9), ios(mac(10.9))) NS_DESIGNATED_INITIALIZER;
+						 options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE(10_9, 7_0) NS_DESIGNATED_INITIALIZER;
 
 /*!
  *  @method retrievePeripheralsWithIdentifiers:
@@ -112,7 +148,7 @@
  *	@return				A list of <code>CBPeripheral</code> objects.
  *
  */
-- (NSArray<CBPeripheral *> *)retrievePeripheralsWithIdentifiers:(NSArray<NSUUID *> *)identifiers API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (NSArray<CBPeripheral *> *)retrievePeripheralsWithIdentifiers:(NSArray<NSUUID *> *)identifiers NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @method retrieveConnectedPeripheralsWithServices
@@ -124,7 +160,7 @@
  *	@return		A list of <code>CBPeripheral</code> objects.
  *
  */
-- (NSArray<CBPeripheral *> *)retrieveConnectedPeripheralsWithServices:(NSArray<CBUUID *> *)serviceUUIDs API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (NSArray<CBPeripheral *> *)retrieveConnectedPeripheralsWithServices:(NSArray<CBUUID *> *)serviceUUIDs NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @method scanForPeripheralsWithServices:options:
@@ -169,6 +205,8 @@
  *  @seealso            CBConnectPeripheralOptionNotifyOnConnectionKey
  *  @seealso            CBConnectPeripheralOptionNotifyOnDisconnectionKey
  *  @seealso            CBConnectPeripheralOptionNotifyOnNotificationKey
+ *  @seealso            CBConnectPeripheralOptionEnableTransportBridgingKey
+ *	@seealso			CBConnectPeripheralOptionRequiresANCS
  *
  */
 - (void)connectPeripheral:(CBPeripheral *)peripheral options:(nullable NSDictionary<NSString *, id> *)options;
@@ -186,6 +224,20 @@
  */
 - (void)cancelPeripheralConnection:(CBPeripheral *)peripheral;
 
+/*!
+ *  @method registerForConnectionEventsWithOptions:
+ *
+ *  @param options		A dictionary specifying connection event options.
+ *
+ *  @discussion     	Calls {@link centralManager:connectionEventDidOccur:forPeripheral:} when a connection event occurs matching any of the given options.
+ *                      Passing nil in the option parameter clears any prior registered matching options.
+ *
+ *  @see				centralManager:connectionEventDidOccur:forPeripheral:
+ *  @seealso        	CBConnectionEventMatchingOptionServiceUUIDs
+ *  @seealso            CBConnectionEventMatchingOptionPeripheralUUIDs
+ */
+- (void)registerForConnectionEventsWithOptions:(nullable NSDictionary<CBConnectionEventMatchingOption, id> *)options NS_AVAILABLE_IOS(13_0);
+
 
 @end
 
@@ -293,6 +345,29 @@
  */
 - (void)centralManager:(CBCentralManager *)central didDisconnectPeripheral:(CBPeripheral *)peripheral error:(nullable NSError *)error;
 
+/*!
+ *  @method centralManager:connectionEventDidOccur:forPeripheral:
+ *
+ *  @param central      The central manager providing this information.
+ *  @param event		The <code>CBConnectionEvent</code> that has occurred.
+ *  @param peripheral   The <code>CBPeripheral</code> that caused the event.
+ *
+ *  @discussion         This method is invoked upon the connection or disconnection of a peripheral that matches any of the options provided in {@link registerForConnectionEventsWithOptions:}.
+ *
+ */
+- (void)centralManager:(CBCentralManager *)central connectionEventDidOccur:(CBConnectionEvent)event forPeripheral:(CBPeripheral *)peripheral NS_AVAILABLE_IOS(13_0);
+
+/*!
+ *  @method centralManager:didUpdateANCSAuthorizationForPeripheral:
+ *
+ *  @param central      The central manager providing this information.
+ *  @param peripheral   The <code>CBPeripheral</code> that caused the event.
+ *
+ *  @discussion         This method is invoked when the authorization status changes for a peripheral connected with {@link connectPeripheral:} option {@link CBConnectPeripheralOptionRequiresANCS}.
+ *
+ */
+- (void)centralManager:(CBCentralManager *)central didUpdateANCSAuthorizationForPeripheral:(CBPeripheral *)peripheral NS_AVAILABLE_IOS(13_0);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59329-18111/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h
--- /tmp/59329-18111/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2019-06-05 16:02:11.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2019-06-01 13:42:44.000000000 -0700
@@ -19,7 +19,7 @@
  *  @see		initWithDelegate:queue:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerOptionShowPowerAlertKey API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CB_EXTERN NSString * const CBCentralManagerOptionShowPowerAlertKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const  CBCentralManagerOptionRestoreIdentifierKey
@@ -32,7 +32,7 @@
  *  @seealso	centralManager:willRestoreState:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerOptionRestoreIdentifierKey API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CB_EXTERN NSString * const CBCentralManagerOptionRestoreIdentifierKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const CBCentralManagerScanOptionAllowDuplicatesKey
@@ -56,7 +56,7 @@
  *  @see        scanForPeripheralsWithServices:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerScanOptionSolicitedServiceUUIDsKey API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CB_EXTERN NSString * const CBCentralManagerScanOptionSolicitedServiceUUIDsKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const CBConnectPeripheralOptionNotifyOnConnectionKey
@@ -70,7 +70,7 @@
  *  @see        connectPeripheral:
  *
  */
-CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnConnectionKey API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnConnectionKey NS_AVAILABLE(10_13, 6_0);
 
 /*!
  *  @const CBConnectPeripheralOptionNotifyOnDisconnectionKey
@@ -98,7 +98,7 @@
  *  @see        connectPeripheral:
  *
  */
-CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnNotificationKey API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnNotificationKey NS_AVAILABLE(10_13, 6_0);
 
 
 /*!
@@ -109,7 +109,27 @@
  *  @see        connectPeripheral:
  *
  */
-CB_EXTERN NSString * const CBConnectPeripheralOptionStartDelayKey API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CB_EXTERN NSString * const CBConnectPeripheralOptionStartDelayKey NS_AVAILABLE(10_13, 6_0);
+
+/*!
+ *  @const CBConnectPeripheralOptionEnableTransportBridgingKey
+ *
+ *  @discussion An NSNumber (Boolean) indicating that the system will bring up classic transport profiles when low energy transport for peripheral is connected.
+ *
+ *  @see        connectPeripheral:
+ *
+ */
+CB_EXTERN NSString * const CBConnectPeripheralOptionEnableTransportBridgingKey NS_AVAILABLE_IOS(13_0);
+
+/*!
+ *  @const CBConnectPeripheralOptionRequiresANCS
+ *
+ *  @discussion An NSNumber (Boolean) indicating that the ANCS (Apple Notification Center Service) is required for the peripheral is connected.
+ *
+ *  @see        connectPeripheral:
+ *
+ */
+CB_EXTERN NSString * const CBConnectPeripheralOptionRequiresANCS NS_AVAILABLE_IOS(13_0);
 
 /*!
  *  @const  CBCentralManagerRestoredStatePeripheralsKey
@@ -122,7 +142,7 @@
  *	@seealso	connectPeripheral:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStatePeripheralsKey API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CB_EXTERN NSString * const CBCentralManagerRestoredStatePeripheralsKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const  CBCentralManagerRestoredStateScanServicesKey
@@ -133,7 +153,7 @@
  *	@seealso	scanForPeripheralsWithServices:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStateScanServicesKey API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CB_EXTERN NSString * const CBCentralManagerRestoredStateScanServicesKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const  CBCentralManagerRestoredStateScanOptionsKey
@@ -144,6 +164,34 @@
  *	@seealso	scanForPeripheralsWithServices:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStateScanOptionsKey API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CB_EXTERN NSString * const CBCentralManagerRestoredStateScanOptionsKey NS_AVAILABLE(10_13, 7_0);
+
+
+typedef NSString * CBConnectionEventMatchingOption NS_TYPED_ENUM;
+
+/*!
+ *  @const  CBConnectionEventMatchingOptionServiceUUIDs
+ *
+ *  @discussion An NSArray of <code>CBUUID</code> objects respresenting service UUIDs. A connected peer with any matching service UUIDs will result
+ *         		in a call to {@link centralManager:connectionEventDidOccur:}.
+ *              A maximum of 4 services can be registered.
+ *
+ *  @see		centralManager:connectionEventDidOccur:forPeripheral:
+ *	@seealso	registerForConnectionEventsWithOptions:
+ *
+ */
+CB_EXTERN CBConnectionEventMatchingOption const CBConnectionEventMatchingOptionServiceUUIDs NS_AVAILABLE_IOS(13_0);
+
+/*!
+ *  @const  CBConnectionEventMatchingOptionPeripheralUUIDs
+ *
+ *  @discussion An NSArray of <code>NSUUID</code> objects respresenting <i>peripheral</i> identifiers. A connected peer with any matching identifier(s) will result
+ *         		in a call to {@link centralManager:connectionEventDidOccur:}.
+ *
+ *  @see		centralManager:connectionEventDidOccur:forPeripheral:
+ *	@seealso	registerForConnectionEventsWithOptions:
+ *
+ */
+CB_EXTERN CBConnectionEventMatchingOption const CBConnectionEventMatchingOptionPeripheralUUIDs NS_AVAILABLE_IOS(13_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59329-18111/CoreBluetooth.framework/Headers/CBCharacteristic.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCharacteristic.h
--- /tmp/59329-18111/CoreBluetooth.framework/Headers/CBCharacteristic.h	2019-06-05 16:02:11.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCharacteristic.h	2019-06-01 22:38:17.000000000 -0700
@@ -159,7 +159,7 @@
  *
  *  @discussion For notifying characteristics, the set of currently subscribed centrals.
  */
-@property(retain, readonly, nullable) NSArray<CBCentral *> *subscribedCentrals API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+@property(retain, readonly, nullable) NSArray<CBCentral *> *subscribedCentrals NS_AVAILABLE(10_9, 7_0);
 
 @property(assign, readwrite, nonatomic) CBCharacteristicProperties properties;
 @property(retain, readwrite, nullable) NSData *value;
diff -ruN /tmp/59329-18111/CoreBluetooth.framework/Headers/CBManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h
--- /tmp/59329-18111/CoreBluetooth.framework/Headers/CBManager.h	2019-06-05 16:02:11.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	2019-05-18 17:18:56.000000000 -0700
@@ -27,6 +27,7 @@
  *  @constant CBManagerStatePoweredOff    Bluetooth is currently powered off.
  *  @constant CBManagerStatePoweredOn     Bluetooth is currently powered on and available to use.
  *
+ *	@seealso  authorization
  */
 typedef NS_ENUM(NSInteger, CBManagerState) {
 	CBManagerStateUnknown = 0,
@@ -46,4 +47,34 @@
  */
 @property(nonatomic, assign, readonly) CBManagerState state;
 
+/*!
+ *  @enum CBManagerAuthorization
+ *
+ *  @discussion Represents the current authorization state of a CBManager.
+ *
+ *  @constant CBManagerAuthorizationStatusNotDetermined			User has not yet made a choice with regards to this application.
+ *  @constant CBManagerAuthorizationStatusRestricted			This application is not authorized to use bluetooth. The user cannot change this application’s status,
+ * 																possibly due to active restrictions such as parental controls being in place.
+ *  @constant CBManagerAuthorizationStatusDenied				User has explicitly denied this application from using bluetooth.
+ *  @constant CBManagerAuthorizationStatusAuthorizedWhileInUse	User has authorized this application to use bluetooth while the application is in use.
+ *  @constant CBManagerAuthorizationStatusAuthorizedAlways		User has authorized this application to use bluetooth always.
+ *
+ */
+typedef NS_ENUM(NSInteger, CBManagerAuthorization) {
+	CBManagerAuthorizationNotDetermined = 0,
+	CBManagerAuthorizationRestricted,
+	CBManagerAuthorizationDenied,
+	CBManagerAuthorizationAllowedWhileInUse,
+	CBManagerAuthorizationAllowedAlways
+} NS_ENUM_AVAILABLE(10_15, 13_0);
+
+/*!
+ *  @property authorization
+ *
+ *  @discussion The current authorization of the manager, initially set to <code>CBManagerAuthorizationNotDetermined</code>.
+ *				Updates are provided by required delegate method {@link managerDidUpdateState:}.
+ *  @seealso	state
+ */
+@property(nonatomic, assign, readonly) CBManagerAuthorization authorization;
+
 @end
diff -ruN /tmp/59329-18111/CoreBluetooth.framework/Headers/CBPeer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeer.h
--- /tmp/59329-18111/CoreBluetooth.framework/Headers/CBPeer.h	2019-06-05 16:02:11.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeer.h	2019-05-18 17:18:56.000000000 -0700
@@ -21,7 +21,7 @@
  *
  *  @discussion The unique, persistent identifier associated with the peer.
  */
-@property(readonly, nonatomic) NSUUID *identifier API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+@property(readonly, nonatomic) NSUUID *identifier NS_AVAILABLE(10_13, 7_0);
 
 @end
 
diff -ruN /tmp/59329-18111/CoreBluetooth.framework/Headers/CBPeripheral.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h
--- /tmp/59329-18111/CoreBluetooth.framework/Headers/CBPeripheral.h	2019-06-05 16:02:11.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h	2019-06-01 22:40:05.000000000 -0700
@@ -29,8 +29,8 @@
 	CBPeripheralStateDisconnected = 0,
 	CBPeripheralStateConnecting,
 	CBPeripheralStateConnected,
-	CBPeripheralStateDisconnecting API_AVAILABLE(mac(10.13), ios(mac(10.13))),
-} API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+	CBPeripheralStateDisconnecting NS_AVAILABLE(10_13, 9_0),
+} NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @enum CBCharacteristicWriteType
@@ -94,11 +94,20 @@
 /*!
  *  @property canSendWriteWithoutResponse
  *
- *  @discussion YES if the remote device has space to send a write without response.  If this value is NO,
+ *  @discussion YES if the remote device has space to send a write without response. If this value is NO,
  *				the value will be set to YES after the current writes have been flushed, and
  *				<link>peripheralIsReadyToSendWriteWithoutResponse:</link> will be called.
  */
-@property(readonly) BOOL canSendWriteWithoutResponse;
+@property(readonly) BOOL canSendWriteWithoutResponse NS_AVAILABLE(10_13, 11_0);
+
+/*!
+ *  @property ancsAuthorized
+ *
+ *  @discussion YES if the remote device has been authorized to receive data over ANCS (Apple Notification Service Center) protocol.  If this value is NO,
+ *                the value will be set to YES after a user authorization occurs and
+ *                <link>didUpdateANCSAuthorizationForPeripheral:</link> will be called.
+ */
+@property(readonly) BOOL ancsAuthorized NS_AVAILABLE_IOS(13_0);
 
 /*!
  *  @method readRSSI
@@ -165,7 +174,7 @@
  *
  *  @see		writeValue:forCharacteristic:type:
  */
-- (NSUInteger)maximumWriteValueLengthForType:(CBCharacteristicWriteType)type API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+- (NSUInteger)maximumWriteValueLengthForType:(CBCharacteristicWriteType)type NS_AVAILABLE(10_12, 9_0);
 
 /*!
  *  @method writeValue:forCharacteristic:type:
@@ -248,7 +257,7 @@
  *
  *  @see				peripheral:didWriteValueForCharacteristic:error:
  */
-- (void)openL2CAPChannel:(CBL2CAPPSM)PSM API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+- (void)openL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(10_14, 11_0);
 @end
 
 
@@ -270,7 +279,7 @@
  *
  *  @discussion			This method is invoked when the @link name @/link of <i>peripheral</i> changes.
  */
-- (void)peripheralDidUpdateName:(CBPeripheral *)peripheral API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)peripheralDidUpdateName:(CBPeripheral *)peripheral NS_AVAILABLE(10_9, 6_0);
 
 /*!
  *  @method peripheral:didModifyServices:
@@ -282,7 +291,7 @@
  *						At this point, the designated <code>CBService</code> objects have been invalidated.
  *						Services can be re-discovered via @link discoverServices: @/link.
  */
-- (void)peripheral:(CBPeripheral *)peripheral didModifyServices:(NSArray<CBService *> *)invalidatedServices API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)peripheral:(CBPeripheral *)peripheral didModifyServices:(NSArray<CBService *> *)invalidatedServices NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @method peripheralDidUpdateRSSI:error:
@@ -305,7 +314,7 @@
  *
  *  @discussion			This method returns the result of a @link readRSSI: @/link call.
  */
-- (void)peripheral:(CBPeripheral *)peripheral didReadRSSI:(NSNumber *)RSSI error:(nullable NSError *)error API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+- (void)peripheral:(CBPeripheral *)peripheral didReadRSSI:(NSNumber *)RSSI error:(nullable NSError *)error NS_AVAILABLE(10_13, 8_0);
 
 /*!
  *  @method peripheral:didDiscoverServices:
diff -ruN /tmp/59329-18111/CoreBluetooth.framework/Headers/CBPeripheralManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h
--- /tmp/59329-18111/CoreBluetooth.framework/Headers/CBPeripheralManager.h	2019-06-05 16:02:11.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h	2019-06-01 22:38:17.000000000 -0700
@@ -37,7 +37,7 @@
 	CBPeripheralManagerAuthorizationStatusRestricted,
 	CBPeripheralManagerAuthorizationStatusDenied,
 	CBPeripheralManagerAuthorizationStatusAuthorized,		
-} NS_ENUM_AVAILABLE(10_9, 7_0);
+} NS_DEPRECATED(10_9, 10_15, 7_0, 13_0, "Use CBManagerAuthorization instead");
 
 /*!
  *  @enum CBPeripheralManagerState
@@ -125,7 +125,8 @@
  *
  *  @see		CBPeripheralManagerAuthorizationStatus
  */
-+ (CBPeripheralManagerAuthorizationStatus)authorizationStatus API_AVAILABLE(mac(10.9), ios(mac(10.9)));
++ (CBPeripheralManagerAuthorizationStatus)authorizationStatus NS_DEPRECATED(10_9, 10_15, 7_0, 13_0, "Use CBManagerAuthorization instead");
+
 
 - (instancetype)init;
 
@@ -158,7 +159,7 @@
  */
 - (instancetype)initWithDelegate:(nullable id<CBPeripheralManagerDelegate>)delegate
 						   queue:(nullable dispatch_queue_t)queue
-						 options:(nullable NSDictionary<NSString *, id> *)options API_AVAILABLE(mac(10.9), ios(mac(10.9))) NS_DESIGNATED_INITIALIZER __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+						 options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE(10_9, 7_0) NS_DESIGNATED_INITIALIZER __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
 
 /*!
  *  @method startAdvertising:
@@ -284,7 +285,7 @@
  *					responsibility to handle PSM discovery on the client.
  *
  */
-- (void)publishL2CAPChannelWithEncryption:(BOOL)encryptionRequired API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+- (void)publishL2CAPChannelWithEncryption:(BOOL)encryptionRequired NS_AVAILABLE(10_14, 11_0);
 
 /*!
  *  @method unpublishL2CAPChannel:
@@ -295,7 +296,7 @@
  *					using this PSM will be closed.
  *
  */
-- (void)unpublishL2CAPChannel:(CBL2CAPPSM)PSM API_AVAILABLE(mac(10.14), ios(mac(10.14)));
+- (void)unpublishL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(10_14, 11_0);
 
 @end
 
@@ -477,6 +478,7 @@
  *
  */
 - (void)peripheralManager:(CBPeripheralManager *)peripheral didOpenL2CAPChannel:(nullable CBL2CAPChannel *)channel error:(nullable NSError *)error;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59329-18111/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h
--- /tmp/59329-18111/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2019-06-05 16:02:11.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2019-05-18 17:18:55.000000000 -0700
@@ -19,7 +19,7 @@
  *  @see		initWithDelegate:queue:options:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerOptionShowPowerAlertKey API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CB_EXTERN NSString * const CBPeripheralManagerOptionShowPowerAlertKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const  CBPeripheralManagerOptionRestoreIdentifierKey
@@ -32,7 +32,7 @@
  *  @seealso	centralManager:willRestoreState:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerOptionRestoreIdentifierKey API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CB_EXTERN NSString * const CBPeripheralManagerOptionRestoreIdentifierKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const  CBPeripheralManagerRestoredStateServicesKey
@@ -45,7 +45,7 @@
  *  @seealso	addService:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerRestoredStateServicesKey API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CB_EXTERN NSString * const CBPeripheralManagerRestoredStateServicesKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const  CBPeripheralManagerRestoredStateAdvertisementDataKey
@@ -56,6 +56,6 @@
  *  @seealso	startAdvertising:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerRestoredStateAdvertisementDataKey API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+CB_EXTERN NSString * const CBPeripheralManagerRestoredStateAdvertisementDataKey NS_AVAILABLE(10_9, 7_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59329-18111/CoreBluetooth.framework/Headers/CBUUID.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h
--- /tmp/59329-18111/CoreBluetooth.framework/Headers/CBUUID.h	2019-06-05 16:02:11.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h	2019-06-01 22:38:17.000000000 -0700
@@ -65,7 +65,7 @@
  *				containing this characteristic.  Servers can publish this characteristic with the UUID
  *				ABDD3056-28FA-441D-A470-55A75A52553A
  */
-CB_EXTERN NSString * const CBUUIDL2CAPPSMCharacteristicString API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+CB_EXTERN NSString * const CBUUIDL2CAPPSMCharacteristicString NS_AVAILABLE(10_13, 11_0);
 
 /*!
  * @class CBUUID
@@ -94,7 +94,7 @@
  *      The UUID as NSString.
  *
  */
-@property(nonatomic, readonly) NSString *UUIDString API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+@property(nonatomic, readonly) NSString *UUIDString NS_AVAILABLE(10_10, 7_1);
 
 /*!
  * @method UUIDWithString:
@@ -131,7 +131,7 @@
  *      Creates a CBUUID with an NSUUID.
  *
  */
-+ (CBUUID *)UUIDWithNSUUID:(NSUUID *)theUUID API_AVAILABLE(mac(10.9), ios(mac(10.9)));
++ (CBUUID *)UUIDWithNSUUID:(NSUUID *)theUUID NS_AVAILABLE(10_9, 7_0);
 
 @end
 

```