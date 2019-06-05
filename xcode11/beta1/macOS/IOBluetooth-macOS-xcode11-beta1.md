#IOBluetooth.framework

``` diff
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/Bluetooth.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/Bluetooth.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/Bluetooth.h	2019-05-23 22:23:42.000000000 -0700
@@ -76,7 +76,9 @@
 	kBluetoothKeyTypeDebugCombination				= 0x03,
 	kBluetoothKeyTypeUnauthenticatedCombination		= 0x04,
 	kBluetoothKeyTypeAuthenticatedCombination		= 0x05,
-	kBluetoothKeyTypeChangedCombination				= 0x06
+	kBluetoothKeyTypeChangedCombination				= 0x06,
+    kBluetoothKeyTypeUnauthenticatedCombinationP256 = 0x07,
+    kBluetoothKeyTypeAuthenticatedCombinationP256   = 0x08
 };
 
 // Packet types (Bluetooth spec section 7.1.5 - Create Connection)
@@ -361,13 +363,16 @@
 	kBluetoothL2CAPChannelAttributeProtocol		= 0x0004,
 	kBluetoothL2CAPChannelLESignalling			= 0x0005,
 	kBluetoothL2CAPChannelSecurityManager		= 0x0006,
-	// Range 0x0003 to 0x003F reserved for future use.
-	kBluetoothL2CAPChannelReservedStart			= 0x0007,
+    kBluetoothL2CAPChannelBREDRSecurityManager  = 0x0007,
+	// Range 0x0008 to 0x003E reserved for future use.
+	kBluetoothL2CAPChannelReservedStart			= 0x0008,
     kBluetoothL2CAPChannelLEAP					= 0x002A,
     kBluetoothL2CAPChannelLEAS					= 0x002B,
     kBluetoothL2CAPChannelMagicPairing			= 0x0030,
 	kBluetoothL2CAPChannelMagnet				= 0x003A,
-    kBluetoothL2CAPChannelReservedEnd			= 0x003F,
+    kBluetoothL2CAPChannelReservedEnd			= 0x003E,
+    
+    kBluetoothL2CAPChannelAMPTestManager        = 0x003F,
     
     // Range 0x0040 to 0xFFFF are dynamically allocated.
     kBluetoothL2CAPChannelDynamicStart			= 0x0040,
@@ -1112,6 +1117,32 @@
         kBluetoothHCICommandLESetPhy                                        = 0x0032,
 		kBluetoothHCICommandLEEnhancedReceiverTest							= 0x0033,
 		kBluetoothHCICommandLEEnhancedTransmitterTest						= 0x0034,
+		kBluetoothHCICommandLESetAdvertisingSetRandomAddress				= 0x0035,
+		kBluetoothHCICommandLESetExtendedAdvertisingParameters				= 0x0036,
+		kBluetoothHCICommandLESetExtendedAdvertisingData					= 0x0037,
+		kBluetoothHCICommandLESetExtendedScanResponseData					= 0x0038,
+		kBluetoothHCICommandLESetExtendedAdvertisingEnableCommand			= 0x0039,
+		kBluetoothHCICommandLEReadMaximumAdvertisingDataLength				= 0x003A,
+		kBluetoothHCICommandLEReadNumberofSupportedAdvertisingSets			= 0x003B,
+		kBluetoothHCICommandLERemoveAdvertisingSet							= 0x003C,
+		kBluetoothHCICommandLEClearAdvertisingSets							= 0x003D,
+		kBluetoothHCICommandLESetPeriodicAdvertisingParameters				= 0x003E,
+		kBluetoothHCICommandLESetPeriodicAdvertisingData					= 0x003F,
+		kBluetoothHCICommandLESetPeriodicAdvertisingEnable					= 0x0040,
+		kBluetoothHCICommandLESetExtendedScanParameters						= 0x0041,
+		kBluetoothHCICommandLESetExtendedScanEnable							= 0x0042,
+		kBluetoothHCICommandLEExtendedCreateConnection						= 0x0043,
+		kBluetoothHCICommandLEPeriodicAdvertisingCreateSync					= 0x0044,
+		kBluetoothHCICommandLEPeriodicAdvertisingCreateSyncCancel			= 0x0045,
+		kBluetoothHCICommandLEPeriodicAdvertisingTerminateSync				= 0x0046,
+		kBluetoothHCICommandLEAddDeviceToPeriodicAdvertiserList				= 0x0047,
+		kBluetoothHCICommandLERemoveDeviceFromPeriodicAdvertiserList		= 0x0048,
+		kBluetoothHCICommandLEClearPeriodicAdvertiserList					= 0x0049,
+		kBluetoothHCICommandLEReadPeriodicAdvertiserListSize				= 0x004A,
+		kBluetoothHCICommandLEReadTransmitPower								= 0x004B,
+		kBluetoothHCICommandLEReadRFPathCompensation						= 0x004C,
+		kBluetoothHCICommandLEWriteRFPathCompensation						= 0x004D,
+		kBluetoothHCICommandLESetPrivacyMode								= 0x004E,
 
 	// Command Group: Logo Testing (no commands yet)
 	
@@ -1276,9 +1307,20 @@
 	kBluetoothFeatureInquiryTransmissionPowerLevel		= (1 << 1L),
 	kBluetoothFeatureExtendedFeatures					= (1 << 7L),
 	
-	// Byte 8 of the support features data structure (extended)
+	// Byte 8 of the support features data structure (extended) page 1
 
-	kBluetoothFeatureSimpleSecurePairingHostMode		= (1 << 0L),
+	kBluetoothExtendedFeatureSimpleSecurePairingHostMode		= (1 << 0L),
+    kBluetoothExtendedFeatureLESupportedHostMode                = (1 << 1L),
+    kBluetoothExtendedFeatureLEAndBREDRToSameDeviceHostMode     = (1 << 2L),
+    KBluetoothExtendedFeatureSecureConnectionsHostMode          = (1 << 3L),
+    
+    // Byte 16 of supported features data structure (extended) page 2
+    
+    kBluetoothExtendedFeatureSecureConnectionsControllerSupport  = (1 << 0L),
+    kBluetoothExtendedFeaturePing                                = (1 << 1L),
+    kBluetoothExtendedFeatureReserved                            = (1 << 2L),
+    kBluetoothExtendedFeatureTrainNudging                        = (1 << 3L),
+    kBluetoothExtendedFeatureSlotAvailabilityMask                = (1 << 4L),
 
 };
 
@@ -1312,6 +1354,14 @@
 	BluetoothHCILinkQuality			qualityValue;
 };
 
+typedef	uint8_t										        BluetoothHCIEncryptionKeySize;
+typedef struct BluetoothHCIEncryptionKeySizeInfo			BluetoothHCIEncryptionKeySizeInfo;
+struct BluetoothHCIEncryptionKeySizeInfo
+{
+	BluetoothConnectionHandle		        handle;
+	BluetoothHCIEncryptionKeySize			keySize;
+};
+        
 typedef uint8_t	BluetoothHCIRole;
 typedef struct	BluetoothHCIRoleInfo					BluetoothHCIRoleInfo;
 struct BluetoothHCIRoleInfo
@@ -1705,7 +1755,8 @@
 	kBluetoothTransportTypeUSB		= 0x01,
 	kBluetoothTransportTypePCCard	= 0x02,
 	kBluetoothTransportTypePCICard	= 0x03,
-	kBluetoothTransportTypeUART		= 0x04
+	kBluetoothTransportTypeUART		= 0x04,
+    kBluetoothTransportTypePCIe     = 0x05
 };
 
 // Inquiries
@@ -2355,7 +2406,22 @@
 	uint16_t									connLatency;
 	uint16_t									supervisionTimeout;
 	uint8_t										masterClockAccuracy;
-} __attribute__((packed));		
+} __attribute__((packed));
+        
+typedef struct    BluetoothHCIEventLEEnhancedConnectionCompleteResults        BluetoothHCIEventLEEnhancedConnectionCompleteResults;
+struct            BluetoothHCIEventLEEnhancedConnectionCompleteResults
+{
+    BluetoothConnectionHandle                  connectionHandle;
+    uint8_t                                    role;
+    uint8_t                                    peerAddressType;
+    BluetoothDeviceAddress                     peerAddress;
+    BluetoothDeviceAddress                     localResolvablePrivateAddress;
+    BluetoothDeviceAddress                     peerResolvablePrivateAddress;
+    uint16_t                                   connInterval;
+    uint16_t                                   connLatency;
+    uint16_t                                   supervisionTimeout;
+    uint8_t                                    masterClockAccuracy;
+} __attribute__((packed));
 	
 typedef struct	BluetoothHCIEventLEConnectionUpdateCompleteResults		BluetoothHCIEventLEConnectionUpdateCompleteResults;
 struct			BluetoothHCIEventLEConnectionUpdateCompleteResults
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/IOBluetoothUserLib.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUserLib.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/IOBluetoothUserLib.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUserLib.h	2019-05-23 22:23:42.000000000 -0700
@@ -49,17 +49,17 @@
 	@abstract	Returns the BluetoothObjectID passed as an argument to an auto-launched app.
 	@discussion	When an application gets auto-launched by the bluetoothd process (as a result of an incoming connection
 				to an appropriately configured service), it has a BluetoothObjectID passed to it on the command
-				line.  To get the BluetoothObjectID, simply pass the argc and argv parameters received in main()
+				line.  To get the BluetoothObjectID, simply pass the argc and argv parameters received in main(void)
 				to this function.  The returned BluetoothObjectID can then be used to find the appropriate
 				IOBluetoothL2CAPChannel or IOBluetoothRFCOMMChannel depending on the type of service (using 
-				IOBluetoothL2CAPChannelCreateFromObjectID() or IOBluetoothRFCOMMChannelCreateFromObjectID.)
+				IOBluetoothL2CAPChannelCreateFromObjectID(void) or IOBluetoothRFCOMMChannelCreateFromObjectID.)
 
 				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
 				***		You should transition your code to Objective-C equivalents.
 				***		This API may be removed any time in the future.
 
-    @param		argc The argc parameter passed to main()
-	@param		argv The argv parameter passed to main()
+    @param        argc The argc parameter passed to main()
+	@param        argv The argv parameter passed to main()
 	@result		Returns the BluetoothObjectID passed in the given arguments.  If no ID is present,
 				kIOBluetoothObjectIDNULL is returned.
 */
@@ -158,93 +158,18 @@
 	@param		device	A Bluetooth Device to ignore.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern	void	IOBluetoothIgnoreHIDDevice( IOBluetoothDeviceRef	device );
 
 //--------------------------------------------------------------------------------------------------------------------------
 /*!	@function	IOBluetoothRemoveIgnoredHIDDevice
-	@abstract	The counterpart to the above IOBluetoothIgnoreHIDDevice() API.
+	@abstract    The counterpart to the above IOBluetoothIgnoreHIDDevice() API.
 	@param		device	A Bluetooth Device to "un"ignore.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern	void	IOBluetoothRemoveIgnoredHIDDevice( IOBluetoothDeviceRef	device );
 
-
-#if 0
-#pragma mark -
-#pragma mark === SDP ===
-#endif
-
-//--------------------------------------------------------------------------------------------------------------------------
-/*!	@function	IOBluetoothAddServiceDict
-	@abstract	Adds a service to the local SDP server.
-    @discussion	Each entry in the dictionary representing the service contains the individual attributes.  Each
-                attribute in the dict is keyed by a string that must begin with a hex number representing the
-                attribute ID.  The key string may contain additional characters if desired as long as they 
-                follow a space after the ID hex string.  The attribute value must follow the dictionary format 
-                described by IOBluetoothSDPDataElement.  This dictionary format allows a service dict to be
-                created as a plist file and then loaded into the system rather than built up in code.  See the
-                example code for an example of how can be done.
-                
-                If the service record handle, L2CAP PSM or RFCOMM channel ID specified in the dictionary are in
-                use, an alternate one will be assigned.
-                
-                In addition to attributes that represent the service itself, additional attributes may be specified
-				that control the local behavior of the service.  To specify these local attributes, an additional
-				property titled "LocalAttributes" may be added to the root of the service dict.  The value of this 
-				property must be a dictionary that contains the individual local attributes.
-				
-				Currently, only two local attributes are supported: "Persistent" and "TargetApplication".
-				
-				The "Persistent" local attribute must be either a boolean or number representing whether the service
-				should be persistent.  A persistent service will be saved off and restored any time the Bluetooth
-				hardware is present.  It will persist through reboots and can only be removed by calling 
-				IOBluetoothRemoveServiceWithRecordHandle().  This attribute is optional.  By default, if no 
-				"Persistent" local property is present,	the service will only exist temporarily.  It will 
-				be removed either when IOBluetoothRemoveServiceWithRecordHandle() is called or when the client 
-				application exits.
-				
-				The "TargetApplication" local attribute is used to specify an application to be launched when a 
-				remote device attempts to connect to the service (by opening either an L2CAP or RFCOMM channel of
-				the type specified in the service).  This value must be a string representing the absolute path to
-				the target executable (not just the .app wrapper - i.e. 
-				/System/Library/CoreServices/OBEXAgent.app/Contents/MacOS/OBEXAgent).  This attribute is optional.
-				If no "TargetApplication" local attribute is specified, no special action will take place when an
-				incoming connection to the service is created.  It is up to the client to be monitoring for the
-				connection and to do the right thing when one appears.
-				
-				The "LocalAttributes" property is optional.  If it is not specified, by default the created service
-				is transient and will be removed when the client exits.
-                
-                Additional local attributes to further control incoming services will be added in the future.
-                
-	@param		serviceDict	A dictionary containing the attributes for the new service
-	@param		outServiceRecord A pointer to the newly created IOBluetoothSDPServiceRecordRef.  The assigned RFCOMM
-				channel ID can be retrieved from the service record (as can other assigned parameters.)  This value 
-				only gets set if kIOReturnSuccess is returned.  The caller is responsible for releasing the 
-				IOBluetoothSDPServiceRecordRef when done.
-	@result		Returns kIOReturnSuccess if successful.
- 
- THIS CALL IS DEPRECATED IN 10.9.  PLEASE USE +[IOBluetoothSDPServiceRecord publishedServiceRecordWithDictionary:]
-
-*/
-
-extern IOReturn IOBluetoothAddServiceDict(CFDictionaryRef serviceDict, IOBluetoothSDPServiceRecordRef *outServiceRecord) DEPRECATED_IN_MAC_OS_X_VERSION_10_9_AND_LATER;
-
-//--------------------------------------------------------------------------------------------------------------------------
-/*!	@function	IOBluetoothRemoveServiceWithRecordHandle
-	@abstract	Removes the given service from the local SDP server.
-	@discussion	The service record handle passed to this function must match the handle in the service record returned by 
-                IOBluetoothAddServiceDict.
-	@param		serviceRecordHandle The handle of the service to be removed.
-	@result		Returns kIOReturnSuccess if successful.
- 
-    THIS CALL IS DEPRECATED IN 10.9.  PLEASE USE -[IOBluetoothSDPServiceRecord removeServiceRecord]
-
-*/
-
-extern IOReturn IOBluetoothRemoveServiceWithRecordHandle( BluetoothSDPServiceRecordHandle serviceRecordHandle ) DEPRECATED_IN_MAC_OS_X_VERSION_10_9_AND_LATER;
-
-
 #if 0
 #pragma mark -
 #pragma mark === Notifications ===
@@ -264,8 +189,7 @@
     @param userRefCon	(void *) This user defined parameter was provided during the original call to register
 						the notification.
     @param inRef		(IOBluetoothUserNotificationRef) The notification responsible for sending the notification.
-    @param status		(IOBluetoothObjectRef) The object that originated the notification.
-    @result None.
+    @param objectRef	(IOBluetoothObjectRef) The object that originated the notification.
 */
 
 typedef void (*IOBluetoothUserNotificationCallback)( 	void * userRefCon,
@@ -279,9 +203,9 @@
 				it will no longer call the callback.  Additionally, once this function has been called the
 				target IOBluetoothUserNotificationRef is no longer valid.
     @param	notificationRef The target IOBluetoothUserNotificationRef to be unregistered
-    @result None.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 void IOBluetoothUserNotificationUnregister( IOBluetoothUserNotificationRef notificationRef );
 
 /*!
@@ -291,13 +215,14 @@
 	@param		callback	The callback to be called when a new connection is made
 	@param		inRefCon	Client-supplied refCon to be passed to the callback.
 	@result		Returns an IOBluetoothUserNotificationRef representing the outstanding device connect notification.
-				To unregister the notification, call IOBluetoothUserNotificationUnregister() with the returned
+				To unregister the notification, call IOBluetoothUserNotificationUnregister(void) with the returned
 				IOBluetoothUserNotificationRef.  If an error is encountered creating the notification, NULL is returned.  
 				The returned IOBluetoothUserNotificationRef will be valid for as long as the notification is registered.
 				It is not necessary to retain the result.  Once the notification is unregistered, it will no longer
 				be valid.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 IOBluetoothUserNotificationRef IOBluetoothRegisterForDeviceConnectNotifications(	IOBluetoothUserNotificationCallback callback,
                                                                                     void * inRefCon );
 
@@ -308,13 +233,14 @@
 	@param		callback	The callback to be called when the target's connection is destroyed
 	@param		inRefCon	Client-supplied refCon to be passed to the callback.
 	@result		Returns an IOBluetoothUserNotificationRef representing the outstanding device disconnect notification.
-				To unregister the notification, call IOBluetoothUserNotificationUnregister() with the returned
+				To unregister the notification, call IOBluetoothUserNotificationUnregister(void) with the returned
 				IOBluetoothUserNotificationRef.  If an error is encountered creating the notification, NULL is returned.  
 				The returned IOBluetoothUserNotificationRef will be valid for as long as the notification is registered.
 				It is not necessary to retain the result.  Once the notification is unregistered, it will no longer
 				be valid.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 IOBluetoothUserNotificationRef IOBluetoothDeviceRegisterForDisconnectNotification(	IOBluetoothDeviceRef inDevice,
                                                                                     IOBluetoothUserNotificationCallback callback,
                                                                                     void * inRefCon );
@@ -326,13 +252,14 @@
 	@param		callback	The callback to be called when a new L2CAP channel is opened.
 	@param		inRefCon	Client-supplied refCon to be passed to the callback.
 	@result		Returns an IOBluetoothUserNotificationRef representing the outstanding L2CAP channel notification.
-				To unregister the notification, call IOBluetoothUserNotificationUnregister() with the returned
+				To unregister the notification, call IOBluetoothUserNotificationUnregister(void) with the returned
 				IOBluetoothUserNotificationRef.  If an error is encountered creating the notification, NULL is returned.  
 				The returned IOBluetoothUserNotificationRef will be valid for as long as the notification is registered.
 				It is not necessary to retain the result.  Once the notification is unregistered, it will no longer
 				be valid.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 IOBluetoothUserNotificationRef IOBluetoothRegisterForL2CAPChannelOpenNotifications(	IOBluetoothUserNotificationCallback callback,
                                                                                     void *inRefCon );
 
@@ -343,17 +270,18 @@
 	@discussion	The given callback will be called whenever any L2CAP channel is opened.
 	@param		callback	The callback to be called when a new L2CAP channel is opened.
 	@param		inRefCon	Client-supplied refCon to be passed to the callback.
-	@param		psm			PSM to match a new L2CAP channel.  If the PSM doesn't matter, 0 may be passed in.
+	@param		inPSM		PSM to match a new L2CAP channel.  If the PSM doesn't matter, 0 may be passed in.
 	@param		inDirection	The desired direction of the L2CAP channel - kIOBluetoothUserNotificationChannelDirectionAny
 				if the direction doesn't matter.
 	@result		Returns an IOBluetoothUserNotificationRef representing the outstanding L2CAP channel notification.
-				To unregister the notification, call IOBluetoothUserNotificationUnregister() with the returned
+				To unregister the notification, call IOBluetoothUserNotificationUnregister(void) with the returned
 				IOBluetoothUserNotificationRef.  If an error is encountered creating the notification, NULL is returned.  
 				The returned IOBluetoothUserNotificationRef will be valid for as long as the notification is registered.
 				It is not necessary to retain the result.  Once the notification is unregistered, it will no longer
 				be valid.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 IOBluetoothUserNotificationRef IOBluetoothRegisterForFilteredL2CAPChannelOpenNotifications(	IOBluetoothUserNotificationCallback callback,
                                                                                             void * inRefCon,
                                                                                             BluetoothL2CAPPSM inPSM,
@@ -367,13 +295,14 @@
 	@param		callback	Callback to be called when the L2CAP channel is closed.
 	@param		inRefCon	Client-supplied refCon to be passed to the callback.
 	@result		Returns an IOBluetoothUserNotificationRef representing the outstanding L2CAP channel close notification.
-				To unregister the notification, call IOBluetoothUserNotificationUnregister() with the returned
+				To unregister the notification, call IOBluetoothUserNotificationUnregister(void) with the returned
 				IOBluetoothUserNotificationRef.  If an error is encountered creating the notification, NULL is returned.  
 				The returned IOBluetoothUserNotificationRef will be valid for as long as the notification is registered.
 				It is not necessary to retain the result.  Once the notification is unregistered, it will no longer
 				be valid.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 IOBluetoothUserNotificationRef IOBluetoothL2CAPChannelRegisterForChannelCloseNotification(	IOBluetoothL2CAPChannelRef channel,
                                                                                             IOBluetoothUserNotificationCallback callback,
                                                                                             void *inRefCon );
@@ -385,13 +314,14 @@
 	@param		callback	The callback to be called when a new RFCOMM channel is opened.
 	@param		inRefCon	Client-supplied refCon to be passed to the callback.
 	@result		Returns an IOBluetoothUserNotificationRef representing the outstanding RFCOMM channel notification.
-				To unregister the notification, call IOBluetoothUserNotificationUnregister() with the returned
+				To unregister the notification, call IOBluetoothUserNotificationUnregister(void) with the returned
 				IOBluetoothUserNotificationRef.  If an error is encountered creating the notification, NULL is returned.  
 				The returned IOBluetoothUserNotificationRef will be valid for as long as the notification is registered.
 				It is not necessary to retain the result.  Once the notification is unregistered, it will no longer
 				be valid.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 IOBluetoothUserNotificationRef IOBluetoothRegisterForRFCOMMChannelOpenNotifications(	IOBluetoothUserNotificationCallback callback,
                                                                                         void * inRefCon );
 
@@ -402,17 +332,18 @@
 	@discussion	The given callback will be called whenever any RFCOMM channel is opened.
 	@param		callback	The callback to be called when a new RFCOMM channel is opened.
 	@param		inRefCon	Client-supplied refCon to be passed to the callback.
-	@param		channeLID	RFCOMM channel ID to match a new RFCOMM channel.  If the channel ID doesn't matter, 0 may be passed in.
+	@param		channelID	RFCOMM channel ID to match a new RFCOMM channel.  If the channel ID doesn't matter, 0 may be passed in.
 	@param		inDirection	The desired direction of the RFCOMM channel - kIOBluetoothUserNotificationChannelDirectionAny
 				if the direction doesn't matter.
 	@result		Returns an IOBluetoothUserNotificationRef representing the outstanding RFCOMM channel notification.
-				To unregister the notification, call IOBluetoothUserNotificationUnregister() with the returned
+				To unregister the notification, call IOBluetoothUserNotificationUnregister(void) with the returned
 				IOBluetoothUserNotificationRef.  If an error is encountered creating the notification, NULL is returned.  
 				The returned IOBluetoothUserNotificationRef will be valid for as long as the notification is registered.
 				It is not necessary to retain the result.  Once the notification is unregistered, it will no longer
 				be valid.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 IOBluetoothUserNotificationRef IOBluetoothRegisterForFilteredRFCOMMChannelOpenNotifications(	IOBluetoothUserNotificationCallback callback,
                                                                                                 void * inRefCon,
                                                                                                 BluetoothRFCOMMChannelID channelID,
@@ -422,38 +353,21 @@
     @function	IOBluetoothRFCOMMChannelRegisterForChannelCloseNotification
 	@abstract	Allows a client to register for a channel close notification.
     @discussion	The given callback will be called when the RFCOMM channel is closed.
-	@param		channel		The target RFCOMM channel
+	@param		inChannel	The target RFCOMM channel
 	@param		callback	Callback to be called when the RFCOMM channel is closed.
 	@param		inRefCon	Client-supplied refCon to be passed to the callback.
 	@result		Returns an IOBluetoothUserNotificationRef representing the outstanding RFCOMM channel close notification.
-				To unregister the notification, call IOBluetoothUserNotificationUnregister() with the returned
+				To unregister the notification, call IOBluetoothUserNotificationUnregister(void) with the returned
 				IOBluetoothUserNotificationRef.  If an error is encountered creating the notification, NULL is returned.  
 				The returned IOBluetoothUserNotificationRef will be valid for as long as the notification is registered.
 				It is not necessary to retain the result.  Once the notification is unregistered, it will no longer
 				be valid.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 IOBluetoothUserNotificationRef IOBluetoothRFCOMMChannelRegisterForChannelCloseNotification(	IOBluetoothRFCOMMChannelRef inChannel,
                                                                                             IOBluetoothUserNotificationCallback callback,
                                                                                             void * inRefCon );
-        
-/*!
- @function	IOBluetoothAddSCOAudioDevice
- @abstract   Creates a persistent audio driver that will route audio data to/from the specified device.
- @discussion In 10.9 this is not needed and does nothing.
- @param		device	A paired Bluetooth audio device
- @param		configDict	Configuration dictionary containing a description of the audio controls to be attached to the driver.  Passing NULL will result in default controls
- @result		Returns kIOReturnSuccess if the audio driver was successfully created, error if hardware does not support SCO or device is not paired. On 10.9 it will always return kIOReturnSuccess.
- */
-extern IOReturn IOBluetoothAddSCOAudioDevice( IOBluetoothDeviceRef device, CFDictionaryRef configDict ) DEPRECATED_IN_MAC_OS_X_VERSION_10_9_AND_LATER;
-
-/*!
- @function	IOBluetoothRemoveSCOAudioDevice
- @abstract   Removes a persistent audio driver for a device that had already been added using IOBluetoothAddAudioDevice(). In 10.9 this is not needed and does nothing.
- @param		device	Bluetooth audio device to remove
- @result		Returns kIOReturnSuccess if the audio driver was successfully removed. On 10.9 it will always return kIOReturnSuccess
- */
-extern IOReturn IOBluetoothRemoveSCOAudioDevice( IOBluetoothDeviceRef device ) DEPRECATED_IN_MAC_OS_X_VERSION_10_9_AND_LATER;
 
 
 #ifdef	__cplusplus
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/IOBluetoothUtilities.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUtilities.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/IOBluetoothUtilities.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/IOBluetoothUtilities.h	2019-05-23 22:23:42.000000000 -0700
@@ -30,6 +30,7 @@
 	@discussion	Pass in most types of strings, such as "001122334455" or "00-11-22-33-44-55" and the conversion should be successful. Also, you should have 2 characters per byte for the conversion to work properly.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern	IOReturn	IOBluetoothNSStringToDeviceAddress( NSString * inNameString, BluetoothDeviceAddress * outDeviceAddress );
 
 //---------------------------------------------------------------------------------------------------------------------------
@@ -40,6 +41,7 @@
 	@discussion	The resultant string will be in this format: "00-11-22-33-44-55"
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern	NSString *	IOBluetoothNSStringFromDeviceAddress( const BluetoothDeviceAddress *deviceAddress );
 
 //---------------------------------------------------------------------------------------------------------------------------
@@ -50,6 +52,7 @@
 @discussion	The resultant string will be in this format: "00:11:22:33:44:55"
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern  NSString *	IOBluetoothNSStringFromDeviceAddressColon(const BluetoothDeviceAddress *deviceAddress);
         
 #pragma mark -
@@ -63,6 +66,7 @@
 	@discussion	Not much to talk about.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern	Boolean		IOBluetoothIsFileAppleDesignatedPIMData( NSString* inFileName );
 
 //---------------------------------------------------------------------------------------------------------------------------
@@ -77,13 +81,21 @@
 					If one already exists, you will be returned: &#64"~Documents/TestFile #1.txt".
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern	NSString*	IOBluetoothGetUniqueFileNameAndPath( NSString* inName, NSString* inPath );
 		
 #else
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern	IOReturn	IOBluetoothCFStringToDeviceAddress( CFStringRef inNameString, BluetoothDeviceAddress * outDeviceAddress );
+
+API_UNAVAILABLE(ios, watchos, tvos)
 extern	CFStringRef	IOBluetoothCFStringFromDeviceAddress( const BluetoothDeviceAddress *deviceAddress );
+
+API_UNAVAILABLE(ios, watchos, tvos)
 extern	Boolean		IOBluetoothIsFileAppleDesignatedPIMDataAtCFStringPath( CFStringRef inFileName );
+
+API_UNAVAILABLE(ios, watchos, tvos)
 extern	CFStringRef	IOBluetoothGetUniqueFileNameAndWithCFStringPath( CFStringRef inName, CFStringRef inPath );
 		
 #endif /* __OBJC__ */
@@ -148,7 +160,10 @@
 	</i>
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern long		IOBluetoothPackData( void *ioBuffer, const char *inFormat, ... );
+
+API_UNAVAILABLE(ios, watchos, tvos)
 extern long		IOBluetoothPackDataList( void *ioBuffer, const char *inFormat, va_list inArgs );
 
 //---------------------------------------------------------------------------------------------------------------------------
@@ -199,7 +214,10 @@
 	</pre>
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern long		IOBluetoothUnpackData( ByteCount inBufferSize, const void *inBuffer, const char *inFormat, ... );
+
+API_UNAVAILABLE(ios, watchos, tvos)
 extern long		IOBluetoothUnpackDataList( ByteCount inBufferSize, const void *inBuffer, const char *inFormat, va_list inArgs );
 
 #pragma mark -
@@ -211,7 +229,8 @@
 	@result		Number of HID devices.
 */
 
-extern long IOBluetoothNumberOfAvailableHIDDevices();
+API_UNAVAILABLE(ios, watchos, tvos)
+extern long IOBluetoothNumberOfAvailableHIDDevices(void);
 
 //---------------------------------------------------------------------------------------------------------------------------
 /*!	@function	IOBluetoothNumberOfPointingHIDDevices
@@ -219,7 +238,8 @@
 	@result		Number of HID devices.
 */
 
-extern long IOBluetoothNumberOfPointingHIDDevices();
+API_UNAVAILABLE(ios, watchos, tvos)
+extern long IOBluetoothNumberOfPointingHIDDevices(void);
 
 //---------------------------------------------------------------------------------------------------------------------------
 /*!	@function	IOBluetoothNumberOfKeyboardHIDDevices
@@ -227,7 +247,8 @@
 	@result		Number of HID devices.
 */
 
-extern long IOBluetoothNumberOfKeyboardHIDDevices();
+API_UNAVAILABLE(ios, watchos, tvos)
+extern long IOBluetoothNumberOfKeyboardHIDDevices(void);
 
 //---------------------------------------------------------------------------------------------------------------------------
 /*!	@function	IOBluetoothNumberOfTabletHIDDevices
@@ -235,7 +256,8 @@
 	@result		Number of HID devices.
 */
 
-extern long IOBluetoothNumberOfTabletHIDDevices();
+API_UNAVAILABLE(ios, watchos, tvos)
+extern long IOBluetoothNumberOfTabletHIDDevices(void);
 
 //---------------------------------------------------------------------------------------------------------------------------
 /*!	@function	IOBluetoothFindNumberOfRegistryEntriesOfClassName
@@ -243,6 +265,7 @@
 	@result		Number of HID devices.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 extern long IOBluetoothFindNumberOfRegistryEntriesOfClassName( const char *deviceType );
 
 
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/OBEX.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/OBEX.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/OBEX.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/OBEX.h	2019-05-23 22:23:42.000000000 -0700
@@ -817,492 +817,9 @@
 
 // C API OBEXSessionEvent callback.
 
+API_UNAVAILABLE(ios, watchos, tvos)
 typedef	void	(*OBEXSessionEventCallback)	( const OBEXSessionEvent * inEvent );
 
-
-#if 0
-#pragma mark -
-#pragma mark ======= Session Destroyers/Accessors =======
-#endif
-
-//===========================================================================================================================
-//	Session Destroyers/Accessors
-//===========================================================================================================================
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionDelete
-	@abstract	Destroy an OBEX session. If connections are open, they will (eventually) be terminated for you.
-	@param		inSessionRef	A valid service reference.
-	@result		An error code value. 0 if successful.
-	@discussion	
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionDelete( OBEXSessionRef inSessionRef )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionHasOpenOBEXConnection
-	@abstract	Allows you to test the session for an open OBEX connection for a particular session.
-	@param		inSessionRef	A valid session reference.
-	@param		outIsConnected	A valid ptr to an OBEXSessionRef; will contain the newly created session if return
-								value is kOBEXSuccess.
-	@result		An error code value. 0 if successful.
-	@discussion	This method will return true only if (a) you are transport-connected to another OBEX target and
-				(b) an OBEX Connect command has been issued and received successfully.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionHasOpenOBEXConnection(	OBEXSessionRef	inSessionRef,
-												Boolean *		outIsConnected )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionGetMaxPacketLength
-	@abstract	Gets current max packet length.
-	@param		inSessionRef	A valid session reference.
-	@param		outLength		Max packet length.
-	@result		An error code value. 0 if successful.
-	@discussion	This value *could* change before and after a connect command has been sent or a connect
-				command response has been received, since the recipient could negotiate a lower max packet size.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionGetMaxPacketLength( OBEXSessionRef inSessionRef, OBEXMaxPacketLength * outLength )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionGetAvailableCommandPayloadLength
-	@abstract	Gets space available for your data for a particular command you are trying to send.
-	@param		inSessionRef	A valid session reference.
-	@param		inOpCode		An opcode of what command you are trying to send.
-	@param		outLength		Space available for your header data in the payload area for a particular command. 
-	@result		An error code value. 0 if successful.
-	@discussion	The OBEXSession takes care of packaging OBEX opcodes and other information into the proper packet format,
-				allowing you to focus on sending the proper OBEX headers in your commands and command responses. This formatting
-				and datas requires a small bit of information that varies depending on what command or response you are
-				sending. Thus, you should call this function to find out how much space will be left for your headers
-				before you send the command, allowing you to properly chop up your headers before sending them. This will
-				guarantee that (a) you use up all the available space in a packet and (b) that you do not get an error
-				trying to send too much information at once.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionGetAvailableCommandPayloadLength( OBEXSessionRef inSessionRef, OBEXOpCode inOpCode, OBEXMaxPacketLength * outLength )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionGetAvailableCommandResponsePayloadLength
-	@abstract	Gets space available for your data for a particular command response you are trying to send.
-	@param		inSessionRef	A valid session reference.
-	@param		inOpCode		A command opcode that you are responding to. For example, if you receiving a Put command,
-								and want to send back a "bad request" response, you should still pass in the Put command
-								opcode for that response.
-	@param		outLength		Space available for your header data in the payload area for a particular command. 
-	@result		An error code value. 0 if successful.
-	@discussion	The OBEXSession takes care of packaging OBEX opcodes and other information into the proper packet format,
-				allowing you to focus on sending the proper OBEX headers in your commands and command responses. This formatting
-				and datas requires a small bit of information that varies depending on what command or response you are
-				sending. Thus, you should call this function to find out how much space will be left for your headers
-				before you send the command, allowing you to properly chop up your headers before sending them. This will
-				guarantee that (a) you use up all the available space in a packet and (b) that you do not get an error
-				trying to send too much information at once.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionGetAvailableCommandResponsePayloadLength( OBEXSessionRef inSessionRef, OBEXOpCode inOpCode, OBEXMaxPacketLength * outLength )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-#if 0
-#pragma mark -
-#pragma mark ======= Client Session API =======
-#endif
-
-//===========================================================================================================================
-//	Client Session API
-//===========================================================================================================================
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionConnect
-	@abstract	Establishes an OBEX connection to the target device for the session. If a transport connection is not
-				open yet, it will be opened if possible.
-	@param		inSessionRef			A valid session reference.
-	@param		inFlags					Flags, as defined in the OBEX spec for this command.
-	@param		inMaxPacketLength		Maximum packet length you wish to allow. May be negiotiated with host to be less
-										or more than you specify.
-	@param		inOptionalHeaders		Ptr to optional headers you can supply to the command. DO NOT dispose of this
-										pointer until you callback is called with a success.
-	@param		inOptionalHeadersLength	Size of data at the specified ptr.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback parameter will
-				result in an error. If you have already established an OBEX connection and you call this again you will
-				get an 'kOBEXSessionAlreadyConnectedError' as a result.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionConnect(	OBEXSessionRef	inSessionRef,
-								OBEXFlags					inFlags,
-								OBEXMaxPacketLength			inMaxPacketLength,
-								void* 						inOptionalHeaders,
-								size_t						inOptionalHeadersLength,
-								OBEXSessionEventCallback	inCallback,
-								void *						inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-											
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionDisconnect
-	@abstract	Send a disconnect command to a remote OBEX server.
-	@param		inSessionRef			A valid session reference.
-	@param		inOptionalHeaders		Ptr to optional headers you can supply to the command. DO NOT dispose of this
-										pointer until you callback is called with a success.
-	@param		inOptionalHeadersLength	Size of data at the specified ptr.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionDisconnect(	OBEXSessionRef					inSessionRef,
-									void*	 						inOptionalHeaders,
-									size_t							inOptionalHeadersLength,
-									OBEXSessionEventCallback		inCallback,
-									void *							inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionPut
-	@abstract	Send a put command to a remote OBEX server.
-	@param		inSessionRef		A valid session reference.
-	@param		inIsFinalChunk		TRUE or FALSE - is this the last chunk of header data for this PUT.
-	@param		inHeadersData		Headers containing data to PUT. Don't include your body header data here.
-	@param		inHeadersDataLength	Size of header data. Don't include your body header data here.
-	@param		inBodyData			Data for the BODY header to PUT. DO NOT package your data in an actual BODY header,
-									this will be done for you, based on the finalChunk flag you pass in above (since based on
-									this flag the header ID will be either a BODY or ENDOFBODY header).
-	@param		inBodyDataLength	Size of Data for the BODY header to PUT.
-	@param		inCallback			A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon		Optional parameter; can contain anything you wish. Will be returned in your callback
-									just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionPut(	OBEXSessionRef					inSessionRef,
-							Boolean							inIsFinalChunk,
-							void* 							inHeadersData,
-							size_t							inHeadersDataLength,
-							void* 							inBodyData,
-							size_t							inBodyDataLength,
-							OBEXSessionEventCallback		inCallback,
-							void *							inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-										
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionGet
-	@abstract	Send a get command to a remote OBEX server.
-	@param		inSessionRef		A valid session reference.
-	@param		inIsFinalChunk		TRUE or FALSE - is this the last chunk of header data for this GET.
-	@param		inHeadersData		Headers containing data to GET.
-	@param		inHeadersDataLength	Size of header data.
-	@param		inCallback			A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon		Optional parameter; can contain anything you wish. Will be returned in your callback
-								just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionGet(	OBEXSessionRef				inSessionRef,
-							Boolean						inIsFinalChunk,
-							void* 						inHeadersData,
-							size_t						inHeadersDataLength,
-							OBEXSessionEventCallback	inCallback,
-							void*						inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-										
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionAbort
-	@abstract	Send an abort command to a remote OBEX server.
-	@param		inSessionRef			A valid session reference.
-	@param		inOptionalHeaders		Ptr to optional headers you can supply to the command. DO NOT dispose of this
-										pointer until you callback is called with a success.
-	@param		inOptionalHeadersLength	Size of data at the specified ptr.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionAbort(	OBEXSessionRef				inSessionRef,
-								void* 						inOptionalHeaders,
-								size_t						inOptionalHeadersLength,
-								OBEXSessionEventCallback	inCallback,
-								void *						inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-											
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionSetPath
-	@abstract	Send a set path command to a remote OBEX server.
-	@param		inSessionRef			A valid session reference.
-	@param		inFlags					Flags, as defined in the OBEX spec for this command.
-	@param		inConstants				Constants, as defined in the OBEX spec for this command.
-	@param		inOptionalHeaders		Ptr to optional headers you can supply to the command. DO NOT dispose of this
-										pointer until you callback is called with a success.
-	@param		inOptionalHeadersLength	Size of data at the specified ptr.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionSetPath(	OBEXSessionRef				inSessionRef,
-								OBEXFlags					inFlags,
-								OBEXConstants				inConstants,
-								void* 						inOptionalHeaders,
-								size_t						inOptionalHeadersLength,
-								OBEXSessionEventCallback	inCallback,
-								void*						inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-#if 0
-#pragma mark -
-#pragma mark ======= Server Session API =======
-#endif
-
-//===========================================================================================================================
-//	Server Session API
-//===========================================================================================================================
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionConnectResponse
-	@abstract	Send a response to a connect command to the remote client.
-	@param		inSessionRef			A valid session reference.
-	@param		inResponseOpCode		What response code you want to send to the remote client.
-	@param		inFlags					Flags, as defined in the OBEX spec for this command.
-	@param		inMaxPacketLength		Max packet length you want to support. Must be smaller or equal to the max packet
-										length specified by the remote client. 
-	@param		inOptionalHeaders		Ptr to optional headers you can supply to the command. DO NOT dispose of this
-										pointer until you callback is called with a success.
-	@param		inOptionalHeadersLength	Size of data at the specified ptr.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionConnectResponse(	OBEXSessionRef						inSessionRef,
-										OBEXOpCode							inResponseOpCode,
-										OBEXFlags							inFlags,
-										OBEXMaxPacketLength					inMaxPacketLength,
-										void* 								inOptionalHeaders,
-										size_t								inOptionalHeadersLength,
-										OBEXSessionEventCallback			inCallback,
-										void *								inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionDisconnectResponse
-	@abstract	Send a response to a disconnect command to the remote client.
-	@param		inSessionRef			A valid session reference.
-	@param		inResponseOpCode		What response code you want to send to the remote client.
-	@param		inOptionalHeaders		Ptr to optional headers you can supply to the command. DO NOT dispose of this
-										pointer until you callback is called with a success.
-	@param		inOptionalHeadersLength	Size of data at the specified ptr.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-										
-OBEXError	OBEXSessionDisconnectResponse(	OBEXSessionRef							inSessionRef,
-											OBEXOpCode								inResponseOpCode,
-											void* 									inOptionalHeaders,
-											size_t									inOptionalHeadersLength,
-											OBEXSessionEventCallback				inCallback,
-											void *									inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-											
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionGetResponse
-	@abstract	Send a response to a get command to the remote client.
-	@param		inSessionRef			A valid session reference.
-	@param		inResponseOpCode		What response code you want to send to the remote client.
-	@param		inOptionalHeaders		Ptr to optional headers you can supply to the command. DO NOT dispose of this
-										pointer until you callback is called with a success.
-	@param		inOptionalHeadersLength	Size of data at the specified ptr.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-	
-OBEXError	OBEXSessionGetResponse(	OBEXSessionRef						inSessionRef,
-									OBEXOpCode							inResponseOpCode,
-									void* 								inOptionalHeaders,
-									size_t								inOptionalHeadersLength,
-									OBEXSessionEventCallback			inCallback,
-									void *								inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionPutResponse
-	@abstract	Send a response to a put command to the remote client.
-	@param		inSessionRef			A valid session reference.
-	@param		inResponseOpCode		What response code you want to send to the remote client.
-	@param		inOptionalHeaders		Ptr to optional headers you can supply to the command. DO NOT dispose of this
-										pointer until you callback is called with a success.
-	@param		inOptionalHeadersLength	Size of data at the specified ptr.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-	
-OBEXError	OBEXSessionPutResponse(	OBEXSessionRef						inSessionRef,
-									OBEXOpCode							inResponseOpCode,
-									void* 								inOptionalHeaders,
-									size_t								inOptionalHeadersLength,
-									OBEXSessionEventCallback			inCallback,
-									void *								inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionAbortResponse
-	@abstract	Send a response to a abort command to the remote client.
-	@param		inSessionRef			A valid session reference.
-	@param		inResponseOpCode		What response code you want to send to the remote client.
-	@param		inOptionalHeaders		Ptr to optional headers you can supply to the command. DO NOT dispose of this
-										pointer until you callback is called with a success.
-	@param		inOptionalHeadersLength	Size of data at the specified ptr.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionAbortResponse(	OBEXSessionRef						inSessionRef,
-										OBEXOpCode							inResponseOpCode,
-										void* 								inOptionalHeaders,
-										size_t								inOptionalHeadersLength,
-										OBEXSessionEventCallback			inCallback,
-										void *								inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;		
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionSetPathResponse
-	@abstract	Send a response to a set path command to the remote client.
-	@param		inSessionRef			A valid session reference.
-	@param		inResponseOpCode		What response code you want to send to the remote client.
-	@param		inOptionalHeaders		Ptr to optional headers you can supply to the command. DO NOT dispose of this
-										pointer until you callback is called with a success.
-	@param		inOptionalHeadersLength	Size of data at the specified ptr.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	As all commands for OBEX sessions, this command is asynchronous only. A NULL callback paramter will
-				result in an error.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionSetPathResponse(	OBEXSessionRef						inSessionRef,
-										OBEXOpCode							inResponseOpCode,
-										void* 								inOptionalHeaders,
-										size_t								inOptionalHeadersLength,
-										OBEXSessionEventCallback			inCallback,
-										void *								inUserRefCon )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionSetServerCallback
-	@param		inSessionRef			A valid session reference.
-	@param		inCallback				A valid callback. Will be called for progress, errors and completion by server
-										sessions only.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	Sets callback to be used when an event occurs on an OBEXSession. This is important for OBEX servers, as you
-				will need a way to be called back when the first command is sent to you. So, be sure to set yourself
-				up to listen for events when you are ready to receive them.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	OBEXSessionSetServerCallback(	OBEXSessionRef						inSessionRef,
-											OBEXSessionEventCallback			inCallback,
-											void *								inUserRefCon	)	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-
-#if 0
-#pragma mark -
-#pragma mark ======= Utilities API =======
-#endif
-
 // vCard charsets
 
 #define		kCharsetStringISO88591			"CHARSET=ISO-8859-1"
@@ -1314,128 +831,6 @@
 #define		kEncodingStringBase64			"BASE-64"
 #define		kEncodingString8Bit				"8BIT"
 
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXCreateVCard
-	@abstract	Creates a formatted vCard, ready to be sent over OBEX or whatever.
-	@param		inNameCharset					A pointer to the charset data used for the name. Pass in a #defined charset
-												for ease of use.
-	@param		inNameCharsetLength				Length of name charset assed in above.
-	@param		inFirstName						Pointer to data with Person's first name.
-	@param		inFirstNameLength				Length of Person's first name passed in above.
-	@param		inLastName						Pointer to data with Person's last name.
-	@param		inLastNameLength				Length of Person's last name passed in above.
-	@param		inFriendlyName					Pointer to data with Person's Friendly name.
-	@param		inFriendlyNameLength			Length of Person's Friendly name passed in above.
-	@param		inHomePhone						Pointer to data with Person's Home phone number.
-	@param		inHomePhoneLength				Length of Person's Home phone number passed in above.
-	@param		inWorkPhone						Work phone number.
-	@param		inWorkPhoneLength				Length of Person's Work phone number passed in above.
-	@param		inCellPhone						Cell phone number.
-	@param		inCellPhoneLength				Length of Person's Cell phone number passed in above.
-	@param		inFaxPhone						Fax phone number.
-	@param		inFaxPhoneLength				Length of Person's Fax phone number passed in above.
-	@param		inEMailAddress					EMailAddress of person.
-	@param		inEMailAddressLength			Length of Person's EMailAddress passed in above.
-	@param		inEMailAddressCharset			Charset of EMailAddress of person.
-	@param		inEMailAddressCharsetLength		Length of Person's EMailAddress charset passed in above.
-	@param		inOrganization					Pointer to Organization/business data.
-	@param		inOrganizationLength			Length of Organization/business data.
-	@param		inOrganizationCharset			Pointer to the charset the Organization/business is in.
-	@param		inOrganizationCharsetLength		Length of data for the Organization/business charset.
-	@param		inTitle							Pointer to data with Title of person in biz/org.
-	@param		inTitleLength					Length of Title of person in biz/org.
-	@param		inOrganizationCharset			Pointer to the charset the Title is in.
-	@param		inOrganizationCharsetLength		Length of data for the Title charset.
-	@result		An CFDataRef containing the compiled data. nil if we failed.
-	@discussion	All parameters are optional. The CFDataRef returned to you is NOT retained. Retain it if you want to keep it.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-CFDataRef	OBEXCreateVCard(	const void *	inFirstName,
-							uint32_t		inFirstNameLength,
-							const void *	inLastName,
-							uint32_t		inLastNameLength,
-							const void *	inFriendlyName,
-							uint32_t		inFriendlyNameLength,
-							const void *	inNameCharset,
-							uint32_t		inNameCharsetLength,
-							const void *	inHomePhone,
-							uint32_t		inHomePhoneLength,
-							const void *	inWorkPhone,
-							uint32_t		inWorkPhoneLength,
-							const void *	inCellPhone,
-							uint32_t		inCellPhoneLength,
-							const void *	inFaxPhone,
-							uint32_t		inFaxPhoneLength,
-							const void *	inEMailAddress,
-							uint32_t		inEMailAddressLength,
-							const void *	inEMailAddressCharset,
-							uint32_t		inEMailAddressCharsetLength,
-							const void *	inOrganization,
-							uint32_t		inOrganizationLength,
-							const void *	inOrganizationCharset,
-							uint32_t		inOrganizationCharsetLength,
-							const void *	inTitle,
-							uint32_t		inTitleLength,
-							const void *	inTitleCharset,
-							uint32_t		inTitleCharsetLength	)	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXCreateVEvent
-	@abstract	Creates a formatted vEvent, ready to be sent over OBEX or whatever. You probably will embed the output
-				in a vCalendar event.
-	@param		inCharset			The Charset the passed data is in. Pass in a #defined charset for ease of use.
-	@param		inCharsetLength		The length of the Charset passed data.
-	@param		inEncoding			The encoding of the summary and location fields.
-	@param		inCharsetLength		The length of the Charset passed data.
-	@param		inEventStartDate	Start of event date, in the (ISO8601) format: YYYYMMDDTHHMMSS. e.g. 19960415T083000 = 8:30 am on April 15, 1996. All time values should be in LOCAL time.
-	@param		inCharsetLength		The length of the Charset passed data.
-	@param		inEventEndDate		End of event date.
-	@param		inCharsetLength		The length of the Charset passed data.
-	@param		inAlarmDate			Date of Alarm for event, in the format: YYYYMMDDTHHMMSS.
-	@param		inCharsetLength		The length of the Charset passed data.
-	@param		inCategory			Category of event, such as "MEETING" or "PHONE CALL".
-	@param		inCharsetLength		The length of the Charset passed data.
-	@param		inSummary			Summary of event. Max length is 36 bytes. Longer will result in a bad argument error.
-	@param		inCharsetLength		The length of the Charset passed data.
-	@param		inLocation			Summary of event. Max length is 20 bytes. Longer will result in a bad argument error.
-	@param		inCharsetLength		The length of the Charset passed data.
-	@param		inXIRMCLUID			The IRMC Local Unique Identifier Label, max length 12 bytes. Longer will result in
-									a bad argument error.
-	@param		inCharsetLength		The length of the Charset passed data.
-	@result		A valid CFDataRef - nil if we failed.
-	@discussion	All parameters are optional. The CFDataRef returned to you is NOT retained. Retain it if you want to keep it.
-				Be aware that certain devices such as Ericsson phones MUST have certain fields, such as a start and end date.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-CFDataRef		OBEXCreateVEvent(	const char *	inCharset,
-								uint32_t		inCharsetLength,
-								const char *	inEncoding,
-								uint32_t		inEncodingLength,
-								const char *	inEventStartDate,
-								uint32_t		inEventStartDateLength,
-								const char *	inEventEndDate,
-								uint32_t		inEventEndDateLength,
-								const char *	inAlarmDate,
-								uint32_t		inAlarmDateLength,
-								const char *	inCategory,
-								uint32_t		inCategoryLength,
-								const char *	inSummary,
-								uint32_t		inSummaryLength,
-								const char *	inLocation,
-								uint32_t		inLocationLength,
-								const char *	inXIRMCLUID,
-								uint32_t		inXIRMCLUIDLength			)	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-
-
 #pragma mark -
 #pragma mark ======= Header Contruction Kit =======
 
@@ -1446,13 +841,13 @@
 	Generally, the strategy is either you will have a ptr to some data full of headers, and you
 	can use OBEXGetHeaders to get you a easily-accessed CFDictionary (or NSDictionary) full of headers and
 	use the keys below to obtain the actual header values. Conversely, you can create a CFDictionary full
-	of headers using the OBEXAddXXXXXHeader() functions, and then pass this to an OBEX command using the
+	of headers using the OBEXAddXXXXXHeader(void) functions, and then pass this to an OBEX command using the
 	OBEXHeadersToBytes( headerDictionary ) function to get the raw bytes.
 */
 
 //---------------------------------------------------------------------------------------------------------------------------
 /*
-	These are defined keys to assist in locating headers in the dictionary of headers returned from the OBEXGetHeaders()
+	These are defined keys to assist in locating headers in the dictionary of headers returned from the OBEXGetHeaders(void)
 	function, described below.
 */
 
@@ -1524,6 +919,7 @@
 	</pre>
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 CFDictionaryRef OBEXGetHeaders( const void* inData, size_t inDataSize ) CF_RETURNS_RETAINED;
 
 //---------------------------------------------------------------------------------------------------------------------------
@@ -1560,6 +956,7 @@
 					
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 CFMutableDataRef OBEXHeadersToBytes( CFDictionaryRef dictionaryOfHeaders );
 
 #pragma mark -
@@ -1573,6 +970,7 @@
 	@discussion		Name header - OBEX Spec, 2.2.2: (2-byte) Null terminated unicode string.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddNameHeader(	CFStringRef				name,
 								CFMutableDictionaryRef	dictRef );
 							
@@ -1585,6 +983,7 @@
 	@discussion		Description header - OBEX Spec, 2.2.6: (2-byte) Null terminated unicode string.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddDescriptionHeader(	CFStringRef				description,
 									CFMutableDictionaryRef	dictRef );
 									
@@ -1597,6 +996,7 @@
 	@discussion		Count header - OBEX Spec, 2.2.1: 4 byte unsigned integer
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddCountHeader(	uint32_t				count,
 								CFMutableDictionaryRef	dictRef );
 
@@ -1609,6 +1009,7 @@
 	@discussion		Time4Byte headers - OBEX Spec, 2.2.5: 4 Bytes
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddTime4ByteHeader(	uint32_t				time4Byte,
 									CFMutableDictionaryRef	dictRef );
 
@@ -1621,6 +1022,7 @@
 	@discussion		Length header - OBEX Spec, 2.2.4: 4 byte unsigned integer
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddLengthHeader(	uint32_t				length,
 								CFMutableDictionaryRef	dictRef );
 								
@@ -1633,6 +1035,7 @@
 	@discussion		Type header - OBEX Spec, 2.2.3: 1-byte Null terminated ascii string.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddTypeHeader(	CFStringRef				type,
 								CFMutableDictionaryRef	dictRef );
 							
@@ -1645,6 +1048,7 @@
 	@discussion		TimeISO header - OBEX Spec, 2.2.5: Byte Sequence
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddTimeISOHeader(	const void*				inHeaderData,
 								uint32_t				inHeaderDataLength,
 								CFMutableDictionaryRef	dictRef );
@@ -1659,6 +1063,7 @@
 	@discussion		Target header - OBEX Spec, 2.2.7: Byte Sequence
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddTargetHeader(	const void*				inHeaderData,
 								uint32_t				inHeaderDataLength,
 								CFMutableDictionaryRef	dictRef );
@@ -1673,6 +1078,7 @@
 	@discussion		HTTP header - OBEX Spec, 2.2.8: Byte Sequence
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddHTTPHeader(	const void*				inHeaderData,
 								uint32_t				inHeaderDataLength,
 								CFMutableDictionaryRef	dictRef );
@@ -1687,7 +1093,8 @@
 	@result			Error code, kOBEXSuccess (0) if success.
 	@discussion		Body,EndOfBody headers - OBEX Spec, 2.2.9: Byte Sequence
 */
-							
+			
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddBodyHeader(	const void*				inHeaderData,
 								uint32_t				inHeaderDataLength,
 								Boolean					isEndOfBody,
@@ -1703,6 +1110,7 @@
 	@discussion		Who headers - OBEX Spec, 2.2.10: Byte Sequence
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddWhoHeader(	const void*				inHeaderData,
 							uint32_t				inHeaderDataLength,
 							CFMutableDictionaryRef	dictRef );
@@ -1721,6 +1129,7 @@
 										passed is not 4, a kOBEXBadArgumentError error will be returned. ***
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddConnectionIDHeader(	const void*				inHeaderData,
 										uint32_t				inHeaderDataLength,
 										CFMutableDictionaryRef	dictRef );
@@ -1735,6 +1144,7 @@
 	@discussion		Application Request/Response Parameter headers - OBEX Spec, 2.2.11: Byte Sequence
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddApplicationParameterHeader(	const void*				inHeaderData,
 												uint32_t				inHeaderDataLength,
 												CFMutableDictionaryRef	dictRef );
@@ -1754,6 +1164,7 @@
 					Be careful here to not mess up these values, as it could adversely affect the ability of the remote-device's headers parser.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddByteSequenceHeader(	const void*				inHeaderData,
 										uint32_t				inHeaderDataLength,
 										CFMutableDictionaryRef	dictRef );
@@ -1768,6 +1179,7 @@
 	@discussion		Object Class header - OBEX Spec, 2.2.15: Byte sequence.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddObjectClassHeader(	const void*				inHeaderData,
 									uint32_t				inHeaderDataLength,
 									CFMutableDictionaryRef	dictRef );
@@ -1782,6 +1194,7 @@
 	@discussion		Authorization Challenge header - OBEX Spec, 2.2.13: Authorization Challenge.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddAuthorizationChallengeHeader(	const void*				inHeaderData,
 												uint32_t				inHeaderDataLength,
 												CFMutableDictionaryRef	dictRef );
@@ -1796,6 +1209,7 @@
 	@discussion		Authorization Response header - OBEX Spec, 2.2.14: Authorization Response.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddAuthorizationResponseHeader(	const void*				inHeaderData,
 												uint32_t				inHeaderDataLength,
 												CFMutableDictionaryRef	dictRef );
@@ -1810,6 +1224,7 @@
 	@discussion		User Defined header - OBEX Spec, 2.2.20: User Defined Headers.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError OBEXAddUserDefinedHeader(	const void*				inHeaderData,
 									uint32_t				inHeaderDataLength,
 									CFMutableDictionaryRef	dictRef );
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/OBEXBluetooth.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/OBEXBluetooth.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/OBEXBluetooth.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/OBEXBluetooth.h	2019-05-23 22:23:43.000000000 -0700
@@ -25,45 +25,6 @@
 #endif
 
 
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	IOBluetoothOBEXSessionCreateWithIOBluetoothSDPServiceRecordRef
-	@abstract	Create an OBEX session with a service ref, usually obtained from the device browser.
-	@param		inSDPServiceRecordRef	A valid service reference.
-	@param		outSessionRef			A valid ptr to an IOBluetoothOBEXSessionRef; will contain the newly created session if
-										return value is kOBEXSuccess.
-	@result		An error code value. 0 if successful.
-	@discussion	You will use a session reference to do all OBEX interaction to a specific device. This method DOES NOT
-				create a connection to the device of any kind.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	IOBluetoothOBEXSessionCreateWithIOBluetoothSDPServiceRecordRef(	IOBluetoothSDPServiceRecordRef	inSDPServiceRef,
-																			OBEXSessionRef *				outSessionRef )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	IOBluetoothOBEXSessionCreateWithIOBluetoothDeviceRefAndChannelNumber
-	@abstract	Create an OBEX session with a device ref and an RFCOMM channel ID. This allows you to bypass the browser
-				if you already know the SDP information.
-	@param		inDeviceRef		A valid IOBluetoothDeviceRef reference.
-	@param		inChannelID		A valid RFCOMM channel ID on the target device.
-	@param		outSessionRef	A valid ptr to an IOBluetoothOBEXSessionRef; will contain the newly created session
-								if return value is kOBEXSuccess.
-	@result		An error code value. 0 if successful.
-	@discussion	You will use a session reference to do all OBEX interaction to a specific device. This method DOES NOT
-				create a connection to the device of any kind.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/
-
-OBEXError	IOBluetoothOBEXSessionCreateWithIOBluetoothDeviceRefAndChannelNumber(	IOBluetoothDeviceRef 		inDeviceRef,
-																					BluetoothRFCOMMChannelID	inChannelID,
-																					OBEXSessionRef *			outSessionRef )	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
 
 //---------------------------------------------------------------------------------------------------------------------------
 /*!	@function	OBEXSessionCreateWithIncomingIOBluetoothRFCOMMChannel
@@ -83,6 +44,7 @@
 				***		This API may be removed any time in the future.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 OBEXError	IOBluetoothOBEXSessionCreateWithIncomingIOBluetoothRFCOMMChannel(	IOBluetoothRFCOMMChannelRef		inRFCOMMChannelRef,
 																				OBEXSessionEventCallback		inCallback,
 																				void *							inUserRefCon,
@@ -92,28 +54,6 @@
 typedef	void	(*IOBluetoothOBEXSessionOpenConnectionCallback) ( OBEXSessionRef session, OBEXError status, void * refCon );
 
 
-//---------------------------------------------------------------------------------------------------------------------------
-/*!	@function	OBEXSessionOpenTransportConnection
-	@param		inSessionRef			A valid session reference.
-	@param		inCallback				A valid callback.
-	@param		inUserRefCon			Optional parameter; can contain anything you wish. Will be returned in your
-										callback just as you passed it.
-	@result		An error code value. 0 if successful.
-	@discussion	Opens a transport-level connection to a remote target. For example, if you are using a Bluetooth transport,
-				this will establish the baseband/L2CAP/RFCOMM connection to a device. Once the callback is called, the
-				connection will either be opened or have failed with a status code. That status code will most likely have
-				originated from the transport layer being used, so you may receive a Bluetooth error, an IOKit error, etc,
-				but a 0 status should indicate success in all cases.
-
-				***		DEPRECATED IN BLUETOOTH 2.2 (Mac OS X 10.6)
-				***		You should transition your code to Objective-C equivalents.
-				***		This API may be removed any time in the future.
-*/ 
-
-OBEXError	IOBluetoothOBEXSessionOpenTransportConnection(	OBEXSessionRef									inSessionRef,
-															IOBluetoothOBEXSessionOpenConnectionCallback	inCallback,
-															void *											inUserRefCon	)	DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
-
 #ifdef	__cplusplus
 	}
 #endif
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothDevice.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothDevice.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothDevice.h	2019-05-23 22:23:42.000000000 -0700
@@ -49,6 +49,7 @@
 //	Async callbacks informal protocol
 //====================================================================================================================
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @protocol IOBluetoothDeviceAsyncCallbacks
 
 - (void)remoteNameRequestComplete:(IOBluetoothDevice *)device status:(IOReturn)status;
@@ -71,6 +72,7 @@
 //	IOBluetoothDevice
 //====================================================================================================================
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothDevice : IOBluetoothObject <NSCoding, NSSecureCoding>
 {
     id									mServerDevice;
@@ -157,7 +159,6 @@
 */
 
 + (instancetype)deviceWithAddress:(const BluetoothDeviceAddress *)address;
-+ (instancetype)withAddress:(const BluetoothDeviceAddress *)address DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
  @property	deviceWithAddressString:
@@ -170,25 +171,6 @@
 
 + (instancetype)deviceWithAddressString:(NSString *)address ;
 
-/*!
-    @property	withDeviceRef:
-	@abstract	Method call to convert an IOBluetoothDeviceRef into an IOBluetoothDevice *.
-	@discussion	IOBluetoothDeviceRef and it's API are deprecated.  An IOBluetoothDeviceRef can be cast to a IOBluetoothDevice *
-	@param		deviceRef IOBluetoothDeviceRef for which an IOBluetoothDevice * is desired.
-	@result		Returns the IOBluetoothDevice * for the given IOBluetoothDeviceRef.
-*/
-
-+ (instancetype)withDeviceRef:(IOBluetoothDeviceRef)deviceRef DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-/*!
-    @property	getDeviceRef
-	@abstract	Returns an IOBluetoothDeviceRef representation of the target IOBluetoothDevice object.
-	@discussion	IOBluetoothDeviceRef and it's API are deprecated.  An IOBluetoothDeviceRef can be cast to a IOBluetoothDevice *
-	@result		Returns an IOBluetoothDeviceRef representation of the target IOBluetoothDevice object.
-*/
-
-- (IOBluetoothDeviceRef)getDeviceRef DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
 // L2CAP channel.
 
 /*!
@@ -283,23 +265,6 @@
 - (IOReturn)sendL2CAPEchoRequest:(void *)data length:(UInt16)length;
 
 /*!
-    @property	openRFCOMMChannel:channel:
-	@abstract	Opens a new RFCOMM channel to the target device. Returns only once the channel is open or failed to open.
-	@discussion	This method will begin the process of opening a new RFCOMM channel to the target device.  
-                The baseband connection to the device will be opened if it is not open already.  The RFCOMM
-                channel open process will not complete until the client has registered an incoming data 
-                listener on the new channel.
-	@param		channelID		The RFCOMM channel ID for the new channel.
-	@param		rfcommChannel	A pointer to an IOBluetoothRFCOMMChannel object to receive the RFCOMM channel 
-                                requested to be opened.  The rfcommChannel pointer will only be set if 
-                                kIOReturnSuccess is returned.
-	@result		Returns kIOReturnSuccess if the open process was successfully started (or if an existing
-                RFCOMM channel was found). 
-*/
-
-- (IOReturn)openRFCOMMChannel:(BluetoothRFCOMMChannelID)channelID channel:(IOBluetoothRFCOMMChannel **)rfcommChannel DEPRECATED_IN_MAC_OS_X_VERSION_10_5_AND_LATER;
-
-/*!
     @property	openRFCOMMChannelSync:withChannelID:delegate:
 	@abstract	Opens a new RFCOMM channel to the target device.  Returns only once the channel is open or failed to open.
 	@discussion	This method will begin the process of opening a new RFCOMM channel to the target device.  
@@ -383,7 +348,6 @@
 */
 
 @property(readonly) BluetoothClassOfDevice classOfDevice;
-- (BluetoothClassOfDevice)getClassOfDevice DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @property	getServiceClassMajor
@@ -395,7 +359,6 @@
 */
 
 @property(readonly) BluetoothServiceClassMajor serviceClassMajor;
-- (BluetoothServiceClassMajor)getServiceClassMajor DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @property	getDeviceClassMajor
@@ -407,7 +370,6 @@
 */
 
 @property(readonly) BluetoothDeviceClassMajor deviceClassMajor;
-- (BluetoothDeviceClassMajor)getDeviceClassMajor DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @property	getDeviceClassMinor
@@ -419,7 +381,6 @@
 */
 
 @property(readonly) BluetoothDeviceClassMinor deviceClassMinor;
-- (BluetoothDeviceClassMinor)getDeviceClassMinor DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @property	getName
@@ -433,7 +394,6 @@
 */
 
 @property(readonly, copy) NSString *name;
-- (NSString *)getName DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
 
 /*!
     @property	getNameOrAddress
@@ -445,7 +405,6 @@
 */
 
 @property(readonly) NSString *nameOrAddress;
-- (NSString *)getNameOrAddress DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
 
 /*!
     @property	getLastNameUpdate
@@ -455,7 +414,6 @@
 */
 
 @property(readonly, retain) NSDate *lastNameUpdate;
-- (NSDate *)getLastNameUpdate DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @property	getAddress
@@ -468,13 +426,12 @@
 /*!
     @property	getAddressString
 	@abstract	Get a string representation of the Bluetooth device address for the target device.  The
-				format of the string is the same as returned by IOBluetoothNSStringFromDeviceAddress().
+				format of the string is the same as returned by IOBluetoothNSStringFromDeviceAddress(void).
 	@discussion	NOTE: This method is only available in Mac OS X 10.2.4 (Bluetooth v1.1) or later.
 	@result		Returns an NSString containing the Bluetooth device address of the target device.
 */
 
 @property(readonly) NSString *addressString;
-- (NSString *)getAddressString DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 // Connecting to the device.
 
@@ -685,7 +642,6 @@
 */
 
 @property(readonly, assign) BluetoothConnectionHandle connectionHandle;
-- (BluetoothConnectionHandle)getConnectionHandle DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @property	isIncoming
@@ -770,7 +726,6 @@
 */
 
 @property(readonly, retain) NSArray *services;
-- (NSArray *)getServices DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @property	getLastServicesUpdate
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothDeviceInquiry.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothDeviceInquiry.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothDeviceInquiry.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothDeviceInquiry.h	2019-05-23 22:23:43.000000000 -0700
@@ -30,6 +30,7 @@
 					stopped this object. If you do not heed this warning, you could potentially deadlock your process.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothDeviceInquiry : NSObject
 {
 @private
@@ -183,6 +184,7 @@
 					deadlock your process.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @protocol IOBluetoothDeviceInquiryDelegate
 @optional
 //---------------------------------------------------------------------------------------------------------------------------
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothDevicePair.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothDevicePair.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothDevicePair.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothDevicePair.h	2019-05-23 22:23:42.000000000 -0700
@@ -35,6 +35,7 @@
 //	IOBluetoothDevicePair
 //===========================================================================================================================
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface	IOBluetoothDevicePair : NSObject
 {
 	id							_delegate;
@@ -115,6 +116,7 @@
 //	Delegate methods
 //===========================================================================================================================
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @protocol IOBluetoothDevicePairDelegate <NSObject>
 @optional
 
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFree.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFree.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFree.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFree.h	2019-05-23 22:23:42.000000000 -0700
@@ -130,7 +130,7 @@
  @coclass IOBluetoothHandsFreeDevice
  @coclass IOBluetoothHandsFreeAudioGateway
  */
-NS_CLASS_AVAILABLE(10_7, NA)
+API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothHandsFree : NSObject {
 	IOBluetoothRFCOMMChannel *		_rfcommChannel;
 	IOBluetoothUserNotification *	_rfcommChannelNotification;
@@ -370,6 +370,7 @@
 
 @end
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @protocol IOBluetoothHandsFreeDelegate <NSObject>
 
 @optional
@@ -408,17 +409,10 @@
 
 @end
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothDevice ( HandsFreeDeviceAdditions )
 
 /*!
- @method		handsFreeAudioGatewayDriverID
- @abstract		Return the hands free gateway driver ID
- @discussion	Returns the hands free gateway driver ID which is unique based on BT Address.
- @result		The hands free gateway driver ID
- */
-- (NSString *)handsFreeAudioGatewayDriverID NS_DEPRECATED_MAC(10_7, 10_8);
-
-/*!
  @method		handsFreeAudioGatewayServiceRecord
  @abstract		Return the hands free gateway SDP record
  @discussion	Returns the hands free gateway SDP record.
@@ -435,14 +429,6 @@
 @property (readonly, getter = isHandsFreeAudioGateway) BOOL handsFreeAudioGateway NS_AVAILABLE_MAC(10_7);
 
 /*!
- @method		handsFreeDeviceDriverID
- @abstract		Return the hands free device driver ID
- @discussion	Returns the hands free device driver ID which is unique based on BT Address.
- @result		The hands free device driver ID
- */
-- (NSString *)handsFreeDeviceDriverID NS_DEPRECATED_MAC(10_7, 10_8);
-
-/*!
  @method		handsFreeDeviceServiceRecord
  @abstract		Return the hands free device SDP record
  @discussion	Returns the hands free device SDP record.
@@ -460,6 +446,7 @@
 
 @end
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothSDPServiceRecord ( HandsFreeSDPServiceRecordAdditions )
 
 /*!
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFreeAudioGateway.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFreeAudioGateway.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFreeAudioGateway.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFreeAudioGateway.h	2019-05-23 22:23:42.000000000 -0700
@@ -12,7 +12,7 @@
  @abstract	APIs for managing a hands free audio gateway
  @copyright	(c) 2010 by Apple Inc. All rights reserved.
  */
-NS_CLASS_AVAILABLE(10_7, NA)
+API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothHandsFreeAudioGateway : IOBluetoothHandsFree {
 	BOOL				_indicatorMode;
 	BOOL				_indicatorEventReporting;
@@ -74,6 +74,7 @@
 
 @end
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @protocol IOBluetoothHandsFreeAudioGatewayDelegate
 @optional
 
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFreeDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFreeDevice.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFreeDevice.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothHandsFreeDevice.h	2019-05-23 22:23:42.000000000 -0700
@@ -17,7 +17,7 @@
  @abstract	APIs for managing a hands free device
  @copyright	(c) 2010 by Apple Inc. All rights reserved.
  */
-NS_CLASS_AVAILABLE(10_7, NA)
+API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothHandsFreeDevice : IOBluetoothHandsFree {
 	BOOL									_rejectSCOConnection;
 	int										_ringAttempt;
@@ -198,6 +198,7 @@
 
 @end
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @protocol IOBluetoothHandsFreeDeviceDelegate <IOBluetoothHandsFreeDelegate>
 @optional
 
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothHostController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothHostController.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothHostController.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothHostController.h	2019-05-23 22:23:42.000000000 -0700
@@ -24,6 +24,7 @@
 					it perform certain functions.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothHostController : NSObject
 {
 @private
@@ -110,6 +111,7 @@
 					deadlock your process.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface NSObject( IOBluetoothHostControllerDelegate )
 
 //---------------------------------------------------------------------------------------------------------------------------
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothL2CAPChannel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothL2CAPChannel.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothL2CAPChannel.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothL2CAPChannel.h	2019-05-23 22:23:43.000000000 -0700
@@ -70,6 +70,7 @@
                 on the IOBluetoothDevice object.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothL2CAPChannel : IOBluetoothObject <NSPortDelegate>
 {
     NSPort										*mDataAvailablePort;
@@ -166,7 +167,6 @@
 */
 
 @property(readonly) BluetoothL2CAPMTU outgoingMTU;
-- (BluetoothL2CAPMTU)getOutgoingMTU DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @method		getIncomingMTU
@@ -176,7 +176,6 @@
 */
 
 @property(readonly) BluetoothL2CAPMTU incomingMTU;
-- (BluetoothL2CAPMTU)getIncomingMTU DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @method		requestRemoteMTU:
@@ -293,7 +292,6 @@
 */
 
 @property(readonly, retain) IOBluetoothDevice *device;
-- (IOBluetoothDevice *)getDevice DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @method		getObjectID
@@ -304,7 +302,6 @@
 */
 
 @property(readonly, assign) IOBluetoothObjectID objectID;
-- (IOBluetoothObjectID)getObjectID DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @method		getPSM
@@ -313,7 +310,6 @@
 */
 
 @property(readonly, assign) BluetoothL2CAPPSM PSM;
-- (BluetoothL2CAPPSM)getPSM DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @method		getLocalChannelID
@@ -322,7 +318,6 @@
 */
 
 @property(readonly, assign) BluetoothL2CAPChannelID localChannelID;
-- (BluetoothL2CAPChannelID)getLocalChannelID DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @method		getRemoteChannelID
@@ -331,7 +326,6 @@
 */
 
 @property(readonly, assign) BluetoothL2CAPChannelID remoteChannelID;
-- (BluetoothL2CAPChannelID)getRemoteChannelID DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @method		isIncoming
@@ -362,6 +356,7 @@
 // If the developer wishes to take advantage of the asynchronous API in Objective C
 // these are the methods that may be implemented:
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @protocol IOBluetoothL2CAPChannelDelegate
 @optional
 - (void)l2capChannelData:(IOBluetoothL2CAPChannel*)l2capChannel data:(void *)dataPointer length:(size_t)dataLength;
@@ -374,14 +369,3 @@
 
 extern NSString * const IOBluetoothL2CAPChannelPublishedNotification;
 extern NSString * const IOBluetoothL2CAPChannelTerminatedNotification;
-
-/* Deprecated API */
-
-@interface NSObject( IOBluetoothL2CAPChannelDeprecated )
-
-- (IOReturn)registerIncomingDataListener:(IOBluetoothL2CAPChannelIncomingDataListener)listener refCon:(void *)refCon DEPRECATED_IN_MAC_OS_X_VERSION_10_5_AND_LATER;
-- (IOReturn)write:(void *)data length:(UInt16)length DEPRECATED_IN_MAC_OS_X_VERSION_10_5_AND_LATER;
-+ (IOBluetoothL2CAPChannel *)withL2CAPChannelRef:(IOBluetoothL2CAPChannelRef)l2capChannelRef DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-- (IOBluetoothL2CAPChannelRef)getL2CAPChannelRef DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-@end
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothOBEXSession.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothOBEXSession.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothOBEXSession.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothOBEXSession.h	2019-05-23 22:23:42.000000000 -0700
@@ -27,6 +27,7 @@
 
 #pragma mark === IOBluetoothOBEXSession ===
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothOBEXSession : OBEXSession <IOBluetoothRFCOMMChannelDelegate>
 {
 	/* All instance variables are protected. Use accessors to get to them if you need to. */
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothObject.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothObject.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothObject.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothObject.h	2019-05-23 22:23:42.000000000 -0700
@@ -9,6 +9,7 @@
 
 #import <IOKit/IOKitLib.h>
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothObject : NSObject <NSCopying>
 {
     io_service_t		mIOService;
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothRFCOMMChannel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothRFCOMMChannel.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothRFCOMMChannel.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothRFCOMMChannel.h	2019-05-23 22:23:42.000000000 -0700
@@ -1,6 +1,6 @@
 /*
     File:		IOBluetoothRFCOMMChannel.h
-    Copyright:	� 2002 by Apple Computer, Inc. All rights reserved.
+    Copyright:	� 2002 by Apple Computer, Inc. All rights reserved.
 */
  
 #import <Foundation/Foundation.h>
@@ -23,6 +23,7 @@
     by requesting a notification when a channel is created (this is commonly used to provide services).
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothRFCOMMChannel : IOBluetoothObject <NSPortDelegate>
 {
     BOOL											mChannelIsOpen;
@@ -159,22 +160,6 @@
 - (BOOL)isTransmissionPaused;
 
 /*!
-    @method  write:length:sleep:
-    @abstract Sends a block of data in the channel syncronously.
-    @discussion	***WARNING*** This method is being deprecated in favor of -writeSync:... and -writeAsync:...
-				Sends data through the channel. The number of bytes to be sent must not exceed the channel MTU. 
-				If the return value is an error condition none of the data was sent.
-    @param data is a pointer to the data buffer to be sent.
-    @param length the length of the buffer to be sent (in bytes).
-    @param sleep is a boolean if set to TRUE the call will wait until it is possible to send data.
-    If set to FALSE and it is not possible to send data the method will return immediately with an
-    error.
-    @result An error code value. 0 if successful. 
-*/
-
-- (IOReturn)write:(void *)data length:(UInt16)length sleep:(BOOL)sleep DEPRECATED_IN_MAC_OS_X_VERSION_10_5_AND_LATER;
-
-/*!
     @method  writeAsync:length:refcon:
     @abstract Sends a block of data in the channel asynchronously.
     @discussion The number of bytes to be sent must not exceed the channel MTU. 
@@ -209,22 +194,6 @@
 - (IOReturn)writeSync:(void *)data length:(UInt16)length;
 
 /*!
-    @method  writeSimple:length:sleep:
-    @abstract Sends a block of data in the channel.
-    @discussion ***WARNING*** This method is being deprecated in favor of -writeSync:... and -writeAsync:...
-				Sends data through the channel. The number of bytes to be sent is arbitrary. The caller
-				does not have to worry about the MTU. 
-    @param data a pointer to the data buffer to be sent.
-    @param length the length of the buffer to be sent (in bytes).
-    @param sleep a boolean if set to TRUE the call will wait until it is possible to send all the data.
-    @param a UInt32 pointer in which the caller received the nuber of bytes sent.
-    If set to FALSE and it is not possible to send part of the data the method will return immediately.
-    @result An error code value. 0 if successful.
-*/
-
-- (IOReturn)writeSimple:(void *)data length:(UInt16)length sleep:(BOOL)sleep bytesSent:(UInt32 *)numBytesSent DEPRECATED_IN_MAC_OS_X_VERSION_10_5_AND_LATER;
-
-/*!
     @method  setSerialParameters:dataBits:parity:stopBits:
     @abstract Changes the parameters of the serial connection. 
     @param speed the baudrate.
@@ -325,6 +294,7 @@
 // If the developer wishes to take advantage of the asynchronous API in Objective C
 // these are the methods that may be implemented:
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @protocol IOBluetoothRFCOMMChannelDelegate
 @optional
 - (void)rfcommChannelData:(IOBluetoothRFCOMMChannel*)rfcommChannel data:(void *)dataPointer length:(size_t)dataLength;
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothSDPDataElement.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPDataElement.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothSDPDataElement.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPDataElement.h	2019-05-23 22:23:43.000000000 -0700
@@ -1,6 +1,6 @@
 /*
     File:		IOBluetoothSDPDataElement.h
-    Copyright:	� 2002 by Apple Computer, Inc. All rights reserved.
+    Copyright:	� 2002 by Apple Computer, Inc. All rights reserved.
 	Writers:	Eric Brown
 */
 
@@ -67,6 +67,7 @@
                 must contain sub-elements that will be parsed out individually.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothSDPDataElement : NSObject <NSCoding, NSSecureCoding>  {
     BluetoothSDPDataElementTypeDescriptor	mTypeDescriptor;
     BluetoothSDPDataElementSizeDescriptor	mSizeDescriptor;
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceAttribute.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceAttribute.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceAttribute.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceAttribute.h	2019-05-23 22:23:42.000000000 -0700
@@ -1,6 +1,6 @@
 /*
     File:		IOBluetoothSDPServiceAttribute.h
-    Copyright:	� 2002 by Apple Computer, Inc. All rights reserved.
+    Copyright:	� 2002 by Apple Computer, Inc. All rights reserved.
 */
 
 #import <Foundation/Foundation.h>
@@ -15,6 +15,7 @@
     @discussion A service attribute contains two components: an attribute ID and a data element.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothSDPServiceAttribute : NSObject <NSCoding, NSSecureCoding> {
     BluetoothSDPServiceAttributeID	mAttributeID;
     IOBluetoothSDPDataElement		*mAttributeDataElement;
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceRecord.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceRecord.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceRecord.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPServiceRecord.h	2019-05-23 22:23:43.000000000 -0700
@@ -1,6 +1,6 @@
 /*
     File:		IOBluetoothSDPServiceRecord.h
-    Copyright:	� 2002 by Apple Computer, Inc. All rights reserved.
+    Copyright:	� 2002 by Apple Computer, Inc. All rights reserved.
 	Writers:	Eric Brown
 */
 
@@ -20,6 +20,7 @@
                 dictionary is keyed off of the attribute ID of each attribute represented as an NSNumber.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothSDPServiceRecord : NSObject <NSCoding, NSSecureCoding> {
     NSDictionary		*mAttributeDictionary;
     IOBluetoothDevice	*mDeviceForService;
@@ -53,9 +54,9 @@
  The "Persistent" local attribute must be either a boolean or number representing whether the service
  should be persistent.  A persistent service will be saved off and restored any time the Bluetooth
  hardware is present.  It will persist through reboots and can only be removed by calling
- IOBluetoothRemoveServiceWithRecordHandle().  This attribute is optional.  By default, if no
+ IOBluetoothRemoveServiceWithRecordHandle(void).  This attribute is optional.  By default, if no
  "Persistent" local property is present,	the service will only exist temporarily.  It will
- be removed either when IOBluetoothRemoveServiceWithRecordHandle() is called or when the client
+ be removed either when IOBluetoothRemoveServiceWithRecordHandle(void) is called or when the client
  application exits.
  
  The "TargetApplication" local attribute is used to specify an application to be launched when a
@@ -129,7 +130,6 @@
 */
 
 @property(readonly, retain) IOBluetoothDevice *device;
-- (IOBluetoothDevice *)getDevice DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
 
 /*!
     @method		attributes
@@ -141,7 +141,6 @@
 */
 
 @property(readonly, copy) NSDictionary *attributes;
-- (NSDictionary *)getAttributes DEPRECATED_IN_MAC_OS_X_VERSION_10_6_AND_LATER;
 
 /*!
     @method		getAttributeDataElement:
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothSDPUUID.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPUUID.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothSDPUUID.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothSDPUUID.h	2019-05-23 22:23:43.000000000 -0700
@@ -1,6 +1,6 @@
 /*
     File:		IOBluetoothSDPUUID.h
-    Copyright:	� 2002 by Apple Computer, Inc. All rights reserved.
+    Copyright:	� 2002 by Apple Computer, Inc. All rights reserved.
 	Writers:	Eric Brown
 */
 
@@ -17,6 +17,7 @@
             to promote the size of a UUID to a larger one.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothSDPUUID : NSData {
     NSData	*mUUIDData;
     
@@ -62,13 +63,6 @@
 
 + (instancetype)uuid32:(BluetoothSDPUUID32)uuid32;
 
-/*!	@method	withSDPUUIDRef:
-	@abstract	Method call to convert an IOBluetoothSDPUUIDRef into an IOBluetoothSDPUUID *.
-        @param	sdpUUIDRef IOBluetoothSDPUUIDRef for which an IOBluetoothSDPUUID * is desired.
-	@result		Returns the IOBluetoothSDPUUID * for the given IOBluetoothSDPUUIDRef.
-*/
-+ (instancetype)withSDPUUIDRef:(IOBluetoothSDPUUIDRef)sdpUUIDRef DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
 /*!
     @method initWithUUID16:
     @abstract Initializes a new 16-bit IOBluetoothSDPUUID with the given UUID16
@@ -87,12 +81,6 @@
 
 - (instancetype)initWithUUID32:(BluetoothSDPUUID32)uuid32;
 
-/*!	@method	getSDPUUIDRef
-	@abstract	Returns an IOBluetoothSDPUUIDRef representation of the target IOBluetoothSDPUUID object.
-	@result		Returns an IOBluetoothSDPUUIDRef representation of the target IOBluetoothSDPUUID object.
-*/
-- (IOBluetoothSDPUUIDRef)getSDPUUIDRef DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
 /*!
     @method getUUIDWithLength:
     @abstract Returns an IOBluetoothSDPUUID object matching the target UUID, but with the given number of bytes.
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothUserNotification.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothUserNotification.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/IOBluetoothUserNotification.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/IOBluetoothUserNotification.h	2019-05-23 22:23:42.000000000 -0700
@@ -9,6 +9,7 @@
 				longer be valid.
 */
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface IOBluetoothUserNotification : NSObject
 {
 }
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/NSDictionaryOBEXExtensions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/NSDictionaryOBEXExtensions.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/NSDictionaryOBEXExtensions.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/NSDictionaryOBEXExtensions.h	2019-05-23 22:23:42.000000000 -0700
@@ -12,6 +12,7 @@
 //	NSMutableDictionary
 //===========================================================================================================================
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface NSMutableDictionary (NSDictionaryOBEXExtensions)
 
 /* creation */
@@ -47,7 +48,8 @@
 -(OBEXError)addImageHandleHeader:(NSString*)type;
 -(OBEXError)addImageDescriptorHeader:(const void*)inHeaderData	length:(uint32_t)inHeaderDataLength;
 
-+(instancetype)withOBEXHeadersData:(const void*)inHeadersData headersDataSize:(size_t)inDataSize DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+
++(instancetype)withOBEXHeadersData:(const void*)inHeadersData headersDataSize:(size_t)inDataSize API_DEPRECATED("No longer supported", macos(10.2, 10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 @end
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/OBEXFileTransferServices.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/OBEXFileTransferServices.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/OBEXFileTransferServices.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/OBEXFileTransferServices.h	2019-05-23 22:23:42.000000000 -0700
@@ -23,6 +23,7 @@
 
 @class BluetoothFileReference;
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface OBEXFileTransferServices : NSObject
 {
 
@@ -80,7 +81,7 @@
     @abstract		Create a new OBEXFileTransferServices object
     @discussion		This object must be constructed with a valid IOBluetoothOBEXSession. The given 
 					IOBluetoothOBEXSession does not need to be connected to the remote server.  
-					This module can be manually connected through the connect() method. 
+					This module can be manually connected through the connect(void) method. 
 	@param			inOBEXSession A valid IOBluetoothOBEXSession
 	@result			A newly created OBEXFileTransferServices object on success, nil on failure
 */
@@ -313,6 +314,7 @@
 //====================================================================================================================
 //  Delegate Methods
 //====================================================================================================================
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface NSObject (OBEXFileTransferServicesDelegate)
 
 #pragma mark -
diff -ruN /tmp/70810-24984/IOBluetooth.framework/Headers/objc/OBEXSession.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/OBEXSession.h
--- /tmp/70810-24984/IOBluetooth.framework/Headers/objc/OBEXSession.h	2019-06-05 16:45:17.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOBluetooth.framework/Headers/objc/OBEXSession.h	2019-05-23 22:23:43.000000000 -0700
@@ -45,6 +45,7 @@
 #pragma mark -
 #pragma mark === OBEXSession Interface ===
 
+API_UNAVAILABLE(ios, watchos, tvos)
 @interface OBEXSession : NSObject
 {	
 	/* All instance variables are private */
@@ -74,7 +75,7 @@
 	@param		inMaxPacketLength		Maximum packet size you want to support. May be negotiated down, depending on
 										target device.
 	@param		inOptionalHeaders		Can be NULL. Ptr to some data you want to send as your optional headers. Use the
-										provided header contruction kit in OBEX.h and OBEXHeadersToBytes() for convenience.
+										provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void) for convenience.
 	@param		inOptionalHeadersLength	Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
 										Selector in your target object MUST have the following signature, or it
@@ -104,7 +105,7 @@
 	@abstract	Send an OBEX Disconnect command to the session's target. THIS DOES NOT necessarily close the underlying transport
 				connection. Deleting the session will ensure that closure.
 	@param		inOptionalHeaders		Can be NULL. Ptr to some data you want to send as your optional headers. Use
-										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes() for convenience.
+										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void) for convenience.
 	@param		inOptionalHeadersLength	Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
 										Selector in your target object MUST have the following signature, or it
@@ -135,7 +136,7 @@
 	@param		isFinalChunk			Specify if this request is complete in one shot - that all the headers you are
 										supplying will fit in the negotiated max packet length.
 	@param		inHeadersData			Can be NULL. Ptr to some data you want to send as your headers, such as Length,
-										Name, etc. Use the provided header contruction kit in OBEX.h and OBEXHeadersToBytes()
+										Name, etc. Use the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void)
 										for convenience.
 	@param		inHeadersDataLength		Length of data in ptr passed in above.
 	@param		inBodyData				Can be NULL. Ptr to some data you want to send as your BODY header. Do not construct a
@@ -173,7 +174,7 @@
 	@param		isFinalChunk			Specify if this request is complete in one shot - that all the headers you are
 										supplying will fit in the negotiated max packet length.
 	@param		inHeadersData			Can be NULL. Ptr to some data you want to send as your headers, such as Length,
-										Name, etc. Use the provided header contruction kit in OBEX.h and OBEXHeadersToBytes()
+										Name, etc. Use the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void)
 										for your convenience.
 	@param		inHeadersDataLength		Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
@@ -201,7 +202,7 @@
 /*!	@method		OBEXAbort
 	@abstract	Send an OBEX Abort command to the session's target.
 	@param		inOptionalHeaders		Can be NULL. Ptr to some data you want to send as your optional headers. Use
-										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes() for convenience.
+										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void) for convenience.
 	@param		inOptionalHeadersLength	Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
 										Selector in your target object MUST have the following signature, or it
@@ -229,7 +230,7 @@
 	@param		inFlags					OBEX setpath flags. See OBEX.h for possibilities.
 	@param		inConstants				OBEX setpath constants. See OBEX.h for possibilities.
 	@param		inOptionalHeaders		Can be NULL. Ptr to some data you want to send as your optional headers. Use
-										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes() for convenience.
+										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void) for convenience.
 	@param		inOptionalHeadersLength	Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
 										Selector in your target object MUST have the following signature, or it
@@ -267,7 +268,7 @@
 										lower than the max packet size the client has reported to you in the connect command
 										you received from it.
 	@param		inOptionalHeaders		Can be NULL. Ptr to some data you want to send as your optional headers. Use
-										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes() for convenience.
+										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void) for convenience.
 	@param		inOptionalHeadersLength	Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
 										Selector in your target object MUST have the following signature, or it
@@ -299,7 +300,7 @@
 										lower than the max packet size the client has reported to you in the connect command
 										you received from it.
 	@param		inOptionalHeaders		Can be NULL. Ptr to some data you want to send as your optional headers. Use
-										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes() for convenience.
+										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void) for convenience.
 	@param		inOptionalHeadersLength	Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
 										Selector in your target object MUST have the following signature, or it
@@ -329,7 +330,7 @@
 										lower than the max packet size the client has reported to you in the connect command
 										you received from it.
 	@param		inOptionalHeaders		Can be NULL. Ptr to some data you want to send as your optional headers. Use
-										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes() for convenience.
+										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void) for convenience.
 	@param		inOptionalHeadersLength	Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
 										Selector in your target object MUST have the following signature, or it
@@ -359,7 +360,7 @@
 										lower than the max packet size the client has reported to you in the connect command
 										you received from it.
 	@param		inOptionalHeaders		Can be NULL. Ptr to some data you want to send as your optional headers. Use
-										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes() for convenience.
+										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void) for convenience.
 	@param		inOptionalHeadersLength	Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
 										Selector in your target object MUST have the following signature, or it
@@ -389,7 +390,7 @@
 										lower than the max packet size the client has reported to you in the connect command
 										you received from it.
 	@param		inOptionalHeaders		Can be NULL. Ptr to some data you want to send as your optional headers. Use
-										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes() for convenience.
+										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void) for convenience.
 	@param		inOptionalHeadersLength	Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
 										Selector in your target object MUST have the following signature, or it
@@ -419,7 +420,7 @@
 										lower than the max packet size the client has reported to you in the connect command
 										you received from it.
 	@param		inOptionalHeaders		Can be NULL. Ptr to some data you want to send as your optional headers. Use
-										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes() for convenience.
+										the provided header contruction kit in OBEX.h and OBEXHeadersToBytes(void) for convenience.
 	@param		inOptionalHeadersLength	Length of data in ptr passed in above.
 	@param		inSelector				A VALID selector to be called when something interesting happens due to this call.
 										Selector in your target object MUST have the following signature, or it

```