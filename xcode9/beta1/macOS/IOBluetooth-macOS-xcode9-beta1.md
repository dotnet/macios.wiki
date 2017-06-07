#IOBluetooth.framework
## not bound

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h	2016-10-07 22:35:28.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h	2017-05-16 21:45:14.000000000 -0400
@@ -1107,7 +1107,10 @@
 		kBluetoothHCICommandLESetAddressResolutionEnable					= 0x002D,
 		kBluetoothHCICommandLESetResolvablePrivateAddressTimeout			= 0x002E,
 		kBluetoothHCICommandLEReadMaximumDataLength							= 0x002F,
-	
+        kBluetoothHCICommandLEReadPhy                                       = 0x0030,
+        kBluetoothHCICommandLESetDefaultPhy                                 = 0x0031,
+        kBluetoothHCICommandLESetPhy                                        = 0x0032,
+
 	// Command Group: Logo Testing (no commands yet)
 	
 	kBluetoothHCICommandGroupLogoTesting 								= 0x3E, 
@@ -2201,7 +2204,28 @@
     	kBluetoothHCISubEventLEGenerateDHKeyComplete					= 0x09,
     	kBluetoothHCISubEventLEEnhancedConnectionComplete				= 0x0A,
     	kBluetoothHCISubEventLEDirectAdvertisingReport					= 0x0B,
-	
+        kBluetoothHCISubEventLEPhyUpdateComplete                        = 0x0C,
+        kBluetoothHCISubEventLEExtendedAdvertising                      = 0x0D,
+        kBluetoothHCISubEventLEPeriodicAdvertisingSyncEstablished       = 0x0E,
+        kBluetoothHCISubEventLEPeriodicAdvertisingReport                = 0x0F,
+        kBluetoothHCISubEventLEPeriodicAdvertisingSyncLost              = 0x10,
+        kBluetoothHCISubEventLEScanTimeout                              = 0x11,
+        kBluetoothHCISubEventLEAdvertisingSetTerminated                 = 0x12,
+        kBluetoothHCISubEventLEScanRequestReceived                      = 0x13,
+        kBluetoothHCISubEventLEChannelSelectionAlgorithm                = 0x14,
+
+    LE_EXTENDED_ADVERTISING_REPORT_SUBEVENT					= 0x0d,
+    LE_PERIODIC_ADVERTISING_SYNC_ESTABLISHED_SUBEVENT		= 0x0e,
+    LE_PERIODIC_ADVERTISING_REPORT_SUBEVENT					= 0x0f,
+    LE_PERIODIC_ADVERTISING_SYNC_LOST_SUBEVENT				= 0x10,
+    LE_SCAN_TIMEOUT_SUBEVENT								= 0x11,
+    LE_ADVERTISING_SET_TERMINATED_SUBEVENT					= 0x12,
+    LE_SCAN_REQUEST_RECEIVED_SUBEVENT						= 0x13,
+    LE_CHANNEL_SELECTION_ALGORITHM_SUBEVENT					= 0x14,
+
+    
+    
+    
 	// [v3.0]
 	
 	kBluetoothHCIEventPhysicalLinkComplete								= 0x40,
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUserLib.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUserLib.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUserLib.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUserLib.h	2017-05-16 21:45:14.000000000 -0400
@@ -47,7 +47,7 @@
 /*!
     @function	IOBluetoothGetObjectIDFromArguments
 	@abstract	Returns the BluetoothObjectID passed as an argument to an auto-launched app.
-	@discussion	When an application gets auto-launched by the blued process (as a result of an incoming connection
+	@discussion	When an application gets auto-launched by the bluetoothd process (as a result of an incoming connection
 				to an appropriately configured service), it has a BluetoothObjectID passed to it on the command
 				line.  To get the BluetoothObjectID, simply pass the argc and argv parameters received in main()
 				to this function.  The returned BluetoothObjectID can then be used to find the appropriate
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPDataElement.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPDataElement.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPDataElement.h	2016-10-07 22:35:28.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPDataElement.h	2017-05-16 21:45:14.000000000 -0400
@@ -67,7 +67,7 @@
                 must contain sub-elements that will be parsed out individually.
 */
 
-@interface IOBluetoothSDPDataElement : NSObject <NSCoding> {
+@interface IOBluetoothSDPDataElement : NSObject <NSCoding, NSSecureCoding>  {
     BluetoothSDPDataElementTypeDescriptor	mTypeDescriptor;
     BluetoothSDPDataElementSizeDescriptor	mSizeDescriptor;
     uint32_t								mSize;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceAttribute.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceAttribute.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceAttribute.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceAttribute.h	2017-05-16 21:45:14.000000000 -0400
@@ -15,7 +15,7 @@
     @discussion A service attribute contains two components: an attribute ID and a data element.
 */
 
-@interface IOBluetoothSDPServiceAttribute : NSObject <NSCoding> {
+@interface IOBluetoothSDPServiceAttribute : NSObject <NSCoding, NSSecureCoding> {
     BluetoothSDPServiceAttributeID	mAttributeID;
     IOBluetoothSDPDataElement		*mAttributeDataElement;
     IOBluetoothSDPDataElement		*mAttributeIDDataElement;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceRecord.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceRecord.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceRecord.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceRecord.h	2017-05-16 21:45:14.000000000 -0400
@@ -20,7 +20,7 @@
                 dictionary is keyed off of the attribute ID of each attribute represented as an NSNumber.
 */
 
-@interface IOBluetoothSDPServiceRecord : NSObject <NSCoding> {
+@interface IOBluetoothSDPServiceRecord : NSObject <NSCoding, NSSecureCoding> {
     NSDictionary		*mAttributeDictionary;
     IOBluetoothDevice	*mDeviceForService;
     

```