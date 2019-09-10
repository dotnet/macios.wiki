#MultipeerConnectivity.framework

``` diff
diff -ruN /tmp/4000-14591/MultipeerConnectivity.framework/Headers/MCSession.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h
--- /tmp/4000-14591/MultipeerConnectivity.framework/Headers/MCSession.h	2019-09-10 16:32:14.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h	2019-08-13 03:23:56.000000000 -0400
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