#Matter.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h	2022-09-30 03:54:16.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseClusters.h	2022-11-10 19:16:56.000000000 -0500
@@ -28,7 +28,7 @@
 
 /**
  * Cluster Identify
- *
+ *    Attributes and commands for putting a device into Identification mode (e.g. flashing a light).
  */
 @interface MTRBaseClusterIdentify : MTRCluster
 
@@ -178,7 +178,7 @@
 
 /**
  * Cluster Groups
- *
+ *    Attributes and commands for group configuration and manipulation.
  */
 @interface MTRBaseClusterGroups : MTRCluster
 
@@ -319,7 +319,7 @@
 
 /**
  * Cluster Scenes
- *
+ *    Attributes and commands for scene configuration and manipulation.
  */
 @interface MTRBaseClusterScenes : MTRCluster
 
@@ -559,7 +559,7 @@
 
 /**
  * Cluster On/Off
- *
+ *    Attributes and commands for switching devices between 'On' and 'Off' states.
  */
 @interface MTRBaseClusterOnOff : MTRCluster
 
@@ -773,7 +773,7 @@
 
 /**
  * Cluster On/off Switch Configuration
- *
+ *    Attributes and commands for configuring On/Off switching devices.
  */
 @interface MTRBaseClusterOnOffSwitchConfiguration : MTRCluster
 
@@ -918,7 +918,7 @@
 
 /**
  * Cluster Level Control
- *
+ *    Attributes and commands for controlling devices that can be set to a level between fully 'On' and fully 'Off.'
  */
 @interface MTRBaseClusterLevelControl : MTRCluster
 
@@ -1315,7 +1315,7 @@
 
 /**
  * Cluster Binary Input (Basic)
- *
+ *    An interface for reading the value of a binary measurement and accessing various characteristics of that measurement.
  */
 @interface MTRBaseClusterBinaryInputBasic : MTRCluster
 
@@ -1601,7 +1601,8 @@
 
 /**
  * Cluster Descriptor
- *
+ *    The Descriptor Cluster is meant to replace the support from the Zigbee Device Object (ZDO) for describing a node, its
+ * endpoints and clusters.
  */
 @interface MTRBaseClusterDescriptor : MTRCluster
 
@@ -1771,7 +1772,7 @@
 
 /**
  * Cluster Binding
- *
+ *    The Binding Cluster is meant to replace the support from the Zigbee Device Object (ZDO) for supporting the binding table.
  */
 @interface MTRBaseClusterBinding : MTRCluster
 
@@ -1897,7 +1898,10 @@
 
 /**
  * Cluster Access Control
- *
+ *    The Access Control Cluster exposes a data model view of a
+      Node's Access Control List (ACL), which codifies the rules used to manage
+      and enforce Access Control for the Node's endpoints and their associated
+      cluster instances.
  */
 @interface MTRBaseClusterAccessControl : MTRCluster
 
@@ -2100,7 +2104,7 @@
 
 /**
  * Cluster Actions
- *
+ *    This cluster provides a standardized way for a Node (typically a Bridge, but could be any Node) to expose action information.
  */
 @interface MTRBaseClusterActions : MTRCluster
 
@@ -2276,7 +2280,9 @@
 
 /**
  * Cluster Basic
- *
+ *    This cluster provides attributes and events for determining basic information about Nodes, which supports both
+      Commissioning and operational determination of Node characteristics, such as Vendor ID, Product ID and serial number,
+      which apply to the whole Node. Also allows setting user device information such as location.
  */
 @interface MTRBaseClusterBasic : MTRCluster
 
@@ -2745,7 +2751,7 @@
 
 /**
  * Cluster OTA Software Update Provider
- *
+ *    Provides an interface for providing OTA software updates
  */
 @interface MTRBaseClusterOtaSoftwareUpdateProvider : MTRCluster
 
@@ -2860,7 +2866,7 @@
 
 /**
  * Cluster OTA Software Update Requestor
- *
+ *    Provides an interface for downloading and applying OTA software updates
  */
 @interface MTRBaseClusterOtaSoftwareUpdateRequestor : MTRCluster
 
@@ -3047,7 +3053,10 @@
 
 /**
  * Cluster Localization Configuration
- *
+ *    Nodes should be expected to be deployed to any and all regions of the world. These global regions
+      may have differing common languages, units of measurements, and numerical formatting
+      standards. As such, Nodes that visually or audibly convey information need a mechanism by which
+      they can be configured to use a user’s preferred language, units, etc
  */
 @interface MTRBaseClusterLocalizationConfiguration : MTRCluster
 
@@ -3193,7 +3202,10 @@
 
 /**
  * Cluster Time Format Localization
- *
+ *    Nodes should be expected to be deployed to any and all regions of the world. These global regions
+      may have differing preferences for how dates and times are conveyed. As such, Nodes that visually
+      or audibly convey time information need a mechanism by which they can be configured to use a
+      user’s preferred format.
  */
 @interface MTRBaseClusterTimeFormatLocalization : MTRCluster
 
@@ -3361,7 +3373,10 @@
 
 /**
  * Cluster Unit Localization
- *
+ *    Nodes should be expected to be deployed to any and all regions of the world. These global regions
+      may have differing preferences for the units in which values are conveyed in communication to a
+      user. As such, Nodes that visually or audibly convey measurable values to the user need a
+      mechanism by which they can be configured to use a user’s preferred unit.
  */
 @interface MTRBaseClusterUnitLocalization : MTRCluster
 
@@ -3489,7 +3504,7 @@
 
 /**
  * Cluster Power Source Configuration
- *
+ *    This cluster is used to describe the configuration and capabilities of a Device's power system.
  */
 @interface MTRBaseClusterPowerSourceConfiguration : MTRCluster
 
@@ -3610,7 +3625,8 @@
 
 /**
  * Cluster Power Source
- *
+ *    This cluster is used to describe the configuration and capabilities of a physical power source that provides power to the
+ * Node.
  */
 @interface MTRBaseClusterPowerSource : MTRCluster
 
@@ -4276,7 +4292,7 @@
 
 /**
  * Cluster General Commissioning
- *
+ *    This cluster is used to manage global aspects of the Commissioning flow.
  */
 @interface MTRBaseClusterGeneralCommissioning : MTRCluster
 
@@ -4493,7 +4509,7 @@
 
 /**
  * Cluster Network Commissioning
- *
+ *    Functionality to configure, enable, disable network credentials and access on a Matter device.
  */
 @interface MTRBaseClusterNetworkCommissioning : MTRCluster
 
@@ -4765,7 +4781,7 @@
 
 /**
  * Cluster Diagnostic Logs
- *
+ *    The cluster provides commands for retrieving unstructured diagnostic logs from a Node that may be used to aid in diagnostics.
  */
 @interface MTRBaseClusterDiagnosticLogs : MTRCluster
 
@@ -4875,7 +4891,8 @@
 
 /**
  * Cluster General Diagnostics
- *
+ *    The General Diagnostics Cluster, along with other diagnostics clusters, provide a means to acquire standardized diagnostics
+ * metrics that MAY be used by a Node to assist a user or Administrative Node in diagnosing potential problems.
  */
 @interface MTRBaseClusterGeneralDiagnostics : MTRCluster
 
