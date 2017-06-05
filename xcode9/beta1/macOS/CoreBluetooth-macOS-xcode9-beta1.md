#CoreBluetooth.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBATTRequest.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBATTRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBATTRequest.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBATTRequest.h	2017-05-10 22:35:10.000000000 -0400
@@ -7,6 +7,10 @@
  *	@copyright 2012 Apple, Inc. All rights reserved.
  */
 
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
+
 #import <CoreBluetooth/CBDefines.h>
 
 #import <Foundation/Foundation.h>
@@ -23,16 +27,8 @@
  */
 NS_CLASS_AVAILABLE(10_9, 6_0)
 CB_EXTERN_CLASS @interface CBATTRequest : NSObject
-{
-@private
-    CBCentral			*_central;
-    CBCharacteristic	*_characteristic;
-    NSUInteger			_offset;
-    NSData				*_value;
-    
-	NSNumber	*_transactionID;
-	BOOL		_ignoreResponse;
-}
+
+- (instancetype)init NS_UNAVAILABLE;
 
 /*!
  *  @property central
@@ -40,7 +36,7 @@
  *  @discussion The central that originated the request.
  *
  */
-@property(readonly, retain, nonatomic) CBCentral *central;
+@property(readonly, nonatomic) CBCentral *central;
 
 /*!
  *  @property characteristic
@@ -48,7 +44,7 @@
  *  @discussion The characteristic whose value will be read or written.
  *
  */
-@property(readonly, retain, nonatomic) CBCharacteristic *characteristic;
+@property(readonly, nonatomic) CBCharacteristic *characteristic;
 
 /*!
  *  @property offset
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2017-05-10 22:35:10.000000000 -0400
@@ -5,6 +5,10 @@
  *	@copyright 2012 Apple, Inc. All rights reserved.
  */
 
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
+
 #import <CoreBluetooth/CBDefines.h>
 #import <Foundation/Foundation.h>
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAttribute.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAttribute.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAttribute.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAttribute.h	2017-05-10 22:35:10.000000000 -0400
@@ -0,0 +1,34 @@
+/*
+ *	@file CBAttribute.h
+ *	@framework CoreBluetooth
+ *
+ *	@copyright 2014 Apple, Inc. All rights reserved.
+ */
+
+#import <CoreBluetooth/CBDefines.h>
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class CBUUID;
+@class CBPeripheral, CBCentral;
+@class CBService, CBCharacteristic, CBDescriptor;
+
+NS_CLASS_AVAILABLE(10_13, 8_0)
+CB_EXTERN_CLASS @interface CBAttribute : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ * @property UUID
+ *
+ * @discussion
+ *      The Bluetooth UUID of the attribute.
+ *
+ */
+@property(readonly, nonatomic) CBUUID *UUID;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentral.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentral.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentral.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentral.h	2017-05-10 22:35:10.000000000 -0400
@@ -7,7 +7,13 @@
  *	@copyright 2012 Apple, Inc. All rights reserved.
  */
 
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
+
 #import <CoreBluetooth/CBDefines.h>
+#import <CoreBluetooth/CBPeer.h>
+
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -19,40 +25,17 @@
  *
  */
 NS_CLASS_AVAILABLE(10_9, 6_0)
-CB_EXTERN_CLASS @interface CBCentral : NSObject <NSCopying>
-{
-@private
-	CFUUIDRef	_UUID;
-	NSUUID		*_identifier;
-	NSUInteger	_maximumUpdateValueLength;
-}
-
-/*!
- *  @property	UUID
- *
- *  @discussion The UUID of the central. This UUID can be used to retrieve the equivalent @link CBPeripheral @/link object via @link retrievePeripherals: @/link.
- *
- *	@deprecated Use the {@link identifier} property instead.
- */
-@property(readonly, nonatomic) CFUUIDRef UUID NS_DEPRECATED(10_7, 10_9, 5_0, 7_0);
-
-/*!
- *  @property	identifier
- *
- *  @discussion	The unique identifier associated with the central. This identifier can be used to retrieve the equivalent @link CBPeripheral @/link object
- *				via @link retrievePeripheralsWithIdentifiers: @/link.
- */
-@property(readonly, nonatomic) NSUUID *identifier;
+CB_EXTERN_CLASS @interface CBCentral : CBPeer
 
 /*!
  *  @property	maximumUpdateValueLength
  *
  *  @discussion	The maximum amount of data, in bytes, that can be received by the central in a single notification or indication.
- 
+ *
  *	@see		updateValue:forCharacteristic:onSubscribedCentrals:
  */
 @property(readonly, nonatomic) NSUInteger maximumUpdateValueLength;
 
 @end
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h	2017-05-24 23:50:43.000000000 -0400
@@ -7,9 +7,14 @@
  *	@copyright 2011 Apple, Inc. All rights reserved.
  */
 
-#import <CoreBluetooth/CBDefines.h>
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
+
 #import <CoreBluetooth/CBAdvertisementData.h>
 #import <CoreBluetooth/CBCentralManagerConstants.h>
+#import <CoreBluetooth/CBDefines.h>
+#import <CoreBluetooth/CBManager.h>
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -28,13 +33,13 @@
  *
  */
 typedef NS_ENUM(NSInteger, CBCentralManagerState) {
-	CBCentralManagerStateUnknown = 0,
-	CBCentralManagerStateResetting,
-	CBCentralManagerStateUnsupported,
-	CBCentralManagerStateUnauthorized,
-	CBCentralManagerStatePoweredOff,
-	CBCentralManagerStatePoweredOn,
-};
+	CBCentralManagerStateUnknown = CBManagerStateUnknown,
+	CBCentralManagerStateResetting = CBManagerStateResetting,
+	CBCentralManagerStateUnsupported = CBManagerStateUnsupported,
+	CBCentralManagerStateUnauthorized = CBManagerStateUnauthorized,
+	CBCentralManagerStatePoweredOff = CBManagerStatePoweredOff,
+	CBCentralManagerStatePoweredOn = CBManagerStatePoweredOn,
+} NS_DEPRECATED(10_7, 10_13, 5_0, 10_0, "Use CBManagerState instead");
 
 @protocol CBCentralManagerDelegate;
 @class CBUUID, CBPeripheral;
@@ -46,16 +51,7 @@
  *
  */
 NS_CLASS_AVAILABLE(10_7, 5_0)
-CB_EXTERN_CLASS @interface CBCentralManager : NSObject
-{
-@private
-	id<CBCentralManagerDelegate>	 _delegate;
-	CBCentralManagerState			 _state;
-	
-	NSMutableDictionary				*_peripherals;
-	BOOL							 _isScanning;
-	id                               _connection;
-}
+CB_EXTERN_CLASS @interface CBCentralManager : CBManager
 
 /*!
  *  @property delegate
@@ -63,16 +59,17 @@
  *  @discussion The delegate object that will receive central events.
  *
  */
-@property(assign, nonatomic, nullable) id<CBCentralManagerDelegate> delegate;
+@property(nonatomic, weak, nullable) id<CBCentralManagerDelegate> delegate;
 
 /*!
- *  @property state
+ *  @property isScanning
  *
- *  @discussion The current state of the peripheral, initially set to <code>CBCentralManagerStateUnknown</code>. Updates are provided by required
- *              delegate method {@link centralManagerDidUpdateState:}.
+ *  @discussion Whether or not the central is currently scanning.
  *
  */
-@property(readonly) CBCentralManagerState state;
+@property(nonatomic, assign, readonly) BOOL isScanning NS_AVAILABLE(10_13, 9_0);
+
+- (instancetype)init;
 
 /*!
  *  @method initWithDelegate:queue:
@@ -84,7 +81,8 @@
  *                  If <i>nil</i>, the main queue will be used.
  *
  */
