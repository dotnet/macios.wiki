#Contacts.framework
https://github.com/xamarin/xamarin-macios/pull/20860

``` diff
diff -ruN /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactStore.h /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactStore.h
--- /Applications/Xcode_15.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactStore.h	2024-04-13 15:32:08
+++ /Applications/Xcode_16.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactStore.h	2024-05-30 04:45:23
@@ -42,7 +42,9 @@
     /*! The user explicitly denied access to contact data for the application. */
     CNAuthorizationStatusDenied,
     /*! The application is authorized to access contact data. */
-    CNAuthorizationStatusAuthorized
+    CNAuthorizationStatusAuthorized,
+    /*! This application is authorized to access some contact data. */
+    CNAuthorizationStatusLimited NS_ENUM_AVAILABLE_IOS(18_0),
 } NS_ENUM_AVAILABLE(10_11, 9_0);
 
 

```