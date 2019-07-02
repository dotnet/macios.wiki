#CoreSpotlight.framework

``` diff
diff -ruN /tmp/92554-22398/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h
--- /tmp/92554-22398/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h	2019-07-02 15:16:00.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h	2019-06-28 09:40:53.000000000 -0400
@@ -10,12 +10,12 @@
 NS_ASSUME_NONNULL_BEGIN
 
 //Well-known mailbox identifiers
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxInbox API_AVAILABLE(macos(10.11), ios(9.0));
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxDrafts API_AVAILABLE(macos(10.11), ios(9.0));
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxSent API_AVAILABLE(macos(10.11), ios(9.0));
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxJunk API_AVAILABLE(macos(10.11), ios(9.0));
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxTrash API_AVAILABLE(macos(10.11), ios(9.0));
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxArchive API_AVAILABLE(macos(10.11), ios(9.0));
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxInbox NS_AVAILABLE(10_11, 9_0);
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxDrafts NS_AVAILABLE(10_11, 9_0);
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxSent NS_AVAILABLE(10_11, 9_0);
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxJunk NS_AVAILABLE(10_11, 9_0);
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxTrash NS_AVAILABLE(10_11, 9_0);
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxArchive NS_AVAILABLE(10_11, 9_0);
 
 @interface CSSearchableItemAttributeSet (CSMessaging)
 

```