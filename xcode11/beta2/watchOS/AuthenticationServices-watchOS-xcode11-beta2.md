# AuthenticationServices.framework
https://github.com/xamarin/xamarin-macios/pull/6408

``` diff
diff -ruN /tmp/69492-3935/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h
--- /tmp/69492-3935/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h	2019-06-17 14:08:15.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASAuthorizationAppleIDButton.h	2019-06-14 02:39:50.000000000 -0400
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
 
diff -ruN /tmp/69492-3935/AuthenticationServices.framework/Headers/AuthenticationServices.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.h
--- /tmp/69492-3935/AuthenticationServices.framework/Headers/AuthenticationServices.h	2019-06-17 14:08:15.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/AuthenticationServices.h	2019-06-14 02:40:15.000000000 -0400
@@ -38,6 +38,6 @@
 #import <AuthenticationServices/ASCredentialProviderViewController.h>
 #endif
 
-#if !TARGET_OS_OSX && !TARGET_OS_WATCH
+#if !TARGET_OS_WATCH
 #import <AuthenticationServices/ASAuthorizationAppleIDButton.h>
 #endif

```