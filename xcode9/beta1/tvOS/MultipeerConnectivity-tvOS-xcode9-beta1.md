#MultipeerConnectivity.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h	2016-09-23 22:22:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h	2017-05-18 23:29:49.000000000 -0400
@@ -167,7 +167,7 @@
 - (void)                    session:(MCSession *)session
  didFinishReceivingResourceWithName:(NSString *)resourceName
                            fromPeer:(MCPeerID *)peerID
-                              atURL:(NSURL *)localURL
+                              atURL:(nullable NSURL *)localURL
                           withError:(nullable NSError *)error;
 
 @optional
@@ -202,7 +202,7 @@
 
 // Gets the connection data for a remote peer.
 - (void)nearbyConnectionDataForPeer:(MCPeerID *)peerID
-              withCompletionHandler:(void (^)(NSData *connectionData, NSError * __nullable error))completionHandler;
+              withCompletionHandler:(void (^)(NSData * __nullable connectionData, NSError * __nullable error))completionHandler;
 
 // Connect a peer to the session once connection data is received.
 - (void)connectPeer:(MCPeerID *)peerID withNearbyConnectionData:(NSData *)data;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MultipeerConnectivity.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MultipeerConnectivity.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MultipeerConnectivity.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MultipeerConnectivity.apinotes	2017-05-18 22:58:25.000000000 -0400
@@ -0,0 +1,5 @@
+---
+Name: MultipeerConnectivity
+Tags:
+- Name: MCErrorCode
+  NSErrorDomain: MCErrorDomain

```