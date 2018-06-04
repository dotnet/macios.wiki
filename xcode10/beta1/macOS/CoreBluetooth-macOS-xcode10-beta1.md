#CoreBluetooth.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2017-10-06 19:54:14.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2018-05-15 12:10:32.000000000 -0700
@@ -76,7 +76,7 @@
 /*!
  *  @constant CBAdvertisementDataIsConnectable
  *
- *  @discussion A NSNumber (Boolean) indicating whether or not the advertising event type was connectable. This can be used to determine
+ *  @discussion An NSNumber (Boolean) indicating whether or not the advertising event type was connectable. This can be used to determine
  *				whether or not a peripheral is connectable in that instant.
  *
  */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h	2018-04-27 19:25:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManager.h	2018-05-30 21:10:54.000000000 -0700
@@ -186,6 +186,7 @@
  */
 - (void)cancelPeripheralConnection:(CBPeripheral *)peripheral;
 
+
 @end
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2017-10-06 19:54:14.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2018-05-30 21:11:20.000000000 -0700
@@ -13,7 +13,7 @@
 /*!
  *  @const  CBCentralManagerOptionShowPowerAlertKey
  *
- *  @discussion A NSNumber (Boolean) indicating that the system should, if Bluetooth is powered off when <code>CBCentralManager</code> is instantiated, display
+ *  @discussion An NSNumber (Boolean) indicating that the system should, if Bluetooth is powered off when <code>CBCentralManager</code> is instantiated, display
  *				a warning dialog to the user.
  *
  *  @see		initWithDelegate:queue:options:
@@ -24,7 +24,7 @@
 /*!
  *  @const  CBCentralManagerOptionRestoreIdentifierKey
  *
- *  @discussion A NSString containing a unique identifier (UID) for the <code>CBCentralManager</code> that is being instantiated. This UID is used 
+ *  @discussion An NSString containing a unique identifier (UID) for the <code>CBCentralManager</code> that is being instantiated. This UID is used
  *				by the system to identify a specific <code>CBCentralManager</code> instance for restoration and, therefore, must remain the same for
  *				subsequent application executions in order for the manager to be restored.
  *
@@ -37,7 +37,7 @@
 /*!
  *  @const CBCentralManagerScanOptionAllowDuplicatesKey
  *
- *  @discussion A NSNumber (Boolean) indicating that the scan should run without duplicate filtering. By default, multiple discoveries of the
+ *  @discussion An NSNumber (Boolean) indicating that the scan should run without duplicate filtering. By default, multiple discoveries of the
  *              same peripheral are coalesced into a single discovery event. Specifying this option will cause a discovery event to be generated
  *				every time the peripheral is seen, which may be many times per second. This can be useful in specific situations, such as making
  *				a connection based on a peripheral's RSSI, but may have an adverse affect on battery-life and application performance.
@@ -61,7 +61,7 @@
 /*!
  *  @const CBConnectPeripheralOptionNotifyOnConnectionKey
  *
- *  @discussion A NSNumber (Boolean) indicating that the system should display a connection alert for a given peripheral, if the application is suspended
+ *  @discussion An NSNumber (Boolean) indicating that the system should display a connection alert for a given peripheral, if the application is suspended
  *              when a successful connection is made.
  *              This is useful for applications that have not specified the <code>bluetooth-central</code> background mode and cannot display their
  *              own alert. If more than one application has requested notification for a given peripheral, the one that was most recently in the foreground
@@ -75,7 +75,7 @@
 /*!
  *  @const CBConnectPeripheralOptionNotifyOnDisconnectionKey
  *
- *  @discussion A NSNumber (Boolean) indicating that the system should display a disconnection alert for a given peripheral, if the application
+ *  @discussion An NSNumber (Boolean) indicating that the system should display a disconnection alert for a given peripheral, if the application
  *              is suspended at the time of the disconnection.
  *              This is useful for applications that have not specified the <code>bluetooth-central</code> background mode and cannot display their
  *              own alert. If more than one application has requested notification for a given peripheral, the one that was most recently in the foreground
@@ -89,7 +89,7 @@
 /*!
  *  @const CBConnectPeripheralOptionNotifyOnNotificationKey
  *
- *  @discussion A NSNumber (Boolean) indicating that the system should display an alert for all notifications received from a given peripheral, if
+ *  @discussion An NSNumber (Boolean) indicating that the system should display an alert for all notifications received from a given peripheral, if
  *              the application is suspended at the time.
  *              This is useful for applications that have not specified the <code>bluetooth-central</code> background mode and cannot display their
  *              own alert. If more than one application has requested notification for a given peripheral, the one that was most recently in the foreground
@@ -100,6 +100,17 @@
  */
 CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnNotificationKey NS_AVAILABLE(10_13, 6_0);
 
