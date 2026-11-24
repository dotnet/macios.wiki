#ThreadNetwork.framework
https://github.com/dotnet/macios/pull/27400

``` diff
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ThreadNetwork.framework/Headers/THClient.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ThreadNetwork.framework/Headers/THClient.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ThreadNetwork.framework/Headers/THClient.h	2026-11-04 03:32:25
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ThreadNetwork.framework/Headers/THClient.h	2026-11-23 18:18:52
@@ -114,7 +114,7 @@
 /// Unlike ``retrieveAllActiveCredentials:``, this method returns active credentials
 /// on the device regardless of which app actually stored them.
 ///
-/// Check the ``isPreferredNetworkCredentials`` property on each ``THNearbyNetworkCredentials`` instance to
+/// Check the ``isForPreferredNetwork`` property on each ``THNearbyNetworkCredentials`` instance to
 /// see whether it belongs to the preferred network. It is `NO` on every instance not matching the preferred network.
 ///
 /// - Parameters:
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ThreadNetwork.framework/Headers/THNearbyNetworkCredentials.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ThreadNetwork.framework/Headers/THNearbyNetworkCredentials.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ThreadNetwork.framework/Headers/THNearbyNetworkCredentials.h	2026-11-04 03:32:25
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ThreadNetwork.framework/Headers/THNearbyNetworkCredentials.h	2026-11-23 18:18:52
@@ -22,7 +22,7 @@
 ///
 /// `YES` when this nearby network is the user/system-preferred network to join, `NO` otherwise.
 /// - Note: The value is a snapshot and doesn't update if the preferred network changes.
-@property (assign, nonatomic, readonly) BOOL isPreferredNetworkCredentials;
+@property (assign, nonatomic, readonly) BOOL isForPreferredNetwork;
 
 @end
 

```