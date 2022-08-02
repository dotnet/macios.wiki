#Network.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h	2020-07-17 15:48:06.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/browser.h	2020-07-31 13:12:19.000000000 -0400
@@ -47,7 +47,6 @@
  * @typedef nw_browser_state_t
  * @abstract
  *		Browser states sent by nw_browser_set_state_changed_handler.
- *		States progress forward and do not move backwards.
  */
 typedef enum {
 
@@ -75,6 +74,13 @@
 	 *		browser to restart it. Instead, create a new browser object.
 	 */
 	nw_browser_state_cancelled = 3,
+
+	/*! @const nw_browser_state_waiting The browser is waiting for connectivity.
+	 *		Results will not be delivered until the browser moves into the ready
+	 *		state. A browser can move from the ready state into the waiting state.
+	 *		The associated error indicates why the browser is unable to browse.
+	 */
+	nw_browser_state_waiting = 4,
 } nw_browser_state_t;
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h	2020-07-17 06:23:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Network.framework/Headers/ip_options.h	2020-07-30 18:53:48.000000000 -0400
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

```