#GameKit.framework
https://github.com/xamarin/xamarin-macios/pull/9126

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicConstants.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicConstants.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicConstants.h	2020-06-18 10:56:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/GameKit.framework/Headers/GKPublicConstants.h	2020-07-06 00:32:53.000000000 -0400
@@ -28,11 +28,12 @@
 */
 typedef NS_ENUM(int, GKPeerConnectionState)
 {
-    GKPeerStateAvailable,    /// not connected to session, but available for connectToPeer:withTimeout:
-    GKPeerStateUnavailable,  /// no longer available
-    GKPeerStateConnected,    /// connected to the session
-    GKPeerStateDisconnected, /// disconnected from the session
-    GKPeerStateConnecting,   /// waiting for accept, or deny response
+    GKPeerStateAvailable,        /// not connected to session, but available for connectToPeer:withTimeout:
+    GKPeerStateUnavailable,      /// no longer available
+    GKPeerStateConnected,        /// connected to the session
+    GKPeerStateDisconnected,     /// disconnected from the session
+    GKPeerStateConnecting,       /// waiting for accept, or deny response
+    GKPeerStateConnectedRelay,   /// connected to the session via relay
 } NS_ENUM_DEPRECATED(10_8, 10_10, 3_0, 7_0);
 
 

```