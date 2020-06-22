#IOBluetooth.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h	2020-03-03 00:44:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h	2020-06-10 00:11:56.000000000 -0400
@@ -2263,18 +2263,7 @@
         kBluetoothHCISubEventLEScanTimeout                              = 0x11,
         kBluetoothHCISubEventLEAdvertisingSetTerminated                 = 0x12,
         kBluetoothHCISubEventLEScanRequestReceived                      = 0x13,
-        kBluetoothHCISubEventLEChannelSelectionAlgorithm                = 0x14,
-
-    LE_EXTENDED_ADVERTISING_REPORT_SUBEVENT					= 0x0d,
-    LE_PERIODIC_ADVERTISING_SYNC_ESTABLISHED_SUBEVENT		= 0x0e,
-    LE_PERIODIC_ADVERTISING_REPORT_SUBEVENT					= 0x0f,
-    LE_PERIODIC_ADVERTISING_SYNC_LOST_SUBEVENT				= 0x10,
-    LE_SCAN_TIMEOUT_SUBEVENT								= 0x11,
-    LE_ADVERTISING_SET_TERMINATED_SUBEVENT					= 0x12,
-    LE_SCAN_REQUEST_RECEIVED_SUBEVENT						= 0x13,
-    LE_CHANNEL_SELECTION_ALGORITHM_SUBEVENT					= 0x14,
-
-    
+        kBluetoothHCISubEventLEChannelSelectionAlgorithm                = 0x14,    
     
     
 	// [v3.0]
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUtilities.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUtilities.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUtilities.h	2020-03-03 00:44:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUtilities.h	2020-06-10 00:11:56.000000000 -0400
@@ -272,3 +272,4 @@
 #ifdef	__cplusplus
 	}
 #endif
+

```