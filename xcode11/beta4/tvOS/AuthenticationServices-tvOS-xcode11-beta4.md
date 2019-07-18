# AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/6617

``` diff
diff -ruN /tmp/25765-3964/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h
--- /tmp/25765-3964/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h	2019-07-17 15:22:48.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h	2019-07-11 10:31:44.000000000 -0400
@@ -8,16 +8,17 @@
 #import <AuthenticationServices/ASFoundation.h>
 
 typedef NS_ENUM(NSInteger, ASAuthorizationAppleIDButtonType) {
-    ASAuthorizationAppleIDButtonTypeDefault = 0,
-    ASAuthorizationAppleIDButtonTypeSignUp = 1,
-    ASAuthorizationAppleIDButtonTypeContinue = 2
+    ASAuthorizationAppleIDButtonTypeSignIn,
+    ASAuthorizationAppleIDButtonTypeContinue,
+
+    ASAuthorizationAppleIDButtonTypeDefault = ASAuthorizationAppleIDButtonTypeSignIn,
 } NS_SWIFT_NAME(ButtonType) API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 
 typedef NS_ENUM(NSInteger, ASAuthorizationAppleIDButtonStyle) {
-    ASAuthorizationAppleIDButtonStyleWhite = 0,
-    ASAuthorizationAppleIDButtonStyleWhiteOutline = 1,
-    ASAuthorizationAppleIDButtonStyleBlack = 2
+    ASAuthorizationAppleIDButtonStyleWhite,
+    ASAuthorizationAppleIDButtonStyleWhiteOutline,
+    ASAuthorizationAppleIDButtonStyleBlack,
 } NS_SWIFT_NAME(ButtonStyle) API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 
@@ -28,7 +29,7 @@
 @interface ASAuthorizationAppleIDButton : UIControl
 #else
 AS_EXTERN API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos)
-@interface ASAuthorizationAppleIDButton : NSControl
+@interface ASAuthorizationAppleIDButton : NSControl <NSAccessibilityButton>
 #endif
 
 + (instancetype)buttonWithType:(ASAuthorizationAppleIDButtonType)type style:(ASAuthorizationAppleIDButtonStyle)style;
diff -ruN /tmp/25765-3964/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h
--- /tmp/25765-3964/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h	2019-07-17 15:22:48.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationProviderExtensionAuthorizationRequest.h	2019-07-11 10:33:43.000000000 -0400
@@ -10,8 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * ASAuthorizationProviderAuthorizationOperation API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(uikitformac, watchos, tvos)
-NS_SWIFT_NAME(ASAuthorizationProviderAuthorization.Operation) NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * ASAuthorizationProviderAuthorizationOperation API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(uikitformac, watchos, tvos) NS_TYPED_EXTENSIBLE_ENUM;
 
 @class ASAuthorizationProviderExtensionAuthorizationRequest;
 

```