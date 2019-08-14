# ContactsUI.framework
https://github.com/xamarin/xamarin-macios/pull/6771

``` diff
diff -ruN /tmp/68177-12107/ContactsUI.framework/Headers/UIApplicationShortcutIcon+Contacts.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ContactsUI.framework/Headers/UIApplicationShortcutIcon+Contacts.h
--- /tmp/68177-12107/ContactsUI.framework/Headers/UIApplicationShortcutIcon+Contacts.h	2019-06-05 16:45:02.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ContactsUI.framework/Headers/UIApplicationShortcutIcon+Contacts.h	2019-06-01 13:44:18.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(macos, uikitformac)
 @interface UIApplicationShortcutIcon (ContactsUI)
 
 + (instancetype)iconWithContact:(CNContact *)contact;

```