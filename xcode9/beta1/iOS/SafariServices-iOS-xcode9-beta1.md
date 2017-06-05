#SafariServices.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h	2016-09-25 11:22:24.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h	2017-05-27 00:50:26.000000000 -0400
@@ -5,28 +5,27 @@
 //  Copyright © 2015 Apple Inc. All rights reserved.
 //
 
-#import <SafariServices/SFFoundation.h>
-
 #import <Foundation/Foundation.h>
 #import <SafariServices/SFError.h>
+#import <SafariServices/SFFoundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class SFContentBlockerState;
 
-SF_EXTERN NSString * const SFContentBlockerErrorDomain NS_DEPRECATED_IOS(9_0, 10_0, "Please use SFErrorDomain.");
+SF_EXTERN NSString * const SFContentBlockerErrorDomain API_DEPRECATED_WITH_REPLACEMENT("SFErrorDomain", ios(9.0, 10.0));
 
 typedef NS_ENUM(NSInteger, SFContentBlockerErrorCode) {
-    SFContentBlockerNoExtensionFound NS_ENUM_DEPRECATED_IOS(9_0, 10_0, "Please use SFErrorNoExtensionFound.") = SFErrorNoExtensionFound,
-    SFContentBlockerNoAttachmentFound NS_ENUM_DEPRECATED_IOS(9_0, 10_0, "Please use SFErrorNoAttachmentFound.") = SFErrorNoAttachmentFound,
-    SFContentBlockerLoadingInterrupted NS_ENUM_DEPRECATED_IOS(9_0, 10_0, "Please use SFErrorLoadingInterrupted.") = SFErrorLoadingInterrupted,
-} NS_ENUM_DEPRECATED_IOS(9_0, 10_0, "Please use SFErrorCode.");
+    SFContentBlockerNoExtensionFound API_DEPRECATED_WITH_REPLACEMENT("SFErrorNoExtensionFound", ios(9.0, 10.0)) = SFErrorNoExtensionFound,
+    SFContentBlockerNoAttachmentFound API_DEPRECATED_WITH_REPLACEMENT("SFErrorNoAttachmentFound", ios(9.0, 10.0)) = SFErrorNoAttachmentFound,
+    SFContentBlockerLoadingInterrupted API_DEPRECATED_WITH_REPLACEMENT("SFErrorLoadingInterrupted", ios(9.0, 10.0)) = SFErrorLoadingInterrupted,
+} API_DEPRECATED_WITH_REPLACEMENT("SFErrorCode", ios(9.0, 10.0));
 
-NS_CLASS_AVAILABLE_IOS(9_0)
+SF_EXTERN API_AVAILABLE(ios(9.0))
 @interface SFContentBlockerManager : NSObject
 
-+ (void)reloadContentBlockerWithIdentifier:(NSString *)identifier completionHandler:(void (^_Nullable)(NSError *_Nullable error))completionHandler;
-+ (void)getStateOfContentBlockerWithIdentifier:(NSString *)identifier completionHandler:(void (^)(SFContentBlockerState *_Nullable state, NSError *_Nullable error))completionHandler NS_AVAILABLE_IOS(10_0);
++ (void)reloadContentBlockerWithIdentifier:(NSString *)identifier completionHandler:(nullable void (^)(NSError *_Nullable error))completionHandler;
++ (void)getStateOfContentBlockerWithIdentifier:(NSString *)identifier completionHandler:(void (^)(SFContentBlockerState *_Nullable state, NSError *_Nullable error))completionHandler API_AVAILABLE(ios(10.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h	2016-09-25 11:22:24.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h	2017-05-27 00:50:26.000000000 -0400
@@ -6,8 +6,9 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <SafariServices/SFFoundation.h>
 
-NS_CLASS_AVAILABLE_IOS(10_0)
+SF_EXTERN API_AVAILABLE(ios(10.0))
 @interface SFContentBlockerState : NSObject
 
 @property (nonatomic, readonly, getter=isEnabled) BOOL enabled;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h	2016-09-25 11:22:24.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h	2017-05-27 00:50:26.000000000 -0400
@@ -5,14 +5,13 @@
 //  Copyright © 2016 Apple Inc. All rights reserved.
 //
 
-#import <SafariServices/SFFoundation.h>
-
 #import <Foundation/Foundation.h>
+#import <SafariServices/SFFoundation.h>
 
-SF_EXTERN NSString * const SFErrorDomain NS_AVAILABLE_IOS(10_0);
+SF_EXTERN NSString * const SFErrorDomain API_AVAILABLE(ios(10.0));
 
 typedef NS_ENUM(NSInteger, SFErrorCode) {
     SFErrorNoExtensionFound = 1,
     SFErrorNoAttachmentFound = 2,
     SFErrorLoadingInterrupted = 3,
-} NS_ENUM_AVAILABLE_IOS(10_0);
+} API_AVAILABLE(ios(10.0));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h	2016-09-25 11:22:24.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewController.h	2017-05-27 00:50:26.000000000 -0400
@@ -10,14 +10,21 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class SFSafariViewControllerConfiguration;
 @protocol SFSafariViewControllerDelegate;
 
+typedef NS_ENUM(NSInteger, SFSafariViewControllerDismissButtonStyle) {
+    SFSafariViewControllerDismissButtonStyleDone,
+    SFSafariViewControllerDismissButtonStyleClose,
+    SFSafariViewControllerDismissButtonStyleCancel,
+} API_AVAILABLE(ios(11.0)) NS_SWIFT_NAME(SFSafariViewController.DismissButtonStyle);
+
 /*!
  @class SFSafariViewController
  A view controller for displaying web content in a Safari-like interface with some of Safari’s features. The
  web content in SFSafariViewController shares cookie and website data with web content opened in Safari.
  */
-NS_CLASS_AVAILABLE_IOS(9_0)
+SF_EXTERN API_AVAILABLE(ios(9.0))
 @interface SFSafariViewController : UIViewController
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -26,10 +33,18 @@
 
 /*! @abstract Returns a view controller that loads a URL.
     @param URL the initial URL to navigate to. Only supports initial URLs with http:// or https:// schemes.
+    @param configuration the configuration for the new view controller.
+    @discussion This is a designated initializer. You can use
+    @link -initWithURL: @/link to initialize an instance with the default configuration. Mutating the configuration after invoking the initializer has no effect on the view controller.
+*/
+- (instancetype)initWithURL:(NSURL *)URL configuration:(SFSafariViewControllerConfiguration *)configuration NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0));
+
+/*! @abstract Returns a view controller that loads a URL.
+    @param URL the initial URL to navigate to. Only supports initial URLs with http:// or https:// schemes.
     @param entersReaderIfAvailable indicates if the Safari Reader version of content should be shown automatically
     when Safari Reader is available on a web page.
  */
