#MultipeerConnectivity.framework
https://github.com/dotnet/macios/pull/26200

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCAdvertiserAssistant.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCAdvertiserAssistant.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCAdvertiserAssistant.h	2026-04-18 23:53:49
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCAdvertiserAssistant.h	2026-05-21 11:07:27
@@ -43,7 +43,7 @@
 //      information about service types.
 //
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_10, 7_0)
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @interface MCAdvertiserAssistant : NSObject
 - (instancetype)initWithServiceType:(NSString *)serviceType
                       discoveryInfo:(nullable NSDictionary<NSString *, NSString *> *)info
@@ -61,6 +61,7 @@
 
 @end
 
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @protocol MCAdvertiserAssistantDelegate <NSObject>
 @optional
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCBrowserViewController.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCBrowserViewController.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCBrowserViewController.h	2026-04-18 23:53:49
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCBrowserViewController.h	2026-05-22 05:49:29
@@ -48,7 +48,7 @@
 //      for nearby peers.
 //
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_10, 7_0)
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @interface MCBrowserViewController : UIViewController <MCNearbyServiceBrowserDelegate>
 // Create a browser view controller with a service type and a session.
 - (instancetype)initWithServiceType:(NSString *)serviceType session:(MCSession *)session;
@@ -66,6 +66,7 @@
 
 @end
 
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @protocol MCBrowserViewControllerDelegate <NSObject>
 // Notifies the delegate, when the user taps the done button.
 - (void)browserViewControllerDidFinish:(MCBrowserViewController *)browserViewController;
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCError.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCError.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCError.h	2026-04-18 23:53:49
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCError.h	2026-05-21 11:07:27
@@ -21,7 +21,7 @@
 #define MC_EXTERN_WEAK MC_EXTERN __attribute__((weak_import))
 #endif
 
-MC_EXTERN_WEAK NSString *const MCErrorDomain;
+MC_EXTERN_WEAK NSString *const MCErrorDomain API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0));
 
 typedef NS_ENUM (NSInteger, MCErrorCode) {
     MCErrorUnknown = 0,
@@ -31,4 +31,4 @@
     MCErrorTimedOut  = 4,
     MCErrorCancelled = 5,
     MCErrorUnavailable = 6,
-} NS_ENUM_AVAILABLE (10_10, 7_0);
+} API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0));
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCNearbyServiceAdvertiser.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCNearbyServiceAdvertiser.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCNearbyServiceAdvertiser.h	2026-04-18 23:53:49
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCNearbyServiceAdvertiser.h	2026-05-21 11:07:27
@@ -48,7 +48,7 @@
 //      information about service types.
 //
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_10, 7_0)
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @interface MCNearbyServiceAdvertiser : NSObject
 - (instancetype)initWithPeer:(MCPeerID *)myPeerID
                discoveryInfo:(nullable NSDictionary<NSString *, NSString *> *)info
@@ -67,6 +67,7 @@
 
 @end
 
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @protocol MCNearbyServiceAdvertiserDelegate <NSObject>
 // Incoming invitation request.  Call the invitationHandler block with YES
 // and a valid session to connect the inviting peer to the session.
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCNearbyServiceBrowser.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCNearbyServiceBrowser.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCNearbyServiceBrowser.h	2026-04-18 23:53:49
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCNearbyServiceBrowser.h	2026-05-21 11:07:27
@@ -42,7 +42,7 @@
 //      information about service types.
 //
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_10, 7_0)
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @interface MCNearbyServiceBrowser : NSObject
 - (instancetype)initWithPeer:(MCPeerID *)myPeerID serviceType:(NSString *)serviceType NS_DESIGNATED_INITIALIZER;
 
@@ -76,6 +76,7 @@
 
 @end
 
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @protocol MCNearbyServiceBrowserDelegate <NSObject>
 // Found a nearby advertising peer.
 - (void)        browser:(MCNearbyServiceBrowser *)browser
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCPeerID.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCPeerID.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCPeerID.h	2026-04-18 23:53:49
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCPeerID.h	2026-05-21 11:07:27
@@ -28,7 +28,7 @@
 //
 
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_10, 7_0)
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @interface MCPeerID : NSObject <NSCopying, NSSecureCoding>
 - (instancetype)initWithDisplayName:(NSString *)myDisplayName NS_DESIGNATED_INITIALIZER;
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h	2026-04-18 19:40:43
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/MultipeerConnectivity.framework/Headers/MCSession.h	2026-05-21 08:18:59
@@ -13,27 +13,27 @@
 typedef NS_ENUM (NSInteger, MCSessionSendDataMode) {
     MCSessionSendDataReliable,      // Guaranteed reliable and in-order delivery.
     MCSessionSendDataUnreliable     // Sent immediately without queuing, no guaranteed delivery.
-} NS_ENUM_AVAILABLE (10_10, 7_0);
+} API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0));
 
 // Peer states
 typedef NS_ENUM (NSInteger, MCSessionState) {
     MCSessionStateNotConnected,     // Not connected to the session.
     MCSessionStateConnecting,       // Peer is connecting to the session.
     MCSessionStateConnected         // Peer is connected to the session.
-} NS_ENUM_AVAILABLE (10_10, 7_0);
+} API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0));
 
 // Encryption preferences
 typedef NS_ENUM (NSInteger, MCEncryptionPreference) {
     MCEncryptionOptional = 0,                   // Session prefers encryption but will accept unencrypted connections.
     MCEncryptionRequired = 1,                   // Session requires encryption.
     MCEncryptionNone = 2,                       // Session should not be encrypted.
-} NS_ENUM_AVAILABLE (10_10, 7_0);
+} API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0));
 
 // Minimum number of peers in a session.
-MC_EXTERN NSUInteger const kMCSessionMinimumNumberOfPeers NS_AVAILABLE(10_10, 7_0);
+MC_EXTERN NSUInteger const kMCSessionMinimumNumberOfPeers API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0));
 
 // Maximum number of peers in a session.
-MC_EXTERN NSUInteger const kMCSessionMaximumNumberOfPeers NS_AVAILABLE(10_10, 7_0);
+MC_EXTERN NSUInteger const kMCSessionMaximumNumberOfPeers API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0));
 
 @class NSProgress;
 @protocol MCSessionDelegate;
@@ -80,7 +80,7 @@
 //      delegate method should explicitly dispatch or schedule that work.
 //
 NS_ASSUME_NONNULL_BEGIN
-NS_CLASS_AVAILABLE(10_10, 7_0)
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @interface MCSession : NSObject
 
 // Create a session with an MCPeerID for the local peer.
@@ -141,6 +141,7 @@
 @end
 
 // Delegate methods for MCSession.
+API_DEPRECATED("Use Network Framework instead", macos(10.10, 27.0), ios(7.0, 27.0), tvos(10.0, 27.0))
 @protocol MCSessionDelegate <NSObject>
 
 // Remote peer changed state.

```