@@ -5145,7 +5162,8 @@
 
 /**
  * Cluster Software Diagnostics
- *
+ *    The Software Diagnostics Cluster provides a means to acquire standardized diagnostics metrics that MAY be used by a Node to
+ * assist a user or Administrative Node in diagnosing potential problems.
  */
 @interface MTRBaseClusterSoftwareDiagnostics : MTRCluster
 
@@ -5328,7 +5346,8 @@
 
 /**
  * Cluster Thread Network Diagnostics
- *
+ *    The Thread Network Diagnostics Cluster provides a means to acquire standardized diagnostics metrics that MAY be used by a Node
+ * to assist a user or Administrative Node in diagnosing potential problems
  */
 @interface MTRBaseClusterThreadNetworkDiagnostics : MTRCluster
 
@@ -6579,7 +6598,8 @@
 
 /**
  * Cluster WiFi Network Diagnostics
- *
+ *    The Wi-Fi Network Diagnostics Cluster provides a means to acquire standardized diagnostics metrics that MAY be used by a Node
+ * to assist a user or Administrative Node in diagnosing potential problems.
  */
 @interface MTRBaseClusterWiFiNetworkDiagnostics : MTRCluster
 
@@ -6920,7 +6940,8 @@
 
 /**
  * Cluster Ethernet Network Diagnostics
- *
+ *    The Ethernet Network Diagnostics Cluster provides a means to acquire standardized diagnostics metrics that MAY be used by a
+ * Node to assist a user or Administrative Node in diagnosing potential problems.
  */
 @interface MTRBaseClusterEthernetNetworkDiagnostics : MTRCluster
 
@@ -7188,7 +7209,10 @@
 
 /**
  * Cluster Bridged Device Basic
- *
+ *    This Cluster serves two purposes towards a Node communicating with a Bridge: indicate that the functionality on
+          the Endpoint where it is placed (and its Parts) is bridged from a non-CHIP technology; and provide a centralized
+          collection of attributes that the Node MAY collect to aid in conveying information regarding the Bridged Device to a user,
+          such as the vendor name, the model name, or user-assigned name.
  */
 @interface MTRBaseClusterBridgedDeviceBasic : MTRCluster
 
@@ -7558,7 +7582,12 @@
 
 /**
  * Cluster Switch
- *
+ *    This cluster exposes interactions with a switch device, for the purpose of using those interactions by other devices.
+Two types of switch devices are supported: latching switch (e.g. rocker switch) and momentary switch (e.g. push button),
+distinguished with their feature flags. Interactions with the switch device are exposed as attributes (for the latching switch) and
+as events (for both types of switches). An interested party MAY subscribe to these attributes/events and thus be informed of the
+interactions, and can perform actions based on this, for example by sending commands to perform an action such as controlling a
+light or a window shade.
  */
 @interface MTRBaseClusterSwitch : MTRCluster
 
@@ -7718,7 +7747,7 @@
 
 /**
  * Cluster AdministratorCommissioning
- *
+ *    Commands to trigger a Node to allow a new Administrator to commission it.
  */
 @interface MTRBaseClusterAdministratorCommissioning : MTRCluster
 
@@ -7886,7 +7915,8 @@
 
 /**
  * Cluster Operational Credentials
- *
+ *    This cluster is used to add or remove Operational Credentials on a Commissionee or Node, as well as manage the associated
+ * Fabrics.
  */
 @interface MTRBaseClusterOperationalCredentials : MTRCluster
 
@@ -8122,7 +8152,7 @@
 
 /**
  * Cluster Group Key Management
- *
+ *    The Group Key Management Cluster is the mechanism by which group keys are managed.
  */
 @interface MTRBaseClusterGroupKeyManagement : MTRCluster
 
@@ -8313,7 +8343,8 @@
 
 /**
  * Cluster Fixed Label
- *
+ *    The Fixed Label Cluster provides a feature for the device to tag an endpoint with zero or more read only
+labels.
  */
 @interface MTRBaseClusterFixedLabel : MTRCluster
 
@@ -8435,7 +8466,7 @@
 
 /**
  * Cluster User Label
- *
+ *    The User Label Cluster provides a feature to tag an endpoint with zero or more labels.
  */
 @interface MTRBaseClusterUserLabel : MTRCluster
 
@@ -8561,7 +8592,7 @@
 
 /**
  * Cluster Boolean State
- *
+ *    This cluster provides an interface to a boolean state called StateValue.
  */
 @interface MTRBaseClusterBooleanState : MTRCluster
 
@@ -8684,7 +8715,7 @@
 
 /**
  * Cluster Mode Select
- *
+ *    Attributes and commands for selecting a mode from a list of supported options.
  */
 @interface MTRBaseClusterModeSelect : MTRCluster
 
@@ -8903,7 +8934,7 @@
 
 /**
  * Cluster Door Lock
- *
+ *    An interface to a generic way to secure a door
  */
 @interface MTRBaseClusterDoorLock : MTRCluster
 
@@ -9787,7 +9818,7 @@
 
 /**
  * Cluster Window Covering
- *
+ *    Provides an interface for controlling and adjusting automatic window coverings.
  */
 @interface MTRBaseClusterWindowCovering : MTRCluster
 
@@ -10321,7 +10352,7 @@
 
 /**
  * Cluster Barrier Control
- *
+ *    This cluster provides control of a barrier (garage door).
  */
 @interface MTRBaseClusterBarrierControl : MTRCluster
 
@@ -10643,7 +10674,7 @@
 
 /**
  * Cluster Pump Configuration and Control
- *
+ *    An interface for configuring and controlling pumps.
  */
 @interface MTRBaseClusterPumpConfigurationAndControl : MTRCluster
 
@@ -11170,7 +11201,7 @@
 
 /**
  * Cluster Thermostat
- *
+ *    An interface for configuring and controlling the functionality of a thermostat.
  */
 @interface MTRBaseClusterThermostat : MTRCluster
 
@@ -12310,7 +12341,7 @@
 
 /**
  * Cluster Fan Control
- *
+ *    An interface for controlling a fan in a heating/cooling system.
  */
 @interface MTRBaseClusterFanControl : MTRCluster
 
@@ -12630,7 +12661,7 @@
 
 /**
  * Cluster Thermostat User Interface Configuration
- *
+ *    An interface for configuring the user interface of a thermostat (which may be remote from the thermostat).
  */
 @interface MTRBaseClusterThermostatUserInterfaceConfiguration : MTRCluster
 
@@ -12806,7 +12837,7 @@
 
 /**
  * Cluster Color Control
- *
+ *    Attributes and commands for controlling the color properties of a color-capable light.
  */
 @interface MTRBaseClusterColorControl : MTRCluster
 
@@ -13913,7 +13944,7 @@
 
 /**
  * Cluster Ballast Configuration
- *
+ *    Attributes and commands for configuring a lighting ballast.
  */
 @interface MTRBaseClusterBallastConfiguration : MTRCluster
 
@@ -14311,7 +14342,7 @@
 
 /**
  * Cluster Illuminance Measurement
- *
+ *    Attributes and commands for configuring the measurement of illuminance, and reporting illuminance measurements.
  */
 @interface MTRBaseClusterIlluminanceMeasurement : MTRCluster
 
@@ -14505,7 +14536,7 @@
 
 /**
  * Cluster Temperature Measurement
- *
+ *    Attributes and commands for configuring the measurement of temperature, and reporting temperature measurements.
  */
 @interface MTRBaseClusterTemperatureMeasurement : MTRCluster
 
