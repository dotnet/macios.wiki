#Network.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection_group.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection_group.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection_group.h	2020-06-09 03:04:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection_group.h	2020-07-16 19:34:20.000000000 -0400
@@ -97,7 +97,7 @@
  *		These objects support ARC.
  *		Returns NULL on failure. Fails due to invalid parameters.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED nw_connection_group_t
 nw_connection_group_create(nw_group_descriptor_t group_descriptor,
 						   nw_parameters_t parameters);
@@ -114,7 +114,7 @@
  * @result
  *		Returns the descriptor with which the connection group was created.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED
 nw_group_descriptor_t
 nw_connection_group_copy_descriptor(nw_connection_group_t group);
@@ -131,7 +131,7 @@
  * @result
  *		Returns an nw_parameters_t object.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED nw_parameters_t
 nw_connection_group_copy_parameters(nw_connection_group_t group);
 
@@ -148,7 +148,7 @@
  * @param queue
  *		The client's callback queue.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_connection_group_set_queue(nw_connection_group_t group,
 							  dispatch_queue_t queue);
@@ -185,7 +185,7 @@
  *		The state changed handler to call when the connection group state changes.
  *		Pass NULL to remove the event handler.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_connection_group_set_state_changed_handler(nw_connection_group_t group,
 											  _Nullable nw_connection_group_state_changed_handler_t state_changed_handler);
