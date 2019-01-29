#SafariServices.framework
https://github.com/xamarin/xamarin-macios/pull/5505

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2018-10-03 00:36:21.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2019-01-16 00:56:22.000000000 -0500
@@ -18,6 +18,26 @@
 #define SF_ENUM_AVAILABLE_MAC_SAFARI(_safari) SF_ENUM_AVAILABLE_MAC_SAFARI_##_safari
 #define SF_DEPRECATED_MAC_SAFARI(_safariIntroduced, _safariDeprecated, ...) SF_DEPRECATED_MAC_SAFARI_##_safariIntroduced##_##_safariDeprecated(__VA_ARGS__)
 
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
 #if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101304
 #define SF_AVAILABLE_MAC_SAFARI_11_1 NS_AVAILABLE_MAC(10_13_4)
 #define SF_CLASS_AVAILABLE_MAC_SAFARI_11_1 NS_CLASS_AVAILABLE_MAC(10_13_4)
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h	2018-10-03 00:36:21.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h	2019-01-16 00:56:22.000000000 -0500
@@ -25,6 +25,9 @@
 /// Calls the completion handler with the active browser window.
 + (void)getActiveWindowWithCompletionHandler:(void (^)(SFSafariWindow * _Nullable activeWindow))completionHandler;
 
+/// Calls the completion handler with all currently open windows ordered front to back.
++ (void)getAllWindowsWithCompletionHandler:(void (^)(NSArray<SFSafariWindow *> *windows))completionHandler SF_AVAILABLE_MAC_SAFARI(12_1);
+
 /// Opens a new window with a tab containing the URL to pass in.
 + (void)openWindowWithURL:(NSURL *)url completionHandler:(void (^ _Nullable)(SFSafariWindow * _Nullable window))completionHandler;
 
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtension.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtension.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtension.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtension.h	2019-01-16 00:56:22.000000000 -0500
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
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionViewController.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionViewController.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionViewController.h	2018-10-03 00:36:21.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionViewController.h	2019-01-16 00:56:22.000000000 -0500
@@ -13,6 +13,9 @@
 
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
 @interface SFSafariExtensionViewController : NSViewController
+
+- (void)dismissPopover SF_AVAILABLE_MAC_SAFARI(12_1);
+
 @end
 
 #endif // __OBJC2__
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariPage.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariPage.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariPage.h	2018-10-03 00:36:21.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariPage.h	2019-01-16 00:56:22.000000000 -0500
@@ -14,9 +14,10 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class SFSafariPageProperties;
+@class SFSafariTab;
 
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
-@interface SFSafariPage : NSObject
+@interface SFSafariPage : NSObject <NSSecureCoding>
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
@@ -30,6 +31,12 @@
 /// This calls the completion handler with the properties of the page.
 - (void)getPagePropertiesWithCompletionHandler:(void (^)(SFSafariPageProperties * _Nullable properties))completionHandler;
 
+/// This calls the completion handler with the tab containing this page. This will return a non-nil tab for any pages being preloaded by Safari.
+- (void)getContainingTabWithCompletionHandler:(void (^)(SFSafariTab *tab))completionHandler SF_AVAILABLE_MAC_SAFARI(12_1);
+
+/// Gets a screenshot of the currently visible area of the page.
+- (void)getScreenshotOfVisibleAreaWithCompletionHandler:(void (^)(NSImage * _Nullable image))completionHandler SF_AVAILABLE_MAC_SAFARI(12_1);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariTab.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariTab.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariTab.h	2018-10-03 00:36:21.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariTab.h	2019-01-16 00:56:22.000000000 -0500
@@ -14,9 +14,10 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class SFSafariPage;
+@class SFSafariWindow;
 
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
-@interface SFSafariTab : NSObject
+@interface SFSafariTab : NSObject <NSSecureCoding>
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
@@ -27,9 +28,18 @@
 /// This calls the completion handler passing all the pages in the tab. This includes the active page and any pages being preloaded by Safari.
 - (void)getPagesWithCompletionHandler:(void (^)(NSArray <SFSafariPage *> * _Nullable pages))completionHandler;
 