@@ -14681,7 +14712,7 @@
 
 /**
  * Cluster Pressure Measurement
- *
+ *    Attributes and commands for configuring the measurement of pressure, and reporting pressure measurements.
  */
 @interface MTRBaseClusterPressureMeasurement : MTRCluster
 
@@ -14943,7 +14974,7 @@
 
 /**
  * Cluster Flow Measurement
- *
+ *    Attributes and commands for configuring the measurement of flow, and reporting flow measurements.
  */
 @interface MTRBaseClusterFlowMeasurement : MTRCluster
 
@@ -15119,7 +15150,7 @@
 
 /**
  * Cluster Relative Humidity Measurement
- *
+ *    Attributes and commands for configuring the measurement of relative humidity, and reporting relative humidity measurements.
  */
 @interface MTRBaseClusterRelativeHumidityMeasurement : MTRCluster
 
@@ -15295,7 +15326,7 @@
 
 /**
  * Cluster Occupancy Sensing
- *
+ *    Attributes and commands for configuring occupancy sensing, and reporting occupancy status.
  */
 @interface MTRBaseClusterOccupancySensing : MTRCluster
 
@@ -15675,7 +15706,7 @@
 
 /**
  * Cluster Wake on LAN
- *
+ *    This cluster provides an interface for managing low power mode on a device that supports the Wake On LAN protocol.
  */
 @interface MTRBaseClusterWakeOnLan : MTRCluster
 
@@ -15798,7 +15829,7 @@
 
 /**
  * Cluster Channel
- *
+ *    This cluster provides an interface for controlling the current Channel on a device.
  */
 @interface MTRBaseClusterChannel : MTRCluster
 
@@ -15964,7 +15995,7 @@
 
 /**
  * Cluster Target Navigator
- *
+ *    This cluster provides an interface for UX navigation within a set of targets on a device or endpoint.
  */
 @interface MTRBaseClusterTargetNavigator : MTRCluster
 
@@ -16108,7 +16139,8 @@
 
 /**
  * Cluster Media Playback
- *
+ *    This cluster provides an interface for controlling Media Playback (PLAY, PAUSE, etc) on a media device such as a TV or
+ * Speaker.
  */
 @interface MTRBaseClusterMediaPlayback : MTRCluster
 
@@ -16386,7 +16418,7 @@
 
 /**
  * Cluster Media Input
- *
+ *    This cluster provides an interface for controlling the Input Selector on a media device such as a TV.
  */
 @interface MTRBaseClusterMediaInput : MTRCluster
 
@@ -16535,7 +16567,7 @@
 
 /**
  * Cluster Low Power
- *
+ *    This cluster provides an interface for managing low power mode on a device.
  */
 @interface MTRBaseClusterLowPower : MTRCluster
 
@@ -16644,7 +16676,7 @@
 
 /**
  * Cluster Keypad Input
- *
+ *    This cluster provides an interface for controlling a device like a TV using action commands such as UP, DOWN, and SELECT.
  */
 @interface MTRBaseClusterKeypadInput : MTRCluster
 
@@ -16754,7 +16786,7 @@
 
 /**
  * Cluster Content Launcher
- *
+ *    This cluster provides an interface for launching content on a media player device such as a TV or Speaker.
  */
 @interface MTRBaseClusterContentLauncher : MTRCluster
 
@@ -16908,7 +16940,7 @@
 
 /**
  * Cluster Audio Output
- *
+ *    This cluster provides an interface for controlling the Output on a media device such as a TV.
  */
 @interface MTRBaseClusterAudioOutput : MTRCluster
 
@@ -17053,7 +17085,7 @@
 
 /**
  * Cluster Application Launcher
- *
+ *    This cluster provides an interface for launching content on a media player device such as a TV or Speaker.
  */
 @interface MTRBaseClusterApplicationLauncher : MTRCluster
 
@@ -17209,7 +17241,8 @@
 
 /**
  * Cluster Application Basic
- *
+ *    This cluster provides information about an application running on a TV or media player device which is represented as an
+ * endpoint.
  */
 @interface MTRBaseClusterApplicationBasic : MTRCluster
 
@@ -17453,7 +17486,9 @@
 
 /**
  * Cluster Account Login
- *
+ *    This cluster provides commands that facilitate user account login on a Content App or a node. For example, a Content App
+ * running on a Video Player device, which is represented as an endpoint (see [TV Architecture]), can use this cluster to help make
+ * the user account on the Content App match the user account on the Client.
  */
 @interface MTRBaseClusterAccountLogin : MTRCluster
 
@@ -17567,7 +17602,8 @@
 
 /**
  * Cluster Electrical Measurement
- *
+ *    Attributes related to the electrical properties of a device. This cluster is used by power outlets and other devices that need
+ * to provide instantaneous data as opposed to metrology data which should be retrieved from the metering cluster..
  */
 @interface MTRBaseClusterElectricalMeasurement : MTRCluster
 
@@ -20080,7 +20116,7 @@
 
 /**
  * Cluster Test Cluster
- *
+ *    The Test Cluster is meant to validate the generated code
  */
 @interface MTRBaseClusterTestCluster : MTRCluster
 
@@ -21891,6 +21927,34 @@
                                                    completionHandler:(void (^)(NSNumber * _Nullable value,
                                                                          NSError * _Nullable error))completionHandler;
 
+- (void)readAttributeWriteOnlyInt8uWithCompletionHandler:
+    (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+- (void)writeAttributeWriteOnlyInt8uWithValue:(NSNumber * _Nonnull)value
+                            completionHandler:(StatusCompletion)completionHandler
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+- (void)writeAttributeWriteOnlyInt8uWithValue:(NSNumber * _Nonnull)value
+                                       params:(MTRWriteParams * _Nullable)params
+                            completionHandler:(StatusCompletion)completionHandler
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+/**
+ * This API does not support setting autoResubscribe to NO in the
+ * MTRSubscribeParams.
+ */
+- (void)subscribeAttributeWriteOnlyInt8uWithMinInterval:(NSNumber * _Nonnull)minInterval
+                                            maxInterval:(NSNumber * _Nonnull)maxInterval
+                                                 params:(MTRSubscribeParams * _Nullable)params
+                                subscriptionEstablished:(SubscriptionEstablishedHandler _Nullable)subscriptionEstablishedHandler
+                                          reportHandler:
+                                              (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))reportHandler
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
++ (void)readAttributeWriteOnlyInt8uWithAttributeCache:(MTRAttributeCacheContainer *)attributeCacheContainer
+                                             endpoint:(NSNumber *)endpoint
+                                                queue:(dispatch_queue_t)queue
+                                    completionHandler:
+                                        (void (^)(NSNumber * _Nullable value, NSError * _Nullable error))completionHandler
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
 - (void)readAttributeGeneratedCommandListWithCompletionHandler:(void (^)(NSArray * _Nullable value,
                                                                    NSError * _Nullable error))completionHandler;
 /**
@@ -22494,6 +22558,14 @@
     MTRTimeSynchronizationTimeSourceGnss = 0x10,
 };
 
+typedef NS_OPTIONS(uint32_t, MTRSwitchFeature) {
+    MTRSwitchFeatureLatchingSwitch = 0x1,
+    MTRSwitchFeatureMomentarySwitch = 0x2,
+    MTRSwitchFeatureMomentarySwitchRelease = 0x4,
+    MTRSwitchFeatureMomentarySwitchLongPress = 0x8,
+    MTRSwitchFeatureMomentarySwitchMultiPress = 0x10,
+} API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
 typedef NS_ENUM(uint8_t, MTRAdministratorCommissioningCommissioningWindowStatus) {
     MTRAdministratorCommissioningCommissioningWindowStatusWindowNotOpen = 0x00,
     MTRAdministratorCommissioningCommissioningWindowStatusEnhancedWindowOpen = 0x01,
@@ -23186,6 +23258,11 @@
     MTRMediaPlaybackPlaybackStateBuffering = 0x03,
 };
 
+typedef NS_OPTIONS(uint32_t, MTRMediaPlaybackFeature) {
+    MTRMediaPlaybackFeatureAdvancedSeek = 0x1,
+    MTRMediaPlaybackFeatureVariableSpeed = 0x2,
+} API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
 typedef NS_ENUM(uint8_t, MTRMediaInputInputType) {
     MTRMediaInputInputTypeInternal = 0x00,
     MTRMediaInputInputTypeAux = 0x01,
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h	2022-09-30 06:41:20.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRBaseDevice.h	2022-11-10 19:16:55.000000000 -0500
@@ -17,6 +17,8 @@
 
 #import <Foundation/Foundation.h>
 
+@class MTRSetupPayload;
+
 NS_ASSUME_NONNULL_BEGIN
 
 /**
@@ -87,6 +89,12 @@
  */
 typedef void (^MTRDeviceResubscriptionScheduledHandler)(NSError * error, NSNumber * resubscriptionDelay);
 
