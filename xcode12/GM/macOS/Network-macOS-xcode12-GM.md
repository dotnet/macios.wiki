#Network.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/Network.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/Network.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/Network.h	2020-08-13 09:33:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/Network.h	2020-06-05 23:53:16.000000000 -0400
@@ -2,7 +2,7 @@
 //  Network.h
 //  Network
 //
-//  Copyright (c) 2014-2020 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2019 Apple Inc. All rights reserved.
 //
 
 #ifndef __NW_H__
@@ -18,13 +18,11 @@
 #include <Network/browse_result.h>
 #include <Network/browse_descriptor.h>
 #include <Network/connection.h>
-#include <Network/connection_group.h>
 #include <Network/connection_report.h>
 #include <Network/content_context.h>
 #include <Network/endpoint.h>
 #include <Network/ethernet_channel.h>
 #include <Network/framer_options.h>
-#include <Network/group_descriptor.h>
 #include <Network/interface.h>
 #include <Network/ip_options.h>
 #include <Network/listener.h>
@@ -32,9 +30,7 @@
 #include <Network/parameters.h>
 #include <Network/path_monitor.h>
 #include <Network/path.h>
-#include <Network/privacy_context.h>
 #include <Network/protocol_options.h>
-#include <Network/resolver_config.h>
 #include <Network/tcp_options.h>
 #include <Network/tls_options.h>
 #include <Network/txt_record.h>
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/advertise_descriptor.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/advertise_descriptor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/advertise_descriptor.h	2020-08-21 13:00:18.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/advertise_descriptor.h	2020-08-10 13:40:10.000000000 -0400
@@ -28,9 +28,9 @@
  *		An Advertise Descriptor is an abstract classification of properties
  *		that may be used to advertise a service, such as a Bonjour service type.
  */
-#ifndef NW_ADVERTISE_DESCRIPTOR_IMPL
+#ifndef NW_SERVICE_DESCRIPTOR_IMPL
 NW_OBJECT_DECL(nw_advertise_descriptor);
-#endif // NW_ADVERTISE_DESCRIPTOR_IMPL
+#endif // NW_SERVICE_DESCRIPTOR_IMPL
 
 /*!
  * @function nw_advertise_descriptor_create_bonjour_service
@@ -139,18 +139,18 @@
 											  _Nullable nw_txt_record_t txt_record);
 
 /*!
- * @function nw_advertise_descriptor_copy_txt_record_object
- *
- * @abstract
- *		Copies the TXT record object from the advertise descriptor.
- *
- * @param advertise_descriptor
- *		The advertise descriptor object.
- *
- * @result
- *		A copy of the TXT record object, or NULL if the advertise descriptor
- *		does not have an associated TXT record.
- */
+* @function nw_advertise_descriptor_copy_txt_record_object
+*
+* @abstract
+*		Copies the TXT record object from the advertise descriptor.
+*
+* @param advertise_descriptor
+*		The advertise descriptor object.
+*
+* @result
+*		A copy of the TXT record object, or NULL if the advertise descriptor
+*		does not have an associated TXT record.
+*/
 API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0))
 NW_RETURNS_RETAINED _Nullable nw_txt_record_t
 nw_advertise_descriptor_copy_txt_record_object(nw_advertise_descriptor_t advertise_descriptor);
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h	2020-08-21 12:56:43.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h	2020-08-10 13:40:10.000000000 -0400
@@ -47,6 +47,7 @@
  * @typedef nw_browser_state_t
  * @abstract
  *		Browser states sent by nw_browser_set_state_changed_handler.
+ *		States progress forward and do not move backwards.
  */
 typedef enum {
 
@@ -74,13 +75,6 @@
 	 *		browser to restart it. Instead, create a new browser object.
 	 */
 	nw_browser_state_cancelled = 3,
-
-	/*! @const nw_browser_state_waiting The browser is waiting for connectivity.
-	 *		Results will not be delivered until the browser moves into the ready
-	 *		state. A browser can move from the ready state into the waiting state.
-	 *		The associated error indicates why the browser is unable to browse.
-	 */
-	nw_browser_state_waiting = 4,
 } nw_browser_state_t;
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection.h	2020-08-21 13:06:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection.h	2020-08-10 13:40:10.000000000 -0400
@@ -273,7 +273,7 @@
  *		Cancel the connection. This will close the connection, and negotiate over the network
  *		if applicable for the protocol. The process of cancellation will be completed
  *		asynchronously, and the final callback event delivered to the caller will be a state
- *		update with a value of nw_connection_state_cancelled. Once this update is delivered, the
+ *		update with a value of nw_listener_state_cancelled. Once this update is delivered, the
  *		caller may clean up any associated memory or objects.
  *
  *		Outstanding sends and receives will receive errors before the state changes to cancelled.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection_group.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection_group.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection_group.h	2020-08-21 13:04:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection_group.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,490 +0,0 @@
