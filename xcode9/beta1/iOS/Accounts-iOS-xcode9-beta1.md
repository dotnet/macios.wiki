#Accounts.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accounts.framework/Headers/ACAccountType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accounts.framework/Headers/ACAccountType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accounts.framework/Headers/ACAccountType.h	2016-09-23 20:33:08.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accounts.framework/Headers/ACAccountType.h	2017-05-20 02:03:41.000000000 -0400
@@ -9,27 +9,27 @@
 #import <Accounts/AccountsDefines.h>
 
 // The identifiers for supported system account types are listed here:
-ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierTwitter NS_AVAILABLE(NA, 5_0);
-ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierFacebook NS_AVAILABLE(NA, 6_0);
-ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierSinaWeibo NS_AVAILABLE(NA, 6_0);
-ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierTencentWeibo NS_AVAILABLE(NA, 7_0);
-ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierLinkedIn NS_AVAILABLE(NA, NA);
+ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierTwitter NS_DEPRECATED(NA, 10_13, 5_0, 11_0, "Use Twitter SDK instead");
+ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierFacebook NS_DEPRECATED(NA, 10_13, 6_0, 11_0, "Use Facebook SDK instead");
+ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierSinaWeibo NS_DEPRECATED(NA, 10_13, 6_0, 11_0, "Use Sina Weibo SDK instead");
+ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierTencentWeibo NS_DEPRECATED(NA, 10_13, 7_0, 11_0, "Use Tencent Weibo SDK instead");
+ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierLinkedIn NS_DEPRECATED(NA, 10_13, NA, NA, "Use LinkedIn SDK instead");
 
 // Options dictionary keys for Facebook access, for use with [ACAccountStore requestAccessToAccountsWithType:options:completion:]
-ACCOUNTS_EXTERN NSString * const ACFacebookAppIdKey NS_AVAILABLE(NA, 6_0);            // Your Facebook App ID, as it appears on the Facebook website.
-ACCOUNTS_EXTERN NSString * const ACFacebookPermissionsKey NS_AVAILABLE(NA, 6_0);      // An array of of the permissions you're requesting.
-ACCOUNTS_EXTERN NSString * const ACFacebookAudienceKey NS_AVAILABLE(NA, 6_0);         // Only required when posting permissions are requested.
+ACCOUNTS_EXTERN NSString * const ACFacebookAppIdKey NS_DEPRECATED(NA, 10_13, 6_0, 11_0, "Use Facebook SDK instead");            // Your Facebook App ID, as it appears on the Facebook website.
+ACCOUNTS_EXTERN NSString * const ACFacebookPermissionsKey NS_DEPRECATED(NA, 10_13, 6_0, 11_0, "Use Facebook SDK instead");      // An array of of the permissions you're requesting.
+ACCOUNTS_EXTERN NSString * const ACFacebookAudienceKey NS_DEPRECATED(NA, 10_13, 6_0, 11_0, "Use Facebook SDK instead");         // Only required when posting permissions are requested.
 
 // Options dictionary values for Facebook access, for use with [ACAccountStore requestAccessToAccountsWithType:options:completion:]
-ACCOUNTS_EXTERN NSString * const ACFacebookAudienceEveryone NS_AVAILABLE(NA, 6_0);    // Posts from your app are visible to everyone.
-ACCOUNTS_EXTERN NSString * const ACFacebookAudienceFriends NS_AVAILABLE(NA, 6_0);     // Posts are visible only to friends.
-ACCOUNTS_EXTERN NSString * const ACFacebookAudienceOnlyMe NS_AVAILABLE(NA, 6_0);      // Posts are visible to the user only.
+ACCOUNTS_EXTERN NSString * const ACFacebookAudienceEveryone NS_DEPRECATED(NA, 10_13, 6_0, 11_0, "Use Facebook SDK instead");    // Posts from your app are visible to everyone.
+ACCOUNTS_EXTERN NSString * const ACFacebookAudienceFriends NS_DEPRECATED(NA, 10_13, 6_0, 11_0, "Use Facebook SDK instead");     // Posts are visible only to friends.
+ACCOUNTS_EXTERN NSString * const ACFacebookAudienceOnlyMe NS_DEPRECATED(NA, 10_13, 6_0, 11_0, "Use Facebook SDK instead");      // Posts are visible to the user only.
 
 // Options dictionary keys for LinkedIn access, for use with [ACAccountStore requestAccessToAccountsWithType:options:completion:]
-ACCOUNTS_EXTERN NSString * const ACLinkedInAppIdKey NS_AVAILABLE(NA, NA);           // Your LinkedIn App ID (or API Key), as it appears on the LinkedIn website.
-ACCOUNTS_EXTERN NSString * const ACLinkedInPermissionsKey NS_AVAILABLE(NA, NA);      // An array of of the LinkedIn permissions you're requesting.
+ACCOUNTS_EXTERN NSString * const ACLinkedInAppIdKey NS_DEPRECATED(NA, 10_13, NA, NA, "Use LinkedIn SDK instead");           // Your LinkedIn App ID (or API Key), as it appears on the LinkedIn website.
+ACCOUNTS_EXTERN NSString * const ACLinkedInPermissionsKey NS_DEPRECATED(NA, 10_13, NA, NA, "Use LinkedIn SDK instead");      // An array of of the LinkedIn permissions you're requesting.
 
-ACCOUNTS_EXTERN NSString *const ACTencentWeiboAppIdKey NS_AVAILABLE(NA, 7_0); //Tencent App ID
+ACCOUNTS_EXTERN NSString *const ACTencentWeiboAppIdKey NS_DEPRECATED(NA, 10_13, 7_0, 11_0, "Use Tencent Weibo SDK instead"); //Tencent App ID
 
 // Each account has an associated account type, containing information relevant to all the accounts of that type.
 // ACAccountType objects are obtained by using the [ACAccountStore accountTypeWithIdentifier:] method

```