+/**
+ * Handler for openCommissioningWindowWithSetupPasscode.
+ */
+API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2))
+typedef void (^MTRDeviceOpenCommissioningWindowHandler)(MTRSetupPayload * _Nullable payload, NSError * _Nullable error);
+
 extern NSString * const MTRAttributePathKey;
 extern NSString * const MTRCommandPathKey;
 extern NSString * const MTREventPathKey;
@@ -238,6 +246,27 @@
  */
 - (void)deregisterReportHandlersWithClientQueue:(dispatch_queue_t)clientQueue completion:(void (^)(void))completion;
 
+/**
+ * Open a commissioning window on the device.
+ *
+ * On success, completion will be called on queue with the MTRSetupPayload that
+ * can be used to commission the device.
+ *
+ * @param setupPasscode The setup passcode to use for the commissioning window.
+ *                      See MTRSetupPayload's generateRandomSetupPasscode for
+ *                      generating a valid random passcode.
+ * @param discriminator The discriminator to use for the commissionable
+ *                      advertisement.
+ * @param duration      Duration, in seconds, during which the commissioning
+ *                      window will be open.
+ */
+- (void)openCommissioningWindowWithSetupPasscode:(NSNumber *)setupPasscode
+                                   discriminator:(NSNumber *)discriminator
+                                        duration:(NSNumber *)duration
+                                           queue:(dispatch_queue_t)queue
+                                      completion:(MTRDeviceOpenCommissioningWindowHandler)completion
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
 @end
 
 @interface MTRAttributePath : NSObject <NSCopying>
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h	2022-09-30 05:30:03.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusterConstants.h	2022-11-10 19:19:17.000000000 -0500
@@ -202,6 +202,7 @@
     MTRClusterPulseWidthModulationAttributeClusterRevisionID = MTRClusterGlobalAttributeClusterRevisionID,
 
     // Cluster Descriptor attributes
+    MTRClusterDescriptorAttributeDeviceTypeListID API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2)) = 0x00000000,
     MTRClusterDescriptorAttributeDeviceListID = 0x00000000,
     MTRClusterDescriptorAttributeServerListID = 0x00000001,
     MTRClusterDescriptorAttributeClientListID = 0x00000002,
@@ -1361,6 +1362,7 @@
     MTRClusterTestClusterAttributeNullableRangeRestrictedInt8sID = 0x00004027,
     MTRClusterTestClusterAttributeNullableRangeRestrictedInt16uID = 0x00004028,
     MTRClusterTestClusterAttributeNullableRangeRestrictedInt16sID = 0x00004029,
+    MTRClusterTestClusterAttributeWriteOnlyInt8uID = 0x0000402A,
     MTRClusterTestClusterAttributeGeneratedCommandListID = MTRClusterGlobalAttributeGeneratedCommandListID,
     MTRClusterTestClusterAttributeAcceptedCommandListID = MTRClusterGlobalAttributeAcceptedCommandListID,
     MTRClusterTestClusterAttributeAttributeListID = MTRClusterGlobalAttributeAttributeListID,
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h	2022-09-30 06:36:46.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRClusters.h	2022-11-12 15:59:53.000000000 -0500
@@ -30,7 +30,7 @@
 
 /**
  * Cluster Identify
- *
+ *    Attributes and commands for putting a device into Identification mode (e.g. flashing a light).
  */
 @interface MTRClusterIdentify : MTRCluster
 
@@ -73,7 +73,7 @@
 
 /**
  * Cluster Groups
- *
+ *    Attributes and commands for group configuration and manipulation.
  */
 @interface MTRClusterGroups : MTRCluster
 
@@ -132,7 +132,7 @@
 
 /**
  * Cluster Scenes
- *
+ *    Attributes and commands for scene configuration and manipulation.
  */
 @interface MTRClusterScenes : MTRCluster
 
@@ -219,7 +219,7 @@
 
 /**
  * Cluster On/Off
- *
+ *    Attributes and commands for switching devices between 'On' and 'Off' states.
  */
 @interface MTRClusterOnOff : MTRCluster
 
@@ -306,7 +306,7 @@
 
 /**
  * Cluster On/off Switch Configuration
- *
+ *    Attributes and commands for configuring On/Off switching devices.
  */
 @interface MTRClusterOnOffSwitchConfiguration : MTRCluster
 
@@ -340,7 +340,7 @@
 
 /**
  * Cluster Level Control
- *
+ *    Attributes and commands for controlling devices that can be set to a level between fully 'On' and fully 'Off.'
  */
 @interface MTRClusterLevelControl : MTRCluster
 
@@ -465,7 +465,7 @@
 
 /**
  * Cluster Binary Input (Basic)
- *
+ *    An interface for reading the value of a binary measurement and accessing various characteristics of that measurement.
  */
 @interface MTRClusterBinaryInputBasic : MTRCluster
 
@@ -538,7 +538,8 @@
 
 /**
  * Cluster Descriptor
- *
+ *    The Descriptor Cluster is meant to replace the support from the Zigbee Device Object (ZDO) for describing a node, its
+ * endpoints and clusters.
  */
 @interface MTRClusterDescriptor : MTRCluster
 
@@ -571,7 +572,7 @@
 
 /**
  * Cluster Binding
- *
+ *    The Binding Cluster is meant to replace the support from the Zigbee Device Object (ZDO) for supporting the binding table.
  */
 @interface MTRClusterBinding : MTRCluster
 
@@ -603,7 +604,10 @@
 
 /**
  * Cluster Access Control
- *
+ *    The Access Control Cluster exposes a data model view of a
+      Node's Access Control List (ACL), which codifies the rules used to manage
+      and enforce Access Control for the Node's endpoints and their associated
+      cluster instances.
  */
 @interface MTRClusterAccessControl : MTRCluster
 
@@ -648,7 +652,7 @@
 
 /**
  * Cluster Actions
- *
+ *    This cluster provides a standardized way for a Node (typically a Bridge, but could be any Node) to expose action information.
  */
 @interface MTRClusterActions : MTRCluster
 
