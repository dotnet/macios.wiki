#CoreWLAN.framework

``` diff
diff -ruN /tmp/16603-10181/CoreWLAN.framework/Headers/CWInterface.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h
--- /tmp/16603-10181/CoreWLAN.framework/Headers/CWInterface.h	2019-07-29 14:47:01.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2019-07-20 06:53:28.000000000 -0400
@@ -154,6 +154,12 @@
  * @discussion 
  * Returns a UTF-8 string using hexadecimal characters formatted as XX:XX:XX:XX:XX:XX.
  * Returns nil if an error occurred, or if the interface is not participating in a Wi-Fi network.
+ *
+ * @note
+ * BSSID information is not available unless Location Services is enabled and the user has authorized the calling app to use location services.
+ *
+ * @seealso
+ * CLLocationManager
  */
 - (nullable NSString *)bssid NS_AVAILABLE_MAC(10_6);
 
@@ -455,6 +461,12 @@
  *
  * @discussion 
  * This method will block for the duration of the scan.
+ *
+ * @note
+ * Returned networks will not contain BSSID information unless Location Services is enabled and the user has authorized the calling app to use location services.
+ *
+ * @seealso
+ * CLLocationManager
  */
 - (nullable NSSet<CWNetwork *> *)scanForNetworksWithSSID:(nullable NSData *)ssid error:(out NSError **)error NS_AVAILABLE_MAC(10_7);
 
@@ -481,6 +493,12 @@
  *
  * @discussion
  * This method will block for the duration of the scan.
+ *
+ * @note
+ * Returned networks will not contain BSSID information unless Location Services is enabled and the user has authorized the calling app to use location services.
+ *
+ * @seealso
+ * CLLocationManager
  */
 - (nullable NSSet<CWNetwork *> *)scanForNetworksWithSSID:(nullable NSData *)ssid includeHidden:(BOOL)includeHidden error:(out NSError **)error NS_AVAILABLE_MAC(10_13);
 
@@ -504,6 +522,12 @@
  *
  * @discussion
  * This method will block for the duration of the scan.
+ *
+ * @note
+ * Returned networks will not contain BSSID information unless Location Services is enabled and the user has authorized the calling app to use location services.
+ *
+ * @seealso
+ * CLLocationManager
  */
 - (nullable NSSet<CWNetwork *> *)scanForNetworksWithName:(nullable NSString *)networkName error:(out NSError **)error NS_AVAILABLE_MAC(10_7);
 
@@ -530,6 +554,12 @@
  *
  * @discussion
  * This method will block for the duration of the scan.
+ *
+ * @note
+ * Returned networks will not contain BSSID information unless Location Services is enabled and the user has authorized the calling app to use location services.
+ *
+ * @seealso
+ * CLLocationManager
  */
 - (nullable NSSet<CWNetwork *> *)scanForNetworksWithName:(nullable NSString *)networkName includeHidden:(BOOL)includeHidden error:(out NSError **)error NS_AVAILABLE_MAC(10_13);
 
diff -ruN /tmp/16603-10181/CoreWLAN.framework/Headers/CWNetwork.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetwork.h
--- /tmp/16603-10181/CoreWLAN.framework/Headers/CWNetwork.h	2019-07-29 14:47:01.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWNetwork.h	2019-07-20 06:53:28.000000000 -0400
@@ -57,6 +57,12 @@
  *
  * @discussion
  * Returns a UTF-8 string using hexadecimal characters formatted as XX:XX:XX:XX:XX:XX.
+ *
+ * @note
+ * BSSID information is not available unless Location Services is enabled and the user has authorized the calling app to use location services.
+ *
+ * @seealso
+ * CLLocationManager
  */
 @property(readonly, nullable) NSString *bssid NS_AVAILABLE_MAC(10_6);
 

```