#Accounts.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Accounts.framework/Headers/ACAccountType.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Accounts.framework/Headers/ACAccountType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Accounts.framework/Headers/ACAccountType.h	2016-09-27 22:28:04.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Accounts.framework/Headers/ACAccountType.h	2017-05-20 00:46:20.000000000 -0400
@@ -9,27 +9,27 @@
 #import <Accounts/AccountsDefines.h>
 
 // The identifiers for supported system account types are listed here:
-ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierTwitter NS_AVAILABLE(10_8, 5_0);
-ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierFacebook NS_AVAILABLE(10_8, NA);
-ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierSinaWeibo NS_AVAILABLE(10_8, NA);
-ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierTencentWeibo NS_AVAILABLE(10_9, NA);
-ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierLinkedIn NS_AVAILABLE(10_9, NA);
+ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierTwitter NS_DEPRECATED(10_8, 10_13, 5_0, 11_0, "Use Twitter SDK instead");
+ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierFacebook NS_DEPRECATED(10_8, 10_13, NA, 11_0, "Use Facebook SDK instead");
+ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierSinaWeibo NS_DEPRECATED(10_8, 10_13, NA, 11_0, "Use Sina Weibo SDK instead");
+ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierTencentWeibo NS_DEPRECATED(10_9, 10_13, NA, 11_0, "Use Tencent Weibo SDK instead");
+ACCOUNTS_EXTERN NSString * const ACAccountTypeIdentifierLinkedIn NS_DEPRECATED(10_9, 10_13, NA, NA, "Use LinkedIn SDK instead");
 
 // Options dictionary keys for Facebook access, for use with [ACAccountStore requestAccessToAccountsWithType:options:completion:]
-ACCOUNTS_EXTERN NSString * const ACFacebookAppIdKey NS_AVAILABLE(10_8, NA);            // Your Facebook App ID, as it appears on the Facebook website.
-ACCOUNTS_EXTERN NSString * const ACFacebookPermissionsKey NS_AVAILABLE(10_8, NA);      // An array of of the permissions you're requesting.
-ACCOUNTS_EXTERN NSString * const ACFacebookAudienceKey NS_AVAILABLE(10_8, NA);         // Only required when posting permissions are requested.
+ACCOUNTS_EXTERN NSString * const ACFacebookAppIdKey NS_DEPRECATED(10_8, 10_13, NA, 11_0, "Use Facebook SDK instead");            // Your Facebook App ID, as it appears on the Facebook website.
+ACCOUNTS_EXTERN NSString * const ACFacebookPermissionsKey NS_DEPRECATED(10_8, 10_13, NA, 11_0, "Use Facebook SDK instead");      // An array of of the permissions you're requesting.
+ACCOUNTS_EXTERN NSString * const ACFacebookAudienceKey NS_DEPRECATED(10_8, 10_13, NA, 11_0, "Use Facebook SDK instead");         // Only required when posting permissions are requested.
 
 // Options dictionary values for Facebook access, for use with [ACAccountStore requestAccessToAccountsWithType:options:completion:]
-ACCOUNTS_EXTERN NSString * const ACFacebookAudienceEveryone NS_AVAILABLE(10_8, NA);    // Posts from your app are visible to everyone.
-ACCOUNTS_EXTERN NSString * const ACFacebookAudienceFriends NS_AVAILABLE(10_8, NA);     // Posts are visible only to friends.
-ACCOUNTS_EXTERN NSString * const ACFacebookAudienceOnlyMe NS_AVAILABLE(10_8, NA);      // Posts are visible to the user only.
+ACCOUNTS_EXTERN NSString * const ACFacebookAudienceEveryone NS_DEPRECATED(10_8, 10_13, NA, 11_0, "Use Facebook SDK instead");    // Posts from your app are visible to everyone.
+ACCOUNTS_EXTERN NSString * const ACFacebookAudienceFriends NS_DEPRECATED(10_8, 10_13, NA, 11_0, "Use Facebook SDK instead");     // Posts are visible only to friends.
+ACCOUNTS_EXTERN NSString * const ACFacebookAudienceOnlyMe NS_DEPRECATED(10_8, 10_13, NA, 11_0, "Use Facebook SDK instead");      // Posts are visible to the user only.
 
 // Options dictionary keys for LinkedIn access, for use with [ACAccountStore requestAccessToAccountsWithType:options:completion:]
-ACCOUNTS_EXTERN NSString * const ACLinkedInAppIdKey NS_AVAILABLE(10_9, NA);           // Your LinkedIn App ID (or API Key), as it appears on the LinkedIn website.
-ACCOUNTS_EXTERN NSString * const ACLinkedInPermissionsKey NS_AVAILABLE(10_9, NA);      // An array of of the LinkedIn permissions you're requesting.
+ACCOUNTS_EXTERN NSString * const ACLinkedInAppIdKey NS_DEPRECATED(10_9, 10_13, NA, NA, "Use LinkedIn SDK instead");           // Your LinkedIn App ID (or API Key), as it appears on the LinkedIn website.
+ACCOUNTS_EXTERN NSString * const ACLinkedInPermissionsKey NS_DEPRECATED(10_9, 10_13, NA, NA, "Use LinkedIn SDK instead");      // An array of of the LinkedIn permissions you're requesting.
 
-ACCOUNTS_EXTERN NSString *const ACTencentWeiboAppIdKey NS_AVAILABLE(10_9, NA); //Tencent App ID
+ACCOUNTS_EXTERN NSString *const ACTencentWeiboAppIdKey NS_DEPRECATED(10_9, 10_13, NA, 11_0, "Use Tencent Weibo SDK instead"); //Tencent App ID
 
 // Each account has an associated account type, containing information relevant to all the accounts of that type.
 // ACAccountType objects are obtained by using the [ACAccountStore accountTypeWithIdentifier:] method

```