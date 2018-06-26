#CoreWLAN.framework
## Chris

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2018-02-22 20:43:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2018-05-15 12:06:26.000000000 -0700
@@ -321,7 +321,7 @@
  * Use +[CWInterface interfaceNames] to get a list of available Wi-Fi interface names.
  * Returns a CWInterface object for the default Wi-Fi interface if no interface name is specified.
  */
-+ (instancetype)interfaceWithName:(NSString *)name NS_DEPRECATED_MAC(10_6, 10_10, "Use -[CWWiFiClient interfaceWithName:] instead");
++ (instancetype)interfaceWithName:(nullable NSString *)name NS_DEPRECATED_MAC(10_6, 10_10, "Use -[CWWiFiClient interfaceWithName:] instead");
 
 /*!
  * @method
@@ -336,7 +336,7 @@
  * Use +[CWInterface interfaceNames] to get a list of available Wi-Fi interface names.
  * Returns a CWInterface object for the default Wi-Fi interface if no interface name is specified.
  */
-- (instancetype)initWithInterfaceName:(NSString *)name NS_DEPRECATED_MAC(10_6, 10_10, "Use -[CWWiFiClient interfaceWithName:] instead");
+- (instancetype)initWithInterfaceName:(nullable NSString *)name NS_DEPRECATED_MAC(10_6, 10_10, "Use -[CWWiFiClient interfaceWithName:] instead");
 
 /*! @functiongroup Setting the Power State */
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetwork.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetwork.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetwork.h	2018-02-22 20:43:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetwork.h	2018-05-15 12:06:26.000000000 -0700
@@ -66,7 +66,7 @@
  * @abstract 
  * The operating channel of the Wi-Fi device.
  */
-@property(readonly) CWChannel *wlanChannel NS_AVAILABLE_MAC(10_7);
+@property(readonly, nullable) CWChannel *wlanChannel NS_AVAILABLE_MAC(10_7);
 
 /*!
  * @property
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h	2018-02-22 20:43:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetworkProfile.h	2018-05-15 12:06:26.000000000 -0700
@@ -70,6 +70,8 @@
     NSInteger       _userRole;
     
     NSString        *_payloadUUID;
+    
+    NSUInteger      _addedBy;
 }
 
 /*!
@@ -188,7 +190,7 @@
  * @abstract
  * Set the service set identifier (SSID).
  */
-@property(copy) NSData *ssidData NS_AVAILABLE_MAC(10_7);
+@property(copy, nullable) NSData *ssidData NS_AVAILABLE_MAC(10_7);
 
 /*!
  * @property
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWWiFiClient.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWWiFiClient.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWWiFiClient.h	2018-02-22 20:43:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWWiFiClient.h	2018-05-15 12:06:26.000000000 -0700
@@ -112,39 +112,6 @@
  * The name of the Wi-Fi interface.
  *
  * @abstract
- * Invoked when any state of WiFi virtual interface changes.
- *
- * @discussion
- * Use -[CWWiFiClient startMonitoringEventWithType:error:] with the CWEventTypeVirtualInterfaceStateChanged event type
- * to register for virtual interface state changed notifications.
- */
-- (void)virtualInterfaceStateChangedForWiFiInterfaceWithName:(NSString *)interfaceName;
-
-/*!
- * @method
- *
- * @param interfaceName
- * The name of the Wi-Fi interface.
- *
- * @param rangingData
- * Dictionary containing distance measurement data.
- *
- * @abstract
- * Invoked when WiFi ranging measurement completed.
- *
- * @discussion
- * Use -[CWWiFiClient startMonitoringEventWithType:error:] with the CWEventTypeRangingReportEvent event type
- * to register for ranging event notifications.
- */
-- (void)rangingReportEventForWiFiInterfaceWithName:(NSString *)interfaceName data:(NSArray *)rangingData error:(NSError *)err;
-
-/*!
- * @method
- *
- * @param interfaceName
- * The name of the Wi-Fi interface.
- *
- * @abstract
  * Invoked when the Wi-Fi link state changes.
  *
  * @discussion
@@ -235,7 +202,9 @@
         NSXPCConnection     *_xpcConnection;
         
         NSMutableSet        *_eventList;
-        
+    
+        dispatch_queue_t    _eventQueue;
+
         NSMutableDictionary *_interfaceMap;
         
         dispatch_queue_t    _mutex;
@@ -272,7 +241,7 @@
  * @abstract
  * Initializes a CWWiFiClient object.
  */
-- (nullable CWWiFiClient *)init NS_AVAILABLE_MAC(10_10);
+- (instancetype)init NS_AVAILABLE_MAC(10_10);
 
 /*! @functiongroup Getting a Wi-Fi Interface */
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLAN.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLAN.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLAN.apinotes	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CoreWLAN.apinotes	2018-05-15 12:05:35.000000000 -0700
@@ -0,0 +1,19 @@
+Name: CoreWLAN
+SwiftVersions:
+  - Version: 4.0
+    Classes:
+      - Name: CWNetwork
+        Properties:
+          - Name: wlanChannel
+            PropertyKind: Instance
+            Nullability: N
+      - Name: CWMutableNetworkProfile
+        Properties:
+          - Name: ssidData
+            PropertyKind: Instance
+            Nullability: N
+      - Name: CWWiFiClient
+        Methods:
+          - Selector: init
+            MethodKind: Instance
+            NullabilityOfRet: O

```
