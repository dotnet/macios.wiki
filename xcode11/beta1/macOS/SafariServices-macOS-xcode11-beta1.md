# SafariServices.framework
https://github.com/xamarin/xamarin-macios/pull/6767

``` diff
diff -ruN /tmp/70810-24984/SafariServices.framework/Headers/SFSafariExtensionHandling.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionHandling.h
--- /tmp/70810-24984/SafariServices.framework/Headers/SFSafariExtensionHandling.h	2019-06-05 16:45:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionHandling.h	2019-05-23 22:28:16.000000000 -0700
@@ -49,6 +49,12 @@
 /// This is called when Safari is about to load a page that the extension has stated it wants to add additional headers for.
 - (void)additionalRequestHeadersForURL:(NSURL *)url completionHandler:(void (^)(NSDictionary<NSString *, NSString *> * _Nullable))completionHandler SF_AVAILABLE_MAC_SAFARI(11_1);
 
+/// This is called when a content blocker associated with this Safari App Extension performs a blocking action.
+- (void)contentBlockerWithIdentifier:(NSString *)contentBlockerIdentifier blockedResourcesWithURLs:(NSArray<NSURL *> *)urls onPage:(SFSafariPage *)page SF_AVAILABLE_MAC_SAFARI(13_0);
+
+/// This is called when a page in Safari navigates to a URL. The URL will be nil when the extension doesn't have access to it.
+- (void)page:(SFSafariPage *)page willNavigateToURL:(nullable NSURL *)url SF_AVAILABLE_MAC_SAFARI(13_0);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/SafariServices.framework/Headers/SFSafariPage.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariPage.h
--- /tmp/70810-24984/SafariServices.framework/Headers/SFSafariPage.h	2019-06-05 16:45:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariPage.h	2019-05-23 22:28:16.000000000 -0700
@@ -17,7 +17,7 @@
 @class SFSafariTab;
 
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
-@interface SFSafariPage : NSObject <NSSecureCoding>
+@interface SFSafariPage : NSObject <NSCopying, NSSecureCoding>
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /tmp/70810-24984/SafariServices.framework/Headers/SFSafariTab.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariTab.h
--- /tmp/70810-24984/SafariServices.framework/Headers/SFSafariTab.h	2019-06-05 16:45:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariTab.h	2019-05-23 22:28:16.000000000 -0700
@@ -17,7 +17,7 @@
 @class SFSafariWindow;
 
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
-@interface SFSafariTab : NSObject <NSSecureCoding>
+@interface SFSafariTab : NSObject <NSCopying, NSSecureCoding>
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /tmp/70810-24984/SafariServices.framework/Headers/SFSafariToolbarItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h
--- /tmp/70810-24984/SafariServices.framework/Headers/SFSafariToolbarItem.h	2019-06-05 16:45:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h	2019-05-23 22:28:16.000000000 -0700
@@ -14,7 +14,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
-@interface SFSafariToolbarItem : NSObject <NSSecureCoding>
+@interface SFSafariToolbarItem : NSObject <NSCopying, NSSecureCoding>
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /tmp/70810-24984/SafariServices.framework/Headers/SFSafariWindow.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariWindow.h
--- /tmp/70810-24984/SafariServices.framework/Headers/SFSafariWindow.h	2019-06-05 16:45:15.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariWindow.h	2019-05-23 22:28:16.000000000 -0700
@@ -17,7 +17,7 @@
 @class SFSafariToolbarItem;
 
 SF_CLASS_AVAILABLE_MAC_SAFARI(10_0)
-@interface SFSafariWindow : NSObject <NSSecureCoding>
+@interface SFSafariWindow : NSObject <NSCopying, NSSecureCoding>
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;

```