@@ -728,7 +732,9 @@
 
 /**
  * Cluster Basic
- *
+ *    This cluster provides attributes and events for determining basic information about Nodes, which supports both
+      Commissioning and operational determination of Node characteristics, such as Vendor ID, Product ID and serial number,
+      which apply to the whole Node. Also allows setting user device information such as location.
  */
 @interface MTRClusterBasic : MTRCluster
 
@@ -816,7 +822,7 @@
 
 /**
  * Cluster OTA Software Update Provider
- *
+ *    Provides an interface for providing OTA software updates
  */
 @interface MTRClusterOtaSoftwareUpdateProvider : MTRCluster
 
@@ -856,7 +862,7 @@
 
 /**
  * Cluster OTA Software Update Requestor
- *
+ *    Provides an interface for downloading and applying OTA software updates
  */
 @interface MTRClusterOtaSoftwareUpdateRequestor : MTRCluster
 
@@ -899,7 +905,10 @@
 
 /**
  * Cluster Localization Configuration
- *
+ *    Nodes should be expected to be deployed to any and all regions of the world. These global regions
+      may have differing common languages, units of measurements, and numerical formatting
+      standards. As such, Nodes that visually or audibly convey information need a mechanism by which
+      they can be configured to use a user’s preferred language, units, etc
  */
 @interface MTRClusterLocalizationConfiguration : MTRCluster
 
@@ -933,7 +942,10 @@
 
 /**
  * Cluster Time Format Localization
- *
+ *    Nodes should be expected to be deployed to any and all regions of the world. These global regions
+      may have differing preferences for how dates and times are conveyed. As such, Nodes that visually
+      or audibly convey time information need a mechanism by which they can be configured to use a
+      user’s preferred format.
  */
 @interface MTRClusterTimeFormatLocalization : MTRCluster
 
@@ -974,7 +986,10 @@
 
 /**
  * Cluster Unit Localization
- *
+ *    Nodes should be expected to be deployed to any and all regions of the world. These global regions
+      may have differing preferences for the units in which values are conveyed in communication to a
+      user. As such, Nodes that visually or audibly convey measurable values to the user need a
+      mechanism by which they can be configured to use a user’s preferred unit.
  */
 @interface MTRClusterUnitLocalization : MTRCluster
 
@@ -1006,7 +1021,7 @@
 
 /**
  * Cluster Power Source Configuration
- *
+ *    This cluster is used to describe the configuration and capabilities of a Device's power system.
  */
 @interface MTRClusterPowerSourceConfiguration : MTRCluster
 
@@ -1033,7 +1048,8 @@
 
 /**
  * Cluster Power Source
- *
+ *    This cluster is used to describe the configuration and capabilities of a physical power source that provides power to the
+ * Node.
  */
 @interface MTRClusterPowerSource : MTRCluster
 
@@ -1120,7 +1136,7 @@
 
 /**
  * Cluster General Commissioning
- *
+ *    This cluster is used to manage global aspects of the Commissioning flow.
  */
 @interface MTRClusterGeneralCommissioning : MTRCluster
 
@@ -1182,7 +1198,7 @@
 
 /**
  * Cluster Network Commissioning
- *
+ *    Functionality to configure, enable, disable network credentials and access on a Matter device.
  */
 @interface MTRClusterNetworkCommissioning : MTRCluster
 
@@ -1259,7 +1275,7 @@
 
 /**
  * Cluster Diagnostic Logs
- *
+ *    The cluster provides commands for retrieving unstructured diagnostic logs from a Node that may be used to aid in diagnostics.
  */
 @interface MTRClusterDiagnosticLogs : MTRCluster
 
@@ -1290,7 +1306,8 @@
 
 /**
  * Cluster General Diagnostics
- *
+ *    The General Diagnostics Cluster, along with other diagnostics clusters, provide a means to acquire standardized diagnostics
+ * metrics that MAY be used by a Node to assist a user or Administrative Node in diagnosing potential problems.
  */
 @interface MTRClusterGeneralDiagnostics : MTRCluster
 
@@ -1338,7 +1355,8 @@
 
 /**
  * Cluster Software Diagnostics
- *
+ *    The Software Diagnostics Cluster provides a means to acquire standardized diagnostics metrics that MAY be used by a Node to
+ * assist a user or Administrative Node in diagnosing potential problems.
  */
 @interface MTRClusterSoftwareDiagnostics : MTRCluster
 
@@ -1379,7 +1397,8 @@
 
 /**
  * Cluster Thread Network Diagnostics
- *
+ *    The Thread Network Diagnostics Cluster provides a means to acquire standardized diagnostics metrics that MAY be used by a Node
+ * to assist a user or Administrative Node in diagnosing potential problems
  */
 @interface MTRClusterThreadNetworkDiagnostics : MTRCluster
 
@@ -1538,7 +1557,8 @@
 
 /**
  * Cluster WiFi Network Diagnostics
- *
+ *    The Wi-Fi Network Diagnostics Cluster provides a means to acquire standardized diagnostics metrics that MAY be used by a Node
+ * to assist a user or Administrative Node in diagnosing potential problems.
  */
 @interface MTRClusterWiFiNetworkDiagnostics : MTRCluster
 
@@ -1597,7 +1617,8 @@
 
 /**
  * Cluster Ethernet Network Diagnostics
- *
+ *    The Ethernet Network Diagnostics Cluster provides a means to acquire standardized diagnostics metrics that MAY be used by a
+ * Node to assist a user or Administrative Node in diagnosing potential problems.
  */
 @interface MTRClusterEthernetNetworkDiagnostics : MTRCluster
 
@@ -1648,7 +1669,10 @@
 
 /**
  * Cluster Bridged Device Basic
- *
+ *    This Cluster serves two purposes towards a Node communicating with a Bridge: indicate that the functionality on
+          the Endpoint where it is placed (and its Parts) is bridged from a non-CHIP technology; and provide a centralized
+          collection of attributes that the Node MAY collect to aid in conveying information regarding the Bridged Device to a user,
+          such as the vendor name, the model name, or user-assigned name.
  */
 @interface MTRClusterBridgedDeviceBasic : MTRCluster
 
@@ -1708,7 +1732,12 @@
 
 /**
  * Cluster Switch
- *
+ *    This cluster exposes interactions with a switch device, for the purpose of using those interactions by other devices.
+Two types of switch devices are supported: latching switch (e.g. rocker switch) and momentary switch (e.g. push button),
+distinguished with their feature flags. Interactions with the switch device are exposed as attributes (for the latching switch) and
+as events (for both types of switches). An interested party MAY subscribe to these attributes/events and thus be informed of the
+interactions, and can perform actions based on this, for example by sending commands to perform an action such as controlling a
+light or a window shade.
  */
 @interface MTRClusterSwitch : MTRCluster
 
@@ -1739,7 +1768,7 @@
 
 /**
  * Cluster AdministratorCommissioning
- *
+ *    Commands to trigger a Node to allow a new Administrator to commission it.
  */
 @interface MTRClusterAdministratorCommissioning : MTRCluster
 
@@ -1786,7 +1815,8 @@
 
 /**
  * Cluster Operational Credentials
- *
+ *    This cluster is used to add or remove Operational Credentials on a Commissionee or Node, as well as manage the associated
+ * Fabrics.
  */
 @interface MTRClusterOperationalCredentials : MTRCluster
 