-//
-//  connection_group.h
-//  Network
-//
-//  Copyright (c) 2019-2020 Apple Inc. All rights reserved.
-//
-
-#ifndef __NW_CONNECTION_GROUP_H__
-#define __NW_CONNECTION_GROUP_H__
-
-#ifndef __NW_INDIRECT__
-#error "Please include <Network/Network.h> instead of this file directly."
-#endif // __NW_INDIRECT__
-
-#include <Network/connection.h>
-#include <Network/error.h>
-#include <Network/group_descriptor.h>
-#include <Network/parameters.h>
-
-NW_ASSUME_NONNULL_BEGIN
-
-__BEGIN_DECLS
-
-/*!
- * @typedef nw_connection_group_t
- * @abstract
- *		A Network Connection Group may be used to listen for, process, and reply to
- *		incoming messages on a network that are associated with a particular group.
- *
- *		This type supports ARC and the -[description] method. In non-ARC files, use
- *		nw_retain() and nw_release() to retain and release the object.
- */
-#ifndef NW_CONNECTION_GROUP_IMPL
-NW_OBJECT_DECL(nw_connection_group);
-#endif // NW_CONNECTION_GROUP_IMPL
-
-/*!
- * @typedef nw_connection_group_state_t
- * @abstract
- *		Connection Group states sent by nw_connection_group_set_state_changed_handler.
- *		States progress forward and do not move backwards.
- */
-typedef enum {
-	/*!
-	 *	@const nw_connection_group_state_invalid The state of the connection group is not valid.
-	 *		This state will never be delivered in the connection group's state update
-	 *		handler and can be treated as an unexpected value.
-	 */
-	nw_connection_group_state_invalid = 0,
-
-	/*!
-	 *	@const nw_connection_group_state_waiting The connection group is waiting for a usable network
-	 *		before being able to receive and process incoming messages.
-	 */
-	nw_connection_group_state_waiting = 1,
-
-	/*!
-	 *	@const nw_connection_group_state_ready The connection group is ready and able to receive and
-	 *		process incoming messages.
-	 */
-	nw_connection_group_state_ready = 2,
-
-	/*!
-	 *	@const nw_connection_group_state_failed The connection group has irrecoverably failed.
-	 *		You should cancel the connection group and create a new connection group object
-	 *		if you wish to continue processing incoming messages.
-	 */
-	nw_connection_group_state_failed = 3,
-
-	/*!
-	 *	@const nw_connection_group_state_cancelled The connection group has been cancelled by
-	 *		the user. You should create a new connection group object if you wish to continue
-	 *		processing incoming messages.
-	 */
-	nw_connection_group_state_cancelled = 4,
-} nw_connection_group_state_t;
-
-/*!
- * @function nw_connection_group_create
- *
- * @abstract
- *		Creates a new connection group object to use for communication with
- *		a group descriptor using protocols described by parameters.
- *
- * @param group_descriptor
- * 		A group descriptor. For example, a descriptor of type nw_group_type_multicast
- * 		defines one or more multicast groups to automatically join.
- *
- * @param parameters
- *		Parameters to use for the new connection group. This includes the protocols that
- *		will be used to delineate complete messages for processing. For multicast
- *		joining, all available interfaces will be joined as prohibited or required.
- *
- * @result
- *		Returns an allocated nw_connection_group_t object on success.
- *		Callers are responsible for deallocating using nw_release(obj) or [obj release].
- *		These objects support ARC.
- *		Returns NULL on failure. Fails due to invalid parameters.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED nw_connection_group_t
-nw_connection_group_create(nw_group_descriptor_t group_descriptor,
-						   nw_parameters_t parameters);
-
-/*!
- * @function nw_connection_group_copy_descriptor
- *
- * @abstract
- *		Gets the group descriptor with which the connection group was created.
- *
- * @param group
- *		The connection group to check.
- *
- * @result
- *		Returns the descriptor with which the connection group was created.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED
-nw_group_descriptor_t
-nw_connection_group_copy_descriptor(nw_connection_group_t group);
-
-/*!
- * @function nw_connection_group_copy_parameters
- *
- * @abstract
- *		Returns a copy of the parameters passed to nw_connection_group_create.
- *
- * @param group
- *		The connection group object.
- *
- * @result
- *		Returns an nw_parameters_t object.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED nw_parameters_t
-nw_connection_group_copy_parameters(nw_connection_group_t group);
-
-/*!
- * @function nw_connection_group_set_queue
- *
- * @abstract
- *		Sets the client callback queue, on which blocks for events will
- * 		be scheduled. This must be done before calling nw_connection_group_start().
- *
- * @param group
- *		The connection group object.
- *
- * @param queue
- *		The client's callback queue.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_connection_group_set_queue(nw_connection_group_t group,
-							  dispatch_queue_t queue);
-
-#ifdef __BLOCKS__
-
-/*!
- * @typedef nw_connection_group_state_changed_handler_t
- *
- * @abstract
- *		A block called when the connection group changes state.
- *
- * @param state
- *		The new state of the connection group.
- *
- * @param error
- *		An optional error that is associated with the new state.
- */
-typedef void (^nw_connection_group_state_changed_handler_t)(nw_connection_group_state_t state,
-															_Nullable nw_error_t error);
-
-/*!
- * @function nw_connection_group_set_state_changed_handler
- *
- * @abstract
- *		Sets the state changed handler. For clients that need to perform cleanup
- *		when the connection group has been cancelled, the nw_connection_group_state_cancelled state
- *		will be delivered last. This function must not be called after starting the connection group.
- *
- * @param group
- *		The connection group object.
- *
- * @param state_changed_handler
- *		The state changed handler to call when the connection group state changes.
- *		Pass NULL to remove the event handler.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_connection_group_set_state_changed_handler(nw_connection_group_t group,
-											  _Nullable nw_connection_group_state_changed_handler_t state_changed_handler);
-
-/*!
- * @typedef nw_connection_group_receive_handler_t
- *
- * @abstract
- *		A block called when a new inbound message arrives at the connection group. A client
- *		may reply to this message within the handler or it may choose to save the
- *		content context representing this message and provide a response
- *		at a later time. If an inbound context is deallocated without providing a response,
- *		the message is considered dropped and any internal state associated with the
- *		endpoint that sent that message will be removed.
- *
- * @param content
- *		The content associated with the body of the inbound message. If there is no
- *		body for this message `content` will be `nil`.
- *
- * @param context
- *		The content context representing this inbound message.
- *
- * @param is_complete
- *		True if the inbound message is complete and any content provided represents
- *		the entirety of the inbound message's body. If false, the inbound message context
- *		may be converted to a connection associated with this message and read
- *		the remainder of the body, or an appropriate error may be selected and sent in
- *		response.
- */
-typedef void (^nw_connection_group_receive_handler_t)(_Nullable dispatch_data_t content,
-													  nw_content_context_t context,
-													  bool is_complete);
-
-/*!
- * @function nw_connection_group_set_receive_handler
- *
- * @abstract
- *		Sets the handler to be invoked whenever a new inbound message
- *		arrives at the connection group. This function must not be called after starting the connection group.
- *
- * @param group
- *		The connection group object.
- *
- *	@param maximum_message_size
- *		The maximum message size that should be delivered as a complete message. Any
- *		inbound messages larger than this size will be delivered as a partial message and
- *		an application may convert the inbound message to an `nw_connection` to read
- *		any remaining data for that message until it is complete.
- *
- *	@param reject_oversized_messages
- *		True if messages larger than maximum_message_size should be treated as errors
- *		and the connection group should automatically reply to such messages. False if the
- *		connection group should deliver such messages as incomplete and allow the application
- *		to inspect the message prior to accepting or rejecting it.
- *
- * @param receive_handler
- *		The handler to call upon arrival of a new inbound message.
- *		Pass NULL to remove the handler.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_connection_group_set_receive_handler(nw_connection_group_t group,
-										uint32_t maximum_message_size,
-										bool reject_oversized_messages,
-										_Nullable nw_connection_group_receive_handler_t receive_handler);
-
-#endif // __BLOCKS__
-
-/*!
- * @function nw_connection_group_start
- *
- * @abstract
- *		Starts the connection group, which begins listening for and processing incoming messages.
- *		You must call nw_connection_group_set_queue() and set a receive handler with
- *		nw_connection_group_set_receive_handler() before starting the connection group.
- *
- * @param group
- *		The connection group object.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_connection_group_start(nw_connection_group_t group);
-
-/*!
- * @function nw_connection_group_cancel
- *
- * @abstract
- *		Cancels the connection group. The process of cancellation will be completed
- *		asynchronously, and the final callback event delivered to the caller
- *		will be a state update with a value of nw_connection_group_state_cancelled.
- *		Once this update is delivered, the caller may clean up any associated
- *		memory or objects.
- *
- * @param group
- *		The connection group object.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_connection_group_cancel(nw_connection_group_t group);
-
-/*!
- * @function nw_connection_group_copy_remote_endpoint_for_message
- *
- * @abstract
- *		Copy the remote endpoint corresponding to a given inbound connection group message.
- *
- * @param group
- *		The connection group object.
- *
- * @param context
- *		A content context representing an inbound message received from this connection group.
- *
- * @result
- *		Returns the remote endpoint, or nil if the context is not a valid
- *		inbound message received from this connection group.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED _Nullable nw_endpoint_t
-nw_connection_group_copy_remote_endpoint_for_message(nw_connection_group_t group,
-													 nw_content_context_t context);
-
-/*!
- * @function nw_connection_group_copy_local_endpoint_for_message
- *
- * @abstract
- *		Copy the local endpoint corresponding to a given inbound connection group message.
- *
- * @param group
- *		The connection group object.
- *
- * @param context
- *		A content context representing an inbound message received from this connection group.
- *
- * @result
- *		Returns the local endpoint, or nil if the context is not a valid
- *		inbound message received from this connection group.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED _Nullable nw_endpoint_t
-nw_connection_group_copy_local_endpoint_for_message(nw_connection_group_t group,
-													nw_content_context_t context);
-
-/*!
- * @function nw_connection_group_copy_path_for_message
- *
- * @abstract
- *		Copy the path associated with a given inbound connection group message.
- *
- * @param group
- *		The connection group object.
- *
- * @param context
- *		A content context representing an inbound message received from this connection group.
- *
- * @result
- *		Returns the path associated with the provided message, or nil if the context
- *		is not a valid inbound message received from this connection group.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED _Nullable nw_path_t
-nw_connection_group_copy_path_for_message(nw_connection_group_t group,
-										  nw_content_context_t context);
-
-/*!
- * @function nw_connection_group_reply
- *
- * @abstract
- *		Send data in response to an inbound message received by a connection group.
- *
- * @param group
- *		The connection group object from which the reply_context was received.
- *
- * @param inbound_message
- * 		The inbound message received by the connection group for which this is a response.
- * 		An inbound message may be replied to exactly once.
- *
- * @param outbound_message
- *		The outbound message to send in response to the message received by the connection group.
- *
- *		The response context can also hold protocol metadata to define how to
- *		send content, such as flags for IP packets.
- *
- *		If the context is marked as "final", the  connection group will expect that no further communication is
- *		expected during this connection with the peer and may close the underlying transport.
- *		Subsequent connection attempts from the peer will continue to be delivered as incoming messages.
- *
- *	@param content
- *		A data object to send as the message body. This may be NULL if the outgoing
- *		context represents a metadata only message that contains no body data.
- *
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_connection_group_reply(nw_connection_group_t group,
-						  nw_content_context_t inbound_message,
-						  nw_content_context_t outbound_message,
-						  dispatch_data_t _Nullable content);
-
-/*!
- * @function nw_connection_group_extract_connection_for_message
- *
- * @abstract
- *		Extract a connection corresponding to an inbound message from the
- *		connection group. Once extracted, subsequent messages from this
- *		remote endpoint on this connection will no longer be handled by the
- *		connection group. The connection may be used to read the remainder
- *		of a partial message or to send a large response with support for partial
- *		messages and backpressure.
- *		Any incoming messages from this remote endpoint which were saved from
- *		the receive handler may no longer be valid after a connection is returned.
- *
- * @param group
- *		The connection group object from which the context was received. If the context was
- *		not received from this connection group, the extraction will fail.
- *
- *	@param context
- *		A content context representing an inbound message received from this connection group.
- *
- * @result
- *		Returns the connection associated with the provided message, or nil if the extraction
- *		fails. Extraction will fail if the provided message is not an inbound message from
- *		this connection group.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED _Nullable nw_connection_t
-nw_connection_group_extract_connection_for_message(nw_connection_group_t group,
-												   nw_content_context_t context);
-
-#ifdef __BLOCKS__
-
-/*!
- * @typedef nw_connection_group_send_completion_t
- * @abstract
- *		A send completion is invoked exactly once for a call to nw_connection_group_send_message().
- *		The completion indicates that the sent content has been processed by the stack
- *		(not necessarily that it has left the host), or else an error has occurred during
- *		sending.
- *
- * @param error
- *		An error will be delivered if the associated content could not be fully sent before an
- *		error occurred. An error will be sent for any outstanding sends when the connection
- *		is cancelled.
- */
-typedef void (^nw_connection_group_send_completion_t)(_Nullable nw_error_t error);
-
-/*!
- * @function nw_connection_group_send_message
- *
- * @abstract
- *		Send data that is not in response to an inbound message. This outgoing
- *		message will be sent from the local endpoint on which the connection group is
- *		listening for incoming messages.
- *
- *		This is an asynchronous send and the completion block can be used to
- *		determine when the send is complete. There is nothing preventing a client
- *		from issuing an excessive number of outstanding sends. To minimize memory
- *		footprint and excessive latency as a consequence of buffer bloat, it is
- *		advisable to keep a low number of outstanding sends. The completion block
- *		can be used to pace subsequent sends.
- *
- * @param group
- *		The connection group object from which to send the outbound data.
- *
- *	@param content
- *		A data object to send as the message body. This may be NULL if the outgoing
- *		context represents a metadata only message that contains no body data.
- *
- * @param endpoint
- * 		The destination endpoint to which the outbound message should be sent. If the
- * 		endpoint is NULL, the message will be sent to all members of the group.
- *
- * @param context
- *		An outbound message to send from the connection group.
- *
- *		The context can also hold protocol metadata to define how to send content,
- *		such as flags for IP packets.
- *
- *		If the context is marked as "final", the  connection group will expect that no further communication is
- *		expected during this connection with the peer and may close the underlying transport.
- *		Subsequent connection attempts from the peer will be delivered as incoming messages.
- *
- * @param completion
- *		A callback to be called when the message has been sent, or an error has occurred.
- *		This callback does not indicate that the remote side has acknowledged the data.
- *		This callback does indicate that the data has either been sent or it has been
- *		enqueued to be sent.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_connection_group_send_message(nw_connection_group_t group,
-								 _Nullable dispatch_data_t content,
-								 _Nullable nw_endpoint_t endpoint,
-								 nw_content_context_t context,
-								 nw_connection_group_send_completion_t completion);
-
-#endif // __BLOCKS__
-
-__END_DECLS
-
-NW_ASSUME_NONNULL_END
-
-#endif /* __NW_CONNECTION_GROUP_H__ */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection_report.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection_report.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection_report.h	2020-08-13 13:17:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/connection_report.h	2020-08-10 13:40:11.000000000 -0400
@@ -2,7 +2,7 @@
 //  connection_report.h
 //  Network
 //
