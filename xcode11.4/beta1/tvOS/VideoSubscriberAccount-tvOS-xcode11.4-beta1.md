#VideoSubscriberAccount.framework

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscription.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscription.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscription.h	2019-11-04 22:54:33.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VSSubscription.h	2020-02-03 00:53:15.000000000 -0500
@@ -18,7 +18,7 @@
 /// Describes the level of access to content.
 typedef NS_ENUM(NSInteger, VSSubscriptionAccessLevel)
 {
-    VSSubscriptionAccessLevelUnknown,/// The default access level.
+    VSSubscriptionAccessLevelUnknown, /// The default access level. Setting a subscription with this level will raise an exception.
     VSSubscriptionAccessLevelFreeWithAccount, /// The customer has access to content that is offered for free to users with a valid account.  This value corresponds content in your availability feed with the "account" offering type.
     VSSubscriptionAccessLevelPaid, /// The customer also has access to content that is offered as part of a paid subscription.  The value corresponds content in your availability feed with the "subscription" offering type.
 }

```