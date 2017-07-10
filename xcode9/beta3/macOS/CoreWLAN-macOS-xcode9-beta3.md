#CoreWLAN.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2017-06-14 21:33:01.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreWLAN.framework/Headers/CWInterface.h	2017-06-29 23:17:41.000000000 -0400
@@ -55,7 +55,9 @@
         void                    *_interfaceStore;
     
         BOOL                    _lastPowerState;
-    
+
+		dispatch_queue_t		_eventQueue;
+
         NSXPCConnection         *_xpcConnection;
 }
 
@@ -456,6 +458,32 @@
 /*!
  * @method
  *
+ * @param ssid
+ * Probe request SSID.
+ * Pass an SSID to perform a directed scan for hidden Wi-Fi networks.
+ * This parameter is optional.
+ *
+ * @param includeHidden
+ * Indicate whether or not hidden networks should not be filtered from the returned scan results.
+ *
+ * @param error
+ * An NSError object passed by reference, which upon return will contain the error if an error occurs.
+ * This parameter is optional.
+ *
+ * @result
+ * An NSSet of CWNetwork objects, or nil if an error occurs.
+ *
+ * @abstract
+ * Performs a scan for Wi-Fi networks and returns scan results to the caller.
+ *
+ * @discussion
+ * This method will block for the duration of the scan.
+ */
+- (nullable NSSet<CWNetwork *> *)scanForNetworksWithSSID:(nullable NSData *)ssid includeHidden:(BOOL)includeHidden error:(out NSError **)error NS_AVAILABLE_MAC(10_13);
+
+/*!
+ * @method
+ *
  * @param networkName
  * Probe request SSID, encoded as an UTF-8 string.
  * Pass a networkName to perform a directed scan for hidden Wi-Fi networks.
@@ -476,6 +504,32 @@
  */
 - (nullable NSSet<CWNetwork *> *)scanForNetworksWithName:(nullable NSString *)networkName error:(out NSError **)error NS_AVAILABLE_MAC(10_7);
 
+/*!
+ * @method
+ *
+ * @param networkName
+ * Probe request SSID, encoded as an UTF-8 string.
+ * Pass a networkName to perform a directed scan for hidden Wi-Fi networks.
+ * This parameter is optional.
+ *
+ * @param includeHidden
+ * Indicate whether or not hidden networks should not be filtered from the returned scan results.
+ *
+ * @param error
+ * An NSError object passed by reference, which upon return will contain the error if an error occurs.
+ * This parameter is optional.
+ *
+ * @result
+ * An NSSet of CWNetwork objects, or nil if an error occurs.
+ *
+ * @abstract
+ * Performs a scan for Wi-Fi networks and returns scan results to the caller.
+ *
+ * @discussion
+ * This method will block for the duration of the scan.
+ */
+- (nullable NSSet<CWNetwork *> *)scanForNetworksWithName:(nullable NSString *)networkName includeHidden:(BOOL)includeHidden error:(out NSError **)error NS_AVAILABLE_MAC(10_13);
+
 /*! @functiongroup Joining a Network */
 
 /*!

```