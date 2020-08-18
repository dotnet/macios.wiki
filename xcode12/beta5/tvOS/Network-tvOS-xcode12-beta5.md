#Network.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection.h	2020-07-31 13:10:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Network.framework/Headers/connection.h	2020-08-13 13:17:15.000000000 -0400
@@ -273,7 +273,7 @@
  *		Cancel the connection. This will close the connection, and negotiate over the network
  *		if applicable for the protocol. The process of cancellation will be completed
  *		asynchronously, and the final callback event delivered to the caller will be a state
- *		update with a value of nw_listener_state_cancelled. Once this update is delivered, the
+ *		update with a value of nw_connection_state_cancelled. Once this update is delivered, the
  *		caller may clean up any associated memory or objects.
  *
  *		Outstanding sends and receives will receive errors before the state changes to cancelled.

```