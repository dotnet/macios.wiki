#IOBluetoothUI.framework

``` diff
diff -ruN /tmp/70810-24984/IOBluetoothUI.framework/Headers/IOBluetoothUIUserLib.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetoothUI.framework/Headers/IOBluetoothUIUserLib.h
--- /tmp/70810-24984/IOBluetoothUI.framework/Headers/IOBluetoothUIUserLib.h	2019-06-05 16:45:14.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetoothUI.framework/Headers/IOBluetoothUIUserLib.h	2019-05-23 23:00:28.000000000 -0700
@@ -44,23 +44,12 @@
 	kIOBluetoothUISuccess			= (-1000),	// Same as NSRunStoppedResponse
 	kIOBluetoothUIUserCanceledErr	= (-1001)	// Same as NSRunAbortedResponse
 };
-
-IOReturn IOBluetoothValidateHardware( CFStringRef cancelButtonTitle ) DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 		
 IOReturn IOBluetoothValidateHardwareWithDescription( CFStringRef cancelButtonTitle,  CFStringRef descriptionText) AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
 		
-		
 // Deprecated API; use obj-c equivalents.
-
-IOBluetoothServiceBrowserControllerRef	IOBluetoothServiceBrowserControllerCreate(IOBluetoothServiceBrowserControllerOptions inOptions) DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-IOReturn IOBluetoothServiceBrowserControllerBrowseDevices(IOBluetoothSDPServiceRecordRef *outRecord,  IOBluetoothServiceBrowserControllerOptions inOptions)  DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-void IOBluetoothServiceBrowserControllerSetOptions(IOBluetoothServiceBrowserControllerRef controller, IOBluetoothServiceBrowserControllerOptions inOptions)  DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-IOReturn IOBluetoothServiceBrowserControllerDiscover(IOBluetoothServiceBrowserControllerRef controller, IOBluetoothSDPServiceRecordRef *outRecord)  DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-IOReturn IOBluetoothServiceBrowserControllerDiscoverWithDeviceAttributes(IOBluetoothServiceBrowserControllerRef controller, IOBluetoothSDPServiceRecordRef *outRecord, IOBluetoothDeviceSearchAttributes *deviceAttributes, CFArrayRef serviceArray)  DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-IOBluetoothPairingControllerRef	IOBluetoothGetPairingController();
-void	IOBluetoothPairingControllerRunPanelWithAttributes(IOBluetoothPairingControllerRef pairingController, IOBluetoothDeviceSearchAttributes *attributes)  DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-IOBluetoothDeviceSelectorControllerRef	IOBluetoothGetDeviceSelectorController();
-CFArrayRef	IOBluetoothDeviceSelectorRunPanelWithAttributes(IOBluetoothDeviceSelectorControllerRef deviceSelector, IOBluetoothDeviceSearchAttributes *attributes)  DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+IOBluetoothPairingControllerRef	IOBluetoothGetPairingController(void);
+IOBluetoothDeviceSelectorControllerRef	IOBluetoothGetDeviceSelectorController(void);
 
 #ifdef	__cplusplus
 	}
diff -ruN /tmp/70810-24984/IOBluetoothUI.framework/Headers/objc/IOBluetoothDeviceSelectorController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetoothUI.framework/Headers/objc/IOBluetoothDeviceSelectorController.h
--- /tmp/70810-24984/IOBluetoothUI.framework/Headers/objc/IOBluetoothDeviceSelectorController.h	2019-06-05 16:45:14.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetoothUI.framework/Headers/objc/IOBluetoothDeviceSelectorController.h	2019-05-23 23:00:28.000000000 -0700
@@ -40,20 +40,6 @@
 */
 + (IOBluetoothDeviceSelectorController *)deviceSelector;
 
-/*!	@method	withDeviceSelectorControllerRef:
-	@abstract	Method call to convert an IOBluetoothDeviceSelectorControllerRef into an IOBluetoothDeviceSelectorController *.
-        @param	deviceSelectorControllerRef IOBluetoothDeviceSelectorControllerRef for which an IOBluetoothDeviceSelectorController * is desired.
-	@result		Returns the IOBluetoothDeviceSelectorController * for the given IOBluetoothDeviceSelectorControllerRef.
-*/
-+ (IOBluetoothDeviceSelectorController *)withDeviceSelectorControllerRef:(IOBluetoothDeviceSelectorControllerRef)deviceSelectorControllerRef DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-/*!	@method	getDeviceSelectorControllerRef
-	@abstract	Returns an IOBluetoothDeviceSelectorControllerRef representation of the target IOBluetoothDeviceSelectorController object.
-	@result		Returns an IOBluetoothDeviceSelectorControllerRef representation of the target IOBluetoothDeviceSelectorController object.
-*/
-- (IOBluetoothDeviceSelectorControllerRef)getDeviceSelectorControllerRef DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-
 /*!
     @method		runModal
 	@abstract	Runs the device selector panel in a modal session to allow the user to select a Bluetooth device.
diff -ruN /tmp/70810-24984/IOBluetoothUI.framework/Headers/objc/IOBluetoothPairingController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetoothUI.framework/Headers/objc/IOBluetoothPairingController.h
--- /tmp/70810-24984/IOBluetoothUI.framework/Headers/objc/IOBluetoothPairingController.h	2019-06-05 16:45:14.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetoothUI.framework/Headers/objc/IOBluetoothPairingController.h	2019-05-23 23:00:28.000000000 -0700
@@ -41,19 +41,6 @@
 */
 + (IOBluetoothPairingController *)pairingController;
 
-/*!	@method	withPairingControllerRef:
-	@abstract	Method call to convert an IOBluetoothPairingControllerRef into an IOBluetoothPairingController *.
-        @param	pairingControllerRef IOBluetoothPairingControllerRef for which an IOBluetoothPairingController * is desired.
-	@result		Returns the IOBluetoothPairingController * for the given IOBluetoothPairingControllerRef.
-*/
-+ (IOBluetoothPairingController *)withPairingControllerRef:(IOBluetoothPairingControllerRef)pairingControllerRef DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-/*!	@method	getPairingControllerRef
-	@abstract	Returns an IOBluetoothPairingControllerRef representation of the target IOBluetoothPairingController object.
-	@result		Returns an IOBluetoothPairingControllerRef representation of the target IOBluetoothPairingController object.
-*/
-- (IOBluetoothPairingControllerRef)getPairingControllerRef DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
 /*!
     @method		runModal
 	@abstract	Runs the pairing panel in a modal session to allow the user to select a Bluetooth device.

```