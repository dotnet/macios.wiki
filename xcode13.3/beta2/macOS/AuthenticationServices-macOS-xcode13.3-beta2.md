#AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/14325

``` diff
diff -ruN /Applications/Xcode_13.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h /Applications/Xcode_13.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h
--- /Applications/Xcode_13.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h	2022-01-25 12:58:54.000000000 -0500
+++ /Applications/Xcode_13.3.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSessionWebBrowserSessionManager.h	2022-02-03 17:11:28.000000000 -0500
@@ -16,6 +16,8 @@
 @property (nonatomic) id<ASWebAuthenticationSessionWebBrowserSessionHandling> sessionHandler;
 @property (nonatomic, readonly) BOOL wasLaunchedByAuthenticationServices;
 
++ (void)registerDefaultsForASWASInSetupAssistantIfNeeded;
+
 @end
 
 NS_ASSUME_NONNULL_END

```