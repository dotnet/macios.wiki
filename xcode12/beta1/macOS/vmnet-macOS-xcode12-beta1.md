#vmnet.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/vmnet.framework/Headers/vmnet.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/vmnet.framework/Headers/vmnet.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/vmnet.framework/Headers/vmnet.h	2020-02-29 01:54:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/vmnet.framework/Headers/vmnet.h	2020-06-06 05:42:13.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2013-2019 Apple Inc. All rights reserved.
+ * Copyright (c) 2013-2020 Apple Inc. All rights reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
  *
@@ -58,6 +58,7 @@
  * @ignorefuncmacro OBJC_ENUM
  * @ignorefuncmacro OBJC_OPTIONS
  * @ignorefuncmacro API_AVAILABLE
+ * @ignorefuncmacro API_DEPRECATED
  */
 
 /*!
@@ -288,8 +289,6 @@
  * @constant vmnet_nat66_prefix_key
  * The IPv6 prefix (string) to use with VMNET_SHARED_MODE.
  * The prefix must be a ULA i.e. start with fd00::/8.
- *
- * Must be specified with vmnet_nat66_prefix_length_key.
  */
 extern const char *
 vmnet_nat66_prefix_key API_AVAILABLE(macos(10.15));
@@ -297,13 +296,12 @@
 /*!
  * @constant vmnet_nat66_prefix_length_key
  * The IPv6 prefix (uint64) to use with VMNET_SHARED_MODE.
- * The prefix_length must be greater than zero and less than or equal
- * to 64.
- *
- * Must be specified with vmnet_nat66_prefix_key.
+ * The prefix_length must be 64, and hence use of this key is
+ * deprecated.
  */
 extern const char *
-vmnet_nat66_prefix_length_key API_AVAILABLE(macos(10.15));
+vmnet_nat66_prefix_length_key API_DEPRECATED("No longer supported",
+					       macos(10.15, 10.16));
 
 /*!
  * @constant vmnet_estimated_packets_available_key
@@ -313,6 +311,58 @@
 extern const char *
 vmnet_estimated_packets_available_key API_AVAILABLE(macos(10.10));
 
+/*!
+ * @constant vmnet_network_identifier_key
+ * The identifier (uuid) to uniquely identify the network.
+ *
+ * This property is only applicable to a vmnet_interface in
+ * VMNET_HOST_MODE.
+ *
+ * If this property is set, the vmnet_interface is added to
+ * an isolated network with the specified identifier.
+ *
+ * No DHCP service is provided on this network.
+ */
+extern const char *
+vmnet_network_identifier_key API_AVAILABLE(macos(10.16));
+
+/*!
+ * @constant vmnet_host_ip_address_key
+ * The IPv4 address (string) to be set on the host interface.
+ *
+ * This property is only applicable if vmnet_network_identifier_key
+ * is also specified.
+ */
+extern const char *
+vmnet_host_ip_address_key API_AVAILABLE(macos(10.16));
+
+/*!
+ * @constant vmnet_host_subnet_mask_key
+ * The IPv4 subnet mask (string) to be set on the host interface.
+ *
+ * Must be specified with vmnet_host_ip_address_key.
+ */
+extern const char *
+vmnet_host_subnet_mask_key API_AVAILABLE(macos(10.16));
+
+/*!
+ * @constant vmnet_host_ipv6_address_key
+ * The IPv6 address (string) to be set on the host interface.
+ *
+ * This property is only applicable if vmnet_network_identifier_key
+ * is also specified.
+ */
+extern const char *
+vmnet_host_ipv6_address_key API_AVAILABLE(macos(10.16));
+
+/*!
+ * @constant vmnet_enable_tso_key
+ * Enable TCP segmentation offload. Note, when this is enabled, the
+ * interface may generate large (64K) TCP frames. It must also
+ * be prepared to accept large TCP frames as well.
+ */
+extern const char *
+vmnet_enable_tso_key API_AVAILABLE(macos(10.16));
 
 /*!
  *  @typedef vmnet_start_interface_completion_handler_t

```