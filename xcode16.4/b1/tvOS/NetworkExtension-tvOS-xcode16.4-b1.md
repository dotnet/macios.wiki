#NetworkExtension.framework

``` diff
diff -ruN /Applications/Xcode_16.3.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h /Applications/Xcode_16.4.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h
--- /Applications/Xcode_16.3.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h	2025-03-12 05:26:53
+++ /Applications/Xcode_16.4.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/NetworkExtension.framework/Headers/NEProvider.h	2025-04-21 06:33:27
@@ -57,7 +57,7 @@
 	NEProviderStopReasonSleep API_AVAILABLE(macos(10.15), ios(13.0), tvos(17.0)) = 15,
 	/*! @const NEProviderStopReasonAppUpdate The NEProvider is being updated */
 	NEProviderStopReasonAppUpdate API_AVAILABLE(macos(10.15), ios(13.0), tvos(17.0)) = 16,
-	/*! @const NEProviderStopReasonInternalError */
+	/*! @const NEProviderStopReasonInternalError An internal error occurred in the NetworkExtension framework */
 	NEProviderStopReasonInternalError API_AVAILABLE(macos(15.1), ios(18.1), tvos(18.1)) = 17,
 } API_AVAILABLE(macos(10.11), ios(9.0), tvos(17.0)) API_UNAVAILABLE(watchos);
 

```