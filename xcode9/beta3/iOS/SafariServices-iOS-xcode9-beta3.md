#SafariServices.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFAuthenticationSession.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFAuthenticationSession.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFAuthenticationSession.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFAuthenticationSession.h	2017-07-05 23:07:17.000000000 -0400
@@ -0,0 +1,73 @@
+//
+//  SFAuthenticationSession.h
+//  SafariServices
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <SafariServices/SFFoundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @enum SFAuthenticationError
+ @abstract Error code of the NSError object passed in by SFAuthenticationCompletionHandler.
+ @constant SFAuthenticationErrorCanceledLogin The user has canceled login by cancelling the alert asking for permission to log in to this app, or by dismissing the view controller for loading the authentication webpage.
+ */
+typedef NS_ENUM(NSInteger, SFAuthenticationError) {
+    SFAuthenticationErrorCanceledLogin = 1,
+} API_AVAILABLE(ios(11.0));
+
+SF_EXTERN NSString * const SFAuthenticationErrorDomain API_AVAILABLE(ios(11.0));
+
+typedef void (^SFAuthenticationCompletionHandler)(NSURL *_Nullable callbackURL, NSError *_Nullable error) NS_SWIFT_NAME(SFAuthenticationSession.CompletionHandler);
+
+/*!
+ @class SFAuthenticationSession
+ An SFAuthenticationSession object can be used to authenticate a user with a web service, even if the web service is run by a third party.
+ SFAuthenticationSession puts the user in control of whether they want to use their existing logged-in session from Safari. The
+ app provides a URL that points to the authentication webpage. The page will be loaded in a secure view controller. From the
+ webpage, the user can authenticate herself and grant access to the app. On completion, the service will send a callback URL with
+ an authentication token, and this URL will be passed to the app by SFAuthenticationCompletionHandler.
+
+ The callback URL usually has a custom URL scheme. For the app to receive the callback URL, it needs to either register the
+ custom URL scheme in its Info.plist, or set the scheme to callbackURLScheme argument in the initializer.
+
+ If the user has already logged into the web service in Safari or other apps via SFAuthenticationSession, it is possible to
+ share the existing login information. An alert will be presented to get the user's consent for sharing their existing login
+ information. If the user cancels the alert, the session will be canceled, and the completion handler will be called with
+ the error code SFAuthenticationErrorCanceledLogin.
+
+ If the user taps Cancel when showing the login webpage for the web service, the session will be canceled, and the completion handler
+ will be called with the error code SFAuthenticationErrorCanceledLogin.
+
+ The app can cancel the session by calling -[SFAuthenticationSession cancel]. This will also dismiss the view controller that
+ is showing the web service's login page.
+ */
+SF_EXTERN API_AVAILABLE(ios(11.0))
+@interface SFAuthenticationSession : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @abstract Returns a SFAuthenticationSession object.
+ @param URL the initial URL pointing to the authentication webpage. Only supports URLs with http:// or https:// schemes.
+ @param callbackURLScheme the custom URL scheme that the app expects in the callback URL.
+ @param completionHandler the completion handler which is called when the session is completed successfully or canceled by user.
+ */
+- (instancetype)initWithURL:(NSURL *)URL callbackURLScheme:(nullable NSString *)callbackURLScheme completionHandler:(SFAuthenticationCompletionHandler)completionHandler;
+
+/*! @abstract Starts the SFAuthenticationSession instance after it is instantiated.
+ @discussion start can only be called once for an SFAuthenticationSession instance. This also means calling start on a
+ canceled session will fail.
+ @result Returns YES if the session starts successfully.
+ */
+- (BOOL)start;
+
+/*! @abstract Cancel an SFAuthenticationSession. If the view controller is already presented to load the webpage for authentication,
+ it will be dismissed. Calling cancel on an already canceled session will have no effect.
+  */
+- (void)cancel;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h	2017-06-16 00:52:37.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h	2017-07-05 23:07:17.000000000 -0400
@@ -21,8 +21,7 @@
 
 /*!
  @class SFSafariViewController
- A view controller for displaying web content in a Safari-like interface with some of Safari’s features. The
- web content in SFSafariViewController shares cookie and website data with web content opened in Safari.
+ A view controller for displaying web content in a Safari-like interface with some of Safari’s features.
  */
 SF_EXTERN API_AVAILABLE(ios(9.0))
 @interface SFSafariViewController : UIViewController
@@ -44,7 +43,7 @@
     @param entersReaderIfAvailable indicates if the Safari Reader version of content should be shown automatically
     when Safari Reader is available on a web page.
  */
-- (instancetype)initWithURL:(NSURL *)URL entersReaderIfAvailable:(BOOL)entersReaderIfAvailable API_DEPRECATED_WITH_REPLACEMENT("-initWithURL:configuration:", ios(9.0, 11.0));
+- (instancetype)initWithURL:(NSURL *)URL entersReaderIfAvailable:(BOOL)entersReaderIfAvailable NS_DESIGNATED_INITIALIZER API_DEPRECATED_WITH_REPLACEMENT("-initWithURL:configuration:", ios(9.0, 11.0));
 
 /*! @abstract Returns a view controller that loads a URL.
     @param URL the initial URL to navigate to. Only supports initial URLs with http:// or https:// schemes.
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.apinotes /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.apinotes
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.apinotes	2017-06-16 00:57:04.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.apinotes	2017-07-05 23:07:17.000000000 -0400
@@ -5,6 +5,8 @@
   NSErrorDomain: SFErrorDomain
 - Name: SSReadingListErrorCode
   NSErrorDomain: SSReadingListErrorDomain
+- Name: SFAuthenticationError
+  NSErrorDomain: SFAuthenticationErrorDomain
 SwiftVersions:
 - Version: 3
   Classes:
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h	2017-06-16 00:57:04.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h	2017-07-05 23:07:17.000000000 -0400
@@ -5,6 +5,7 @@
 //  Copyright (c) 2013 Apple Inc. All rights reserved.
 //
 
+#import <SafariServices/SFAuthenticationSession.h>
 #import <SafariServices/SFContentBlockerManager.h>
 #import <SafariServices/SFContentBlockerState.h>
 #import <SafariServices/SFError.h>

```