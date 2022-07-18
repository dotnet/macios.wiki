#AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/15427

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h
--- /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h	2022-06-03 18:08:00.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h	2022-06-17 14:49:52.000000000 -0400
@@ -16,8 +16,6 @@
 @property (nonatomic) id<ASWebAuthenticationSessionWebBrowserSessionHandling> sessionHandler;
 @property (nonatomic, readonly) BOOL wasLaunchedByAuthenticationServices;
 
-+ (void)registerDefaultsForASWASInSetupAssistantIfNeeded;
-
 @end
 
 NS_ASSUME_NONNULL_END

```