@@ -245,7 +245,7 @@
  *		The handler to call upon arrival of a new inbound message.
  *		Pass NULL to remove the handler.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_connection_group_set_receive_handler(nw_connection_group_t group,
 										uint32_t maximum_message_size,
@@ -265,7 +265,7 @@
  * @param group
  *		The connection group object.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_connection_group_start(nw_connection_group_t group);
 
@@ -282,7 +282,7 @@
  * @param group
  *		The connection group object.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_connection_group_cancel(nw_connection_group_t group);
 
@@ -302,7 +302,7 @@
  *		Returns the remote endpoint, or nil if the context is not a valid
  *		inbound message received from this connection group.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED _Nullable nw_endpoint_t
 nw_connection_group_copy_remote_endpoint_for_message(nw_connection_group_t group,
 													 nw_content_context_t context);
@@ -323,7 +323,7 @@
  *		Returns the local endpoint, or nil if the context is not a valid
  *		inbound message received from this connection group.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED _Nullable nw_endpoint_t
 nw_connection_group_copy_local_endpoint_for_message(nw_connection_group_t group,
 													nw_content_context_t context);
@@ -344,7 +344,7 @@
  *		Returns the path associated with the provided message, or nil if the context
  *		is not a valid inbound message received from this connection group.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED _Nullable nw_path_t
 nw_connection_group_copy_path_for_message(nw_connection_group_t group,
 										  nw_content_context_t context);
@@ -377,7 +377,7 @@
  *		context represents a metadata only message that contains no body data.
  *
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_connection_group_reply(nw_connection_group_t group,
 						  nw_content_context_t inbound_message,
@@ -409,7 +409,7 @@
  *		fails. Extraction will fail if the provided message is not an inbound message from
  *		this connection group.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED _Nullable nw_connection_t
 nw_connection_group_extract_connection_for_message(nw_connection_group_t group,
 												   nw_content_context_t context);
@@ -473,7 +473,7 @@
  *		This callback does indicate that the data has either been sent or it has been
  *		enqueued to be sent.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_connection_group_send_message(nw_connection_group_t group,
 								 _Nullable dispatch_data_t content,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection_report.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection_report.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection_report.h	2020-07-06 00:32:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection_report.h	2020-07-16 19:34:20.000000000 -0400
@@ -219,7 +219,7 @@
  * @result
  *		The source of the resolution (query or cache).
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 nw_report_resolution_source_t
 nw_resolution_report_get_source(nw_resolution_report_t resolution_report);
 
@@ -235,7 +235,7 @@
  * @result
  *		The number of milliseconds spent on this resolution step.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 uint64_t
 nw_resolution_report_get_milliseconds(nw_resolution_report_t resolution_report);
 
@@ -251,7 +251,7 @@
  * @result
  *		The number of resolved endpoints discovered by the resolution step.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 uint32_t
 nw_resolution_report_get_endpoint_count(nw_resolution_report_t resolution_report);
 
@@ -267,7 +267,7 @@
  * @result
  *		The resolved endpoint that led to a successful connection.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED nw_endpoint_t
 nw_resolution_report_copy_successful_endpoint(nw_resolution_report_t resolution_report);
 
@@ -283,7 +283,7 @@
  * @result
  *		The first resolved endpoint attempted.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED nw_endpoint_t
 nw_resolution_report_copy_preferred_endpoint(nw_resolution_report_t resolution_report);
 
@@ -317,7 +317,7 @@
  * @result
  *		The protocol used for endpoint resolution.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 nw_report_resolution_protocol_t
 nw_resolution_report_get_protocol(nw_resolution_report_t resolution_report);
 
@@ -382,7 +382,7 @@
  *		Returning true from the block indicates that the enumeration should continue.
  *		Returning false indicates that the enumeration should stop.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_establishment_report_enumerate_resolution_reports(nw_establishment_report_t report,
 													 NW_NOESCAPE nw_report_resolution_report_enumerator_t enumerate_block);
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h	2020-07-01 15:08:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h	2020-07-17 21:40:08.000000000 -0400
@@ -179,6 +179,28 @@
 nw_ip_options_set_local_address_preference(nw_protocol_options_t options,
 										   nw_ip_local_address_preference_t preference);
 
+/*!
+ * @function nw_ip_options_set_disable_multicast_loopback
+ *
+ * @abstract
+ *		If a multicast packet is sent to a group to which the sending host itself
+ *		belongs (on the outgoing interface), a copy of the datagram is, by default,
+ *		looped back by the IP layer for local delivery.
+ *		Setting the disable_multicast_loopback option disables this behavior and,
+ *		if set, multicast packets will not be looped back to the sender.
+ *		Only applies to multicast packets.
+ *
+ * @param options
+ *		An IP protocol options object.
+ *
+ * @param disable_multicast_loopback
+ *		If multicast loopback should be disabled.
+ */
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
+void
+nw_ip_options_set_disable_multicast_loopback(nw_protocol_options_t options,
+											 bool disable_multicast_loopback);
+
 #pragma mark - Metadata
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h	2020-07-06 00:32:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h	2020-07-17 15:48:07.000000000 -0400
@@ -232,7 +232,7 @@
  *		The privacy context to associate with connections and listeners that use
  *		these parameters.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_parameters_set_privacy_context(nw_parameters_t parameters,
 								  nw_privacy_context_t privacy_context);
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/path_monitor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/path_monitor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/path_monitor.h	2020-07-01 15:09:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/path_monitor.h	2020-07-17 21:42:08.000000000 -0400
@@ -87,7 +87,7 @@
  * @param interface_type
  *		The interface type to prohibit for the path monitor.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_path_monitor_prohibit_interface_type(nw_path_monitor_t monitor,
 										nw_interface_type_t interface_type);
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/privacy_context.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/privacy_context.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/privacy_context.h	2020-07-06 00:32:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/privacy_context.h	2020-07-16 19:34:20.000000000 -0400
@@ -66,7 +66,7 @@
  * @result
  *		Returns an allocated nw_privacy_context_t object on success.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED nw_privacy_context_t
 nw_privacy_context_create(const char *description);
 
@@ -85,7 +85,7 @@
  * 		explicitly configure name resolution requirements.
  */
 #define NW_DEFAULT_PRIVACY_CONTEXT (_nw_privacy_context_default_context)
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_PRIVACY_CONTEXT_TYPE_DECL(default_context);
 
 /*!
@@ -99,7 +99,7 @@
  * @param privacy_context
  * 		A privacy context to flush.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_privacy_context_flush_cache(nw_privacy_context_t privacy_context);
 
@@ -113,7 +113,7 @@
  * @param privacy_context
  * 		A privacy context on which to disable logging.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_privacy_context_disable_logging(nw_privacy_context_t privacy_context);
 
@@ -142,7 +142,7 @@
  * 		NULL and require_encrypted_name_resolution is set to true, all cleartext
  * 		name resolution will be blocked.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_privacy_context_require_encrypted_name_resolution(nw_privacy_context_t privacy_context,
 													 bool require_encrypted_name_resolution,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/resolver_config.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/resolver_config.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/resolver_config.h	2020-07-01 15:08:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/resolver_config.h	2020-07-16 19:34:20.000000000 -0400
@@ -48,7 +48,7 @@
  * @result
  *		Returns an allocated nw_resolver_config_t object on success.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED nw_resolver_config_t
 nw_resolver_config_create_https(nw_endpoint_t url_endpoint);
 
@@ -66,7 +66,7 @@
  * @result
  *		Returns an allocated nw_resolver_config_t object on success.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 NW_RETURNS_RETAINED nw_resolver_config_t
 nw_resolver_config_create_tls(nw_endpoint_t server_endpoint);
 
@@ -82,7 +82,7 @@
  * @param server_address
  *		A server address to assign to the configuration, as an endpoint.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 void
 nw_resolver_config_add_server_address(nw_resolver_config_t config,
 									  nw_endpoint_t server_address);

```