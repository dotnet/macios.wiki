#MultipeerConnectivity.framework

``` diff
diff -ruN /tmp/1499-6498/MultipeerConnectivity.framework/Headers/MCSession.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h
--- /tmp/1499-6498/MultipeerConnectivity.framework/Headers/MCSession.h	2019-07-02 15:23:58.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h	2019-06-22 07:17:31.000000000 -0400
@@ -30,10 +30,10 @@
 } NS_ENUM_AVAILABLE (10_10, 7_0);
 
 // Minimum number of peers in a session.
-MC_EXTERN NSUInteger const kMCSessionMinimumNumberOfPeers API_AVAILABLE(macos(10.10), ios(7.0));
+MC_EXTERN NSUInteger const kMCSessionMinimumNumberOfPeers NS_AVAILABLE(10_10, 7_0);
 
 // Maximum number of peers in a session.
-MC_EXTERN NSUInteger const kMCSessionMaximumNumberOfPeers API_AVAILABLE(macos(10.10), ios(7.0));
+MC_EXTERN NSUInteger const kMCSessionMaximumNumberOfPeers NS_AVAILABLE(10_10, 7_0);
 
 @class NSProgress;
 @protocol MCSessionDelegate;

```