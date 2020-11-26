#Contacts.framework
https://github.com/xamarin/xamarin-macios/pull/10163

``` diff
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h	2020-09-30 21:19:43.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h	2020-11-10 16:56:00.000000000 -0500
@@ -33,6 +33,7 @@
 
 // Phone number labels
 CONTACTS_EXTERN NSString * const CNLabelPhoneNumberiPhone                NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelPhoneNumberAppleWatch            API_AVAILABLE(macos(11.1), ios(14.3), watchos(7.2));
 CONTACTS_EXTERN NSString * const CNLabelPhoneNumberMobile                NS_AVAILABLE(10_11, 9_0);
 CONTACTS_EXTERN NSString * const CNLabelPhoneNumberMain                  NS_AVAILABLE(10_11, 9_0);
 CONTACTS_EXTERN NSString * const CNLabelPhoneNumberHomeFax               NS_AVAILABLE(10_11, 9_0);

```