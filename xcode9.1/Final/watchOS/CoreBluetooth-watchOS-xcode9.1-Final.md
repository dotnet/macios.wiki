# CoreBluetooth.framework
## Sebastien

``` diff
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

```