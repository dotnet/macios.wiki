#MultipeerConnectivity.framework

``` diff
diff -ruN /tmp/91619-30413/MultipeerConnectivity.framework/Headers/MCSession.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h
--- /tmp/91619-30413/MultipeerConnectivity.framework/Headers/MCSession.h	2019-08-19 19:25:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h	2019-08-07 01:36:42.000000000 -0400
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