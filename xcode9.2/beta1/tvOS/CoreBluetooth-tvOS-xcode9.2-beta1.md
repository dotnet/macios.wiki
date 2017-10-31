#CoreBluetooth.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2017-08-17 02:50:36.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBAdvertisementData.h	2017-10-25 22:57:37.000000000 -0400
@@ -76,7 +76,7 @@
 /*!
  *  @constant CBAdvertisementDataIsConnectable
  *
- *  @discussion A NSNumber (Boolean) indicating whether or not the advertising event type was connectable. This can be used to determine
+ *  @discussion An NSNumber (Boolean) indicating whether or not the advertising event type was connectable. This can be used to determine
  *				whether or not a peripheral is connectable in that instant.
  *
  */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2017-07-31 23:16:31.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBCentralManagerConstants.h	2017-10-26 00:05:15.000000000 -0400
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
@@ -101,6 +101,16 @@
 CB_EXTERN NSString * const CBConnectPeripheralOptionNotifyOnNotificationKey NS_AVAILABLE(10_13, 6_0);
 
 /*!
+ *  @const CBConnectPeripheralOptionStartDelayKey
+ *
+ *  @discussion An NSNumber indicating the number of seconds for the system to wait before starting a connection.
+ *
+ *  @see        connectPeripheral:
+ *
+ */
+CB_EXTERN NSString * const CBConnectPeripheralOptionStartDelayKey NS_AVAILABLE(10_13, 6_0);
+
+/*!
  *  @const  CBCentralManagerRestoredStatePeripheralsKey
  *
  *  @discussion An NSArray of <code>CBPeripheral</code> objects containing all peripherals that were connected or pending connection at the time the
@@ -127,7 +137,7 @@
 /*!
  *  @const  CBCentralManagerRestoredStateScanOptionsKey
  *
- *  @discussion A NSDictionary containing the scan options at the time the application was terminated by the system.
+ *  @discussion An NSDictionary containing the scan options at the time the application was terminated by the system.
  *
  *  @see		centralManager:willRestoreState:
  *	@seealso	scanForPeripheralsWithServices:options:
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2017-08-17 02:50:36.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBPeripheralManagerConstants.h	2017-10-25 22:57:37.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h	2017-08-17 00:54:14.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreBluetooth.framework/Headers/CBUUID.h	2017-10-26 00:52:42.000000000 -0400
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