# FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/6759

``` diff
diff -ruN /tmp/59035-583/FileProvider.framework/Headers/NSFileProviderActions.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h
--- /tmp/59035-583/FileProvider.framework/Headers/NSFileProviderActions.h	2019-06-17 14:07:00.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h	2019-06-14 04:55:44.000000000 -0400
@@ -11,6 +11,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString *NSFileProviderExtensionActionIdentifier NS_EXTENSIBLE_STRING_ENUM;
+
 /**
  This category encapsulates common user-driven actions on FileProvider's items.
  */
@@ -249,6 +251,16 @@
 - (void)setFavoriteRank:(nullable NSNumber *)favoriteRank
       forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
       completionHandler:(void (^)(NSFileProviderItem _Nullable favoriteItem, NSError * _Nullable error))completionHandler API_DEPRECATED("itemChanged:baseVersion:changedFields:contents:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+
+/**
+ Perform a custom action identified by `actionIdentifier`, on items identified by
+ `itemIdentifiers`.
+
+ Custom actions are defined in the File Provider Extension's Info.plist.
+ */
+- (NSProgress *)performActionWithIdentifier:(NSFileProviderExtensionActionIdentifier)actionIdentifier onItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(performAction(with:onItemsWithIdentifiers:completionHandler:)) API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/59035-583/FileProvider.framework/Headers/NSFileProviderSearchQuery.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h
--- /tmp/59035-583/FileProvider.framework/Headers/NSFileProviderSearchQuery.h	2019-06-17 14:07:00.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h	2019-06-14 04:57:18.000000000 -0400
@@ -65,12 +65,4 @@
 
 @end
 
-@interface NSFileProviderSearchQuery (Deprecated)
-
-// <rdar://problem/50372998> Remove deprecated methods from NSFileProviderSearchQuery.h
-@property (nonatomic, copy, readonly, nullable) NSString *searchString API_DEPRECATED("Feature removed", macos(10.15, 10.15), ios(13.0, 13.0));
-@property (nonatomic, copy, readonly, nullable) NSString *content API_DEPRECATED("Feature removed", macos(10.15, 10.15), ios(13.0, 13.0));
-
-@end
-
 NS_ASSUME_NONNULL_END

```