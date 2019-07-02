#MultipeerConnectivity.framework

``` diff
diff -ruN /tmp/95550-21666/MultipeerConnectivity.framework/Headers/MCSession.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h
--- /tmp/95550-21666/MultipeerConnectivity.framework/Headers/MCSession.h	2019-07-02 15:20:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h	2019-06-22 07:17:31.000000000 -0400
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