#Network.framework
https://github.com/xamarin/xamarin-macios/pull/4686

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h	2018-06-10 22:26:55.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h	2018-06-29 12:41:24.000000000 -0400
@@ -124,6 +124,25 @@
 nw_ip_options_set_disable_fragmentation(nw_protocol_options_t options,
 										bool disable_fragmentation);
 
+/*!
+ * @function nw_ip_options_set_calculate_receive_time
+ *
+ * @abstract
+ *		Configure IP to calculate receive time for inbound
+ *		packets.
+ *
+ * @param options
+ *		An IP protocol options object.
+ *
+ * @param calculate_receive_time
+ *		A boolean indicating that the IP packets
+ *		should mark their receive time in IP metadata.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+nw_ip_options_set_calculate_receive_time(nw_protocol_options_t options,
+										 bool calculate_receive_time);
+
 #pragma mark - Metadata
 
 /*!
@@ -246,6 +265,27 @@
 nw_service_class_t
 nw_ip_metadata_get_service_class(nw_protocol_metadata_t metadata);
 
+/*!
+ * @function nw_ip_metadata_get_receive_time
+ *
+ * @abstract
+ *		Access the time at which a packet was received. This is
+ *		useful for calculating precise timing for round-trip-time
+ *		estimates. Same as clock_gettime_nsec_np(CLOCK_MONOTONIC_RAW).
+ *
+ *		The receive time will be 0 unless timestamps have been enabled
+ *		using nw_ip_options_set_calculate_receive_time().
+ *
+ * @param metadata
+ *		An IP metadata object.
+ *
+ * @return
+ *		Returns the time that the packet was received.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+uint64_t
+nw_ip_metadata_get_receive_time(nw_protocol_metadata_t metadata);
+
 NW_ASSUME_NONNULL_END
 
 __END_DECLS
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h	2018-06-14 08:49:39.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h	2018-06-29 12:41:50.000000000 -0400
@@ -471,6 +471,46 @@
 NW_RETURNS_RETAINED _Nullable nw_endpoint_t
 nw_parameters_copy_local_endpoint(nw_parameters_t parameters);
 
+/*!
+ * @function nw_parameters_set_include_peer_to_peer
+ *
+ * @abstract
+ *		Allow the inclusion of peer-to-peer interfaces when
+ *		listening or establishing outbound connections. This parameter
+ *		will not take effect if a specific interface is required.
+ *		This parameter is applicable when advertising a Bonjour service
+ *		on a listener, or connecting to a Bonjour service.
+ *
+ * @param parameters
+ *		The parameters object to configure
+ *
+ * @param include_peer_to_peer
+ *		If true, allow advertising, resolving, and connecting over
+ *		peer-to-peer interfaces. Defaults to false.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+nw_parameters_set_include_peer_to_peer(nw_parameters_t parameters,
+									   bool include_peer_to_peer);
+
+/*!
+ * @function nw_parameters_get_include_peer_to_peer
+ *
+ * @abstract
+ *		Check if the parameters allow the inclusion of
+ *		peer-to-peer interfaces.
+ *
+ * @param parameters
+ *		The parameters object to check
+ *
+ * @result
+ *		Returns true if peer-to-peer interfaces are allowed,
+ *		or false otherwise.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+bool
+nw_parameters_get_include_peer_to_peer(nw_parameters_t parameters);
+
 #pragma mark - Data Handling
 
 /*!

```