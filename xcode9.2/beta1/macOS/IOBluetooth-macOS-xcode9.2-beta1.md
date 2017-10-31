#IOBluetooth.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h	2017-08-25 01:10:52.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h	2017-10-24 02:32:31.000000000 -0400
@@ -1110,6 +1110,8 @@
         kBluetoothHCICommandLEReadPhy                                       = 0x0030,
         kBluetoothHCICommandLESetDefaultPhy                                 = 0x0031,
         kBluetoothHCICommandLESetPhy                                        = 0x0032,
+		kBluetoothHCICommandLEEnhancedReceiverTest							= 0x0033,
+		kBluetoothHCICommandLEEnhancedTransmitterTest						= 0x0034,
 
 	// Command Group: Logo Testing (no commands yet)
 	

```