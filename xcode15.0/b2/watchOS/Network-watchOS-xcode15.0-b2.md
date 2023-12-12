#Network.framework
https://github.com/xamarin/xamarin-macios/pull/19418

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Network.framework/Headers/error.h /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Network.framework/Headers/error.h
--- /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Network.framework/Headers/error.h	2023-05-20 00:07:20
+++ /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Network.framework/Headers/error.h	2023-06-13 02:01:01
@@ -46,7 +46,7 @@
 	nw_error_domain_posix = 1,
 	/*! @const nw_error_domain_dns The error code will be a DNSServiceErrorType error as defined in <dns_sd.h> */
 	nw_error_domain_dns = 2,
-	/*! @const nw_error_domain_tls The error code will be a TLS error as defined in <Security/SecureTransport.h> */
+	/*! @const nw_error_domain_tls The error code will be a TLS error as defined in <Security/SecBase.h> */
 	nw_error_domain_tls = 3
 } nw_error_domain_t;
 

```