-//  Copyright (c) 2018-2020 Apple Inc. All rights reserved.
+//  Copyright (c) 2018-2019 Apple Inc. All rights reserved.
 //
 
 #ifndef __NW_CONNECTION_REPORT_H__
@@ -179,18 +179,7 @@
 NW_RETURNS_RETAINED _Nullable nw_endpoint_t
 nw_establishment_report_copy_proxy_endpoint(nw_establishment_report_t report);
 
-/*!
- * @typedef nw_resolution_report_t
- * @abstract
- *		A Resolution Report contains information about one step
- *		of endpoint resolution performed during connection establishment.
- *
- *		This type supports ARC and the -[description] method. In non-ARC files, use
- *		nw_retain() and nw_release() to retain and release the object.
- */
-#ifndef NW_RESOLUTION_REPORT_IMPL
-NW_OBJECT_DECL(nw_resolution_report);
-#endif // NW_RESOLUTION_REPORT_IMPL
+#ifdef __BLOCKS__
 
 /*!
  * @typedef nw_report_resolution_source_t
@@ -207,122 +196,6 @@
 	nw_report_resolution_source_expired_cache = 3,
 } nw_report_resolution_source_t;
 
-/*!
- * @function nw_resolution_report_get_source
- *
- * @abstract
- *		Check the source of a resolution, such as query or cache.
- *
- * @param resolution_report
- *		A resolution report.
- *
- * @result
- *		The source of the resolution (query or cache).
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-nw_report_resolution_source_t
-nw_resolution_report_get_source(nw_resolution_report_t resolution_report);
-
-/*!
- * @function nw_resolution_report_get_milliseconds
- *
- * @abstract
- *		Get the number of milliseconds spent on this resolution step.
- *
- * @param resolution_report
- *		A resolution report.
- *
- * @result
- *		The number of milliseconds spent on this resolution step.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-uint64_t
-nw_resolution_report_get_milliseconds(nw_resolution_report_t resolution_report);
-
-/*!
- * @function nw_resolution_report_get_endpoint_count
- *
- * @abstract
- *		Get the number of resolved endpoints discovered by the resolution step.
- *
- * @param resolution_report
- *		A resolution report.
- *
- * @result
- *		The number of resolved endpoints discovered by the resolution step.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-uint32_t
-nw_resolution_report_get_endpoint_count(nw_resolution_report_t resolution_report);
-
-/*!
- * @function nw_resolution_report_copy_successful_endpoint
- *
- * @abstract
- *		Copy the resolved endpoint that led to a successful connection.
- *
- * @param resolution_report
- *		A resolution report.
- *
- * @result
- *		The resolved endpoint that led to a successful connection.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED nw_endpoint_t
-nw_resolution_report_copy_successful_endpoint(nw_resolution_report_t resolution_report);
-
-/*!
- * @function nw_resolution_report_copy_preferred_endpoint
- *
- * @abstract
- *		Copy first resolved endpoint attempted, which may be the same as the successful endpoint.
- *
- * @param resolution_report
- *		A resolution report.
- *
- * @result
- *		The first resolved endpoint attempted.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED nw_endpoint_t
-nw_resolution_report_copy_preferred_endpoint(nw_resolution_report_t resolution_report);
-
-/*!
- * @typedef nw_report_resolution_protocol_t
- * @abstract
- *		The protocol used for endpoint resolution.
- */
-typedef enum {
-	/*! @const nw_report_resolution_protocol_unknown The protocol used is not known, or not applicable */
-	nw_report_resolution_protocol_unknown = 0,
-	/*! @const nw_report_resolution_protocol_udp Resolution used DNS over UDP */
-	nw_report_resolution_protocol_udp = 1,
-	/*! @const nw_report_resolution_protocol_tcp Resolution used DNS over TCP  */
-	nw_report_resolution_protocol_tcp = 2,
-	/*! @const nw_report_resolution_protocol_tls Resolution used DNS over TLS  */
-	nw_report_resolution_protocol_tls = 3,
-	/*! @const nw_report_resolution_protocol_https Resolution used DNS over HTTPS  */
-	nw_report_resolution_protocol_https = 4,
-} nw_report_resolution_protocol_t;
-
-/*!
- * @function nw_resolution_report_get_protocol
- *
- * @abstract
- *		Check the protocol used for endpoint resolution.
- *
- * @param resolution_report
- *		A resolution report.
- *
- * @result
- *		The protocol used for endpoint resolution.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-nw_report_resolution_protocol_t
-nw_resolution_report_get_protocol(nw_resolution_report_t resolution_report);
-
-#ifdef __BLOCKS__
-
 typedef bool (^nw_report_resolution_enumerator_t)(nw_report_resolution_source_t source,
 												  uint64_t milliseconds,
 												  uint32_t endpoint_count,
@@ -359,34 +232,6 @@
 nw_establishment_report_enumerate_resolutions(nw_establishment_report_t report,
 											  NW_NOESCAPE nw_report_resolution_enumerator_t enumerate_block);
 
-typedef bool (^nw_report_resolution_report_enumerator_t)(nw_resolution_report_t resolution_report);
-
-/*!
- * @function nw_establishment_report_enumerate_resolution_reports
- *
- * @abstract
- *		Enumerate the steps of connection establishment that involved endpoint
- *		resolution, such as DNS hostname resolution and Bonjour service resolution.
- *		This variant provides resolution report objects, which allow more detailed
- *		access to information.
- *
- *		The provided block will be called inline zero or more times.
- *
- * @param report
- *		An establishment report.
- *
- * @param enumerate_block
- *		A block to be invoked zero or more times, once for each step of resolution
- *		used during connection establishment. Each block contains a nw_resolution_report_t.
- *
- *		Returning true from the block indicates that the enumeration should continue.
- *		Returning false indicates that the enumeration should stop.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_establishment_report_enumerate_resolution_reports(nw_establishment_report_t report,
-													 NW_NOESCAPE nw_report_resolution_report_enumerator_t enumerate_block);
-
 typedef bool (^nw_report_protocol_enumerator_t)(nw_protocol_definition_t protocol,
 												uint64_t handshake_milliseconds,
 												uint64_t handshake_rtt_milliseconds);
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/content_context.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/content_context.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/content_context.h	2020-08-21 13:06:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/content_context.h	2020-08-10 13:40:10.000000000 -0400
@@ -79,7 +79,7 @@
 /*!
  * @function nw_content_context_get_is_final
  * @discussion Check if this is the final context for a connection. When receiving,
- *		once a final context is complete, the connection is "read closed" and will not
+ *		once this context is complete, the connection is "read closed" and will not
  *		receive more content. See nw_content_context_set_is_final() for a description
  *		of how to set is_final for sending contexts.
  * @param context The context object
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/framer_options.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/framer_options.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/framer_options.h	2020-08-21 13:06:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/framer_options.h	2020-08-10 13:40:11.000000000 -0400
@@ -692,7 +692,6 @@
  *		A buffer provided by the caller to copy parse bytes into.
  *		If it is not NULL, it must have at least maximum_length bytes
  *		available, and any parsed bytes will be copied into the buffer.
- *		Any data stored in temp_buffer will be overwritten.
  *		If it is NULL, the buffer provided in the completion will not
  *		copy unless a copy is required to provide the minimum bytes
  *		as a contiguous buffer. The temp_buffer allows the caller to
@@ -841,7 +840,6 @@
  *		A buffer provided by the caller to copy parse bytes into.
  *		If it is not NULL, it must have at least maximum_length bytes
  *		available, and any parsed bytes will be copied into the buffer.
- *		Any data stored in temp_buffer will be overwritten.
  *		If it is NULL, the buffer provided in the completion will not
  *		copy unless a copy is required to provide the minimum bytes
  *		as a contiguous buffer. The temp_buffer allows the caller to
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/group_descriptor.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/group_descriptor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/group_descriptor.h	2020-08-21 13:00:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/group_descriptor.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,164 +0,0 @@
-//
-//  group_descriptor.h
-//  Network
-//
-//  Copyright (c) 2019-2020 Apple Inc. All rights reserved.
-//
-
-#ifndef __NW_GROUP_DESCRIPTOR_H__
-#define __NW_GROUP_DESCRIPTOR_H__
-
-#ifndef __NW_INDIRECT__
-#warning "Please include <Network/Network.h> instead of this file directly."
-#endif // __NW_INDIRECT__
-
-#include <Network/endpoint.h>
-
-
-NW_ASSUME_NONNULL_BEGIN
-
-__BEGIN_DECLS
-
-/*!
- * @typedef nw_group_descriptor_t
- * @abstract
- *		A Group Descriptor is a collection of endpoints which can be used
- *		for sending and receiving messages.
- *
- *		This type supports ARC and the -[description] method. In non-ARC files, use
- *		nw_retain() and nw_release() to retain and release the object.
- */
-#ifndef NW_GROUP_DESCRIPTOR_IMPL
-NW_OBJECT_DECL(nw_group_descriptor);
-#endif // NW_GROUP_DESCRIPTOR_IMPL
-
-/*!
- * @function nw_group_descriptor_create_multicast
- *
- * @abstract
- *		Creates a new group descriptor object based on a multicast group,
- *		represented as an address endpoint.
- *
- * @param multicast_group
- *		An address endpoint that contains a multicast group to join.
- *
- * @result
- *		An instantiated group descriptor object or nil if the specified
- *		endpoint is not an address endpoint representing a valid multicast
- *		group.
- */
-NW_EXPORT
-NW_RETURNS_RETAINED nw_group_descriptor_t
-nw_group_descriptor_create_multicast(nw_endpoint_t multicast_group);
-
-/*!
- * @function nw_group_descriptor_add_endpoint
- *
- * @abstract
- *		Add an additional endpoint to a given group descriptor.
- *
- * @param descriptor
- *		A group descriptor.
- *
- * @param endpoint
- *		An endpoint to add to the group.
- *
- * @result Returns true if the endpoint was added, false if the endpoint was
- * 		not of a valid type and therefore not added.
- */
-NW_EXPORT
-bool
-nw_group_descriptor_add_endpoint(nw_group_descriptor_t descriptor,
-								 nw_endpoint_t endpoint);
-
-#ifdef __BLOCKS__
-
-/*!
- * @typedef nw_group_descriptor_enumerate_endpoints_block_t
- *
- * @abstract
- *		A block called to enumerate the endpoints that are members of a group.
- *
- * @param endpoint
- *		A member of a group.
- *
- * @return Returning true from the block will continue enumeration, and returning
- * 		false will stop enumeration.
- */
-typedef bool (^nw_group_descriptor_enumerate_endpoints_block_t)(nw_endpoint_t endpoint);
-
-/*!
- * @function nw_group_descriptor_enumerate_endpoints
- *
- * @abstract
- *		List all endpoints associated with the group descriptor.
- *
- * @param descriptor
- *		The group descriptor object to check.
- *
- * @param enumerate_block
- *		A block to which the endpoints associated with the descriptor will be passed.
- *		Returning true from the block will continue to enumerate, and returning false will stop
- *		enumerating.
- */
-NW_EXPORT
-void
-nw_group_descriptor_enumerate_endpoints(nw_group_descriptor_t descriptor,
-										NW_NOESCAPE nw_group_descriptor_enumerate_endpoints_block_t enumerate_block);
-
-#endif // __BLOCKS__
-
-/*!
- * @function nw_multicast_group_descriptor_set_specific_source
- *
- * @abstract
- *		Require a particular source for this multicast group descriptor.
- *
- * @param multicast_descriptor
- *		The multicast group descriptor to modify.
- *
- * @param source
- *		An endpoint describing the source for this descriptor.
- */
-NW_EXPORT
-void
-nw_multicast_group_descriptor_set_specific_source(nw_group_descriptor_t multicast_descriptor,
-												  nw_endpoint_t source);
-
-/*!
- * @function nw_multicast_group_descriptor_set_disable_unicast_traffic
- *
- * @abstract
- *		Disable receiving unicast traffic for a connection group that is also receiving multicast traffic.
- *
- * @param multicast_descriptor
- *		The multicast group descriptor to modify.
- *
- * @param disable_unicast_traffic
- *		A boolean indicating if receiving unicast traffic should be disabled.
- */
-NW_EXPORT
-void
-nw_multicast_group_descriptor_set_disable_unicast_traffic(nw_group_descriptor_t multicast_descriptor,
-														  bool disable_unicast_traffic);
-
-/*!
- * @function nw_multicast_group_descriptor_get_disable_unicast_traffic
- *
- * @abstract
- *		Check if receiving unicast traffic has been disabled for a multicast connection group.
- *
- * @param multicast_descriptor
- *		The multicast group descriptor to check.
- *
- * @result A boolean indicating if receiving unicast traffic should be disabled.
- */
-NW_EXPORT
-bool
-nw_multicast_group_descriptor_get_disable_unicast_traffic(nw_group_descriptor_t multicast_descriptor);
-
-__END_DECLS
-
-NW_ASSUME_NONNULL_END
-
-#endif /* __NW_GROUP_DESCRIPTOR_H__ */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h	2020-08-21 12:56:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h	2020-08-10 13:40:10.000000000 -0400
@@ -2,7 +2,7 @@
 //  ip_options.h
 //  Network
 //
