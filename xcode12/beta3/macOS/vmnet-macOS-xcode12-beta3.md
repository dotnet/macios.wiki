#vmnet.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/vmnet.framework/Headers/vmnet.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/vmnet.framework/Headers/vmnet.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/vmnet.framework/Headers/vmnet.h	2020-06-06 05:42:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/vmnet.framework/Headers/vmnet.h	2020-07-17 06:23:26.000000000 -0400
@@ -301,7 +301,7 @@
  */
 extern const char *
 vmnet_nat66_prefix_length_key API_DEPRECATED("No longer supported",
-					       macos(10.15, 10.16));
+					       macos(10.15, 11.0));
 
 /*!
  * @constant vmnet_estimated_packets_available_key
@@ -324,7 +324,7 @@
  * No DHCP service is provided on this network.
  */
 extern const char *
-vmnet_network_identifier_key API_AVAILABLE(macos(10.16));
+vmnet_network_identifier_key API_AVAILABLE(macos(11.0));
 
 /*!
  * @constant vmnet_host_ip_address_key
@@ -334,7 +334,7 @@
  * is also specified.
  */
 extern const char *
-vmnet_host_ip_address_key API_AVAILABLE(macos(10.16));
+vmnet_host_ip_address_key API_AVAILABLE(macos(11.0));
 
 /*!
  * @constant vmnet_host_subnet_mask_key
@@ -343,7 +343,7 @@
  * Must be specified with vmnet_host_ip_address_key.
  */
 extern const char *
-vmnet_host_subnet_mask_key API_AVAILABLE(macos(10.16));
+vmnet_host_subnet_mask_key API_AVAILABLE(macos(11.0));
 
 /*!
  * @constant vmnet_host_ipv6_address_key
@@ -353,7 +353,7 @@
  * is also specified.
  */
 extern const char *
-vmnet_host_ipv6_address_key API_AVAILABLE(macos(10.16));
+vmnet_host_ipv6_address_key API_AVAILABLE(macos(11.0));
 
 /*!
  * @constant vmnet_enable_tso_key
@@ -362,7 +362,7 @@
  * be prepared to accept large TCP frames as well.
  */
 extern const char *
-vmnet_enable_tso_key API_AVAILABLE(macos(10.16));
+vmnet_enable_tso_key API_AVAILABLE(macos(11.0));
 
 /*!
  *  @typedef vmnet_start_interface_completion_handler_t

```