-- (id)initWithDelegate:(nullable id<CBCentralManagerDelegate>)delegate queue:(nullable dispatch_queue_t)queue;
+- (instancetype)initWithDelegate:(nullable id<CBCentralManagerDelegate>)delegate
+						   queue:(nullable dispatch_queue_t)queue;
 
 /*!
  *  @method initWithDelegate:queue:options:
@@ -100,21 +98,9 @@
  *	@seealso		CBCentralManagerOptionRestoreIdentifierKey
  *
  */
-- (id)initWithDelegate:(nullable id<CBCentralManagerDelegate>)delegate queue:(nullable dispatch_queue_t)queue options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE(10_9, 7_0);
-
-/*!
- *  @method retrievePeripherals:
- *
- *  @param peripheralUUIDs  A list of <code>CFUUIDRef</code> objects.
- *
- *  @discussion             Attempts to retrieve the <code>CBPeripheral</code> object(s) that correspond to <i>peripheralUUIDs</i>.
- *
- *	@deprecated				Use {@link retrievePeripheralsWithIdentifiers:} instead.
- *
- *  @see                    centralManager:didRetrievePeripherals:
- *
- */
-- (void)retrievePeripherals:(NSArray *)peripheralUUIDs NS_DEPRECATED(10_7, 10_9, 5_0, 7_0);
+- (instancetype)initWithDelegate:(nullable id<CBCentralManagerDelegate>)delegate
+						   queue:(nullable dispatch_queue_t)queue
+						 options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE(10_9, 7_0) NS_DESIGNATED_INITIALIZER;
 
 /*!
  *  @method retrievePeripheralsWithIdentifiers:
@@ -129,19 +115,6 @@
 - (NSArray<CBPeripheral *> *)retrievePeripheralsWithIdentifiers:(NSArray<NSUUID *> *)identifiers NS_AVAILABLE(10_9, 7_0);
 
 /*!
- *  @method retrieveConnectedPeripherals
- *
- *  @discussion Retrieves all peripherals that are connected to the system. Note that this set can include peripherals which were connected by other
- *              applications, which will need to be connected locally via {@link connectPeripheral:options:} before they can be used.
- *
- *	@deprecated	Use {@link retrieveConnectedPeripheralsWithServices:} instead.
- *
- *	@see        centralManager:didRetrieveConnectedPeripherals:
- *
- */
-- (void)retrieveConnectedPeripherals NS_DEPRECATED(10_7, 10_9, 5_0, 7_0);
-
-/*!
  *  @method retrieveConnectedPeripheralsWithServices
  *
  *  @discussion Retrieves all peripherals that are connected to the system and implement any of the services listed in <i>serviceUUIDs</i>.
@@ -250,37 +223,20 @@
  *  @method centralManager:willRestoreState:
  *
  *  @param central      The central manager providing this information.
- *  @param dict            
+ *  @param dict			A dictionary containing information about <i>central</i> that was preserved by the system at the time the app was terminated.
  *
- *  @discussion
+ *  @discussion			For apps that opt-in to state preservation and restoration, this is the first method invoked when your app is relaunched into
+ *						the background to complete some Bluetooth-related task. Use this method to synchronize your app's state with the state of the
+ *						Bluetooth system.
+ *
+ *  @seealso            CBCentralManagerRestoredStatePeripheralsKey;
+ *  @seealso            CBCentralManagerRestoredStateScanServicesKey;
+ *  @seealso            CBCentralManagerRestoredStateScanOptionsKey;
  *
  */
 - (void)centralManager:(CBCentralManager *)central willRestoreState:(NSDictionary<NSString *, id> *)dict;
 
 /*!
- *  @method centralManager:didRetrievePeripherals:
- *
- *  @param central      The central manager providing this information.
- *  @param peripherals  A list of <code>CBPeripheral</code> objects.
- *
- *  @discussion         This method returns the result of a {@link retrievePeripherals} call, with the peripheral(s) that the central manager was
- *                      able to match to the provided UUID(s).
- *
- */
-- (void)centralManager:(CBCentralManager *)central didRetrievePeripherals:(NSArray<CBPeripheral *> *)peripherals;
-
-/*!
- *  @method centralManager:didRetrieveConnectedPeripherals:
- *
- *  @param central      The central manager providing this information.
- *  @param peripherals  A list of <code>CBPeripheral</code> objects representing all peripherals currently connected to the system.
- *
- *  @discussion         This method returns the result of a {@link retrieveConnectedPeripherals} call.
- *
- */
-- (void)centralManager:(CBCentralManager *)central didRetrieveConnectedPeripherals:(NSArray<CBPeripheral *> *)peripherals;
-
-/*!
  *  @method centralManager:didDiscoverPeripheral:advertisementData:RSSI:
  *
  *  @param central              The central manager providing this update.
@@ -338,4 +294,4 @@
 
 @end
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2017-05-24 23:50:43.000000000 -0400
@@ -32,7 +32,7 @@
  *  @seealso	centralManager:willRestoreState:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerOptionRestoreIdentifierKey NS_AVAILABLE(NA, 7_0);
+CB_EXTERN NSString * const CBCentralManagerOptionRestoreIdentifierKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const CBCentralManagerScanOptionAllowDuplicatesKey
@@ -70,7 +70,7 @@
  *  @see        connectPeripheral:
  *
  */
-CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnConnectionKey NS_AVAILABLE(NA, 6_0);
+CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnConnectionKey NS_AVAILABLE(10_13, 6_0);
 
 /*!
  *  @const CBConnectPeripheralOptionNotifyOnDisconnectionKey
@@ -98,7 +98,7 @@
  *  @see        connectPeripheral:
  *
  */
-CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnNotificationKey NS_AVAILABLE(NA, 6_0);
+CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnNotificationKey NS_AVAILABLE(10_13, 6_0);
 
 /*!
  *  @const  CBCentralManagerRestoredStatePeripheralsKey
@@ -111,7 +111,7 @@
  *	@seealso	connectPeripheral:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStatePeripheralsKey NS_AVAILABLE(NA, 7_0);
+CB_EXTERN NSString * const CBCentralManagerRestoredStatePeripheralsKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const  CBCentralManagerRestoredStateScanServicesKey
@@ -122,7 +122,7 @@
  *	@seealso	scanForPeripheralsWithServices:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStateScanServicesKey NS_AVAILABLE(NA, 7_0);
+CB_EXTERN NSString * const CBCentralManagerRestoredStateScanServicesKey NS_AVAILABLE(10_13, 7_0);
 
 /*!
  *  @const  CBCentralManagerRestoredStateScanOptionsKey
@@ -133,6 +133,6 @@
  *	@seealso	scanForPeripheralsWithServices:options:
  *
  */
-CB_EXTERN NSString * const CBCentralManagerRestoredStateScanOptionsKey NS_AVAILABLE(NA, 7_0);
+CB_EXTERN NSString * const CBCentralManagerRestoredStateScanOptionsKey NS_AVAILABLE(10_13, 7_0);
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCharacteristic.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCharacteristic.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCharacteristic.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCharacteristic.h	2017-05-10 22:35:10.000000000 -0400
@@ -5,14 +5,14 @@
  *	@copyright 2011 Apple, Inc. All rights reserved.
  */
 
-#import <CoreBluetooth/CBDefines.h>
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
 
-#import <Foundation/Foundation.h>
+#import <CoreBluetooth/CBAttribute.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class CBPeripheral, CBCentral, CBDescriptor;
-
 /*!
  *  @enum CBCharacteristicProperties
  *
@@ -31,7 +31,7 @@
  *	@constant CBCharacteristicPropertyIndicateEncryptionRequired	If set, only trusted devices can enable indications of the characteristic value.
  *
  */
