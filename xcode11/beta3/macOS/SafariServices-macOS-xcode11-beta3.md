# SafariServices.framework
https://github.com/xamarin/xamarin-macios/pull/6767

``` diff
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFContentBlockerManager.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFContentBlockerManager.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerManager.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  SFContentBlockerManager.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+#import <SafariServices/SFError.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class SFContentBlockerState;
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFContentBlockerManager : NSObject
+
++ (void)reloadContentBlockerWithIdentifier:(NSString *)identifier completionHandler:(void (^ _Nullable)(NSError * _Nullable error))completionHandler;
++ (void)getStateOfContentBlockerWithIdentifier:(NSString *)identifier completionHandler:(void (^)(SFContentBlockerState * _Nullable state, NSError * _Nullable error))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFContentBlockerState.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFContentBlockerState.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFContentBlockerState.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  SFContentBlockerState.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFContentBlockerState : NSObject
+
+@property (nonatomic, readonly, getter=isEnabled) BOOL enabled;
+
+@end
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFError.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFError.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFError.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  SFError.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+SF_EXTERN NSString * const SFErrorDomain SF_AVAILABLE_MAC_SAFARI(10_0);
+
+typedef NS_ENUM(NSInteger, SFErrorCode) {
+    SFErrorNoExtensionFound = 1,
+    SFErrorNoAttachmentFound = 2,
+    SFErrorLoadingInterrupted = 3,
+} SF_ENUM_AVAILABLE_MAC_SAFARI(10_0);
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFFoundation.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFFoundation.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,91 @@
+//
+//  SFFoundation.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Availability.h>
+
+#ifdef __cplusplus
+#define SF_EXTERN extern "C" __attribute__((visibility ("default")))
+#else
+#define SF_EXTERN extern __attribute__((visibility ("default")))
+#endif
+
+#define SF_AVAILABLE_MAC_SAFARI(_safari) SF_AVAILABLE_MAC_SAFARI_##_safari
+#define SF_CLASS_AVAILABLE_MAC_SAFARI(_safari) SF_CLASS_AVAILABLE_MAC_SAFARI_##_safari
+#define SF_ENUM_AVAILABLE_MAC_SAFARI(_safari) SF_ENUM_AVAILABLE_MAC_SAFARI_##_safari
+#define SF_DEPRECATED_MAC_SAFARI(_safariIntroduced, _safariDeprecated, ...) SF_DEPRECATED_MAC_SAFARI_##_safariIntroduced##_##_safariDeprecated(__VA_ARGS__)
+
+#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101500
+#define SF_AVAILABLE_MAC_SAFARI_13_0 NS_AVAILABLE_MAC(10_15)
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_13_0 NS_CLASS_AVAILABLE_MAC(10_15)
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_13_0 NS_ENUM_AVAILABLE_MAC(10_15)
+#else
+#define SF_AVAILABLE_MAC_SAFARI_13_0 __attribute__((weak_import))
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_13_0 __attribute__((visibility("default"))) __attribute__((weak_import))
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_13_0
+#endif
+
+#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101404
+#define SF_AVAILABLE_MAC_SAFARI_12_1 NS_AVAILABLE_MAC(10_14_4)
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_12_1 NS_CLASS_AVAILABLE_MAC(10_14_4)
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_12_1 NS_ENUM_AVAILABLE_MAC(10_14_4)
+#else
+#define SF_AVAILABLE_MAC_SAFARI_12_1 __attribute__((weak_import))
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_12_1 __attribute__((visibility("default"))) __attribute__((weak_import))
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_12_1
+#endif
+
+#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101400
+#define SF_AVAILABLE_MAC_SAFARI_12_0 NS_AVAILABLE_MAC(10_14)
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_12_0 NS_CLASS_AVAILABLE_MAC(10_14)
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_12_0 NS_ENUM_AVAILABLE_MAC(10_14)
+#else
+#define SF_AVAILABLE_MAC_SAFARI_12_0 __attribute__((weak_import))
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_12_0 __attribute__((visibility("default"))) __attribute__((weak_import))
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_12_0
+#endif
+
+#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101304
+#define SF_AVAILABLE_MAC_SAFARI_11_1 NS_AVAILABLE_MAC(10_13_4)
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_11_1 NS_CLASS_AVAILABLE_MAC(10_13_4)
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_11_1 NS_ENUM_AVAILABLE_MAC(10_13_4)
+#else
+#define SF_AVAILABLE_MAC_SAFARI_11_1 __attribute__((weak_import))
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_11_1 __attribute__((visibility("default"))) __attribute__((weak_import))
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_11_1
+#endif
+
+#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101300
+#define SF_DEPRECATED_MAC_SAFARI_10_0_11_0(_message) NS_DEPRECATED_MAC(10_12, 10_13, _message)
+#define SF_AVAILABLE_MAC_SAFARI_11_0 NS_AVAILABLE_MAC(10_13)
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_11_0 NS_CLASS_AVAILABLE_MAC(10_13)
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_11_0 NS_ENUM_AVAILABLE_MAC(10_13)
+#else
+#define SF_DEPRECATED_MAC_SAFARI_10_0_11_0(_message)
+#define SF_AVAILABLE_MAC_SAFARI_11_0 __attribute__((weak_import))
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_11_0 __attribute__((visibility("default"))) __attribute__((weak_import))
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_11_0
+#endif
+
+#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101204
+#define SF_AVAILABLE_MAC_SAFARI_10_1 NS_AVAILABLE_MAC(10_12_4)
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_10_1 NS_CLASS_AVAILABLE_MAC(10_12_4)
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_10_1 NS_ENUM_AVAILABLE_MAC(10_12_4)
+#else
+#define SF_AVAILABLE_MAC_SAFARI_10_1 __attribute__((weak_import))
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_10_1 __attribute__((visibility("default"))) __attribute__((weak_import))
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_10_1
+#endif
+
+#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101200
+#define SF_AVAILABLE_MAC_SAFARI_10_0 NS_AVAILABLE_MAC(10_12)
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_10_0 NS_CLASS_AVAILABLE_MAC(10_12)
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_10_0 NS_ENUM_AVAILABLE_MAC(10_12)
+#else
+#define SF_AVAILABLE_MAC_SAFARI_10_0 __attribute__((weak_import))
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_10_0 __attribute__((visibility("default"))) __attribute__((weak_import))
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_10_0
+#endif
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariApplication.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariApplication.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h	2019-06-27 23:15:52.000000000 -0400
@@ -0,0 +1,50 @@
+//
+//  SFSafariApplication.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class NSRunningApplication;
+@class SFSafariWindow;
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFSafariApplication : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// Calls the completion handler with the active browser window.
++ (void)getActiveWindowWithCompletionHandler:(void (^)(SFSafariWindow * _Nullable activeWindow))completionHandler;
+
+/// Calls the completion handler with all currently open windows ordered front to back.
++ (void)getAllWindowsWithCompletionHandler:(void (^)(NSArray<SFSafariWindow *> *windows))completionHandler SF_AVAILABLE_MAC_SAFARI(12_1);
+
+/// Opens a new window with a tab containing the URL to pass in.
++ (void)openWindowWithURL:(NSURL *)url completionHandler:(void (^ _Nullable)(SFSafariWindow * _Nullable window))completionHandler;
+
+/// This will cause -validateToolbarItemInWindow:completionHandler: to be called on all windows, to let the extension update enabled states or badges of its toolbar items.
++ (void)setToolbarItemsNeedUpdate;
+
+/// Gets an NSRunningApplication instance with information about the app that this extension is connected to.
++ (void)getHostApplicationWithCompletionHandler:(void (^)(NSRunningApplication *hostApplication))completionHandler SF_AVAILABLE_MAC_SAFARI(11_0);
+
+/// Opens Safari Extensions preferences and selects extension with the identifier.
++ (void)showPreferencesForExtensionWithIdentifier:(NSString *)identifier completionHandler:(void (^ _Nullable)(NSError * _Nullable error))completionHandler NS_EXTENSION_UNAVAILABLE("Not available to extensions");
+
+// Dispatches a message to the Safari Extension with the given identifier.
++ (void)dispatchMessageWithName:(NSString *)messageName toExtensionWithIdentifier:(NSString *)identifier userInfo:(nullable NSDictionary<NSString *, id> *)userInfo completionHandler:(void (^ _Nullable)(NSError * _Nullable error))completionHandler NS_EXTENSION_UNAVAILABLE("Not available to extensions") SF_AVAILABLE_MAC_SAFARI(10_1);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtension.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtension.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtension.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtension.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,29 @@
+//
+//  SFSafariExtension.h
+//  SafariServices
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(12_1)
+@interface SFSafariExtension : NSObject
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// Calls the completion handler with the base URI of the extension.
++ (void)getBaseURIWithCompletionHandler:(void (^)(NSURL * _Nullable baseURI))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtensionHandler.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionHandler.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtensionHandler.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionHandler.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  SFSafariExtensionHandler.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+#import <SafariServices/SFFoundation.h>
+#import <SafariServices/SFSafariExtensionHandling.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFSafariExtensionHandler : NSObject <NSExtensionRequestHandling, SFSafariExtensionHandling>
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtensionHandling.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionHandling.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtensionHandling.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionHandling.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,62 @@
+//
+//  SFSafariExtensionHandling.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+#import <SafariServices/SFFoundation.h>
+
+@class SFSafariExtensionViewController;
+@class SFSafariPage;
+@class SFSafariWindow;
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol SFSafariExtensionHandling <NSObject>
+
+@optional
+/// This is called when a content script from an extension dispatches a message to the app extension.
+- (void)messageReceivedWithName:(NSString *)messageName fromPage:(SFSafariPage *)page userInfo:(nullable NSDictionary<NSString *, id> *)userInfo;
+
+/// This is called when the extension's containing app dispatches a message to the app extension.
+- (void)messageReceivedFromContainingAppWithName:(NSString *)messageName userInfo:(nullable NSDictionary<NSString *, id> *)userInfo SF_AVAILABLE_MAC_SAFARI(10_1);
+
+/// This is called when the extension's toolbar item is clicked.
+- (void)toolbarItemClickedInWindow:(SFSafariWindow *)window;
+
+/// This is called when Safari's state changed in some way that would require the extension's toolbar item to be validated again.
+- (void)validateToolbarItemInWindow:(SFSafariWindow *)window validationHandler:(void (^)(BOOL enabled, NSString *badgeText))validationHandler;
+
+/// This is called when one of the extension's context menu items is selected.
+- (void)contextMenuItemSelectedWithCommand:(NSString *)command inPage:(SFSafariPage *)page userInfo:(nullable NSDictionary<NSString *, id> *)userInfo;
+
+/// This is called before context menu is shown, and provides a way to validate individual context menu items.
+- (void)validateContextMenuItemWithCommand:(NSString *)command inPage:(SFSafariPage *)page userInfo:(nullable NSDictionary<NSString *, id> *)userInfo validationHandler:(void (^)(BOOL shouldHide, NSString * _Nullable text))validationHandler SF_AVAILABLE_MAC_SAFARI(10_1);
+
+/// This is called when the extension's popover is about to be opened.
+- (void)popoverWillShowInWindow:(SFSafariWindow *)window;
+
+/// This is called after the extension's popover is closed.
+- (void)popoverDidCloseInWindow:(SFSafariWindow *)window;
+
+/// Returns the extension popover's view controller.
+- (SFSafariExtensionViewController *)popoverViewController;
+
+/// This is called when Safari is about to load a page that the extension has stated it wants to add additional headers for.
+- (void)additionalRequestHeadersForURL:(NSURL *)url completionHandler:(void (^)(NSDictionary<NSString *, NSString *> * _Nullable))completionHandler SF_AVAILABLE_MAC_SAFARI(11_1);
+
+/// This is called when a content blocker associated with this Safari App Extension performs a blocking action.
+- (void)contentBlockerWithIdentifier:(NSString *)contentBlockerIdentifier blockedResourcesWithURLs:(NSArray<NSURL *> *)urls onPage:(SFSafariPage *)page SF_AVAILABLE_MAC_SAFARI(13_0);
+
+/// This is called when a page in Safari navigates to a URL. The URL will be nil when the extension doesn't have access to it.
+- (void)page:(SFSafariPage *)page willNavigateToURL:(nullable NSURL *)url SF_AVAILABLE_MAC_SAFARI(13_0);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtensionManager.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionManager.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtensionManager.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionManager.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  SFSafariExtensionManager.h
+//  Safari
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class SFSafariExtensionState;
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFSafariExtensionManager : NSObject
+
++ (void)getStateOfSafariExtensionWithIdentifier:(NSString *)identifier completionHandler:(void (^)(SFSafariExtensionState * _Nullable state, NSError * _Nullable error))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtensionState.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionState.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtensionState.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionState.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  SFSafariExtensionState.h
+//  Safari
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFSafariExtensionState : NSObject
+
+@property (nonatomic, readonly, getter=isEnabled) BOOL enabled;
+
+@end
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtensionViewController.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionViewController.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariExtensionViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionViewController.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  SFSafariExtensionViewController.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <AppKit/NSViewController.h>
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFSafariExtensionViewController : NSViewController
+
+- (void)dismissPopover SF_AVAILABLE_MAC_SAFARI(12_1);
+
+@end
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariPage.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariPage.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariPage.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariPage.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,44 @@
+//
+//  SFSafariPage.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class SFSafariPageProperties;
+@class SFSafariTab;
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFSafariPage : NSObject <NSCopying, NSSecureCoding>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// Dispatches a message to the content script injected in this page.
+- (void)dispatchMessageToScriptWithName:(NSString *)messageName userInfo:(nullable NSDictionary<NSString *, id> *)userInfo;
+
+/// Reloads the page.
+- (void)reload;
+
+/// This calls the completion handler with the properties of the page.
+- (void)getPagePropertiesWithCompletionHandler:(void (^)(SFSafariPageProperties * _Nullable properties))completionHandler;
+
+/// This calls the completion handler with the tab containing this page. This will return a non-nil tab for any pages being preloaded by Safari.
+- (void)getContainingTabWithCompletionHandler:(void (^)(SFSafariTab *tab))completionHandler SF_AVAILABLE_MAC_SAFARI(12_1);
+
+/// Gets a screenshot of the currently visible area of the page.
+- (void)getScreenshotOfVisibleAreaWithCompletionHandler:(void (^)(NSImage * _Nullable image))completionHandler SF_AVAILABLE_MAC_SAFARI(12_1);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariPageProperties.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariPageProperties.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariPageProperties.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariPageProperties.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  SFSafariPageProperties.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFSafariPageProperties : NSObject
+
+@property (nonatomic, readonly, nullable) NSURL *url;
+@property (nonatomic, copy, readonly, nullable) NSString *title;
+@property (nonatomic, readonly) BOOL usesPrivateBrowsing;
+@property (nonatomic, readonly, getter=isActive) BOOL active;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariTab.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariTab.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariTab.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariTab.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,47 @@
+//
+//  SFSafariTab.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class SFSafariPage;
+@class SFSafariWindow;
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFSafariTab : NSObject <NSCopying, NSSecureCoding>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// This calls the completion handler passing the active page in the tab.
+- (void)getActivePageWithCompletionHandler:(void (^)(SFSafariPage * _Nullable activePage))completionHandler;
+
+/// This calls the completion handler passing all the pages in the tab. This includes the active page and any pages being preloaded by Safari.
+- (void)getPagesWithCompletionHandler:(void (^)(NSArray <SFSafariPage *> * _Nullable pages))completionHandler;
+
+/// This calls completion handler with the window containing this tab. If the tab is pinned, the window is nil.
+- (void)getContainingWindowWithCompletionHandler:(void (^)(SFSafariWindow * _Nullable window))completionHandler SF_AVAILABLE_MAC_SAFARI(12_1);
+
+/// Activates this tab in the window it belongs to.
+- (void)activateWithCompletionHandler:(void (^ _Nullable)(void))completionHandler;
+
+/// Navigates this tab to the given URL. The extension doesn't need permission to access the URL to navigate to it.
+- (void)navigateToURL:(NSURL *)url SF_AVAILABLE_MAC_SAFARI(12_1);
+
+/// Closes this tab. If this is the last tab in its window, the window is also closed.
+- (void)close SF_AVAILABLE_MAC_SAFARI(12_1);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariToolbarItem.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariToolbarItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,44 @@
+//
+//  SFSafariToolbarItem.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFSafariToolbarItem : NSObject <NSCopying, NSSecureCoding>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// Sets the enabled state and the badge text for the toolbar item. The badge text is visible even when the toolbar item is disabled.
+- (void)setEnabled:(BOOL)enabled withBadgeText:(nullable NSString *)badgeText SF_DEPRECATED_MAC_SAFARI(10_0, 11_0, "use -setEnabled: and -setBadgeText:");
+
+/// Sets the enabled state for the toolbar item.
+- (void)setEnabled:(BOOL)enabled SF_AVAILABLE_MAC_SAFARI(10_1);
+
+/// Sets the badge text for the toolbar item. The badge text is visible even when the toolbar item is disabled. Setting the text to nil will clear the badge.
+- (void)setBadgeText:(nullable NSString *)badgeText SF_AVAILABLE_MAC_SAFARI(10_1);
+
+/// Sets the image for the toolbar item. Setting the image to nil will set the default image.
+- (void)setImage:(nullable NSImage *)image SF_AVAILABLE_MAC_SAFARI(10_1);
+
+/// Sets the label for the toolbar button. Setting the label to nil will set the default label.
+- (void)setLabel:(nullable NSString *)label SF_AVAILABLE_MAC_SAFARI(11_0);
+
+/// Shows the popover associated with this toolbar button.
+- (void)showPopover SF_AVAILABLE_MAC_SAFARI(12_1);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSafariWindow.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariWindow.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSafariWindow.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariWindow.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,44 @@
+//
+//  SFSafariWindow.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+
+#if __OBJC2__
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class SFSafariTab;
+@class SFSafariToolbarItem;
+
+SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
+@interface SFSafariWindow : NSObject <NSCopying, NSSecureCoding>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// Calls the completion handler with the active tab in the window.
+- (void)getActiveTabWithCompletionHandler:(void (^)(SFSafariTab * _Nullable activeTab))completionHandler;
+
+/// Calls the completion handler with all of the tabs in this window ordered left to right.
+- (void)getAllTabsWithCompletionHandler:(void (^)(NSArray<SFSafariTab *> *tabs))completionHandler SF_AVAILABLE_MAC_SAFARI(12_1);
+
+/// This will open a tab at the end of the tab list. The completion handler is called when the tab has been opened.
+- (void)openTabWithURL:(NSURL *)url makeActiveIfPossible:(BOOL)activateTab completionHandler:(void (^ _Nullable)(SFSafariTab * _Nullable tab))completionHandler;
+
+/// Gets the extension’s toolbar item in this window.
+- (void)getToolbarItemWithCompletionHandler:(void (^)(SFSafariToolbarItem * _Nullable toolbarItem))completionHandler;
+
+/// Closes this window.
+- (void)close SF_AVAILABLE_MAC_SAFARI(12_1);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC2__
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFSwiftOverlaySupport.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSwiftOverlaySupport.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFSwiftOverlaySupport.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSwiftOverlaySupport.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,33 @@
+//
+//  SFSwiftOverlaySupport.h
+//  SafariServices
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+// This header exists solely for use by the Swift overlay.
+// Do not import this header or rely on it. It might not be present in a future version of the SDK.
+
+#pragma once
+
+#import <Foundation/Foundation.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+typedef NS_ENUM(NSInteger, SFSafariServicesVersion) {
+    SFSafariServicesVersion10_0,
+    SFSafariServicesVersion10_1,
+    SFSafariServicesVersion11_0,
+    SFSafariServicesVersion12_0,
+    SFSafariServicesVersion12_1,
+    SFSafariServicesVersion13_0,
+};
+
+extern void* _SFSafariServicesAvailable __attribute__((visibility("default"))) __attribute__((weak_import)) __attribute__((availability(swift, unavailable)));
+extern SFSafariServicesVersion _SFSafariServicesVersion __attribute__((visibility("default"))) __attribute__((weak_import)) __attribute__((availability(swift, unavailable)));
+
+#ifdef __cplusplus
+}
+#endif
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SFUniversalLink.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFUniversalLink.h
--- /tmp/95550-21666SafariServices.framework/Headers/SFUniversalLink.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFUniversalLink.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,37 @@
+//
+//  SFUniversalLink.h
+//  SafariServices
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFFoundation.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// This class represents a universal link available on the current system.
+/// Universal links can be opened in a browser or directly in an application.
+///
+/// @warning The use of this class requires an entitlement.
+NS_CLASS_AVAILABLE_MAC(10_15)
+@interface SFUniversalLink : NSObject
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// Initialize the receiver with a web URL that may or may not be a universal link.
+- (nullable instancetype)initWithWebpageURL:(NSURL *)url;
+
+/// The URL passed when initializing the receiver.
+@property (readonly) NSURL *webpageURL;
+
+/// The file URL to the application that can handle this universal link.
+@property (readonly) NSURL *applicationURL;
+
+/// Whether or not this universal link is enabled. If it is enabled, the URL
+/// will open in the application instead of the browser. Set this property when
+/// the user indicates they wish to enable or disable this universal link.
+@property (getter=isEnabled) BOOL enabled;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/95550-21666SafariServices.framework/Headers/SafariServices.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h
--- /tmp/95550-21666SafariServices.framework/Headers/SafariServices.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h	2019-06-27 23:15:53.000000000 -0400
@@ -0,0 +1,24 @@
+//
+//  SafariServices.h
+//  SafariServices
+//
+//  Copyright (c) 2016 Apple Inc. All rights reserved.
+//
+
+#import <SafariServices/SFContentBlockerManager.h>
+#import <SafariServices/SFContentBlockerState.h>
+#import <SafariServices/SFError.h>
+#import <SafariServices/SFFoundation.h>
+#import <SafariServices/SFSafariApplication.h>
+#import <SafariServices/SFSafariExtension.h>
+#import <SafariServices/SFSafariExtensionHandler.h>
+#import <SafariServices/SFSafariExtensionHandling.h>
+#import <SafariServices/SFSafariExtensionManager.h>
+#import <SafariServices/SFSafariExtensionState.h>
+#import <SafariServices/SFSafariExtensionViewController.h>
+#import <SafariServices/SFSafariPage.h>
+#import <SafariServices/SFSafariPageProperties.h>
+#import <SafariServices/SFSafariTab.h>
+#import <SafariServices/SFSafariToolbarItem.h>
+#import <SafariServices/SFSafariWindow.h>
+#import <SafariServices/SFUniversalLink.h>

```