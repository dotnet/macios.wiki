#CoreSpotlight.framework

``` diff
diff -ruN /tmp/64254-22290/CoreSpotlight.framework/Headers/CSSearchableIndex.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableIndex.h
--- /tmp/64254-22290/CoreSpotlight.framework/Headers/CSSearchableIndex.h	2019-06-05 16:03:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableIndex.h	2019-06-01 13:40:08.000000000 -0700
@@ -53,7 +53,7 @@
 
 // Call this method on the index to remove any items from the index with the given domain identifiers.
 // The delete is recursive so if domain identifiers are of the form <account-id>.<mailbox-id>, for example,
-// calling delete with <account-id> will delte all the searchable items with that account and any mailbox.
+// calling delete with <account-id> will delete all the searchable items with that account and any mailbox.
 - (void)deleteSearchableItemsWithDomainIdentifiers:(NSArray<NSString *> *)domainIdentifiers completionHandler:(void (^ __nullable)(NSError * __nullable error))completionHandler;
 
 // Call this method to delete all searchable items from the index.
@@ -114,7 +114,6 @@
 - (void)searchableIndexDidThrottle:(CSSearchableIndex *)searchableIndex;
 - (void)searchableIndexDidFinishThrottle:(CSSearchableIndex *)searchableIndex;
 
-
 // The developer may provided a NSData representation if type was specified in providerDataTypeIdentifiers property.
 - (nullable NSData *)dataForSearchableIndex:(CSSearchableIndex *)searchableIndex itemIdentifier:(NSString *)itemIdentifier typeIdentifier:(NSString *)typeIdentifier error:(out NSError ** __nullable)outError CS_AVAILABLE(10_13, 11_0) CS_TVOS_UNAVAILABLE;
 
diff -ruN /tmp/64254-22290/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h
--- /tmp/64254-22290/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h	2019-06-05 16:03:06.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreSpotlight.framework/Headers/CSSearchableItemAttributeSet_Messaging.h	2019-06-01 22:38:13.000000000 -0700
@@ -10,12 +10,12 @@
 NS_ASSUME_NONNULL_BEGIN
 
 //Well-known mailbox identifiers
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxInbox API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxDrafts API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxSent API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxJunk API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxTrash API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-CORESPOTLIGHT_EXPORT NSString * const CSMailboxArchive API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxInbox NS_AVAILABLE(10_11, 9_0);
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxDrafts NS_AVAILABLE(10_11, 9_0);
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxSent NS_AVAILABLE(10_11, 9_0);
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxJunk NS_AVAILABLE(10_11, 9_0);
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxTrash NS_AVAILABLE(10_11, 9_0);
+CORESPOTLIGHT_EXPORT NSString * const CSMailboxArchive NS_AVAILABLE(10_11, 9_0);
 
 @interface CSSearchableItemAttributeSet (CSMessaging)
 

```