# AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/6408

``` diff
diff -ruN /tmp/67513-15552/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h
--- /tmp/67513-15552/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h	2019-06-17 14:08:00.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h	2019-06-13 23:51:15.000000000 -0400
@@ -6,26 +6,30 @@
 //
 
 #import <AuthenticationServices/ASFoundation.h>
-#import <UIKit/UIKit.h>
 
 typedef NS_ENUM(NSInteger, ASAuthorizationAppleIDButtonType) {
     ASAuthorizationAppleIDButtonTypeDefault = 0,
     ASAuthorizationAppleIDButtonTypeSignUp = 1,
     ASAuthorizationAppleIDButtonTypeContinue = 2
-} NS_SWIFT_NAME(ButtonType) API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(macos);
+} NS_SWIFT_NAME(ButtonType) API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 
 typedef NS_ENUM(NSInteger, ASAuthorizationAppleIDButtonStyle) {
     ASAuthorizationAppleIDButtonStyleWhite = 0,
     ASAuthorizationAppleIDButtonStyleWhiteOutline = 1,
     ASAuthorizationAppleIDButtonStyleBlack = 2
-} NS_SWIFT_NAME(ButtonStyle) API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(macos);
+} NS_SWIFT_NAME(ButtonStyle) API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 
 NS_ASSUME_NONNULL_BEGIN
 
-AS_EXTERN API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(macos)
+#if TARGET_OS_IPHONE
+AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos)
 @interface ASAuthorizationAppleIDButton : UIControl
+#else
+AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos)
+@interface ASAuthorizationAppleIDButton : NSControl
+#endif
 
 + (instancetype)buttonWithType:(ASAuthorizationAppleIDButtonType)type style:(ASAuthorizationAppleIDButtonStyle)style;
 
diff -ruN /tmp/67513-15552/AuthenticationServices.framework/Headers/ASWebAuthenticationSession.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSession.h
--- /tmp/67513-15552/AuthenticationServices.framework/Headers/ASWebAuthenticationSession.h	2019-06-17 14:08:00.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASWebAuthenticationSession.h	2019-06-14 04:58:16.000000000 -0400
@@ -100,12 +100,14 @@
 API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(tvos, watchos)
 @protocol ASWebAuthenticationPresentationContextProviding <NSObject>
 
+#if !TARGET_OS_WATCH
 /*! @abstract Return the ASPresentationAnchor in the closest proximity to where a user interacted with your app to trigger
  authentication. If starting an ASWebAuthenticationSession on first launch, use the application's main window.
  @param session The session requesting a presentation anchor.
  @result The ASPresentationAnchor most closely associated with the UI used to trigger authentication.
  */
 - (ASPresentationAnchor)presentationAnchorForWebAuthenticationSession:(ASWebAuthenticationSession *)session;
+#endif
 
 @end
 
diff -ruN /tmp/67513-15552/AuthenticationServices.framework/Headers/AuthenticationServices.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.h
--- /tmp/67513-15552/AuthenticationServices.framework/Headers/AuthenticationServices.h	2019-06-17 14:08:00.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.h	2019-06-13 23:53:37.000000000 -0400
@@ -38,6 +38,6 @@
 #import <AuthenticationServices/ASCredentialProviderViewController.h>
 #endif
 
-#if !TARGET_OS_OSX
+#if !TARGET_OS_WATCH
 #import <AuthenticationServices/ASAuthorizationAppleIDButton.h>
 #endif

```