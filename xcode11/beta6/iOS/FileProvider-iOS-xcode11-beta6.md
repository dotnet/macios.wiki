#FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/6801

``` diff
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderActions.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderActions.h	2019-08-19 19:25:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h	2019-08-06 20:58:12.000000000 -0400
@@ -81,7 +81,7 @@
  */
 - (void)importDocumentAtURL:(NSURL *)fileURL
      toParentItemIdentifier:(NSFileProviderItemIdentifier)parentItemIdentifier
-          completionHandler:(void (^)(NSFileProviderItem _Nullable importedDocumentItem, NSError * _Nullable error))completionHandler API_DEPRECATED("createItem:fields:contents:options:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+          completionHandler:(void (^)(NSFileProviderItem _Nullable importedDocumentItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Create a directory.
@@ -103,7 +103,7 @@
  */
 - (void)createDirectoryWithName:(NSString *)directoryName
          inParentItemIdentifier:(NSFileProviderItemIdentifier)parentItemIdentifier
-              completionHandler:(void (^)(NSFileProviderItem _Nullable createdDirectoryItem, NSError * _Nullable error))completionHandler API_DEPRECATED("createItem:fields:contents:options:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+              completionHandler:(void (^)(NSFileProviderItem _Nullable createdDirectoryItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 
 /**
@@ -122,7 +122,7 @@
  */
 - (void)renameItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                           toName:(NSString *)itemName
-               completionHandler:(void (^)(NSFileProviderItem _Nullable renamedItem, NSError * _Nullable error))completionHandler API_DEPRECATED("itemChanged:baseVersion:changedFields:contents:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+               completionHandler:(void (^)(NSFileProviderItem _Nullable renamedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Move an item to a new directory.
@@ -139,7 +139,7 @@
 - (void)reparentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
         toParentItemWithIdentifier:(NSFileProviderItemIdentifier)parentItemIdentifier
                            newName:(nullable NSString *)newName
-                 completionHandler:(void (^)(NSFileProviderItem _Nullable reparentedItem, NSError * _Nullable error))completionHandler API_DEPRECATED("itemChanged:baseVersion:changedFields:contents:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+                 completionHandler:(void (^)(NSFileProviderItem _Nullable reparentedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Move an item to the trash.
@@ -162,7 +162,7 @@
  NSFileProviderItemCapabilitiesAllowsTrashing.
  */
 - (void)trashItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-              completionHandler:(void (^)(NSFileProviderItem _Nullable trashedItem, NSError * _Nullable error))completionHandler API_DEPRECATED("itemChanged:baseVersion:changedFields:contents:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+              completionHandler:(void (^)(NSFileProviderItem _Nullable trashedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Move an item out of the trash.
@@ -180,7 +180,7 @@
  */
 - (void)untrashItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
            toParentItemIdentifier:(nullable NSFileProviderItemIdentifier)parentItemIdentifier
-                completionHandler:(void (^)(NSFileProviderItem _Nullable untrashedItem, NSError * _Nullable error))completionHandler API_DEPRECATED("itemChanged:baseVersion:changedFields:contents:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+                completionHandler:(void (^)(NSFileProviderItem _Nullable untrashedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Delete an item forever.
@@ -193,7 +193,7 @@
  NSFileProviderItemCapabilitiesAllowsDeleting.
  */
 - (void)deleteItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-               completionHandler:(void (^)(NSError * _Nullable error))completionHandler API_DEPRECATED("deleteItemWithIdentifier:baseVersion:options:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+               completionHandler:(void (^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Mark an item as recently used, or clear its lastUsedDate if nil.
@@ -211,7 +211,7 @@
  */
 - (void)setLastUsedDate:(nullable NSDate *)lastUsedDate
       forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-      completionHandler:(void (^)(NSFileProviderItem _Nullable recentlyUsedItem, NSError * _Nullable error))completionHandler API_DEPRECATED("itemChanged:baseVersion:changedFields:contents:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+      completionHandler:(void (^)(NSFileProviderItem _Nullable recentlyUsedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Tag an item, or untag it if tagData is nil.
@@ -231,7 +231,7 @@
  */
 - (void)setTagData:(nullable NSData *)tagData
  forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
- completionHandler:(void (^)(NSFileProviderItem _Nullable taggedItem, NSError * _Nullable error))completionHandler API_DEPRECATED("itemChanged:baseVersion:changedFields:contents:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+ completionHandler:(void (^)(NSFileProviderItem _Nullable taggedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Mark a directory as favorite (or no longer favorite if favoriteRank is nil.)
@@ -250,7 +250,7 @@
  */
 - (void)setFavoriteRank:(nullable NSNumber *)favoriteRank
       forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-      completionHandler:(void (^)(NSFileProviderItem _Nullable favoriteItem, NSError * _Nullable error))completionHandler API_DEPRECATED("itemChanged:baseVersion:changedFields:contents:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+      completionHandler:(void (^)(NSFileProviderItem _Nullable favoriteItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 
 /**
@@ -259,7 +259,7 @@
 
  Custom actions are defined in the File Provider Extension's Info.plist.
  */
-- (NSProgress *)performActionWithIdentifier:(NSFileProviderExtensionActionIdentifier)actionIdentifier onItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(performAction(with:onItemsWithIdentifiers:completionHandler:)) API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+- (NSProgress *)performActionWithIdentifier:(NSFileProviderExtensionActionIdentifier)actionIdentifier onItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(performAction(with:onItemsWithIdentifiers:completionHandler:)) API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderDomain.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderDomain.h	2019-08-19 19:25:38.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2019-08-06 20:58:12.000000000 -0400
@@ -75,7 +75,7 @@
  The disconnected state can be modified on an existing domain by recreating a domain
  with the same identifier, then passing it to addDomain.
  */
-@property (readwrite, getter=isDisconnected) BOOL disconnected API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+@property (readwrite, getter=isDisconnected) BOOL disconnected API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderEnumerating.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2019-08-19 19:25:38.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2019-07-28 21:31:27.000000000 -0400
@@ -171,19 +171,6 @@
 
 - (void)currentSyncAnchorWithCompletionHandler:(void(^)(_Nullable NSFileProviderSyncAnchor currentAnchor))completionHandler;
 
-
-#if TARGET_OS_OSX
-/**
- Notify that the window that is presenting this enumerator has become frontmost.
-
- This method will only be called if the enumerator was instantiated to subscribe to
- live updates for a single document, as described under enumeratorForContainerItemIdentifier:error:
- below. The extension must have been granted access to presence information; see
- NSFileProviderExtension -requestPresenceAuthorization.
- */
-- (void)didPresentEnumeratorInWindow:(CGWindowID)window frontmost:(BOOL)frontmost API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios, watchos, tvos) NS_SWIFT_NAME(didPresent(in:frontmost:));
-#endif
-
 @end
 
 @interface NSFileProviderExtension (NSFileProviderEnumeration)
@@ -236,7 +223,7 @@
  If returning nil, you must set the error out parameter.
  */
 - (nullable id<NSFileProviderEnumerator>)enumeratorForSearchQuery:(NSFileProviderSearchQuery *)searchQuery
-                                                            error:(NSError **)error API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+                                                            error:(NSError **)error API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderError.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderError.h	2019-08-19 19:25:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2019-08-06 20:58:12.000000000 -0400
@@ -14,7 +14,7 @@
 FOUNDATION_EXPORT NSErrorDomain const NSFileProviderErrorDomain API_AVAILABLE(ios(11.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
 
 FOUNDATION_EXPORT NSString * const NSFileProviderErrorCollidingItemKey API_DEPRECATED("NSFileProviderErrorItemKey", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
-FOUNDATION_EXPORT NSString * const NSFileProviderErrorItemKey API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+FOUNDATION_EXPORT NSString * const NSFileProviderErrorItemKey API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 FOUNDATION_EXPORT NSString * const NSFileProviderErrorNonExistentItemIdentifierKey API_AVAILABLE(ios(11.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
 
 typedef NS_ERROR_ENUM(NSFileProviderErrorDomain, NSFileProviderErrorCode) {
@@ -52,18 +52,18 @@
      \note Please use -[NSError (NSFileProviderError) fileProviderErrorForOutOfDateItem:] to build an error with this code.
      \see -[NSError (NSFileProviderError) fileProviderErrorForOutOfDateItem:]
      */
-    NSFileProviderErrorVersionOutOfDate API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos) = -1006,
+    NSFileProviderErrorVersionOutOfDate API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios) = -1006,
 
     /** We're trying to non-recursively delete a non-empty directory
      */
-    NSFileProviderErrorDirectoryNotEmpty API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos) = -1007,
+    NSFileProviderErrorDirectoryNotEmpty API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios) = -1007,
 
 } API_AVAILABLE(ios(11.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
 
 @interface NSError (NSFileProviderError)
 + (instancetype)fileProviderErrorForCollisionWithItem:(NSFileProviderItem)existingItem API_AVAILABLE(ios(11.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
 + (instancetype)fileProviderErrorForNonExistentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier API_AVAILABLE(ios(11.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
-+ (instancetype)fileProviderErrorForOutOfDateItem:(NSFileProviderItem)updatedVersion NS_SWIFT_NAME(fileProviderErrorForOutOfDateItem(_:)) API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
++ (instancetype)fileProviderErrorForOutOfDateItem:(NSFileProviderItem)updatedVersion NS_SWIFT_NAME(fileProviderErrorForOutOfDateItem(_:)) API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderExtension.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderExtension.h	2019-08-19 19:25:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h	2019-07-28 21:31:27.000000000 -0400
@@ -29,7 +29,7 @@
     NSFileProviderItemFieldFlags = 1 << 8,
     NSFileProviderItemFieldTrashed = 1 << 9,
     NSFileProviderItemFieldExtendedAttributes = 1 << 10
-} API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+} API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 API_AVAILABLE(ios(8.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos)
 @interface NSFileProviderExtension : NSObject
@@ -54,7 +54,7 @@
  */
 - (NSProgress *)fetchContentsForItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                                            version:(nullable NSFileProviderItemVersion *)requestedVersion
-                                 completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler  NS_SWIFT_NAME(fetchContents(for:version:completionHandler:)) API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+                                 completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler  NS_SWIFT_NAME(fetchContents(for:version:completionHandler:)) API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 /**
  Update a previously provided item to a new version.
@@ -71,7 +71,7 @@
                                    existingVersion:(NSFileProviderItemVersion *)existingVersion
                                  completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler
 NS_SWIFT_NAME(fetchContents(for:version:usingExistingContentsAt:existingVersion:completionHandler:))
-API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 /**
  Informs the provider that an item or its metadata have changed. More than one
@@ -92,7 +92,7 @@
         baseVersion:(NSFileProviderItemVersion *)version
       changedFields:(NSFileProviderItemField)changedFields
            contents:(nullable NSURL *)newContents
-  completionHandler:(void(^)(NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+  completionHandler:(void(^)(NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
@@ -101,24 +101,30 @@
  */
 typedef NS_OPTIONS(NSUInteger, NSFileProviderCreateItemOptions) {
     /**
-     The imported item is issued from a disk scan following a state reset.
+     The imported item may already exists.
 
-     The imported item was found on disk after the synchronisation state was
+     This can happen because:
+
+     1. The imported item was found on disk after the synchronisation state was
      lost, for example following the restoration of a backup, or the migration
      to a new device.
 
+     2. Two directories are merged together. Each child resulting of the merge
+     may be recreated with the .mayAlreadyExists option. This allows the
+     extension to recursively merge directories.
+
      The Extension should assess whether the item could actually be a disk
      representation of an already existing item.
 
-     Since this happens only in case we have to reimport all the existing item
-     from disk, it is advised that the assessment method avoids computational
-     intensive tasks, such as checksumming the item.
+     Since this can happens when the system has to reimport all the existing
+     item from disk, it is advised that the assessment method avoids
+     computational intensive tasks, such as checksumming the item.
 
      When all the items pending reimport have been processed, the system
      will call -[NSFileProviderExtension importDidFinishWithCompletionHandler:].
      */
     NSFileProviderCreateItemOptionsItemMayAlreadyExist = 1 << 0,
-};
+} API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @interface NSFileProviderExtension (CreateItem)
 
@@ -193,7 +199,7 @@
                           options:(NSFileProviderCreateItemOptions)options
                 completionHandler:(void (^)(NSFileProviderItem _Nullable createdItem, NSError * _Nullable error))completionHandler
     NS_SWIFT_NAME(createItem(basedOn:fields:contents:options:completionHandler:))
-    API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+    API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
@@ -202,7 +208,7 @@
  */
 typedef NS_OPTIONS(NSUInteger, NSFileProviderDeleteItemOptions) {
     NSFileProviderDeleteItemOptionsRecursive = 1 << 0
-} API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+} API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @interface NSFileProviderExtension (DeleteItem)
 
@@ -228,7 +234,7 @@
 - (void)deleteItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                      baseVersion:(NSFileProviderItemVersion *)version
                          options:(NSFileProviderDeleteItemOptions)options
-               completionHandler:(void (^)(NSError * _Nullable))completionHandler API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+               completionHandler:(void (^)(NSError * _Nullable))completionHandler API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
@@ -249,7 +255,7 @@
  is called.
  */
 - (void)importDidFinishWithCompletionHandler:(void (^)(void))completionHandler
-API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
@@ -298,7 +304,7 @@
  the path returned by documentStorageURL.
  */
 - (nullable NSURL *)URLForItemWithPersistentIdentifier:(NSFileProviderItemIdentifier)identifier API_DEPRECATED("No longer called", ios(8.0, 13.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
-- (nullable NSFileProviderItemIdentifier)persistentIdentifierForItemAtURL:(NSURL *)url API_DEPRECATED("No longer called", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+- (nullable NSFileProviderItemIdentifier)persistentIdentifierForItemAtURL:(NSURL *)url API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  This method is called when a placeholder URL should be provided for the item at
@@ -309,13 +315,13 @@
  +[NSFileProviderManager placeholderURLForURL:], then call the completion
  handler.
  */
-- (void)providePlaceholderAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler API_DEPRECATED("No longer called", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+- (void)providePlaceholderAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Should ensure that the actual file is in the position returned by
  URLForItemWithPersistentIdentifier:, then call the completion handler.
  */
-- (void)startProvidingItemAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(startProvidingItem(at:completionHandler:)) API_DEPRECATED("fetchContentsForItemWithIdentifier:version:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+- (void)startProvidingItemAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(startProvidingItem(at:completionHandler:)) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Called after the last claim to the file has been released. At this point, it is
@@ -324,13 +330,13 @@
  Care should be taken that the corresponding placeholder file stays behind after
  the content file has been deleted.
  */
-- (void)stopProvidingItemAtURL:(NSURL *)url NS_SWIFT_NAME(stopProvidingItem(at:)) API_DEPRECATED("No longer called", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+- (void)stopProvidingItemAtURL:(NSURL *)url NS_SWIFT_NAME(stopProvidingItem(at:)) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  Called at some point after the file has changed; the provider may then trigger
  an upload.
  */
-- (void)itemChangedAtURL:(NSURL *)url API_DEPRECATED("itemChanged:baseVersion:changedFields:contents:completionHandler:", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+- (void)itemChangedAtURL:(NSURL *)url API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 @end
 
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderItem.h	2019-08-19 19:25:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2019-08-06 20:56:20.000000000 -0400
@@ -55,7 +55,7 @@
  */
 typedef NSData *NSFileProviderVersionData NS_TYPED_EXTENSIBLE_ENUM;
 
-API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos)
+API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios)
 @interface NSFileProviderItemVersion : NSObject
 
 /**
@@ -192,7 +192,7 @@
  The flags of the item. Flags define on-disk properties of the item but are
  also taken into account by the UI to determine item actions.
  */
-@property (nonatomic, readonly, strong, nullable) id <NSFileProviderItemFlags> flags API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+@property (nonatomic, readonly, strong, nullable) id <NSFileProviderItemFlags> flags API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @property (nonatomic, readonly, copy, nullable) NSNumber *documentSize;
 @property (nonatomic, readonly, copy, nullable) NSNumber *childItemCount;
@@ -232,7 +232,7 @@
  will be communicated under NSFileProviderItemFieldContents.  Remote changes to
  the resource fork should bump itemVersion.contentVersion.
  */
-@property (nonatomic, readonly, strong, nullable) NSDictionary <NSString *, NSData *> *extendedAttributes API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+@property (nonatomic, readonly, strong, nullable) NSDictionary <NSString *, NSData *> *extendedAttributes API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 
 /*
@@ -321,7 +321,7 @@
  the discretion of the file provider extension.
  */
 @property (nonatomic, readonly, getter=isExcludedFromSync) BOOL excludedFromSync
-    API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+    API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @property (nonatomic, readonly, getter=isMostRecentVersionDownloaded) BOOL mostRecentVersionDownloaded;
 
@@ -348,7 +348,7 @@
 /**
  The version is used to track which version of an item has been modified when informing a provider about changes. It is also used to invalidate the thumbnail cache.
  */
-@property (nonatomic, strong, readonly, nullable) NSFileProviderItemVersion *itemVersion API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+@property (nonatomic, strong, readonly, nullable) NSFileProviderItemVersion *itemVersion API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 /**
  Use this dictionary to add state information to the item. It is accessible to
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderItemDecoration.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderItemDecoration.h	2019-08-19 19:25:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h	2019-08-06 20:58:12.000000000 -0400
@@ -67,5 +67,5 @@
  To adopt this protocol, implement the -decorations method on your NSFileProviderItem to return valid decoration identifiers
  from your Info.plist.
  */
- @property (nonatomic, nullable, readonly, strong) NSArray <NSFileProviderItemDecorationIdentifier> *decorations API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+ @property (nonatomic, nullable, readonly, strong) NSArray <NSFileProviderItemDecorationIdentifier> *decorations API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 @end
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderManager.h	2019-08-19 19:25:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2019-07-28 21:31:27.000000000 -0400
@@ -85,7 +85,7 @@
  files will not trigger materialization; instead, accesses to unmd
  files will fail with EDEADLK.
  */
-- (void)getUserVisibleURLForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier completionHandler:(void (^)(NSURL * __nullable userVisibleFile, NSError * __nullable error))completionHandler API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos) NS_SWIFT_NAME(getUserVisibleURL(for:completionHandler:));
+- (void)getUserVisibleURLForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier completionHandler:(void (^)(NSURL * __nullable userVisibleFile, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios) NS_SWIFT_NAME(getUserVisibleURL(for:completionHandler:));
 
 
 /**
@@ -95,7 +95,7 @@
  applicable. Calling this method on a file which doesn't reside in your
  provider/domain will return the Cocoa error NSFileNoSuchFileError.
  */
-+ (void)getIdentifierForUserVisibleFileAtURL:(NSURL *)url completionHandler:(void (^)(NSFileProviderItemIdentifier __nullable itemIdentifier, NSFileProviderDomainIdentifier __nullable domainIdentifier, NSError * __nullable error))completionHandler API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
++ (void)getIdentifierForUserVisibleFileAtURL:(NSURL *)url completionHandler:(void (^)(NSFileProviderItemIdentifier __nullable itemIdentifier, NSFileProviderDomainIdentifier __nullable domainIdentifier, NSError * __nullable error))completionHandler API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 
 
@@ -200,7 +200,7 @@
  will be received for both the import and the scan.
  */
 + (void)importDomain:(NSFileProviderDomain *)domain fromDirectoryAtURL:(NSURL *)url completionHandler:(void(^)(NSError * _Nullable error))completionHandler
-API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 /** Notify the system that the itemIdentifiers known by the system are not valid anymore.
 
@@ -233,7 +233,7 @@
 - (void)reimportItemsBelowItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                            completionHandler:(void (^)(NSError * _Nullable error))completionHandler
     NS_SWIFT_NAME(reimportItems(below:completionHandler:))
-    API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+    API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
@@ -265,7 +265,7 @@
      space to run out.
      */
     NSFileProviderDownloadPolicyKeepDownloaded = 2,
-} API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+} API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @interface NSFileProviderManager (DownloadAndEviction)
 
@@ -279,7 +279,7 @@
 - (void)setDownloadPolicy:(NSFileProviderDownloadPolicy)downloadPolicy
     forItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
         completionHandler:(void (^)(NSError * _Nullable))completionHandler
-    API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+    API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 /**
  Request that the system removes an item from its cache.
@@ -292,7 +292,7 @@
  */
 - (void)evictItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
               completionHandler:(void (^)(NSError * _Nullable))completionHandler
-    API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+    API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h	2019-08-19 19:25:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h	2019-08-06 20:58:12.000000000 -0400
@@ -58,7 +58,7 @@
    container identified by NSFileProviderWorkingSetContainerItemIdentifier;
  - Include this item in the next enumeration of the working set.
  */
-- (void)materializedItemsDidChangeWithCompletionHandler:(void (^)(void))completionHandler API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+- (void)materializedItemsDidChangeWithCompletionHandler:(void (^)(void))completionHandler API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
@@ -74,7 +74,7 @@
  - The extension enumerates the materialized set after the system calls
    'materializedContainersDidChangeWithCompletionHandler'.
  */
-- (id<NSFileProviderEnumerator>)enumeratorForMaterializedItems API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+- (id<NSFileProviderEnumerator>)enumeratorForMaterializedItems API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 
 @end
 
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderRequest.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderRequest.h	2019-08-19 19:25:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2019-08-06 20:58:12.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos)
+API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios)
 @interface NSFileProviderRequest : NSObject
 /**
  An identifier for the application. The identifier is system-specific and may
@@ -18,41 +18,12 @@
  */
 @property (nonatomic, readonly, strong) NSUUID *requestingApplicationIdentifier;
 
-/**
- The following properties are available only after user opt-in, via the
- -requestPresenceAuthorization method on NSFileProviderManager.
- */
-@property (nonatomic, readonly, copy, nullable) NSURL *requestingExecutable API_UNAVAILABLE(ios);
-
 @end
 
 @interface NSFileProviderExtension (Request)
-- (nullable NSFileProviderRequest *)currentRequest API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos);
+- (nullable NSFileProviderRequest *)currentRequest API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios);
 @end
 
 
-typedef NS_ENUM(NSUInteger, NSFileProviderPresenceAuthorizationStatus) {
-    NSFileProviderPresenceAuthorizationNotDetermined,
-    NSFileProviderPresenceAuthorizationRestricted,
-    NSFileProviderPresenceAuthorizationDenied,
-    NSFileProviderPresenceAuthorizationAllowed
-};
-
-@interface NSFileProviderManager (Presence)
-
-@property (nonatomic, assign, readonly) NSFileProviderPresenceAuthorizationStatus presenceAuthorizationStatus API_UNAVAILABLE(ios);
-
-/**
- If (presenceAuthorizationStatus == NSFileProviderPresenceAuthorizationNotDetermined),
- presents a dialog requesting authorization to share additional information
- about requests with the provider.
-
- The authorization dialog will display the contents of the
- NSFileProviderPresenceUsageDescription key.  The key must be present in the
- app's Info.plist.
- */
-- (void)requestPresenceAuthorization API_UNAVAILABLE(ios);
-
-@end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderSearchQuery.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h
--- /tmp/91619-30413/FileProvider.framework/Headers/NSFileProviderSearchQuery.h	2019-08-19 19:25:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h	2019-08-06 20:58:12.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(watchos, tvos)
+API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios)
 @interface NSFileProviderSearchQuery : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;

```