-- (instancetype)initWithURL:(NSURL *)URL entersReaderIfAvailable:(BOOL)entersReaderIfAvailable NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithURL:(NSURL *)URL entersReaderIfAvailable:(BOOL)entersReaderIfAvailable API_DEPRECATED_WITH_REPLACEMENT("-initWithURL:configuration:", ios(9.0, 11.0));
 
 /*! @abstract Returns a view controller that loads a URL.
     @param URL the initial URL to navigate to. Only supports initial URLs with http:// or https:// schemes.
@@ -39,21 +54,33 @@
 /*! @abstract The view controller's delegate. */
 @property (nonatomic, weak, nullable) id <SFSafariViewControllerDelegate> delegate;
 
+/*! @abstract A copy of the configuration with which the view controller was
+        initialized. */
+@property (nonatomic, readonly, copy) SFSafariViewControllerConfiguration *configuration API_AVAILABLE(ios(11.0));
+
 /*! @abstract The preferred color to tint the background of the navigation bar and toolbar. If SFSafariViewController is in Private
     Browsing mode or is displaying an anti-phishing warning page, this color will be ignored. Changes made after the view controller
     has been presented will not be reflected.
  */
-@property (nonatomic) UIColor *preferredBarTintColor NS_AVAILABLE_IOS(10_0);
+@property (nonatomic, nullable) UIColor *preferredBarTintColor API_AVAILABLE(ios(10.0));
 
 /*! @abstract The preferred color to tint the control buttons on the navigation bar and toolbar. If SFSafariViewController is in Private
     Browsing mode or is displaying an anti-phishing warning page, this color will be ignored. Changes made after the view controller
     has been presented will not be reflected.
  */
-@property (nonatomic) UIColor *preferredControlTintColor NS_AVAILABLE_IOS(10_0);
+@property (nonatomic, nullable) UIColor *preferredControlTintColor API_AVAILABLE(ios(10.0));
+
+/*! @abstract The style of dismiss button to use in the navigation bar to close SFSafariViewController.
+    The default value is SFSafariViewControllerDismissButtonStyleDone, which makes the button title the localized
+    string "Done". You can use other values such as "Close" to provide consistency with your app. "Cancel" is
+    ideal when using SFSafariViewController to log in to an external service. All values will show a string localized
+    to the user's locale. Changing this property after SFSafariViewController is presented will animate the change.
+ */
+@property (nonatomic) SFSafariViewControllerDismissButtonStyle dismissButtonStyle API_AVAILABLE(ios(11.0));
 
 @end
 
-NS_AVAILABLE_IOS(9_0)
+API_AVAILABLE(ios(9.0))
 @protocol SFSafariViewControllerDelegate <NSObject>
 @optional
 
@@ -64,11 +91,19 @@
  */
 - (NSArray<UIActivity *> *)safariViewController:(SFSafariViewController *)controller activityItemsForURL:(NSURL *)URL title:(nullable NSString *)title;
 