@@ -1863,7 +1893,7 @@
 
 /**
  * Cluster Group Key Management
- *
+ *    The Group Key Management Cluster is the mechanism by which group keys are managed.
  */
 @interface MTRClusterGroupKeyManagement : MTRCluster
 
@@ -1920,7 +1950,8 @@
 
 /**
  * Cluster Fixed Label
- *
+ *    The Fixed Label Cluster provides a feature for the device to tag an endpoint with zero or more read only
+labels.
  */
 @interface MTRClusterFixedLabel : MTRCluster
 
@@ -1947,7 +1978,7 @@
 
 /**
  * Cluster User Label
- *
+ *    The User Label Cluster provides a feature to tag an endpoint with zero or more labels.
  */
 @interface MTRClusterUserLabel : MTRCluster
 
@@ -1979,7 +2010,7 @@
 
 /**
  * Cluster Boolean State
- *
+ *    This cluster provides an interface to a boolean state called StateValue.
  */
 @interface MTRClusterBooleanState : MTRCluster
 
@@ -2006,7 +2037,7 @@
 
 /**
  * Cluster Mode Select
- *
+ *    Attributes and commands for selecting a mode from a list of supported options.
  */
 @interface MTRClusterModeSelect : MTRCluster
 
@@ -2058,7 +2089,7 @@
 
 /**
  * Cluster Door Lock
- *
+ *    An interface to a generic way to secure a door
  */
 @interface MTRClusterDoorLock : MTRCluster
 
@@ -2324,7 +2355,7 @@
 
 /**
  * Cluster Window Covering
- *
+ *    Provides an interface for controlling and adjusting automatic window coverings.
  */
 @interface MTRClusterWindowCovering : MTRCluster
 
@@ -2436,7 +2467,7 @@
 
 /**
  * Cluster Barrier Control
- *
+ *    This cluster provides control of a barrier (garage door).
  */
 @interface MTRClusterBarrierControl : MTRCluster
 
@@ -2523,7 +2554,7 @@
 
 /**
  * Cluster Pump Configuration and Control
- *
+ *    An interface for configuring and controlling pumps.
  */
 @interface MTRClusterPumpConfigurationAndControl : MTRCluster
 
@@ -2614,7 +2645,7 @@
 
 /**
  * Cluster Thermostat
- *
+ *    An interface for configuring and controlling the functionality of a thermostat.
  */
 @interface MTRClusterThermostat : MTRCluster
 
@@ -2893,7 +2924,7 @@
 
 /**
  * Cluster Fan Control
- *
+ *    An interface for controlling a fan in a heating/cooling system.
  */
 @interface MTRClusterFanControl : MTRCluster
 
@@ -2970,7 +3001,7 @@
 
 /**
  * Cluster Thermostat User Interface Configuration
- *
+ *    An interface for configuring the user interface of a thermostat (which may be remote from the thermostat).
  */
 @interface MTRClusterThermostatUserInterfaceConfiguration : MTRCluster
 
@@ -3016,7 +3047,7 @@
 
 /**
  * Cluster Color Control
- *
+ *    Attributes and commands for controlling the color properties of a color-capable light.
  */
 @interface MTRClusterColorControl : MTRCluster
 
@@ -3287,7 +3318,7 @@
 
 /**
  * Cluster Ballast Configuration
- *
+ *    Attributes and commands for configuring a lighting ballast.
  */
 @interface MTRClusterBallastConfiguration : MTRCluster
 
@@ -3390,7 +3421,7 @@
 
 /**
  * Cluster Illuminance Measurement
- *
+ *    Attributes and commands for configuring the measurement of illuminance, and reporting illuminance measurements.
  */
 @interface MTRClusterIlluminanceMeasurement : MTRCluster
 
@@ -3425,7 +3456,7 @@
 
 /**
  * Cluster Temperature Measurement
- *
+ *    Attributes and commands for configuring the measurement of temperature, and reporting temperature measurements.
  */
 @interface MTRClusterTemperatureMeasurement : MTRCluster
 
@@ -3458,7 +3489,7 @@
 
 /**
  * Cluster Pressure Measurement
- *
+ *    Attributes and commands for configuring the measurement of pressure, and reporting pressure measurements.
  */
 @interface MTRClusterPressureMeasurement : MTRCluster
 
@@ -3501,7 +3532,7 @@
 
 /**
  * Cluster Flow Measurement
- *
+ *    Attributes and commands for configuring the measurement of flow, and reporting flow measurements.
  */
 @interface MTRClusterFlowMeasurement : MTRCluster
 
@@ -3534,7 +3565,7 @@
 
 /**
  * Cluster Relative Humidity Measurement
- *
+ *    Attributes and commands for configuring the measurement of relative humidity, and reporting relative humidity measurements.
  */
 @interface MTRClusterRelativeHumidityMeasurement : MTRCluster
 
@@ -3567,7 +3598,7 @@
 
 /**
  * Cluster Occupancy Sensing
- *
+ *    Attributes and commands for configuring occupancy sensing, and reporting occupancy status.
  */
 @interface MTRClusterOccupancySensing : MTRCluster
 
@@ -3662,7 +3693,7 @@
 
 /**
  * Cluster Wake on LAN
- *
+ *    This cluster provides an interface for managing low power mode on a device that supports the Wake On LAN protocol.
  */
 @interface MTRClusterWakeOnLan : MTRCluster
 
@@ -3689,7 +3720,7 @@
 
 /**
  * Cluster Channel
- *
+ *    This cluster provides an interface for controlling the current Channel on a device.
  */
 @interface MTRClusterChannel : MTRCluster
 
@@ -3734,7 +3765,7 @@
 
 /**
  * Cluster Target Navigator
- *
+ *    This cluster provides an interface for UX navigation within a set of targets on a device or endpoint.
  */
 @interface MTRClusterTargetNavigator : MTRCluster
 
@@ -3769,7 +3800,8 @@
 
 /**
  * Cluster Media Playback
- *
+ *    This cluster provides an interface for controlling Media Playback (PLAY, PAUSE, etc) on a media device such as a TV or
+ * Speaker.
  */
 @interface MTRClusterMediaPlayback : MTRCluster
 
@@ -3896,7 +3928,7 @@
 
 /**
  * Cluster Media Input
- *
+ *    This cluster provides an interface for controlling the Input Selector on a media device such as a TV.
  */
 @interface MTRClusterMediaInput : MTRCluster
 
@@ -3948,7 +3980,7 @@
 
 /**
  * Cluster Low Power
- *
+ *    This cluster provides an interface for managing low power mode on a device.
  */
 @interface MTRClusterLowPower : MTRCluster
 
@@ -3981,7 +4013,7 @@
 
 /**
  * Cluster Keypad Input
- *
+ *    This cluster provides an interface for controlling a device like a TV using action commands such as UP, DOWN, and SELECT.
  */
 @interface MTRClusterKeypadInput : MTRCluster
 
@@ -4012,7 +4044,7 @@
 
 /**
  * Cluster Content Launcher
- *
+ *    This cluster provides an interface for launching content on a media player device such as a TV or Speaker.
  */
 @interface MTRClusterContentLauncher : MTRCluster
 
@@ -4057,7 +4089,7 @@
 
 /**
  * Cluster Audio Output
- *
+ *    This cluster provides an interface for controlling the Output on a media device such as a TV.
  */
 @interface MTRClusterAudioOutput : MTRCluster
 