-//  Copyright (c) 2017-2019 Apple Inc. All rights reserved.
+//  Copyright (c) 2017-2019 Apple. All rights reserved.
 //
 
 #ifndef __NW_IP_OPTIONS_H__
@@ -179,28 +179,6 @@
 nw_ip_options_set_local_address_preference(nw_protocol_options_t options,
 										   nw_ip_local_address_preference_t preference);
 
-/*!
- * @function nw_ip_options_set_disable_multicast_loopback
- *
- * @abstract
- *		If a multicast packet is sent to a group to which the sending host itself
- *		belongs (on the outgoing interface), a copy of the datagram is, by default,
- *		looped back by the IP layer for local delivery.
- *		Setting the disable_multicast_loopback option disables this behavior and,
- *		if set, multicast packets will not be looped back to the sender.
- *		Only applies to multicast packets.
- *
- * @param options
- *		An IP protocol options object.
- *
- * @param disable_multicast_loopback
- *		If multicast loopback should be disabled.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_ip_options_set_disable_multicast_loopback(nw_protocol_options_t options,
-											 bool disable_multicast_loopback);
-
 #pragma mark - Metadata
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/nw_object.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/nw_object.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/nw_object.h	2020-08-21 13:00:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/nw_object.h	2020-08-10 13:40:11.000000000 -0400
@@ -2,7 +2,7 @@
 //  nw_object.h
 //  Network
 //
-//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
+//  Copyright (c) 2016-2019 Apple Inc. All rights reserved.
 //
 
 #ifndef __NW_OBJECT_H__
@@ -68,12 +68,6 @@
 #define NW_NOESCAPE
 #endif // noescape
 
-#if __has_attribute(objc_direct)
-#define NW_DIRECT __attribute__((objc_direct))
-#else // objc_direct
-#define NW_DIRECT
-#endif // objc_direct
-
 #if defined(__OBJC__) && __has_attribute(ns_consumed)
 #  define NW_RELEASES_ARGUMENT __attribute__((__ns_consumed__))
 #else // __OBJC__ && ns_consumed
@@ -93,25 +87,13 @@
 #endif // __OBJC__ && objc_returns_inner_pointer
 
 #ifndef NW_UNSAFE_UNRETAINED
-#  if defined(__OBJC__) && OS_OBJECT_USE_OBJC
+#  if defined(__OBJC__)
 #	  define NW_UNSAFE_UNRETAINED __unsafe_unretained
-#  else // __OBJC__ && OS_OBJECT_USE_OBJC
+#  else // __OBJC__
 #	  define NW_UNSAFE_UNRETAINED
-#  endif // __OBJC__ && OS_OBJECT_USE_OBJC
+#  endif // __OBJC__
 #endif // !NW_UNSAFE_UNRETAINED
 
-#ifndef NW_EXTERNALLY_RETAINED
-#if defined(__OBJC__) && __has_attribute(objc_externally_retained)
-#   define NW_EXTERNALLY_RETAINED              __attribute__((objc_externally_retained))
-#   define NW_ASSUME_EXTERNALLY_RETAINED_BEGIN _Pragma("clang attribute NW_ASSUME_EXTERNALLY_RETAINED.push(__attribute__((objc_externally_retained)), apply_to=any(function, block, objc_method))")
-#   define NW_ASSUME_EXTERNALLY_RETAINED_END   _Pragma("clang attribute NW_ASSUME_EXTERNALLY_RETAINED.pop")
-#else // __OBJC__ && objc_externally_retained
-#   define NW_EXTERNALLY_RETAINED
-#   define NW_ASSUME_EXTERNALLY_RETAINED_BEGIN
-#   define NW_ASSUME_EXTERNALLY_RETAINED_END
-#endif // __OBJC__ && objc_externally_retained
-#endif // !NW_EXTERNALLY_RETAINED
-
 #ifndef NW_EXPORT
 #  define NW_EXPORT __attribute__((visibility("default")))
 #endif // !NW_EXPORT
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h	2020-08-21 13:04:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/parameters.h	2020-08-10 13:40:11.000000000 -0400
@@ -2,7 +2,7 @@
 //  parameters.h
 //  Network
 //
-//  Copyright (c) 2014-2020 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2019 Apple Inc. All rights reserved.
 //
 
 #ifndef __NW_PARAMETERS_H__
@@ -15,7 +15,6 @@
 #include <Network/protocol_options.h>
 #include <Network/interface.h>
 #include <Network/endpoint.h>
-#include <Network/privacy_context.h>
 #include <Network/nw_object.h>
 
 #include <stdint.h>
@@ -215,28 +214,6 @@
 NW_RETURNS_RETAINED nw_parameters_t
 nw_parameters_copy(nw_parameters_t parameters);
 
-/*!
- * @function nw_parameters_set_privacy_context
- *
- * @abstract
- *		Set a privacy context on the parameters, which will be associated
- *		with connections and listeners. The privacy context allows
- *		using separate caches for different sets of connections, as well as
- *		restricting how connection-specific information is logged and shared
- *		on the network.
- *
- * @param parameters
- *		The parameters object to configure
- *
- * @param privacy_context
- *		The privacy context to associate with connections and listeners that use
- *		these parameters.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_parameters_set_privacy_context(nw_parameters_t parameters,
-								  nw_privacy_context_t privacy_context);
-
 #pragma mark - Path Selection
 
 /*!
@@ -618,16 +595,10 @@
  *		protocol level. Use of fast open requires that the caller send
  *		idempotent data on the connection before the connection may move
  *		into the ready state. As a side effect, this may implicitly enable
- *		fast open or early data for protocols in the stack, even if they did not
- *		have fast open explicitly enabled on them (such as the option to enable
+ *		fast open for protocols in the stack, even if they did not have
+ *		fast open explicitly enabled on them (such as the option to enable
  *		TCP Fast Open).
  *
- *		NOTE: Use of this API may have security implications for application data.
- *		In particular, TLS early data is replayable by a network attacker. Callers must
- *		account for this when sending data before the handshake is confirmed. See
- *		RFC 8446 for more information. Callers MUST NOT enable fast open without
- *		a specific application profile that defines its use.
- *
  * @param parameters
  *		The parameters object to configure
  *
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/path_monitor.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/path_monitor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/path_monitor.h	2020-08-21 13:04:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/path_monitor.h	2020-08-10 13:40:10.000000000 -0400
@@ -2,7 +2,7 @@
 //  path_monitor.h
 //  Network
 //
-//  Copyright (c) 2017-2020 Apple Inc. All rights reserved.
+//  Copyright (c) 2017-2019 Apple Inc. All rights reserved.
 //
 
 #ifndef __NW_PATH_MONITOR_H__
@@ -74,24 +74,6 @@
 NW_RETURNS_RETAINED nw_path_monitor_t
 nw_path_monitor_create_with_type(nw_interface_type_t required_interface_type);
 
-/*!
- * @function nw_path_monitor_prohibit_interface_type
- *
- * @abstract
- *		Prohibit this path monitor from using the provided network interface type.
- *		Call before calling nw_path_monitor_start.
- *
- * @param monitor
- *		The path monitor object.
- *
- * @param interface_type
- *		The interface type to prohibit for the path monitor.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_path_monitor_prohibit_interface_type(nw_path_monitor_t monitor,
-										nw_interface_type_t interface_type);
-
 #ifdef __BLOCKS__
 
 /*!
@@ -162,8 +144,7 @@
  */
 API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
 void
