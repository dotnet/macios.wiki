#SafariServices.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2016-10-06 23:21:56.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2017-05-20 00:46:19.000000000 -0400
@@ -16,6 +16,29 @@
 #define SF_AVAILABLE_MAC_SAFARI(_safari) SF_AVAILABLE_MAC_SAFARI_##_safari
 #define SF_CLASS_AVAILABLE_MAC_SAFARI(_safari) SF_CLASS_AVAILABLE_MAC_SAFARI_##_safari
 #define SF_ENUM_AVAILABLE_MAC_SAFARI(_safari) SF_ENUM_AVAILABLE_MAC_SAFARI_##_safari
+#define SF_DEPRECATED_MAC_SAFARI(_safariIntroduced, _safariDeprecated, ...) SF_DEPRECATED_MAC_SAFARI_##_safariIntroduced##_##_safariDeprecated(__VA_ARGS__)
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
 
 #if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101200
 #define SF_AVAILABLE_MAC_SAFARI_10_0 NS_AVAILABLE_MAC(10_12)
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h	2017-03-03 23:00:44.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h	2017-05-20 00:46:19.000000000 -0400
@@ -34,7 +34,7 @@
 + (void)showPreferencesForExtensionWithIdentifier:(NSString *)identifier completionHandler:(void (^ _Nullable)(NSError * _Nullable error))completionHandler NS_EXTENSION_UNAVAILABLE("Not available to extensions");
 
 // Dispatches a message to the Safari Extension with the given identifier.
-+ (void)dispatchMessageWithName:(NSString *)messageName toExtensionWithIdentifier:(NSString *)identifier userInfo:(nullable NSDictionary<NSString *, id> *)userInfo completionHandler:(void (^ _Nullable)(NSError * _Nullable error))completionHandler NS_EXTENSION_UNAVAILABLE("Not available to extensions");
++ (void)dispatchMessageWithName:(NSString *)messageName toExtensionWithIdentifier:(NSString *)identifier userInfo:(nullable NSDictionary<NSString *, id> *)userInfo completionHandler:(void (^ _Nullable)(NSError * _Nullable error))completionHandler NS_EXTENSION_UNAVAILABLE("Not available to extensions") SF_AVAILABLE_MAC_SAFARI(10_1);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionHandling.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionHandling.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionHandling.h	2017-03-03 23:00:44.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariExtensionHandling.h	2017-05-20 00:46:19.000000000 -0400
@@ -23,7 +23,7 @@
 - (void)messageReceivedWithName:(NSString *)messageName fromPage:(SFSafariPage *)page userInfo:(nullable NSDictionary<NSString *, id> *)userInfo;
 
 /// This is called when the extension's containing app dispatches a message to the app extension.
-- (void)messageReceivedFromContainingAppWithName:(NSString *)messageName userInfo:(nullable NSDictionary<NSString *, id> *)userInfo;
+- (void)messageReceivedFromContainingAppWithName:(NSString *)messageName userInfo:(nullable NSDictionary<NSString *, id> *)userInfo SF_AVAILABLE_MAC_SAFARI(10_1);
 
 /// This is called when the extension's toolbar item is clicked.
 - (void)toolbarItemClickedInWindow:(SFSafariWindow *)window;
@@ -35,7 +35,7 @@
 - (void)contextMenuItemSelectedWithCommand:(NSString *)command inPage:(SFSafariPage *)page userInfo:(nullable NSDictionary<NSString *, id> *)userInfo;
 
 /// This is called before context menu is shown, and provides a way to validate individual context menu items.
-- (void)validateContextMenuItemWithCommand:(NSString *)command inPage:(SFSafariPage *)page userInfo:(nullable NSDictionary<NSString *, id> *)userInfo validationHandler:(void (^)(BOOL shouldHide, NSString * _Nullable text))validationHandler;
+- (void)validateContextMenuItemWithCommand:(NSString *)command inPage:(SFSafariPage *)page userInfo:(nullable NSDictionary<NSString *, id> *)userInfo validationHandler:(void (^)(BOOL shouldHide, NSString * _Nullable text))validationHandler SF_AVAILABLE_MAC_SAFARI(10_1);
 
 /// This is called when the extension's popover is about to be opened.
 - (void)popoverWillShowInWindow:(SFSafariWindow *)window;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h	2017-03-03 23:00:44.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariToolbarItem.h	2017-05-20 00:46:19.000000000 -0400
@@ -20,16 +20,19 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 /// Sets the enabled state and the badge text for the toolbar item. The badge text is visible even when the toolbar item is disabled.
-- (void)setEnabled:(BOOL)enabled withBadgeText:(nullable NSString *)badgeText;
+- (void)setEnabled:(BOOL)enabled withBadgeText:(nullable NSString *)badgeText SF_DEPRECATED_MAC_SAFARI(10_0, 11_0, "use -setEnabled: and -setBadgeText:");
 
 /// Sets the enabled state for the toolbar item.
-- (void)setEnabled:(BOOL)enabled;
+- (void)setEnabled:(BOOL)enabled SF_AVAILABLE_MAC_SAFARI(10_1);
 
 /// Sets the badge text for the toolbar item. The badge text is visible even when the toolbar item is disabled. Setting the text to nil will clear the badge.
-- (void)setBadgeText:(nullable NSString *)badgeText;
+- (void)setBadgeText:(nullable NSString *)badgeText SF_AVAILABLE_MAC_SAFARI(10_1);
 
 /// Sets the image for the toolbar item. Setting the image to nil will set the default image.
-- (void)setImage:(nullable NSImage *)image;
+- (void)setImage:(nullable NSImage *)image SF_AVAILABLE_MAC_SAFARI(10_1);
+
+/// Sets the label for the toolbar button. Setting the label to nil will set the default label.
+- (void)setLabel:(nullable NSString *)label SF_AVAILABLE_MAC_SAFARI(11_0);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSwiftOverlaySupport.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSwiftOverlaySupport.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSwiftOverlaySupport.h	2017-03-03 23:00:44.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSwiftOverlaySupport.h	2017-05-20 00:46:19.000000000 -0400
@@ -18,7 +18,8 @@
 
 typedef NS_ENUM(NSInteger, SFSafariServicesVersion) {
     SFSafariServicesVersion10_0,
-    SFSafariServicesVersion10_1
+    SFSafariServicesVersion10_1,
+    SFSafariServicesVersion11_0,
 };
 
 extern void* _SFSafariServicesAvailable __attribute__((visibility("default"))) __attribute__((weak_import)) __attribute__((availability(swift, unavailable)));

```