@@ -4095,7 +4127,7 @@
 
 /**
  * Cluster Application Launcher
- *
+ *    This cluster provides an interface for launching content on a media player device such as a TV or Speaker.
  */
 @interface MTRClusterApplicationLauncher : MTRCluster
 
@@ -4145,7 +4177,8 @@
 
 /**
  * Cluster Application Basic
- *
+ *    This cluster provides information about an application running on a TV or media player device which is represented as an
+ * endpoint.
  */
 @interface MTRClusterApplicationBasic : MTRCluster
 
@@ -4186,7 +4219,9 @@
 
 /**
  * Cluster Account Login
- *
+ *    This cluster provides commands that facilitate user account login on a Content App or a node. For example, a Content App
+ * running on a Video Player device, which is represented as an endpoint (see [TV Architecture]), can use this cluster to help make
+ * the user account on the Content App match the user account on the Client.
  */
 @interface MTRClusterAccountLogin : MTRCluster
 
@@ -4228,7 +4263,8 @@
 
 /**
  * Cluster Electrical Measurement
- *
+ *    Attributes related to the electrical properties of a device. This cluster is used by power outlets and other devices that need
+ * to provide instantaneous data as opposed to metrology data which should be retrieved from the metering cluster..
  */
 @interface MTRClusterElectricalMeasurement : MTRCluster
 
@@ -4561,7 +4597,7 @@
 
 /**
  * Cluster Test Cluster
- *
+ *    The Test Cluster is meant to validate the generated code
  */
 @interface MTRClusterTestCluster : MTRCluster
 
@@ -5268,6 +5304,16 @@
                                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
                                                       params:(MTRWriteParams * _Nullable)params;
 
+- (NSDictionary<NSString *, id> *)readAttributeWriteOnlyInt8uWithParams:(MTRReadParams * _Nullable)params
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+- (void)writeAttributeWriteOnlyInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+- (void)writeAttributeWriteOnlyInt8uWithValue:(NSDictionary<NSString *, id> *)dataValueDictionary
+                        expectedValueInterval:(NSNumber *)expectedValueIntervalMs
+                                       params:(MTRWriteParams * _Nullable)params
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
 - (NSDictionary<NSString *, id> *)readAttributeGeneratedCommandListWithParams:(MTRReadParams * _Nullable)params;
 
 - (NSDictionary<NSString *, id> *)readAttributeAcceptedCommandListWithParams:(MTRReadParams * _Nullable)params;
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h	2022-09-30 03:54:16.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDevice.h	2022-11-10 19:19:18.000000000 -0500
@@ -50,7 +50,7 @@
  * The current state of the device.
  *
  * The three states:
- *   MTRDeviceStateUnknkown
+ *   MTRDeviceStateUnknown
  *      Unable to determine the state of the device at the moment.
  *
  *   MTRDeviceStateReachable
@@ -137,6 +137,27 @@
                         clientQueue:(dispatch_queue_t)clientQueue
                          completion:(MTRDeviceResponseHandler)completion;
 
+/**
+ * Open a commissioning window on the device.
+ *
+ * On success, completion will be called on queue with the MTRSetupPayload that
+ * can be used to commission the device.
+ *
+ * @param setupPasscode The setup passcode to use for the commissioning window.
+ *                      See MTRSetupPayload's generateRandomSetupPasscode for
+ *                      generating a valid random passcode.
+ * @param discriminator The discriminator to use for the commissionable
+ *                      advertisement.
+ * @param duration      Duration, in seconds, during which the commissioning
+ *                      window will be open.
+ */
+- (void)openCommissioningWindowWithSetupPasscode:(NSNumber *)setupPasscode
+                                   discriminator:(NSNumber *)discriminator
+                                        duration:(NSNumber *)duration
+                                           queue:(dispatch_queue_t)queue
+                                      completion:(MTRDeviceOpenCommissioningWindowHandler)completion
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
 @end
 
 @protocol MTRDeviceDelegate <NSObject>
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceController.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceController.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceController.h	2022-09-30 05:34:59.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRDeviceController.h	2022-11-10 19:19:18.000000000 -0500
@@ -40,6 +40,39 @@
 @property (readonly, nonatomic, nullable) NSNumber * controllerNodeId;
 
 /**
+ * Set up a commissioning session for a device, using the provided setup payload
+ * to discover it and connect to it.
+ *
+ * @param payload a setup payload (probably created from a QR code or numeric
+ *                code onboarding payload).
+ * @param newNodeID the planned node id for the node.
+ * @error error indication if discovery can't start at all (e.g. because the
+ *              setup payload is invalid).
+ *
+ * The IP and port for the device will be discovered automatically based on the
+ * provided discriminator.
+ *
+ * Then a PASE session will be established with the device, unless an error
+ * occurs.  MTRDevicePairingDelegate will be notified as follows:
+ *
+ * * Discovery fails: onStatusUpdate with MTRPairingStatusFailed.
+ *
+ * * Discovery succeeds but commissioning session setup fails: onPairingComplete
+ *   with an error.
+ *
+ * * Commissioning session setup succeeds: onPairingComplete with no error.
+ *
+ * Once a commissioning session is set up, getDeviceBeingCommissioned
+ * can be used to get an MTRBaseDevice and discover what sort of network
+ * credentials the device might need, and commissionDevice can be used to
+ * commission the device.
+ */
+- (BOOL)setupCommissioningSessionWithPayload:(MTRSetupPayload *)payload
+                                   newNodeID:(NSNumber *)newNodeID
+                                       error:(NSError * __autoreleasing *)error
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
+/**
  * Start pairing for a device with the given ID, using the provided setup PIN
  * to establish a PASE connection.
  *
@@ -148,6 +181,9 @@
  * @param[in] setupPincode    The desired PIN code to use
  * @param[in] iterations      The number of iterations to use when generating the verifier
  * @param[in] salt            The 16-byte salt for verifier computation
+ *
+ * Returns nil on errors (e.g. salt has the wrong size), otherwise the computed
+ * verifier bytes.
  */
 - (nullable NSData *)computePaseVerifier:(uint32_t)setupPincode iterations:(uint32_t)iterations salt:(NSData *)salt;
 
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAHeaderParser.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAHeaderParser.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAHeaderParser.h	2022-09-30 06:36:45.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAHeaderParser.h	2022-11-07 18:28:16.000000000 -0500
@@ -36,16 +36,70 @@
 
 @interface MTROTAHeader : NSObject
 