-nw_path_monitor_set_queue(nw_path_monitor_t monitor,
-						  dispatch_queue_t queue);
+nw_path_monitor_set_queue(nw_path_monitor_t monitor, dispatch_queue_t queue);
 
 /*!
  * @function nw_path_monitor_start
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/privacy_context.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/privacy_context.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/privacy_context.h	2020-08-21 13:22:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/privacy_context.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,155 +0,0 @@
-//
-//  privacy_context.h
-//  Network
-//
-//  Copyright (c) 2020 Apple Inc. All rights reserved.
-//
-
-#ifndef __NW_PRIVACY_CONTEXT_H__
-#define __NW_PRIVACY_CONTEXT_H__
-
-#ifndef __NW_INDIRECT__
-#warning "Please include <Network/Network.h> instead of this file directly."
-#endif // __NW_INDIRECT__
-
-#include <Network/nw_object.h>
-#include <Network/resolver_config.h>
-
-#include <stdbool.h>
-#include <stdint.h>
-
-
-__BEGIN_DECLS
-
-NW_ASSUME_NONNULL_BEGIN
-
-/*!
- * @typedef nw_privacy_context_t
- * @abstract
- *		A Network Privacy Context can contain various connections and listeners
- *		that share various privacy settings and protocol caches. Any in-process
- *		cached state, such as TLS sessions, will only be shared within privacy
- *		contexts and will not cross privacy context boundaries.
- *
- *		Besides defining caching boundaries, privacy contexts also allow restricting
- *		the behavior of connections within a context to improve their privacy stance
- *		with regards to the system and the local network. For example, a privacy context
- *		can disable logging to ensure that sensitive connections do not contribute to the
- *		system logs. A privacy context can also require that DNS resolutions are encrypted
- *		so that names are not transmitted in the clear on the network during resolution.
- *
- *		Some settings, such as DNS settings, can also be applied to the default privacy
- *		context for the process using NW_DEFAULT_PRIVACY_CONTEXT. Such settings
- *		will be inherited by other resolutions in the same process. Any privacy context
- *		set directly on an nw_parameters_t will take precedence over the default context
- *		settings.
- *
- *		This type supports ARC and the -[description] method. In non-ARC files, use
- *		nw_retain() and nw_release() to retain and release the object.
- */
-#ifndef NW_PRIVACY_CONTEXT_IMPL
-NW_OBJECT_DECL(nw_privacy_context);
-#endif // NW_PRIVACY_CONTEXT_IMPL
-
-/*!
- * @function nw_privacy_context_create
- *
- * @abstract
- * 		Create a new privacy context. This object can be added to connections and listeners
- * 		by setting the privacy context on the nw_parameters_t. Each privacy context can have
- * 		unique settings for logging and resolution, and implicitly has an isolated cache for
- * 		items like TLS sessions.
- *
- * @param description
- * 		A string description used for logging.
- *
- * @result
- *		Returns an allocated nw_privacy_context_t object on success.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED nw_privacy_context_t
-nw_privacy_context_create(const char *description);
-
-#define NW_PRIVACY_CONTEXT_TYPE_DECL(name) \
-	extern const nw_privacy_context_t _nw_privacy_context_##name
-
-/*!
- * @const NW_DEFAULT_PRIVACY_CONTEXT
- * @discussion The default privacy context represents the default privacy settings used
- * 		throughout the currently running process. Logging may not be disabled on the
- * 		default privacy context.
- *
- * 		Flushing the cache on the default privacy context will not affect other privacy contexts.
- *
- * 		Changing name resolution settings will only affect privacy contexts that did not already
- * 		explicitly configure name resolution requirements.
- */
-#define NW_DEFAULT_PRIVACY_CONTEXT (_nw_privacy_context_default_context)
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_PRIVACY_CONTEXT_TYPE_DECL(default_context);
-
-/*!
- * @function nw_privacy_context_flush_cache
- *
- * @abstract
- * 		Flush any cached state stored in this privacy context. The act of flushing the
- * 		cache may be asynchronous, which means that it will take effect shortly after the
- * 		function is invoked.
- *
- * @param privacy_context
- * 		A privacy context to flush.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_privacy_context_flush_cache(nw_privacy_context_t privacy_context);
-
-/*!
- * @function nw_privacy_context_disable_logging
- *
- * @abstract
- * 		Disable logging for connections and listeners associated with this context. Logging
- * 		may not be disabled on the default privacy context.
- *
- * @param privacy_context
- * 		A privacy context on which to disable logging.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_privacy_context_disable_logging(nw_privacy_context_t privacy_context);
-
-/*!
- * @function nw_privacy_context_require_encrypted_name_resolution
- *
- * @abstract
- * 		Require that any DNS name resolution occurring for connections
- * 		associated with this context use encrypted transports, such as TLS or HTTPS.
- * 		Any unencrypted queries will be blocked if require_encrypted_name_resolution
- * 		is set to true. Optionally, a fallback resolver config can be provided to use
- * 		instead of blocking queries when require_encrypted_name_resolution is set to
- * 		true.
- *
- * @param privacy_context
- * 		A privacy context to modify. This can include the default privacy context.
- *
- * @param require_encrypted_name_resolution
- * 		If true, require that any name resolution using DNS is performed
- * 		with encryption. If false, allow cleartext resolution. Defaults to false.
- *
- * @param fallback_resolver_config
- * 		An optional resolver configuration to use if no other encrypted DNS resolver
- * 		is already configured for the query. This will only take effect if
- * 		require_encrypted_name_resolution is set to true. If this configuration is
- * 		NULL and require_encrypted_name_resolution is set to true, all cleartext
- * 		name resolution will be blocked.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_privacy_context_require_encrypted_name_resolution(nw_privacy_context_t privacy_context,
-													 bool require_encrypted_name_resolution,
-													 _Nullable nw_resolver_config_t fallback_resolver_config);
-
-NW_ASSUME_NONNULL_END
-
-__END_DECLS
-
-#endif // __NW_PRIVACY_CONTEXT_H__
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/protocol_options.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/protocol_options.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/protocol_options.h	2020-08-13 13:17:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/protocol_options.h	2020-08-10 13:40:10.000000000 -0400
@@ -2,7 +2,7 @@
 //  protocol_options.h
 //  Network
 //
-//  Copyright (c) 2017-2019 Apple Inc. All rights reserved.
+//  Copyright (c) 2017-2019 Apple. All rights reserved.
 //
 
 #ifndef __NW_PROTOCOL_OPTIONS_H__
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/resolver_config.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/resolver_config.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/resolver_config.h	2020-08-13 13:17:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/resolver_config.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,94 +0,0 @@
-//
-//  resolver_config.h
-//  Network
-//
-//  Copyright (c) 2020 Apple Inc. All rights reserved.
-//
-
-#ifndef __NW_RESOLVER_CONFIG_H__
-#define __NW_RESOLVER_CONFIG_H__
-
-#ifndef __NW_INDIRECT__
-#warning "Please include <Network/Network.h> instead of this file directly."
-#endif // __NW_INDIRECT__
-
-#include <Network/nw_object.h>
-#include <Network/endpoint.h>
-
-
-NW_ASSUME_NONNULL_BEGIN
-
-__BEGIN_DECLS
-
-/*!
- * @typedef nw_resolver_config_t
- * @abstract
- *		A Resolver Config object stores a DNS resolver configuration. These can be
- *		used to specify a custom DNS resolver configuration for encrypted DNS protocols,
- *		such as DNS-over-HTTPS and DNS-over-TLS.
- *
- *		This type supports ARC and the -[description] method. In non-ARC files, use
- *		nw_retain() and nw_release() to retain and release the object.
- */
-#ifndef NW_RESOLVER_CONFIG_IMPL
-NW_OBJECT_DECL(nw_resolver_config);
-#endif // NW_RESOLVER_CONFIG_IMPL
-
-/*!
- * @function nw_resolver_config_create_https
- *
- * @abstract
- *		Creates a DNS-over-HTTPS (DoH) resolver configuration. The provided
- *		URL describes the location of the DNS server, such as
- *		"https://dnsserver.example.net/dns-query". See RFC 8484.
- *
- * @param url_endpoint
- *		The URL template of the DoH server as an endpoint.
- *
- * @result
- *		Returns an allocated nw_resolver_config_t object on success.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED nw_resolver_config_t
-nw_resolver_config_create_https(nw_endpoint_t url_endpoint);
-
-/*!
- * @function nw_resolver_config_create_tls
- *
- * @abstract
- *		Creates a DNS-over-TLS (DoT) resolver configuration. The hostname
- *		of the provided endpoint will be used to validate the TLS certificate of the server.
- *		See RFC 7858.
- *
- * @param server_endpoint
- *		A host endpoint identifying the DoT server.
- *
- * @result
- *		Returns an allocated nw_resolver_config_t object on success.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-NW_RETURNS_RETAINED nw_resolver_config_t
-nw_resolver_config_create_tls(nw_endpoint_t server_endpoint);
-
-/*!
- * @function nw_resolver_config_add_name_server
- *
- * @abstract
- *		Modifies the resolver configuration by adding a DNS server address as an endpoint.
- *
- * @param config
- *		A resolver config object.
- *
- * @param server_address
- *		A server address to assign to the configuration, as an endpoint.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-void
-nw_resolver_config_add_server_address(nw_resolver_config_t config,
-									  nw_endpoint_t server_address);
-
-__END_DECLS
-
-NW_ASSUME_NONNULL_END
-
-#endif // __NW_RESOLVER_CONFIG_H__
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/tcp_options.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/tcp_options.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/tcp_options.h	2020-08-21 12:56:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/tcp_options.h	2020-08-10 13:40:11.000000000 -0400
@@ -2,7 +2,7 @@
 //  tcp_options.h
 //  Network
 //
-//  Copyright (c) 2017-2019 Apple Inc. All rights reserved.
+//  Copyright (c) 2017-2019 Apple. All rights reserved.
 //
 
 #ifndef __NW_TCP_OPTIONS_H__
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/tls_options.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/tls_options.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/tls_options.h	2020-08-13 13:17:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/tls_options.h	2020-08-10 13:40:10.000000000 -0400
@@ -2,7 +2,7 @@
 //  tls_options.h
 //  Network
 //
-//  Copyright (c) 2017-2019 Apple Inc. All rights reserved.
+//  Copyright (c) 2017-2019 Apple. All rights reserved.
 //
 
 #ifndef __NW_TLS_OPTIONS_H__
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/udp_options.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/udp_options.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/udp_options.h	2020-08-13 13:17:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/udp_options.h	2020-08-10 13:40:10.000000000 -0400
@@ -2,7 +2,7 @@
 //  udp_options.h
 //  Network
 //
-//  Copyright (c) 2017-2019 Apple Inc. All rights reserved.
+//  Copyright (c) 2017-2019 Apple. All rights reserved.
 //
 
 #ifndef __NW_UDP_OPTIONS_H__

```