+
+/*!
+ *  @const CBConnectPeripheralOptionStartDelayKey
+ *
+ *  @discussion An NSNumber indicating the number of seconds for the system to wait before starting a connection.
+ *
+ *  @see        connectPeripheral:
+ *
+ */
+CB_EXTERN NSString * const CBConnectPeripheralOptionStartDelayKey NS_AVAILABLE(10_13, 6_0);
+
 /*!
  *  @const  CBCentralManagerRestoredStatePeripheralsKey
  *
@@ -127,7 +138,7 @@
 /*!
  *  @const  CBCentralManagerRestoredStateScanOptionsKey
  *
- *  @discussion A NSDictionary containing the scan options at the time the application was terminated by the system.
+ *  @discussion An NSDictionary containing the scan options at the time the application was terminated by the system.
  *
  *  @see		centralManager:willRestoreState:
  *	@seealso	scanForPeripheralsWithServices:options:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h	2017-10-06 19:54:14.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBError.h	2018-05-15 12:10:32.000000000 -0700
@@ -37,7 +37,9 @@
 	CBErrorAlreadyAdvertising NS_ENUM_AVAILABLE(10_9, 6_0)		= 9,
 	CBErrorConnectionFailed NS_ENUM_AVAILABLE(10_13, 7_1)		= 10,
 	CBErrorConnectionLimitReached NS_ENUM_AVAILABLE(10_13, 9_0)	= 11,
-	CBErrorUnkownDevice NS_ENUM_AVAILABLE(10_13, 9_0)			= 12
+	CBErrorUnkownDevice NS_ENUM_DEPRECATED(10_13, 10_15, 9_0, 13_0, "Use CBErrorUnknownDevice instead") = 12,
+	CBErrorUnknownDevice NS_ENUM_AVAILABLE(10_14, 12_0)			= 12,
+	CBErrorOperationNotSupported NS_ENUM_AVAILABLE(10_14, 12_0)	= 13,
 
 };
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h	2018-04-27 19:25:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheral.h	2018-05-15 12:10:32.000000000 -0700
@@ -248,7 +248,7 @@
  *
  *  @see				peripheral:didWriteValueForCharacteristic:error:
  */
-- (void)openL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(NA, 11_0);
+- (void)openL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(10_14, 11_0);
 @end
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h	2018-04-27 19:28:36.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManager.h	2018-05-31 01:41:00.000000000 -0700
@@ -284,7 +284,7 @@
  *					responsibility to handle PSM discovery on the client.
  *
  */
-- (void)publishL2CAPChannelWithEncryption:(BOOL)encryptionRequired NS_AVAILABLE(NA, 11_0);
+- (void)publishL2CAPChannelWithEncryption:(BOOL)encryptionRequired NS_AVAILABLE(10_14, 11_0);
 
 /*!
  *  @method unpublishL2CAPChannel:
@@ -295,8 +295,7 @@
  *					using this PSM will be closed.
  *
  */
-- (void)unpublishL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(NA, 11_0);
-
+- (void)unpublishL2CAPChannel:(CBL2CAPPSM)PSM NS_AVAILABLE(10_14, 11_0);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2017-10-06 19:54:14.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2018-05-15 12:10:32.000000000 -0700
@@ -13,7 +13,7 @@
 /*!
  *  @const  CBPeripheralManagerOptionShowPowerAlertKey
  *
- *  @discussion A NSNumber (Boolean) indicating that the system should, if Bluetooth is powered off when <code>CBPeripheralManager</code> is instantiated, display
+ *  @discussion An NSNumber (Boolean) indicating that the system should, if Bluetooth is powered off when <code>CBPeripheralManager</code> is instantiated, display
  *				a warning dialog to the user.
  *
  *  @see		initWithDelegate:queue:options:
@@ -24,7 +24,7 @@
 /*!
  *  @const  CBPeripheralManagerOptionRestoreIdentifierKey
  *
- *  @discussion A NSString containing a unique identifier (UID) for the <code>CBPeripheralManager</code> that is being instantiated. This UID is used
+ *  @discussion An NSString containing a unique identifier (UID) for the <code>CBPeripheralManager</code> that is being instantiated. This UID is used
  *				by the system to identify a specific <code>CBPeripheralManager</code> instance for restoration and, therefore, must remain the same for
  *				subsequent application executions in order for the manager to be restored.
  *
@@ -50,7 +50,7 @@
 /*!
  *  @const  CBPeripheralManagerRestoredStateAdvertisementDataKey
  *
- *  @discussion A NSDictionary containing the data being advertised at the time the application was terminated by the system.
+ *  @discussion An NSDictionary containing the data being advertised at the time the application was terminated by the system.
  *
  *  @see		peripheralManager:willRestoreState:
  *  @seealso	startAdvertising:
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h	2017-10-06 19:54:14.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h	2018-05-31 01:39:36.000000000 -0700
@@ -128,7 +128,7 @@
  * @method UUIDWithNSUUID:
  *
  *  @discussion
- *      Creates a CBUUID with a NSUUID.
+ *      Creates a CBUUID with an NSUUID.
  *
  */
 + (CBUUID *)UUIDWithNSUUID:(NSUUID *)theUUID NS_AVAILABLE(10_9, 7_0);

```