-@property (nonatomic, strong) NSNumber * vendorID;
-@property (nonatomic, strong) NSNumber * productID;
-@property (nonatomic, strong) NSNumber * payloadSize;
-@property (nonatomic, strong) NSNumber * softwareVersion;
-@property (nonatomic, strong) NSString * softwareVersionString;
-@property (nonatomic, strong) NSString * releaseNotesURL;
-@property (nonatomic, strong) NSData * imageDigest;
+/**
+ * The identifier of the vendor whose product this image is meant for.
+ *
+ *
+ * This field can be compared to the vendor id received in the Query Image
+ * command to determine whether an image matches.
+ *
+ * This field may be 0, in which case the image might apply to products from
+ * more than one vendor.  If it's nonzero, it must match the vendor id in Query
+ * Image for this image to be considered.
+ */
+@property (nonatomic, copy) NSNumber * vendorID;
+/**
+ * The identifier of the specific product the image is meant for.  May be 0, if
+ * the image might apply to more than one product.  This is allowed, but not
+ * required, to be matched against the product id received in Query Image.
+ */
+@property (nonatomic, copy) NSNumber * productID;
+/**
+ * The size of the actual image payload, which follows the header in the OTA
+ * file.
+ */
+@property (nonatomic, copy) NSNumber * payloadSize;
+/**
+ * The version of the software contained in this image.  This is the version the
+ * OTA requestor will be updated to if this image is installed.  This can be
+ * used to determine whether this image is newer than what the requestor is
+ * currently running, by comparing it to the SoftwareVersion in the Query Image
+ * command.
+ */
+@property (nonatomic, copy) NSNumber * softwareVersion;
+/**
+ * Human-readable version of softwareVersion.  This must not be used for
+ * deciding which versions are newer or older; use softwareVersion for that.
+ */
+@property (nonatomic, copy) NSString * softwareVersionString;
+/**
+ * If not nil a URL pointing to release notes for the software update
+ * represented by the image.
+ */
+@property (nonatomic, copy, nullable) NSString * releaseNotesURL;
+/**
+ * A digest of the payload that follows the header.  Can be used to verify that
+ * the payload is not truncated or corrupted.
+ */
+@property (nonatomic, copy) NSData * imageDigest;
+/**
+ * The specific algorithm that was used to compute imageDigest.
+ */
 @property (nonatomic, assign) MTROTAImageDigestType imageDigestType;
-@property (nonatomic, strong) NSNumber * minApplicableVersion;
-@property (nonatomic, strong) NSNumber * maxApplicableVersion;
+/**
+ * If not nil, specifies the smallest software version that this update can be
+ * applied on top of.  In that case, this value must be compared to the
+ * SoftwareVersion in the QueryImage command to check whether this image is
+ * valid for the OTA requestor.
+ */
+@property (nonatomic, copy, nullable) NSNumber * minApplicableVersion;
+/**
+ * If not nil, specifies the largest software version that this update can be
+ * applied on top of.  In that case, this value must be compared to the
+ * SoftwareVersion in the QueryImage command to check whether this image is
+ * valid for the OTA requestor.
+ */
+@property (nonatomic, copy, nullable) NSNumber * maxApplicableVersion;
 
 @end
 
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h	2022-09-30 05:35:02.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTROTAProviderDelegate.h	2022-11-07 18:28:16.000000000 -0500
@@ -31,6 +31,10 @@
  * Notify the delegate when the query image command is received from some node.
  * The controller identifies the fabric the node is on, and the nodeID
  * identifies the node within that fabric.
+ *
+ * If completionHandler is passed a non-nil error, that will be converted into
+ * an error response to the client.  Otherwise it must have a non-nil data,
+ * which will be returned to the client.
  */
 - (void)handleQueryImageForNodeID:(NSNumber *)nodeID
                        controller:(MTRDeviceController *)controller
@@ -42,6 +46,10 @@
  * Notify the delegate when the apply update request command is received from
  * some node.  The controller identifies the fabric the node is on, and the
  * nodeID identifies the node within that fabric.
+ *
+ * If completionHandler is passed a non-nil error, that will be converted into
+ * an error response to the client.  Otherwise it must have a non-nil data,
+ * which will be returned to the client.
  */
 - (void)handleApplyUpdateRequestForNodeID:(NSNumber *)nodeID
                                controller:(MTRDeviceController *)controller
@@ -53,6 +61,9 @@
  * Notify the delegate when the notify update applied command is received from
  * some node.  The controller identifies the fabric the node is on, and the
  * nodeID identifies the node within that fabric.
+ *
+ * If completionHandler is passed a non-nil error, that will be converted into
+ * an error response to the client.  Otherwise a success response will be sent.
  */
 - (void)handleNotifyUpdateAppliedForNodeID:(NSNumber *)nodeID
                                 controller:(MTRDeviceController *)controller
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h	2022-09-30 06:36:45.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRSetupPayload.h	2022-11-10 19:16:55.000000000 -0500
@@ -45,8 +45,10 @@
 @interface MTROptionalQRCodeInfo : NSObject
 @property (nonatomic, copy) NSNumber * infoType;
 @property (nonatomic, copy) NSNumber * tag;
-@property (nonatomic, copy) NSNumber * integerValue;
-@property (nonatomic, copy) NSString * stringValue;
+// Exactly one of integerValue and stringValue will be non-nil, depending on the
+// the value of "infoType".
+@property (nonatomic, copy, nullable) NSNumber * integerValue;
+@property (nonatomic, copy, nullable) NSString * stringValue;
 @end
 
 @interface MTRSetupPayload : NSObject <NSSecureCoding>
@@ -66,7 +68,7 @@
 @property (nonatomic, assign) BOOL hasShortDiscriminator;
 @property (nonatomic, copy) NSNumber * setUpPINCode;
 
-@property (nonatomic, copy) NSString * serialNumber;
+@property (nonatomic, copy, nullable) NSString * serialNumber;
 - (nullable NSArray<MTROptionalQRCodeInfo *> *)getAllOptionalVendorData:(NSError * __autoreleasing *)error;
 
 /**
@@ -74,9 +76,39 @@
  */
 + (NSUInteger)generateRandomPIN;
 
+/**
+ * Generate a random Matter-valid setup passcode.
+ */
++ (NSNumber *)generateRandomSetupPasscode API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
+/**
+ * Create an MTRSetupPayload with the given onboarding payload.
+ *
+ * Will return nil on errors (e.g. if the onboarding payload cannot be parsed).
+ */
++ (MTRSetupPayload * _Nullable)setupPayloadWithOnboardingPayload:(NSString *)onboardingPayload
+                                                           error:(NSError * __autoreleasing *)error
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
+/**
+ * Initialize an MTRSetupPayload with the given passcode and discriminator.
+ * This will pre-set version, product id, and vendor id to 0.
+ */
+- (instancetype)initWithSetupPasscode:(NSNumber *)setupPasscode
+                        discriminator:(NSNumber *)discriminator API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
 /** Get 11 digit manual entry code from the setup payload. */
 - (nullable NSString *)manualEntryCode;
 
+/**
+ * Get a QR code from the setup payload.
+ *
+ * Returns nil on failure (e.g. if the setup payload does not have all the
+ * information a QR code needs).
+ */
+- (NSString * _Nullable)qrCodeString:(NSError * __autoreleasing *)error
+    API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h
--- /Applications/Xcode_14.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h	2022-09-30 06:36:45.000000000 -0400
+++ /Applications/Xcode_14.2.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Matter.framework/Headers/MTRStructsObjc.h	2022-11-10 19:19:17.000000000 -0500
@@ -37,6 +37,15 @@
 - (id)copyWithZone:(nullable NSZone *)zone;
 @end
 
+API_AVAILABLE(ios(16.2), macos(13.1), watchos(9.2), tvos(16.2))
+@interface MTRDescriptorClusterDeviceTypeStruct : NSObject <NSCopying>
+@property (nonatomic, copy) NSNumber * _Nonnull type;
+@property (nonatomic, copy) NSNumber * _Nonnull revision;
+
+- (instancetype)init;
+- (id)copyWithZone:(nullable NSZone *)zone;
+@end
+
 @interface MTRDescriptorClusterDeviceType : NSObject <NSCopying>
 @property (nonatomic, copy) NSNumber * _Nonnull type;
 @property (nonatomic, copy) NSNumber * _Nonnull revision;

```