+/*! @abstract Allows you to exclude certain UIActivityTypes from the UIActivityViewController presented when the user taps the action button.
+ @discussion Called when the view controller is about to show a UIActivityViewController after the user taps the action button.
+ @param URL the URL of the current web page.
+ @param title the title of the current web page.
+ @result Returns an array of any UIActivityType that you want to be excluded from the UIActivityViewController.
+ */
+- (NSArray<UIActivityType> *)safariViewController:(SFSafariViewController *)controller excludedActivityTypesForURL:(NSURL *)URL title:(nullable NSString *)title API_AVAILABLE(ios(11.0));
+
 /*! @abstract Delegate callback called when the user taps the Done button. Upon this call, the view controller is dismissed modally. */
 - (void)safariViewControllerDidFinish:(SFSafariViewController *)controller;
 
 /*! @abstract Invoked when the initial URL load is complete.
-    @param success YES if loading completed successfully, NO if loading failed.
+    @param didLoadSuccessfully YES if loading completed successfully, NO if loading failed.
     @discussion This method is invoked when SFSafariViewController completes the loading of the URL that you pass
     to its initializer. It is not invoked for any subsequent page loads in the same SFSafariViewController instance.
  */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewControllerConfiguration.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewControllerConfiguration.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewControllerConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariViewControllerConfiguration.h	2017-05-27 00:50:26.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  SFSafariViewControllerConfiguration.h
+//  SafariServices
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+SF_EXTERN API_AVAILABLE(ios(11.0))
+NS_SWIFT_NAME(SFSafariViewController.Configuration)
+@interface SFSafariViewControllerConfiguration : NSObject <NSCopying>
+
+/*! @abstract Indicates if SFSafariViewController should automatically show the Reader version of web pages. This will only
+    happen when Safari Reader is available on a web page.
+ */
+@property (nonatomic) BOOL entersReaderIfAvailable;
+
+/*! @abstract Indicates if SFSafariViewController should enable collapsing of the navigation bar and hiding of the bottom toolbar
+    when the user scrolls web content.
+    @discussion The default value is YES.
+ */
+@property (nonatomic) BOOL barCollapsingEnabled;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SSReadingList.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SSReadingList.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SSReadingList.h	2016-09-25 11:22:24.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SSReadingList.h	2017-05-27 00:50:26.000000000 -0400
@@ -5,8 +5,8 @@
 //  Copyright (c) 2013 Apple Inc. All rights reserved.
 //
 
-#import <SafariServices/SFFoundation.h>
 #import <Foundation/Foundation.h>
+#import <SafariServices/SFFoundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -14,7 +14,7 @@
     @class SSReadingList
     Provides an interface for adding to a user's Reading List.
 */
-NS_CLASS_AVAILABLE_IOS(7_0)
+SF_EXTERN API_AVAILABLE(ios(7.0))
 @interface SSReadingList : NSObject
 
 /*!
@@ -44,15 +44,15 @@
     @result Returns YES if the item was added, otherwise returns NO and error param is set.
     @discussion Only URLs with http:// or https:// schemes are supported by Reading List.
 */
-- (BOOL)addReadingListItemWithURL:(NSURL *)URL title:(nullable NSString *)title previewText:(nullable NSString *)previewText error:(NSError **)error NS_AVAILABLE_IOS(7_0);
+- (BOOL)addReadingListItemWithURL:(NSURL *)URL title:(nullable NSString *)title previewText:(nullable NSString *)previewText error:(NSError **)error;
 
 @end
 
 // domain for NSError
-SF_EXTERN NSString *const SSReadingListErrorDomain NS_AVAILABLE_IOS(7_0);
+SF_EXTERN NSString * const SSReadingListErrorDomain API_AVAILABLE(ios(7.0));
 
 typedef NS_ENUM(NSInteger, SSReadingListErrorCode) {
     SSReadingListErrorURLSchemeNotAllowed = 1,
-} NS_ENUM_AVAILABLE_IOS(7_0);
+} API_AVAILABLE(ios(7.0));
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.apinotes	2017-05-27 00:50:26.000000000 -0400
@@ -0,0 +1,18 @@
+---
+Name: SafariServices
+Tags:
+- Name: SFErrorCode
+  NSErrorDomain: SFErrorDomain
+- Name: SSReadingListErrorCode
+  NSErrorDomain: SSReadingListErrorDomain
+SwiftVersions:
+- Version: 3
+  Classes:
+  - Name: SFSafariViewController
+    Properties:
+    - Name: preferredBarTintColor
+      PropertyKind: Instance
+      Nullability: N
+    - Name: preferredControlTintColor
+      PropertyKind: Instance
+      Nullability: N
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h	2016-09-25 11:22:24.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h	2017-05-27 00:50:26.000000000 -0400
@@ -10,4 +10,5 @@
 #import <SafariServices/SFError.h>
 #import <SafariServices/SFFoundation.h>
 #import <SafariServices/SFSafariViewController.h>
+#import <SafariServices/SFSafariViewControllerConfiguration.h>
 #import <SafariServices/SSReadingList.h>

```