-typedef NS_OPTIONS(NSInteger, CBCharacteristicProperties) {
+typedef NS_OPTIONS(NSUInteger, CBCharacteristicProperties) {
 	CBCharacteristicPropertyBroadcast												= 0x01,
 	CBCharacteristicPropertyRead													= 0x02,
 	CBCharacteristicPropertyWriteWithoutResponse									= 0x04,
@@ -40,14 +40,12 @@
 	CBCharacteristicPropertyIndicate												= 0x20,
 	CBCharacteristicPropertyAuthenticatedSignedWrites								= 0x40,
 	CBCharacteristicPropertyExtendedProperties										= 0x80,
-	CBCharacteristicPropertyNotifyEncryptionRequired NS_ENUM_AVAILABLE(10_9, 6_0)		= 0x100,
+	CBCharacteristicPropertyNotifyEncryptionRequired NS_ENUM_AVAILABLE(10_9, 6_0)	= 0x100,
 	CBCharacteristicPropertyIndicateEncryptionRequired NS_ENUM_AVAILABLE(10_9, 6_0)	= 0x200
 };
 
 
 
-@class CBService, CBUUID;
-
 /*!
  *  @class CBCharacteristic
  *
@@ -56,22 +54,7 @@
  *
  */
 NS_CLASS_AVAILABLE(10_7, 5_0)
-CB_EXTERN_CLASS @interface CBCharacteristic : NSObject
-{
-@protected
-	CBService					*_service;
-	CBUUID						*_UUID;
-	CBCharacteristicProperties	 _properties;
-	
-	NSData						*_value;
-	NSArray						*_descriptors;
-	BOOL						 _isBroadcasted;
-	BOOL						 _isNotifying;
-	
-	CBPeripheral				*_peripheral;
-	NSNumber					*_handle;
-	NSNumber					*_valueHandle;
-}
+CB_EXTERN_CLASS @interface CBCharacteristic : CBAttribute
 
 /*!
  * @property service
@@ -83,15 +66,6 @@
 @property(assign, readonly, nonatomic) CBService *service;
 
 /*!
- * @property UUID
- *
- *  @discussion
- *      The Bluetooth UUID of the characteristic.
- *
- */
-@property(readonly, nonatomic) CBUUID *UUID;
-
-/*!
  * @property properties
  *
  *  @discussion
@@ -125,7 +99,7 @@
  *      Whether the characteristic is currently broadcasted or not.
  *
  */
-@property(readonly) BOOL isBroadcasted;
+@property(readonly) BOOL isBroadcasted NS_DEPRECATED(10_9, 10_13, 5_0, 8_0);
 
 /*!
  * @property isNotifying
@@ -149,7 +123,7 @@
  *	@constant CBAttributePermissionsWriteEncryptionRequired		Writeable by trusted devices.
  *
  */
-typedef NS_OPTIONS(NSInteger, CBAttributePermissions) {
+typedef NS_OPTIONS(NSUInteger, CBAttributePermissions) {
 	CBAttributePermissionsReadable					= 0x01,
 	CBAttributePermissionsWriteable					= 0x02,
 	CBAttributePermissionsReadEncryptionRequired	= 0x04,
@@ -169,12 +143,7 @@
  *
  */
 NS_CLASS_AVAILABLE(10_9, 6_0)
-CB_EXTERN_CLASS @interface CBMutableCharacteristic : CBCharacteristic {
-@private
-	NSNumber *_ID;
-    CBAttributePermissions	_permissions;
-    NSMutableArray			*_subscribedCentrals;
-}
+CB_EXTERN_CLASS @interface CBMutableCharacteristic : CBCharacteristic
 
 /*!
  *	@property permissions
@@ -192,7 +161,6 @@
  */
 @property(retain, readonly, nullable) NSArray<CBCentral *> *subscribedCentrals NS_AVAILABLE(10_9, 7_0);
 
-@property(retain, readwrite, nonatomic, nullable) CBUUID *UUID;
 @property(assign, readwrite, nonatomic) CBCharacteristicProperties properties;
 @property(retain, readwrite, nullable) NSData *value;
 @property(retain, readwrite, nullable) NSArray<CBDescriptor *> *descriptors;
@@ -208,7 +176,7 @@
  *  @discussion			Returns an initialized characteristic.
  *
  */
-- (id)initWithType:(nullable CBUUID *)UUID properties:(CBCharacteristicProperties)properties value:(nullable NSData *)value permissions:(CBAttributePermissions)permissions;
+- (instancetype)initWithType:(CBUUID *)UUID properties:(CBCharacteristicProperties)properties value:(nullable NSData *)value permissions:(CBAttributePermissions)permissions NS_DESIGNATED_INITIALIZER __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBDescriptor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBDescriptor.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBDescriptor.h	2017-05-10 22:35:10.000000000 -0400
@@ -5,14 +5,14 @@
  *	@copyright 2011 Apple, Inc. All rights reserved.
  */
 
-#import <CoreBluetooth/CBDefines.h>
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
 
-#import <Foundation/Foundation.h>
+#import <CoreBluetooth/CBAttribute.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class CBCharacteristic, CBUUID;
-
 /*!
  * @class CBDescriptor
  *
@@ -21,17 +21,7 @@
  *
  */
 NS_CLASS_AVAILABLE(10_7, 5_0)
-CB_EXTERN_CLASS @interface CBDescriptor : NSObject
-{
-@protected
-	CBCharacteristic	*_characteristic;
-	CBUUID				*_UUID;
-	
-	id					 _value;
-	
-	CBPeripheral		*_peripheral;
-	NSNumber			*_handle;
-}
+CB_EXTERN_CLASS @interface CBDescriptor : CBAttribute
 
 /*!
  *  @property characteristic
@@ -43,15 +33,6 @@
 @property(assign, readonly, nonatomic) CBCharacteristic *characteristic;
 
 /*!
- *  @property UUID
- *
- *  @discussion
- *      The Bluetooth UUID of the descriptor.
- *
- */
-@property(readonly, nonatomic) CBUUID *UUID;
-
-/*!
  *  @property value
  *
  *  @discussion
@@ -75,10 +56,6 @@
  */
 NS_CLASS_AVAILABLE(10_9, 6_0)
 CB_EXTERN_CLASS @interface CBMutableDescriptor : CBDescriptor
-{
-@private
-	NSNumber *_ID;
-}
 
 /*!
  *  @method initWithType:value:
@@ -90,7 +67,7 @@
  *					once the parent service has been published.
  *
  */
-- (id)initWithType:(CBUUID *)UUID value:(nullable id)value;
+- (instancetype)initWithType:(CBUUID *)UUID value:(nullable id)value NS_DESIGNATED_INITIALIZER __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h	2017-05-10 22:35:10.000000000 -0400
@@ -7,6 +7,10 @@
  *	@copyright 2011 Apple, Inc. All rights reserved.
  */
 
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
+
 #import <CoreBluetooth/CBDefines.h>
 
 #import <Foundation/Foundation.h>
@@ -22,16 +26,19 @@
  */
 typedef NS_ENUM(NSInteger, CBError) {
 	CBErrorUnknown												= 0,
-	CBErrorInvalidParameters NS_ENUM_AVAILABLE(10_9, 6_0)			= 1,
-	CBErrorInvalidHandle NS_ENUM_AVAILABLE(10_9, 6_0)				= 2,
-	CBErrorNotConnected NS_ENUM_AVAILABLE(10_9, 6_0)				= 3,
+	CBErrorInvalidParameters NS_ENUM_AVAILABLE(10_9, 6_0)		= 1,
+	CBErrorInvalidHandle NS_ENUM_AVAILABLE(10_9, 6_0)			= 2,
+	CBErrorNotConnected NS_ENUM_AVAILABLE(10_9, 6_0)			= 3,
 	CBErrorOutOfSpace NS_ENUM_AVAILABLE(10_9, 6_0)				= 4,
 	CBErrorOperationCancelled NS_ENUM_AVAILABLE(10_9, 6_0)		= 5,
-	CBErrorConnectionTimeout NS_ENUM_AVAILABLE(10_9, 6_0)			= 6,
+	CBErrorConnectionTimeout NS_ENUM_AVAILABLE(10_9, 6_0)		= 6,
 	CBErrorPeripheralDisconnected NS_ENUM_AVAILABLE(10_9, 6_0)	= 7,
 	CBErrorUUIDNotAllowed NS_ENUM_AVAILABLE(10_9, 6_0)			= 8,
-    CBErrorAlreadyAdvertising NS_ENUM_AVAILABLE(10_9, 6_0)		= 9,
-    CBErrorMaxConnection NS_ENUM_AVAILABLE(10_11, 6_0)			= 10
+	CBErrorAlreadyAdvertising NS_ENUM_AVAILABLE(10_9, 6_0)		= 9,
+	CBErrorConnectionFailed NS_ENUM_AVAILABLE(10_13, 7_1)		= 10,
+	CBErrorConnectionLimitReached NS_ENUM_AVAILABLE(10_13, 9_0)	= 11,
+	CBErrorUnkownDevice NS_ENUM_AVAILABLE(10_13, 9_0)			= 12
+
 };
 
 CB_EXTERN NSString * const CBATTErrorDomain;
@@ -57,4 +64,4 @@
 	CBATTErrorInsufficientResources					= 0x11
 };
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBL2CAPChannel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBL2CAPChannel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBL2CAPChannel.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBL2CAPChannel.h	2017-05-10 22:35:10.000000000 -0400
@@ -0,0 +1,50 @@
+/*
+ *	@file CBL2CAPChannel.h
+ *	@framework CoreBluetooth
+ *
+ *  @discussion
+ *
+ *	@copyright 2017 Apple, Inc. All rights reserved.
+ */
+
+#import <CoreBluetooth/CBPeer.h>
+#import <Foundation/Foundation.h>
+
+typedef uint16_t CBL2CAPPSM;
+
+/*!
+ *  @class CBL2CAPChannel
+ *
+ *  @discussion A CBL2CAPChannel represents a live L2CAP connection to a remote device
+ */
+NS_CLASS_AVAILABLE(10_13, 11_0)
+CB_EXTERN_CLASS @interface CBL2CAPChannel : NSObject
+
+/*!
+ *  @property peer
+ *
+ *  @discussion The peer connected to the channel
+ */
+@property(readonly, nonatomic) CBPeer *peer;
+
+/*!
+ *  @property inputStream
+ *
+ *  @discussion An NSStream used for reading data from the remote peer
+ */
+@property(readonly, nonatomic) NSInputStream *inputStream;
+
+/*!
+ *  @property outputStream
+ *
+ *  @discussion An NSStream used for writing data to the peer
+ */
+@property(readonly, nonatomic) NSOutputStream *outputStream;
+
+/*!
+ *  @property PSM
+ *
+ *  @discussion The PSM (Protocol/Service Multiplexer) of the channel
+ */
+@property(readonly, nonatomic) CBL2CAPPSM PSM;
+@end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBManager.h	2017-05-10 22:35:10.000000000 -0400
@@ -0,0 +1,49 @@
+/*
+ *	@file CBManager.h
+ *	@framework CoreBluetooth
+ *
+ *  @discussion Entry point to the central role.
+ *
+ *	@copyright 2016 Apple, Inc. All rights reserved.
+ */
+
+#import <CoreBluetooth/CBDefines.h>
+#import <Foundation/Foundation.h>
+
+NS_CLASS_AVAILABLE(10_13, 10_0)
+CB_EXTERN_CLASS @interface CBManager : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ *  @enum CBManagerState
+ *
+ *  @discussion Represents the current state of a CBManager.
+ *
+ *  @constant CBManagerStateUnknown       State unknown, update imminent.
+ *  @constant CBManagerStateResetting     The connection with the system service was momentarily lost, update imminent.
+ *  @constant CBManagerStateUnsupported   The platform doesn't support the Bluetooth Low Energy Central/Client role.
+ *  @constant CBManagerStateUnauthorized  The application is not authorized to use the Bluetooth Low Energy role.
+ *  @constant CBManagerStatePoweredOff    Bluetooth is currently powered off.
+ *  @constant CBManagerStatePoweredOn     Bluetooth is currently powered on and available to use.
+ *
+ */
+typedef NS_ENUM(NSInteger, CBManagerState) {
+	CBManagerStateUnknown = 0,
+	CBManagerStateResetting,
+	CBManagerStateUnsupported,
+	CBManagerStateUnauthorized,
+	CBManagerStatePoweredOff,
+	CBManagerStatePoweredOn,
+} NS_ENUM_AVAILABLE(10_13, 10_0);
+
+/*!
+ *  @property state
+ *
+ *  @discussion The current state of the manager, initially set to <code>CBManagerStateUnknown</code>.
+ *				Updates are provided by required delegate method {@link managerDidUpdateState:}.
+ *
+ */
+@property(nonatomic, assign, readonly) CBManagerState state;
+
+@end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeer.h	2017-05-10 22:35:10.000000000 -0400
@@ -0,0 +1,28 @@
+/*
+ *	@file CBPeer.h
+ *	@framework CoreBluetooth
+ *
+ *	@copyright 2014 Apple, Inc. All rights reserved.
+ */
+
+#import <CoreBluetooth/CBDefines.h>
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_13, 8_0)
+CB_EXTERN_CLASS @interface CBPeer : NSObject <NSCopying>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ *  @property identifier
+ *
+ *  @discussion The unique, persistent identifier associated with the peer.
+ */
+@property(readonly, nonatomic) NSUUID *identifier NS_AVAILABLE(10_13, 7_0);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h	2016-10-13 17:23:57.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h	2017-05-24 23:22:11.000000000 -0400
@@ -7,14 +7,18 @@
  *	@copyright 2011 Apple, Inc. All rights reserved.
  */
 
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
+
 #import <CoreBluetooth/CBDefines.h>
+#import <CoreBluetooth/CBPeer.h>
+#import <CoreBluetooth/CBL2CAPChannel.h>
 
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class CBCentralManager;
-
 /*!
  *  @enum CBPeripheralState
  *
@@ -25,6 +29,7 @@
 	CBPeripheralStateDisconnected = 0,
 	CBPeripheralStateConnecting,
 	CBPeripheralStateConnected,
+	CBPeripheralStateDisconnecting NS_AVAILABLE(10_13, 9_0),
 } NS_AVAILABLE(10_9, 7_0);
 
 /*!
@@ -47,53 +52,14 @@
  *  @discussion Represents a peripheral.
  */
 NS_CLASS_AVAILABLE(10_7, 5_0)
-CB_EXTERN_CLASS @interface CBPeripheral : NSObject <NSCopying>
-{
-@private
-	id<CBPeripheralDelegate>	 _delegate;
-	
-	CFUUIDRef					 _UUID;
-	NSUUID						*_identifier;
-	
-	NSString					*_name;
-	NSNumber					*_RSSI;
-	CBPeripheralState			 _state;
-	NSMutableArray				*_services;
-	
-	CBCentralManager			*_centralManager;
-	
-    NSUInteger                  mtuLength;
-    
-	NSMutableDictionary			*_attributes;
-	BOOL						 _isPaired;
-	BOOL						 _isConnectedToSystem;
-    NSInteger                    role;
-}
+CB_EXTERN_CLASS @interface CBPeripheral : CBPeer
 
 /*!
  *  @property delegate
  *
  *  @discussion The delegate object that will receive peripheral events.
  */
-@property(assign, nonatomic, nullable) id<CBPeripheralDelegate> delegate;
-
-/*!
- *  @property UUID
- *
- *  @discussion Once a peripheral has been connected at least once by the system, it is assigned a UUID. This UUID can be stored and later provided to a
- *              <code>CBCentralManager</code> to retrieve the peripheral.
- *
- *	@deprecated Use the {@link identifier} property instead.
- */
-@property(readonly, nonatomic) CFUUIDRef UUID NS_DEPRECATED(10_7, 10_9, 5_0, 7_0);
-
-/*!
- *  @property identifier
- *
- *  @discussion The unique identifier associated with the peripheral. This identifier can be stored and later provided to a <code>CBCentralManager</code>
- *				to retrieve the peripheral.
- */
-@property(readonly, nonatomic) NSUUID *identifier;
+@property(weak, nonatomic, nullable) id<CBPeripheralDelegate> delegate;
 
 /*!
  *  @property name
@@ -106,17 +72,10 @@
  *  @property RSSI
  *
  *  @discussion The most recently read RSSI, in decibels.
- */
-@property(retain, readonly, nullable) NSNumber *RSSI;
-
-/*!
- *  @property isConnected
  *
- *  @discussion Whether or not the peripheral is currently connected.
- *              
- *	@deprecated Use the {@link state} property instead.
+ *  @deprecated Use {@link peripheral:didReadRSSI:error:} instead.
  */
-@property(readonly) BOOL isConnected NS_DEPRECATED(10_7, 10_9, 5_0, 7_0);
+@property(retain, readonly, nullable) NSNumber *RSSI NS_DEPRECATED(10_7, 10_13, 5_0, 8_0);
 
 /*!
  *  @property state
@@ -133,11 +92,20 @@
 @property(retain, readonly, nullable) NSArray<CBService *> *services;
 
 /*!
+ *  @property canSendWriteWithoutResponse
+ *
+ *  @discussion YES if the remote device has space to send a write without response.  If this value is NO,
+ *				the value will be set to YES after the current writes have been flushed, and
+ *				<link>peripheralIsReadyToSendWriteWithoutResponse:</link> will be called.
+ */
+@property(readonly) BOOL canSendWriteWithoutResponse;
+
+/*!
  *  @method readRSSI
  *
- *	@discussion While connected, retrieves the current RSSI of the link.
+ *  @discussion While connected, retrieves the current RSSI of the link.
  *
- *	@see		peripheralDidUpdateRSSI:error:
+ *  @see        peripheral:didReadRSSI:error:
  */
 - (void)readRSSI;
 
@@ -145,7 +113,7 @@
  *  @method discoverServices:
  *
  *  @param serviceUUIDs A list of <code>CBUUID</code> objects representing the service types to be discovered. If <i>nil</i>,
- *						all services will be discovered, which is considerably slower and not recommended.
+ *						all services will be discovered.
  *
  *  @discussion			Discovers available service(s) on the peripheral.
  *
@@ -170,7 +138,7 @@
  *  @method discoverCharacteristics:forService:
  *
  *  @param characteristicUUIDs	A list of <code>CBUUID</code> objects representing the characteristic types to be discovered. If <i>nil</i>,
- *								all characteristics of <i>service</i> will be discovered, which is considerably slower and not recommended.
+ *								all characteristics of <i>service</i> will be discovered.
  *  @param service				A GATT service.
  *
  *  @discussion					Discovers the specified characteristic(s) of <i>service</i>.
@@ -206,10 +174,15 @@
  *  @param characteristic	The characteristic whose characteristic value will be written.
  *  @param type				The type of write to be executed.
  *
- *  @discussion				Writes <i>value</i> to <i>characteristic</i>'s characteristic value. If the <code>CBCharacteristicWriteWithResponse</code>
- *							type is specified, {@link peripheral:didWriteValueForCharacteristic:error:} is called with the result of the write request.
+ *  @discussion				Writes <i>value</i> to <i>characteristic</i>'s characteristic value.
+ *							If the <code>CBCharacteristicWriteWithResponse</code> type is specified, {@link peripheral:didWriteValueForCharacteristic:error:}
+ *							is called with the result of the write request.
+ *							If the <code>CBCharacteristicWriteWithoutResponse</code> type is specified, and canSendWriteWithoutResponse is false, the delivery
+ * 							of the data is best-effort and may not be guaranteed.
  *
  *  @see					peripheral:didWriteValueForCharacteristic:error:
+ *  @see					peripheralIsReadyToSendWriteWithoutResponse:
+ *	@see					canSendWriteWithoutResponse
  *	@see					CBCharacteristicWriteType
  */
 - (void)writeValue:(NSData *)data forCharacteristic:(CBCharacteristic *)characteristic type:(CBCharacteristicWriteType)type;
@@ -266,6 +239,16 @@
  */
 - (void)writeValue:(NSData *)data forDescriptor:(CBDescriptor *)descriptor;
 
+/*!
+ *  @method openL2CAPChannel:
+ *
+ *  @param PSM			The PSM of the channel to open
+ *
+ *  @discussion			Attempt to open an L2CAP channel to the peripheral using the supplied PSM.  
+ *
+ *  @see				peripheral:didWriteValueForCharacteristic:error:
+ */
+- (void)openL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(NA, 11_0);
 @end
 
 
@@ -290,22 +273,10 @@
 - (void)peripheralDidUpdateName:(CBPeripheral *)peripheral NS_AVAILABLE(10_9, 6_0);
 
 /*!
- *  @method peripheralDidInvalidateServices:
- *
- *  @param peripheral	The peripheral providing this update.
- *
- *  @discussion			This method is invoked when the @link services @/link of <i>peripheral</i> have been changed. At this point, 
- *						all existing <code>CBService</code> objects are invalidated. Services can be re-discovered via @link discoverServices: @/link.
- *
- *	@deprecated			Use {@link peripheral:didInvalidateServices:} instead.
- */
-- (void)peripheralDidInvalidateServices:(CBPeripheral *)peripheral NS_DEPRECATED(NA, NA, 6_0, 7_0);
-
-/*!
  *  @method peripheral:didModifyServices:
  *
- *  @param peripheral	The peripheral providing this update.
- *  @param services		The services that have been invalidated
+ *  @param peripheral			The peripheral providing this update.
+ *  @param invalidatedServices	The services that have been invalidated
  *
  *  @discussion			This method is invoked when the @link services @/link of <i>peripheral</i> have been changed.
  *						At this point, the designated <code>CBService</code> objects have been invalidated.
@@ -320,8 +291,21 @@
  *	@param error		If an error occurred, the cause of the failure.
  *
  *  @discussion			This method returns the result of a @link readRSSI: @/link call.
+ *
+ *  @deprecated			Use {@link peripheral:didReadRSSI:error:} instead.
+ */
+- (void)peripheralDidUpdateRSSI:(CBPeripheral *)peripheral error:(nullable NSError *)error NS_DEPRECATED(10_7, 10_13, 5_0, 8_0);
+
+/*!
+ *  @method peripheral:didReadRSSI:error:
+ *
+ *  @param peripheral	The peripheral providing this update.
+ *  @param RSSI			The current RSSI of the link.
+ *  @param error		If an error occurred, the cause of the failure.
+ *
+ *  @discussion			This method returns the result of a @link readRSSI: @/link call.
  */
-- (void)peripheralDidUpdateRSSI:(CBPeripheral *)peripheral error:(nullable NSError *)error;
+- (void)peripheral:(CBPeripheral *)peripheral didReadRSSI:(NSNumber *)RSSI error:(nullable NSError *)error NS_AVAILABLE(10_13, 8_0);
 
 /*!
  *  @method peripheral:didDiscoverServices:
@@ -426,6 +410,29 @@
  */
 - (void)peripheral:(CBPeripheral *)peripheral didWriteValueForDescriptor:(CBDescriptor *)descriptor error:(nullable NSError *)error;
 
+/*!
+ *  @method peripheralIsReadyToSendWriteWithoutResponse:
+ *
+ *  @param peripheral   The peripheral providing this update.
+ *
+ *  @discussion         This method is invoked after a failed call to @link writeValue:forCharacteristic:type: @/link, when <i>peripheral</i> is again
+ *                      ready to send characteristic value updates.
+ *
+ */
+- (void)peripheralIsReadyToSendWriteWithoutResponse:(CBPeripheral *)peripheral;
+
+/*!
+ *  @method peripheral:didOpenL2CAPChannel:error:
+ *
+ *  @param peripheral		The peripheral providing this information.
+ *  @param channel			A <code>CBL2CAPChannel</code> object.
+ *	@param error			If an error occurred, the cause of the failure.
+ *
+ *  @discussion				This method returns the result of a @link openL2CAPChannel: @link call.
+ */
+- (void)peripheral:(CBPeripheral *)peripheral didOpenL2CAPChannel:(nullable CBL2CAPChannel *)channel error:(nullable NSError *)error;
+
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h	2017-05-10 22:35:10.000000000 -0400
@@ -7,30 +7,37 @@
  *	@copyright 2012 Apple, Inc. All rights reserved.
  */
 
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
+
+#import <Foundation/Foundation.h>
 #import <CoreBluetooth/CBDefines.h>
 #import <CoreBluetooth/CBError.h>
+#import <CoreBluetooth/CBManager.h>
+#import <CoreBluetooth/CBL2CAPChannel.h>
+
 #import <CoreBluetooth/CBPeripheralManagerConstants.h>
-#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
- *  @enum CBPeripheralAuthorizationStatus
+ *  @enum CBPeripheralManagerAuthorizationStatus
  *
  *  @discussion Represents the current state of a CBPeripheralManager.
  *
- *  @constant CBPeripheralAuthorizationStatusNotDetermined	User has not yet made a choice with regards to this application.
- *  @constant CBPeripheralAuthorizationStatusRestricted		This application is not authorized to share data while backgrounded. The user cannot change this application’s status, possibly due to active restrictions such as parental controls being in place.
- *  @constant CBPeripheralAuthorizationStatusDenied			User has explicitly denied this application from sharing data while backgrounded.
- *  @constant CBPeripheralAuthorizationStatusAuthorized		User has authorized this application to share data while backgrounded.
+ *  @constant CBPeripheralManagerAuthorizationStatusNotDetermined	User has not yet made a choice with regards to this application.
+ *  @constant CBPeripheralManagerAuthorizationStatusRestricted		This application is not authorized to share data while backgrounded. The user cannot change this application’s status, possibly due to active restrictions such as parental controls being in place.
+ *  @constant CBPeripheralManagerAuthorizationStatusDenied			User has explicitly denied this application from sharing data while backgrounded.
+ *  @constant CBPeripheralManagerAuthorizationStatusAuthorized		User has authorized this application to share data while backgrounded.
  *
  */
-typedef NS_ENUM(NSInteger, CBPeripheralAuthorizationStatus) {
-	CBPeripheralAuthorizationStatusNotDetermined = 0,
-	CBPeripheralAuthorizationStatusRestricted,
-	CBPeripheralAuthorizationStatusDenied,
-	CBPeripheralAuthorizationStatusAuthorized,		
-	} NS_ENUM_AVAILABLE(10_9, 6_0);
+typedef NS_ENUM(NSInteger, CBPeripheralManagerAuthorizationStatus) {
+	CBPeripheralManagerAuthorizationStatusNotDetermined = 0,
+	CBPeripheralManagerAuthorizationStatusRestricted,
+	CBPeripheralManagerAuthorizationStatusDenied,
+	CBPeripheralManagerAuthorizationStatusAuthorized,		
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @enum CBPeripheralManagerState
@@ -46,13 +53,13 @@
  *
  */
 typedef NS_ENUM(NSInteger, CBPeripheralManagerState) {
-	CBPeripheralManagerStateUnknown = 0,
-	CBPeripheralManagerStateResetting,
-	CBPeripheralManagerStateUnsupported,
-	CBPeripheralManagerStateUnauthorized,
-	CBPeripheralManagerStatePoweredOff,
-	CBPeripheralManagerStatePoweredOn,
-} NS_ENUM_AVAILABLE(10_9, 6_0);
+	CBPeripheralManagerStateUnknown = CBManagerStateUnknown,
+	CBPeripheralManagerStateResetting = CBManagerStateResetting,
+	CBPeripheralManagerStateUnsupported = CBManagerStateUnsupported,
+	CBPeripheralManagerStateUnauthorized = CBManagerStateUnauthorized,
+	CBPeripheralManagerStatePoweredOff = CBManagerStatePoweredOff,
+	CBPeripheralManagerStatePoweredOn = CBManagerStatePoweredOn,
+} NS_DEPRECATED(10_9, 10_13, 6_0, 10_0, "Use CBManagerState instead");
 
 /*!
  *  @enum CBPeripheralManagerConnectionLatency
@@ -70,7 +77,6 @@
 	CBPeripheralManagerConnectionLatencyHigh
 } NS_ENUM_AVAILABLE(10_9, 6_0);
 
-
 @class CBCentral, CBService, CBMutableService, CBCharacteristic, CBMutableCharacteristic, CBATTRequest;
 @protocol CBPeripheralManagerDelegate;
 
@@ -91,23 +97,7 @@
  *
  */
 NS_CLASS_AVAILABLE(10_9, 6_0)
-CB_EXTERN_CLASS @interface CBPeripheralManager : NSObject
-{
-@private
-	id<CBPeripheralManagerDelegate>	_delegate;
-	id                              _connection;
-	
-	CBPeripheralManagerState		_state;
-	BOOL							_advertising;
-	NSMutableDictionary				*_centrals;
-	
-	NSMutableArray					*_services;
-	NSMutableDictionary				*_characteristicIDs;
-    
-    NSLock							*_updateLock;
-    BOOL							_readyForUpdates;
-    BOOL							_waitingForReady;
-}
+CB_EXTERN_CLASS @interface CBPeripheralManager : CBManager
 
 /*!
  *  @property delegate
@@ -115,16 +105,7 @@
  *  @discussion The delegate object that will receive peripheral events.
  *
  */
-@property(assign, nonatomic, nullable) id<CBPeripheralManagerDelegate> delegate;
-
-/*!
- *  @property state
- *
- *  @discussion The current state of the peripheral, initially set to <code>CBPeripheralManagerStateUnknown</code>. Updates are provided by required
- *              delegate method @link peripheralManagerDidUpdateState: @/link.
- *
- */
-@property(readonly) CBPeripheralManagerState state;
+@property(nonatomic, weak, nullable) id<CBPeripheralManagerDelegate> delegate;
 
 /*!
  *  @property isAdvertising
@@ -132,7 +113,7 @@
  *  @discussion Whether or not the peripheral is currently advertising data.
  *
  */
-@property(readonly) BOOL isAdvertising;
+@property(nonatomic, assign, readonly) BOOL isAdvertising;
 
 /*!
  *  @method authorizationStatus
@@ -140,11 +121,13 @@
  *  @discussion	This method does not prompt the user for access. You can use it to detect restricted access and simply hide UI instead of
  *				prompting for access.
  *
- *  @return		The current authorization status for sharing data while backgrounded. For the constants returned, see {@link CBPeripheralAuthorizationStatus}.
+ *  @return		The current authorization status for sharing data while backgrounded. For the constants returned, see {@link CBPeripheralManagerAuthorizationStatus}.
  *
- *  @see		CBPeripheralAuthorizationStatus
+ *  @see		CBPeripheralManagerAuthorizationStatus
  */
-+ (CBPeripheralAuthorizationStatus)authorizationStatus NS_AVAILABLE(NA, 7_0);
++ (CBPeripheralManagerAuthorizationStatus)authorizationStatus NS_AVAILABLE(10_9, 7_0);
+
+- (instancetype)init;
 
 /*!
  *  @method initWithDelegate:queue:
@@ -156,7 +139,8 @@
  *                  If <i>nil</i>, the main queue will be used.
  *
  */
-- (id)initWithDelegate:(nullable id<CBPeripheralManagerDelegate>)delegate queue:(nullable dispatch_queue_t)queue;
+- (instancetype)initWithDelegate:(nullable id<CBPeripheralManagerDelegate>)delegate
+						   queue:(nullable dispatch_queue_t)queue __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
 
 /*!
  *  @method initWithDelegate:queue:options:
@@ -172,7 +156,9 @@
  *	@seealso		CBPeripheralManagerOptionRestoreIdentifierKey
  *
  */
-- (id)initWithDelegate:(nullable id<CBPeripheralManagerDelegate>)delegate queue:(nullable dispatch_queue_t)queue options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE(10_9, 7_0);
+- (instancetype)initWithDelegate:(nullable id<CBPeripheralManagerDelegate>)delegate
+						   queue:(nullable dispatch_queue_t)queue
+						 options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE(10_9, 7_0) NS_DESIGNATED_INITIALIZER __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
 
 /*!
  *  @method startAdvertising:
@@ -287,6 +273,31 @@
  */
 - (BOOL)updateValue:(NSData *)value forCharacteristic:(CBMutableCharacteristic *)characteristic onSubscribedCentrals:(nullable NSArray<CBCentral *> *)centrals;
 
+/*!
+ *  @method publishL2CAPChannelWithEncryption:
+ *
+ *  @param encryptionRequired		YES if the service requires the link to be encrypted before a stream can be established.  NO if the service can be used over
+ *									an unsecured link.
+ *
+ *  @discussion     Create a listener for incoming L2CAP Channel connections.  The system will determine an unused PSM at the time of publishing, which will be returned
+ *					with @link peripheralManager:didPublishL2CAPChannel:error: @/link.  L2CAP Channels are not discoverable by themselves, so it is the application's
+ *					responsibility to handle PSM discovery on the client.
+ *
+ */
+- (void)publishL2CAPChannelWithEncryption:(BOOL)encryptionRequired NS_AVAILABLE(NA, 11_0);
+
+/*!
+ *  @method unpublishL2CAPChannel:
+ *
+ *  @param PSM		The service PSM to be removed from the system.
+ *
+ *  @discussion     Removes a published service from the local system.  No new connections for this PSM will be accepted, and any existing L2CAP channels
+ *					using this PSM will be closed.
+ *
+ */
+- (void)unpublishL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(NA, 11_0);
+
+
 @end
 
 
@@ -323,10 +334,15 @@
 /*!
  *  @method peripheralManager:willRestoreState:
  *
- *  @param peripheral   The peripheral manager providing this information.
- *  @param dict
+ *  @param peripheral	The peripheral manager providing this information.
+ *  @param dict			A dictionary containing information about <i>peripheral</i> that was preserved by the system at the time the app was terminated.
+ *
+ *  @discussion			For apps that opt-in to state preservation and restoration, this is the first method invoked when your app is relaunched into
+ *						the background to complete some Bluetooth-related task. Use this method to synchronize your app's state with the state of the
+ *						Bluetooth system.
  *
- *  @discussion
+ *  @seealso            CBPeripheralManagerRestoredStateServicesKey;
+ *  @seealso            CBPeripheralManagerRestoredStateAdvertisementDataKey;
  *
  */
 - (void)peripheralManager:(CBPeripheralManager *)peripheral willRestoreState:(NSDictionary<NSString *, id> *)dict;
@@ -422,6 +438,46 @@
  */
 - (void)peripheralManagerIsReadyToUpdateSubscribers:(CBPeripheralManager *)peripheral;
 
+/*!
+ *  @method peripheralManager:didPublishL2CAPChannel:error:
+ *
+ *  @param peripheral   The peripheral manager requesting this information.
+ *  @param PSM			The PSM of the channel that was published.
+ *  @param error		If an error occurred, the cause of the failure.
+ *
+ *  @discussion         This method is the response to a  @link publishL2CAPChannel: @/link call.  The PSM will contain the PSM that was assigned for the published
+ *						channel
+ *
+ */
+- (void)peripheralManager:(CBPeripheralManager *)peripheral didPublishL2CAPChannel:(CBL2CAPPSM)PSM error:(nullable NSError *)error;
+
+/*!
+ *  @method peripheralManager:didUnublishL2CAPChannel:error:
+ *
+ *  @param peripheral   The peripheral manager requesting this information.
+ *  @param PSM			The PSM of the channel that was published.
+ *  @param error		If an error occurred, the cause of the failure.
+ *
+ *  @discussion         This method is the response to a  @link unpublishL2CAPChannel: @/link call.
+ *
+ */
+- (void)peripheralManager:(CBPeripheralManager *)peripheral didUnpublishL2CAPChannel:(CBL2CAPPSM)PSM error:(nullable NSError *)error;
+
+/*!
+ *  @method peripheralManager:didOpenL2CAPChannel:error:
+ *
+ *  @param peripheral   The peripheral manager requesting this information.
+ *  @param requests     A list of one or more <code>CBATTRequest</code> objects.
+ *
+ *  @discussion         This method is invoked when <i>peripheral</i> receives an ATT request or command for one or more characteristics with a dynamic value.
+ *                      For every invocation of this method, @link respondToRequest:withResult: @/link should be called exactly once. If <i>requests</i> contains
+ *                      multiple requests, they must be treated as an atomic unit. If the execution of one of the requests would cause a failure, the request
+ *                      and error reason should be provided to <code>respondToRequest:withResult:</code> and none of the requests should be executed.
+ *
+ *  @see                CBATTRequest
+ *
+ */
+- (void)peripheralManager:(CBPeripheralManager *)peripheral didOpenL2CAPChannel:(nullable CBL2CAPChannel *)channel error:(nullable NSError *)error;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2017-05-10 22:35:10.000000000 -0400
@@ -32,7 +32,7 @@
  *  @seealso	centralManager:willRestoreState:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerOptionRestoreIdentifierKey NS_AVAILABLE(NA, 7_0);
+CB_EXTERN NSString * const CBPeripheralManagerOptionRestoreIdentifierKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const  CBPeripheralManagerRestoredStateServicesKey
@@ -45,7 +45,7 @@
  *  @seealso	addService:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerRestoredStateServicesKey NS_AVAILABLE(NA, 7_0);
+CB_EXTERN NSString * const CBPeripheralManagerRestoredStateServicesKey NS_AVAILABLE(10_9, 7_0);
 
 /*!
  *  @const  CBPeripheralManagerRestoredStateAdvertisementDataKey
@@ -56,6 +56,6 @@
  *  @seealso	startAdvertising:
  *
  */
-CB_EXTERN NSString * const CBPeripheralManagerRestoredStateAdvertisementDataKey NS_AVAILABLE(NA, 7_0);
+CB_EXTERN NSString * const CBPeripheralManagerRestoredStateAdvertisementDataKey NS_AVAILABLE(10_9, 7_0);
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBService.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBService.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBService.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBService.h	2017-05-10 22:35:10.000000000 -0400
@@ -8,14 +8,14 @@
  *	@copyright 2011 Apple, Inc. All rights reserved.
  */
 
-#import <CoreBluetooth/CBDefines.h>
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
 
-#import <Foundation/Foundation.h>
+#import <CoreBluetooth/CBAttribute.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class CBPeripheral, CBUUID, CBCharacteristic;
-
 /*!
  * @class CBService
  *
@@ -24,19 +24,7 @@
  *
  */
 NS_CLASS_AVAILABLE(10_7, 5_0)
-CB_EXTERN_CLASS @interface CBService : NSObject
-{
-@protected
-	CBPeripheral	*_peripheral;
-	CBUUID			*_UUID;
-	BOOL			_isPrimary;
-	
-	NSArray			*_includedServices;
-	NSArray			*_characteristics;
-	
-	NSNumber		*_startHandle;
-	NSNumber		*_endHandle;
-}
+CB_EXTERN_CLASS @interface CBService : CBAttribute
 
 /*!
  * @property peripheral
@@ -45,16 +33,7 @@
  *      A back-pointer to the peripheral this service belongs to.
  *
  */
-@property(assign, readonly, nonatomic, nonnull) CBPeripheral *peripheral;
-
-/*!
- * @property UUID
- *
- * @discussion
- *      The Bluetooth UUID of the service.
- *
- */
-@property(readonly, nonatomic) CBUUID *UUID;
+@property(assign, readonly, nonatomic) CBPeripheral *peripheral;
 
 /*!
  * @property isPrimary
@@ -97,13 +76,7 @@
  */
 NS_CLASS_AVAILABLE(10_9, 6_0)
 CB_EXTERN_CLASS @interface CBMutableService : CBService
-{
-@private
-	NSNumber *_ID;
-}
 
-@property(retain, readwrite, nonatomic, nullable) CBUUID *UUID;
-@property(readwrite, nonatomic) BOOL isPrimary;
 @property(retain, readwrite, nullable) NSArray<CBService *> *includedServices;
 @property(retain, readwrite, nullable) NSArray<CBCharacteristic *> *characteristics;
 
@@ -116,7 +89,7 @@
  *  @discussion			Returns a service, initialized with a service type and UUID.
  *
  */
-- (id)initWithType:(nullable CBUUID *)UUID primary:(BOOL)isPrimary;
+- (instancetype)initWithType:(CBUUID *)UUID primary:(BOOL)isPrimary NS_DESIGNATED_INITIALIZER __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h	2017-05-24 23:22:11.000000000 -0400
@@ -8,6 +8,10 @@
  *	@copyright 2011 Apple, Inc. All rights reserved.
  */
 
+#ifndef _CORE_BLUETOOTH_H_
+#warning Please do not import this header file directly. Use <CoreBluetooth/CoreBluetooth.h> instead.
+#endif
+
 #import <CoreBluetooth/CBDefines.h>
 
 #import <Foundation/Foundation.h>
@@ -50,73 +54,29 @@
  */
 CB_EXTERN NSString * const CBUUIDCharacteristicAggregateFormatString;
 /*!
- *  @const CBUUIDValidRangeString
- *  @discussion The string representation of the UUID for the valid range descriptor.
- *				The corresponding value for this descriptor is an <code>NSData</code> object.
+ *  @const CBUUIDCharacteristicValidRangeString
+ *  @discussion Data representing the valid min/max values accepted for a characteristic.
  */
-CB_EXTERN NSString * const CBUUIDValidRangeString;
-
+CB_EXTERN NSString * const CBUUIDCharacteristicValidRangeString;
 
-
-/*!
- *  @const CBUUIDGenericAccessProfileString
- *  @discussion The string representation of the GAP UUID.
- */
-CB_EXTERN NSString * const CBUUIDGenericAccessProfileString;
-/*!
- *  @const CBUUIDGenericAttributeProfileString
- *  @discussion The string representation of the GATT UUID.
- */
-CB_EXTERN NSString * const CBUUIDGenericAttributeProfileString;
-
-/*!
- *  @const CBUUIDDeviceNameString
- *  @discussion The string representation of the GAP device name UUID.
- */
-CB_EXTERN NSString * const CBUUIDDeviceNameString;
 /*!
- *  @const CBUUIDAppearanceString
- *  @discussion The string representation of the GAP appearance UUID.
+ *  @const CBUUIDL2CAPPSMCharacteristicString
+ *  @discussion The PSM (a little endian uint16_t) of an L2CAP Channel associated with the GATT service
+ *				containing this characteristic.  Servers can publish this characteristic with the UUID
+ *				ABDD3056-28FA-441D-A470-55A75A52553A
  */
-CB_EXTERN NSString * const CBUUIDAppearanceString;
-/*!
- *  @const CBUUIDPeripheralPrivacyFlagString
- *  @discussion The string representation of the GAP privacy flag UUID.
- */
-CB_EXTERN NSString * const CBUUIDPeripheralPrivacyFlagString;
-/*!
- *  @const CBUUIDReconnectionAddressString
- *  @discussion The string representation of the GAP reconnection address UUID.
- */
-CB_EXTERN NSString * const CBUUIDReconnectionAddressString;
-/*!
- *  @const CBUUIDPeripheralPreferredConnectionParametersString
- *  @discussion The string representation of the GAP preferred connection parameter UUID.
- */
-CB_EXTERN NSString * const CBUUIDPeripheralPreferredConnectionParametersString;
-/*!
- *  @const CBUUIDServiceChangedString
- *  @discussion The string representation of the GATT service changed UUID.
- */
-CB_EXTERN NSString * const CBUUIDServiceChangedString;
-
-
+CB_EXTERN NSString * const CBUUIDL2CAPPSMCharacteristicString;
 
 /*!
  * @class CBUUID
  *
  * @discussion
- *      A 16-bit or 128-bit Bluetooth UUID.
- *      16-bit UUIDs are implicitly pre-filled with the Bluetooth Base UUID.
+ *      A 16-bit, 32-bit, or 128-bit Bluetooth UUID.
+ *      16-bit and 32-bit UUIDs are implicitly pre-filled with the Bluetooth Base UUID.
  *
  */
 NS_CLASS_AVAILABLE(10_7, 5_0)
 CB_EXTERN_CLASS @interface CBUUID : NSObject <NSCopying>
-{
-@private
-	NSData	*_data;
-	NSRange	 _range;
-}
 
 /*!
  * @property data
@@ -125,7 +85,7 @@
  *      The UUID as NSData.
  *
  */
-@property(nonatomic, readonly, nonnull) NSData *data;
+@property(nonatomic, readonly) NSData *data;
 
 /*!
  * @property UUIDString
@@ -134,13 +94,13 @@
  *      The UUID as NSString.
  *
  */
-@property(nonatomic, readonly, nonnull) NSString *UUIDString NS_AVAILABLE(10_10, 7_1);
+@property(nonatomic, readonly) NSString *UUIDString NS_AVAILABLE(10_10, 7_1);
 
 /*!
  * @method UUIDWithString:
  *
  *  @discussion
- *      Creates a CBUUID with a 16-bit or 128-bit UUID string representation.
+ *      Creates a CBUUID with a 16-bit, 32-bit, or 128-bit UUID string representation.
  *      The expected format for 128-bit UUIDs is a string punctuated by hyphens, for example 68753A44-4D6F-1226-9C60-0050E4C00067.
  *
  */
@@ -150,7 +110,7 @@
  * @method UUIDWithData:
  *
  *  @discussion
- *      Creates a CBUUID with a 16-bit or 128-bit UUID data container.
+ *      Creates a CBUUID with a 16-bit, 32-bit, or 128-bit UUID data container.
  *
  */
 + (CBUUID *)UUIDWithData:(NSData *)theData;
@@ -162,7 +122,7 @@
  *      Creates a CBUUID with a CFUUIDRef.
  *
  */
-+ (CBUUID *)UUIDWithCFUUID:(CFUUIDRef)theUUID;
++ (CBUUID *)UUIDWithCFUUID:(CFUUIDRef)theUUID NS_DEPRECATED(10_7, 10_13, 5_0, 9_0);
 
 /*!
  * @method UUIDWithNSUUID:
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CoreBluetooth.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CoreBluetooth.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CoreBluetooth.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CoreBluetooth.apinotes	2017-05-10 22:35:10.000000000 -0400
@@ -0,0 +1,7 @@
+---
+Name: CoreBluetooth
+Tags:
+- Name: CBError
+  NSErrorDomain: CBErrorDomain
+- Name: CBATTError
+  NSErrorDomain: CBATTErrorDomain
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CoreBluetooth.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CoreBluetooth.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CoreBluetooth.h	2016-07-30 17:46:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CoreBluetooth.h	2017-05-10 22:35:10.000000000 -0400
@@ -8,13 +8,20 @@
  *	@copyright 2011 Apple, Inc. All rights reserved.
  */
 
+#ifndef _CORE_BLUETOOTH_H_
+#define _CORE_BLUETOOTH_H_
+#endif
+
 #import <CoreBluetooth/CBCentralManager.h>
 #import <CoreBluetooth/CBPeripheralManager.h>
-#import <CoreBluetooth/CBCentral.h>
+
 #import <CoreBluetooth/CBPeripheral.h>
+#import <CoreBluetooth/CBCentral.h>
+
 #import <CoreBluetooth/CBService.h>
 #import <CoreBluetooth/CBCharacteristic.h>
 #import <CoreBluetooth/CBDescriptor.h>
+
 #import <CoreBluetooth/CBError.h>
 #import <CoreBluetooth/CBUUID.h>
 #import <CoreBluetooth/CBAdvertisementData.h>

```