+/// This calls completion handler with the window containing this tab. If the tab is pinned, the window is nil.
+- (void)getContainingWindowWithCompletionHandler:(void (^)(SFSafariWindow * _Nullable window))completionHandler SF_AVAILABLE_MAC_SAFARI(12_1);
+
 /// Activates this tab in the window it belongs to.
 - (void)activateWithCompletionHandler:(void (^ _Nullable)(void))completionHandler;
 
+/// Navigates this tab to the given URL. The extension doesn't need permission to access the URL to navigate to it.
+- (void)navigateToURL:(NSURL *)url SF_AVAILABLE_MAC_SAFARI(12_1);
+
+/// Closes this tab. If this is the last tab in its window, the window is also closed.
+- (void)close SF_AVAILABLE_MAC_SAFARI(12_1);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h	2018-10-03 00:36:21.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h	2019-01-16 00:56:22.000000000 -0500
@@ -14,7 +14,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
-@interface SFSafariToolbarItem : NSObject
+@interface SFSafariToolbarItem : NSObject <NSSecureCoding>
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
@@ -34,6 +34,9 @@
 /// Sets the label for the toolbar button. Setting the label to nil will set the default label.
 - (void)setLabel:(nullable NSString *)label SF_AVAILABLE_MAC_SAFARI(11_0);
 
+/// Shows the popover associated with this toolbar button.
+- (void)showPopover SF_AVAILABLE_MAC_SAFARI(12_1);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariWindow.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariWindow.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariWindow.h	2018-10-03 00:36:21.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariWindow.h	2019-01-16 00:56:22.000000000 -0500
@@ -17,7 +17,7 @@
 @class SFSafariToolbarItem;
 
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
-@interface SFSafariWindow : NSObject
+@interface SFSafariWindow : NSObject <NSSecureCoding>
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
@@ -25,12 +25,18 @@
 /// Calls the completion handler with the active tab in the window.
 - (void)getActiveTabWithCompletionHandler:(void (^)(SFSafariTab * _Nullable activeTab))completionHandler;
 
+/// Calls the completion handler with all of the tabs in this window ordered left to right.
+- (void)getAllTabsWithCompletionHandler:(void (^)(NSArray<SFSafariTab *> *tabs))completionHandler SF_AVAILABLE_MAC_SAFARI(12_1);
+
 /// This will open a tab at the end of the tab list. The completion handler is called when the tab has been opened.
 - (void)openTabWithURL:(NSURL *)url makeActiveIfPossible:(BOOL)activateTab completionHandler:(void (^ _Nullable)(SFSafariTab * _Nullable tab))completionHandler;
 
 /// Gets the extension’s toolbar item in this window.
 - (void)getToolbarItemWithCompletionHandler:(void (^)(SFSafariToolbarItem * _Nullable toolbarItem))completionHandler;
 
+/// Closes this window.
+- (void)close SF_AVAILABLE_MAC_SAFARI(12_1);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSwiftOverlaySupport.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSwiftOverlaySupport.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSwiftOverlaySupport.h	2018-10-03 00:36:21.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSwiftOverlaySupport.h	2019-01-16 00:56:22.000000000 -0500
@@ -21,6 +21,7 @@
     SFSafariServicesVersion10_1,
     SFSafariServicesVersion11_0,
     SFSafariServicesVersion12_0,
+    SFSafariServicesVersion12_1,
 };
 
 extern void* _SFSafariServicesAvailable __attribute__((visibility("default"))) __attribute__((weak_import)) __attribute__((availability(swift, unavailable)));
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h	2018-10-03 00:36:21.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SafariServices.h	2019-01-16 00:56:22.000000000 -0500
@@ -10,6 +10,7 @@
 #import <SafariServices/SFError.h>
 #import <SafariServices/SFFoundation.h>
 #import <SafariServices/SFSafariApplication.h>
+#import <SafariServices/SFSafariExtension.h>
 #import <SafariServices/SFSafariExtensionHandler.h>
 #import <SafariServices/SFSafariExtensionHandling.h>
 #import <SafariServices/SFSafariExtensionManager.h>

```