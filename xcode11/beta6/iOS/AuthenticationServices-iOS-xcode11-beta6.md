# AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/6804

``` diff
diff -ruN /tmp/91619-30413/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h
--- /tmp/91619-30413/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h	2019-08-19 19:25:41.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h	2019-08-06 20:58:33.000000000 -0400
@@ -12,14 +12,14 @@
     ASAuthorizationAppleIDButtonTypeContinue,
 
     ASAuthorizationAppleIDButtonTypeDefault = ASAuthorizationAppleIDButtonTypeSignIn,
-} NS_SWIFT_NAME(ButtonType) API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+} NS_SWIFT_NAME(ASAuthorizationAppleIDButton.ButtonType) API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 
 typedef NS_ENUM(NSInteger, ASAuthorizationAppleIDButtonStyle) {
     ASAuthorizationAppleIDButtonStyleWhite,
     ASAuthorizationAppleIDButtonStyleWhiteOutline,
     ASAuthorizationAppleIDButtonStyleBlack,
-} NS_SWIFT_NAME(ButtonStyle) API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+} NS_SWIFT_NAME(ASAuthorizationAppleIDButton.Style) API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -38,7 +38,7 @@
 
 /*! @abstract Set a custom corner radius to be used by this button.
  */
-@property (nonatomic, assign) IBInspectable CGFloat cornerRadius;
+@property (nonatomic, assign) IBInspectable CGFloat cornerRadius API_UNAVAILABLE(tvos);
 
 @end
 

```