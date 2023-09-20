#NetworkExtension.framework
https://github.com/xamarin/xamarin-macios/pull/19059

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NERelay.h /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NERelay.h
--- /Applications/Xcode_15.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NERelay.h	2023-06-29 00:45:09
+++ /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NERelay.h	2023-07-14 22:10:25
@@ -35,6 +35,12 @@
 @property (copy, nullable) NSURL *HTTP2RelayURL;
 
 /*!
+ * @property dnsOverHTTPSURL
+ * @discussion The URL of a DNS-over-HTTPS (DoH) resolver accessible via the relay.
+ */
+@property (copy, nullable) NSURL *dnsOverHTTPSURL;
+
+/*!
  * @property additionalHTTPHeaderFields
  * @discussion Additional HTTP header field names and values to be added to all relay requests.
  */

```