#NetworkExtension.framework

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h	2017-08-05 00:51:55.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEVPNProtocolIKEv2.h	2018-01-13 02:36:59.000000000 -0500
@@ -109,8 +109,8 @@
 } NS_ENUM_AVAILABLE(10_11, 8_3);
 
 /*!
- * @typedef NEVPNIKEv2CertificateType
- * @abstract IKEv2 Certificate types
+ * @typedef NEVPNIKEv2TLSVersion
+ * @abstract TLS Versions for use in EAP-TLS
  */
 typedef NS_ENUM(NSInteger, NEVPNIKEv2TLSVersion) {
 	/*! @const NEVPNIKEv2TLSVersionDefault Use the default TLS configuration */

```