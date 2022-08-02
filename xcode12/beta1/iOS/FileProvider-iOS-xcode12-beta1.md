# FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/9581

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h	2020-05-02 22:40:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h	2020-06-18 10:43:22.000000000 -0400
@@ -21,6 +21,3 @@
 #import <FileProvider/NSFileProviderActions.h>
 #import <FileProvider/NSFileProviderService.h>
 #import <FileProvider/NSFileProviderThumbnailing.h>
-#import <FileProvider/NSFileProviderMaterializedSet.h>
-#import <FileProvider/NSFileProviderRequest.h>
-#import <FileProvider/NSFileProviderItemDecoration.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h	2020-05-02 22:37:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h	2020-06-18 10:42:06.000000000 -0400
@@ -11,8 +11,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString *NSFileProviderExtensionActionIdentifier NS_EXTENSIBLE_STRING_ENUM;
-
 /**
  This category encapsulates common user-driven actions on FileProvider's items.
  */
@@ -252,15 +250,6 @@
       forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
       completionHandler:(void (^)(NSFileProviderItem _Nullable favoriteItem, NSError * _Nullable error))completionHandler FILEPROVIDER_API_DEPRECATED_V3("itemChanged:baseVersion:changedFields:contents:completionHandler:");
 
-
-/**
- Perform a custom action identified by `actionIdentifier`, on items identified by
- `itemIdentifiers`.
-
- Custom actions are defined in the File Provider Extension's Info.plist.
- */
-- (NSProgress *)performActionWithIdentifier:(NSFileProviderExtensionActionIdentifier)actionIdentifier onItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(performAction(with:onItemsWithIdentifiers:completionHandler:)) FILEPROVIDER_API_AVAILABILITY_V3;
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2020-05-02 22:40:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2020-06-18 10:43:22.000000000 -0400
@@ -66,17 +66,6 @@
  */
 @property (readonly, copy) NSString *pathRelativeToDocumentStorage;
 
-
-/* If set, the domain is present, but disconnected from its extension.
- In this state, the user continues to be able to browse the domain's contents,
- but the extension doesn't receive updates on modifications to the files, nor is
- it consulted to update folder's contents.
-
- The disconnected state can be modified on an existing domain by recreating a domain
- with the same identifier, then passing it to addDomain.
- */
-@property (readwrite, getter=isDisconnected) BOOL disconnected FILEPROVIDER_API_AVAILABILITY_V3;
-
 @end
 
 FILEPROVIDER_API_AVAILABILITY_V2
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2020-06-18 10:43:22.000000000 -0400
@@ -7,7 +7,6 @@
 
 #import <FileProvider/NSFileProviderExtension.h>
 #import <FileProvider/NSFileProviderItem.h>
-#import <FileProvider/NSFileProviderSearchQuery.h>
 #if TARGET_OS_OSX
 #import <CoreGraphics/CoreGraphics.h>
 #endif
@@ -205,26 +204,6 @@
 - (nullable id<NSFileProviderEnumerator>)enumeratorForContainerItemIdentifier:(NSFileProviderItemIdentifier)containerItemIdentifier
                                                                         error:(NSError **)error NS_SWIFT_NAME(enumerator(for:));
 
-/**
- Create an enumerator for all items matching a given search query.
-
- In order to be invoked to perform a remote search a provider needs to specify
- in its plist an array of supported search filters under the property name
- NSExtensionFileProviderSupportedSearchCapabilities. The allowed values are:
-   - NSExtensionFileProviderSearchByFilename
-   - NSExtensionFileProviderSearchByContentType
-   - NSExtensionFileProviderSearchScopedToDirectory
-
- NSExtensionFileProviderSearchByFilename is always assumed to be available.
-
- The enumerator returned will be invalidated when the search results are
- discarded.
-
- If returning nil, you must set the error out parameter.
- */
-- (nullable id<NSFileProviderEnumerator>)enumeratorForSearchQuery:(NSFileProviderSearchQuery *)searchQuery
-                                                            error:(NSError **)error FILEPROVIDER_API_AVAILABILITY_V3;
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2020-05-02 22:40:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2020-06-18 10:43:22.000000000 -0400
@@ -14,7 +14,6 @@
 FOUNDATION_EXPORT NSErrorDomain const NSFileProviderErrorDomain FILEPROVIDER_API_AVAILABILITY_V2;
 
 FOUNDATION_EXPORT NSString * const NSFileProviderErrorCollidingItemKey API_DEPRECATED("NSFileProviderErrorItemKey", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
-FOUNDATION_EXPORT NSString * const NSFileProviderErrorItemKey FILEPROVIDER_API_AVAILABILITY_V3;
 FOUNDATION_EXPORT NSString * const NSFileProviderErrorNonExistentItemIdentifierKey FILEPROVIDER_API_AVAILABILITY_V2;
 
 typedef NS_ERROR_ENUM(NSFileProviderErrorDomain, NSFileProviderErrorCode) {
@@ -47,23 +46,11 @@
      */
     NSFileProviderErrorNoSuchItem        = -1005,
 
-    /** The requested version is not the latest version of the file.
-
-     \note Please use -[NSError (NSFileProviderError) fileProviderErrorForOutOfDateItem:] to build an error with this code.
-     \see -[NSError (NSFileProviderError) fileProviderErrorForOutOfDateItem:]
-     */
-    NSFileProviderErrorVersionOutOfDate FILEPROVIDER_API_AVAILABILITY_V3 = -1006,
-
-    /** We're trying to non-recursively delete a non-empty directory
-     */
-    NSFileProviderErrorDirectoryNotEmpty FILEPROVIDER_API_AVAILABILITY_V3 = -1007,
-
 } FILEPROVIDER_API_AVAILABILITY_V2;
 
 @interface NSError (NSFileProviderError)
 + (instancetype)fileProviderErrorForCollisionWithItem:(NSFileProviderItem)existingItem FILEPROVIDER_API_AVAILABILITY_V2;
 + (instancetype)fileProviderErrorForNonExistentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier FILEPROVIDER_API_AVAILABILITY_V2;
-+ (instancetype)fileProviderErrorForOutOfDateItem:(NSFileProviderItem)updatedVersion NS_SWIFT_NAME(fileProviderErrorForOutOfDateItem(_:)) FILEPROVIDER_API_AVAILABILITY_V3;
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h	2020-05-02 22:37:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h	2020-06-18 10:43:22.000000000 -0400
@@ -11,251 +11,54 @@
 
 @class NSFileProviderDomain;
 
-/**
- NSFileProviderItemFieldContents corresponds to the item's contents.
-
- Each subsequent field corresponds to a property on NSFileProviderItem that can
- change.
- */
-typedef NS_OPTIONS(NSUInteger, NSFileProviderItemField) {
-    NSFileProviderItemFieldContents = 1 << 0,
-    NSFileProviderItemFieldFilename = 1 << 1,
-    NSFileProviderItemFieldParentItemIdentifier = 1 << 2,
-    NSFileProviderItemFieldLastUsedDate = 1 << 3,
-    NSFileProviderItemFieldTagData = 1 << 4,
-    NSFileProviderItemFieldFavoriteRank = 1 << 5,
-    NSFileProviderItemFieldCreationDate = 1 << 6,
-    NSFileProviderItemFieldContentModificationDate = 1 << 7,
-    NSFileProviderItemFieldFlags = 1 << 8,
-    NSFileProviderItemFieldTrashed = 1 << 9,
-    NSFileProviderItemFieldExtendedAttributes = 1 << 10
-} FILEPROVIDER_API_AVAILABILITY_V3;
-
 FILEPROVIDER_CLASS_AVAILABILITY
 @interface NSFileProviderExtension : NSObject
 
 - (nullable NSFileProviderItem)itemForIdentifier:(NSFileProviderItemIdentifier)identifier error:(NSError * _Nullable *)error NS_SWIFT_NAME(item(for:)) FILEPROVIDER_API_AVAILABILITY_V2;
 
 /**
- Download the item for the given identifier and return it via the completion handler.
-
- The system learns of items through enumerations. Initially, this means that the
- system is aware that an item (with a specific version) exists on the device.
-
- When the user accesses the item, the system makes a request for the contents of
- the item. The provider can then fulfill the request by providing the item.
-
- The system takes ownership of the item and will move it out of the sandbox of
- the provider.
+ Should return the URL corresponding to a specific identifier. Fail if it's not
+ a subpath of documentStorageURL.
 
- The requestedVersion parameter specifies which version should be returned. A nil value
- means that the latest known version should be returned. Except for the error case, the
- version of the returned item is assumed to be identical to what was requested.
+ This is a static mapping; each identifier must always return a path
+ corresponding to the same file. By default, this returns the path relative to
+ the path returned by documentStorageURL.
  */
-- (NSProgress *)fetchContentsForItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-                                           version:(nullable NSFileProviderItemVersion *)requestedVersion
-                                 completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler  NS_SWIFT_NAME(fetchContents(for:version:completionHandler:)) FILEPROVIDER_API_AVAILABILITY_V3;
+- (nullable NSURL *)URLForItemWithPersistentIdentifier:(NSFileProviderItemIdentifier)identifier;
+- (nullable NSFileProviderItemIdentifier)persistentIdentifierForItemAtURL:(NSURL *)url;
 
 /**
- Update a previously provided item to a new version.
-
- If the system already has a version of an item and learns that a new version is
- available, it may call this method to update the existing version to a new
- version.
-
- The semantics of the requestedVersion parameter are the same as for the non-delta update method above.
- */
-- (NSProgress *)fetchContentsForItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-                                           version:(nullable NSFileProviderItemVersion *)requestedVersion
-                        usingExistingContentsAtURL:(NSURL *)existingContents
-                                   existingVersion:(NSFileProviderItemVersion *)existingVersion
-                                 completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler
-NS_SWIFT_NAME(fetchContents(for:version:usingExistingContentsAt:existingVersion:completionHandler:))
-FILEPROVIDER_API_AVAILABILITY_V3;
+ This method is called when a placeholder URL should be provided for the item at
+ the given URL.
 
-/**
- Informs the provider that an item or its metadata have changed. More than one
- property may have changed, e.g.  an item may have been renamed, moved and also
- changed contents, in which case changedFields might contain [.contents,
- .filename, .parentItemIdentifier, .contentModificationDate].
-
- The provider should merge the changes into the current item state, persist them
- to disk, then call the completion callback with the updated, merged item. At a
- later point, the provider should sync the changes to the server.
-
- If the completion block is called with an error, the behavior of the system
- depends on the exact error: in an interactive scenario, the error will be
- presented to the user. Otherwise, depending on the error the system will either
- retry at a later time or drop the modifications.
+ The implementation of this method should call +[NSFileProviderManager
+ writePlaceholderAtURL:withMetadata:error:] with the URL returned by
+ +[NSFileProviderManager placeholderURLForURL:], then call the completion
+ handler.
  */
-- (void)itemChanged:(NSFileProviderItem)item
-        baseVersion:(NSFileProviderItemVersion *)version
-      changedFields:(NSFileProviderItemField)changedFields
-           contents:(nullable NSURL *)newContents
-  completionHandler:(void(^)(NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
-
-@end
+- (void)providePlaceholderAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler;
 
 /**
- Options passed on item creation.
+ Should ensure that the actual file is in the position returned by
+ URLForItemWithPersistentIdentifier:, then call the completion handler.
  */
-typedef NS_OPTIONS(NSUInteger, NSFileProviderCreateItemOptions) {
-    /**
-     The imported item may already exists.
-
-     This can happen because:
-
-     1. The imported item was found on disk after the synchronisation state was
-     lost, for example following the restoration of a backup, or the migration
-     to a new device.
-
-     2. Two directories are merged together. Each child resulting of the merge
-     may be recreated with the .mayAlreadyExists option. This allows the
-     extension to recursively merge directories.
-
-     The Extension should assess whether the item could actually be a disk
-     representation of an already existing item.
-
-     Since this can happens when the system has to reimport all the existing
-     item from disk, it is advised that the assessment method avoids
-     computational intensive tasks, such as checksumming the item.
-
-     When all the items pending reimport have been processed, the system
-     will call -[NSFileProviderExtension importDidFinishWithCompletionHandler:].
-     */
-    NSFileProviderCreateItemOptionsItemMayAlreadyExist = 1 << 0,
-} FILEPROVIDER_API_AVAILABILITY_V3;
-
-@interface NSFileProviderExtension (CreateItem)
+- (void)startProvidingItemAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(startProvidingItem(at:completionHandler:));
 
 /**
- Create a new item.
-
- This is expected to complete before doing any network.
-
- The itemTemplate object describes the expected state of the newly created item,
- including its location provided by parentItemIdentifier and filename. The list
- of fields to conside in that object is defined by the fields parameter. Fields
- not listed should be considered as not being defined.
-
- The itemIdentifier of \the itemTemplate should not be accessed and is actual
- value is not defined. Importing the item should assign a unique itemIdentifier
- to the newly imported item.
-
- In the completion block, the createdItem is expected to have its properties
- matching the values of the item properties with the exception of the
- itemIdentifier that should be a newly allocated identifier.
-
- If the item is a document, the contents should be fetched from provided
- URL. Otherwise url will be nil. In case the NSFileProviderCreateItemOptionsItemMayAlreadyExist
- is passed, the content may be nil if the item is found by the system without any
- associated content. In that case, you should return a nil item if you are not
- able to match the imported item with existing items from the provider.
-
- The provider can indicates it has merged the new item into an existing one by
- returning an item with the identifier of the existing one. Only merging directories
- is supported.
-
- Note that the itemIdentifier on the returned item should be assigned without a
- network call.  It doesn't have to be the final identifier.  If the identifier
- changes after talking to the server then the file provider should send a delete
- for the temporary, local identifier immediately followed by an add with the
- final identifier.
-
- This is expected to work offline even if there might be a collision (two items
- are at the same location) only detected when later syncing up this change to
- the server.  In that case, it is suggested that a follow up update to the item
- change its filename to something unique.  This wouldn't be considered an error
- to import.
-
- If the imported item is refused by the extension, it should return nil for the
- createdItem without any error. In that case, the source item will be deleted
- from disk. If the extension does not wish to synchronise the item, while still
- keeping it on disk, it should still import it locally, but not sync it to its
- server, and return a valid createItem object.
-
- If however you can tell right away, with no communication to your server, that
- there is a collision then this call should fail with error code
- NSFileProviderErrorFilenameCollision generated with this method:
- -[NSError (NSFileProviderError) fileProviderErrorForCollisionWithItem:].
-
- The existing item set in this error will be used to handle the collision, and
- ask the user if she or he would like to replace the existing item.  This takes
- into account the existing item's capabilities (particularly
- NSFileProviderItemCapabilitiesAllowsTrashing and AllowsDeleting.)
-
- Upload errors (such as NSFileProviderErrorInsufficientQuota) should be handled
- with a subsequent update to the item, setting its uploadingError property.
- Upload errors should not prevent creating or importing a document, because they
- can be resolved at a later date (for example, when the user has quota again.)
-
- Other errors will be presented to the user, but are unexpected.  If you want to
- prevent imports in a given directory, then the directory item's capacities
- should exclude NSFileProviderItemCapabilitiesAllowsAddingSubItems.
- */
-- (void)createItemBasedOnTemplate:(NSFileProviderItem)itemTemplate
-                           fields:(NSFileProviderItemField)fields
-                         contents:(nullable NSURL *)url
-                          options:(NSFileProviderCreateItemOptions)options
-                completionHandler:(void (^)(NSFileProviderItem _Nullable createdItem, NSError * _Nullable error))completionHandler
-    NS_SWIFT_NAME(createItem(basedOn:fields:contents:options:completionHandler:))
-    FILEPROVIDER_API_AVAILABILITY_V3;
-
-@end
+ Called after the last claim to the file has been released. At this point, it is
+ safe for the file provider to remove the content file.
 
-/**
- Options passed on item deletion.
+ Care should be taken that the corresponding placeholder file stays behind after
+ the content file has been deleted.
  */
-typedef NS_OPTIONS(NSUInteger, NSFileProviderDeleteItemOptions) {
-    NSFileProviderDeleteItemOptionsRecursive = 1 << 0
-} FILEPROVIDER_API_AVAILABILITY_V3;
-
-@interface NSFileProviderExtension (DeleteItem)
+- (void)stopProvidingItemAtURL:(NSURL *)url NS_SWIFT_NAME(stopProvidingItem(at:));
 
 /**
- Delete an item forever.
-
- This is called when the user deletes an item that was already in the Trash and
- the item should no longer appear there after this call.  This call should
- remove the item from the working set.
-
- This call receives an optional baseVersion which represent the version of the
- item we are trying to delete.  The extension may fail with
- NSFileProviderErrorVersionOutOfDate if the item does not match the provided
- baseVersion.
-
- Unless the NSFileProviderDeleteItemOptionsRecursive options is passed, the
- deletion of a directory should be non-recursive and the call must fail with
- NSFileProviderErrorDirectoryNotEmpty if the directory contains some children.
-
- Delete is gated by the capabilities of the removed item with
- NSFileProviderItemCapabilitiesAllowsDeleting.
+ Called at some point after the file has changed; the provider may then trigger
+ an upload.
  */
-- (void)deleteItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-                     baseVersion:(NSFileProviderItemVersion *)version
-                         options:(NSFileProviderDeleteItemOptions)options
-               completionHandler:(void (^)(NSError * _Nullable))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
+- (void)itemChangedAtURL:(NSURL *)url;
 
-@end
-
-@interface NSFileProviderExtension (Import)
-
-/** Signal the end of import of on-disk items.
-
- This is called after an import of on-disk items has been triggered by either
- -[NSFileProviderManager reimportItemsBelowItemWithIdentifier:completionHandler:] or
- +[NSFileProviderManager importDomain:fromDirectoryAtURL:completionHandler:]. A
- reimport can also be started by the system independently from any request by the
- provider.
-
- During import, found items will be created via the
- -[NSFileProviderExtension createItemBasedOnTemplate:fields:contents:options:completionHandler:]
- call with the NSFileProviderCreateItemOptionsItemMayAlreadyExist flag set.
- At the end of an import the -[NSFileProviderExtension importDidFinishWithCompletionHandler:]
- is called.
- */
-- (void)importDidFinishWithCompletionHandler:(void (^)(void))completionHandler
-FILEPROVIDER_API_AVAILABILITY_V3;
 
 @end
 
@@ -295,49 +98,6 @@
  */
 @property(nonatomic, readonly) NSURL *documentStorageURL API_DEPRECATED_WITH_REPLACEMENT("NSFileProviderManager -documentStorageURL", ios(8.0, 11.0)) API_UNAVAILABLE(macos, tvos, watchos);
 
-/**
- Should return the URL corresponding to a specific identifier. Fail if it's not
- a subpath of documentStorageURL.
-
- This is a static mapping; each identifier must always return a path
- corresponding to the same file. By default, this returns the path relative to
- the path returned by documentStorageURL.
- */
-- (nullable NSURL *)URLForItemWithPersistentIdentifier:(NSFileProviderItemIdentifier)identifier FILEPROVIDER_API_DEPRECATED_V3("No longer called");
-- (nullable NSFileProviderItemIdentifier)persistentIdentifierForItemAtURL:(NSURL *)url FILEPROVIDER_API_DEPRECATED_V3("No longer called");
-
-/**
- This method is called when a placeholder URL should be provided for the item at
- the given URL.
-
- The implementation of this method should call +[NSFileProviderManager
- writePlaceholderAtURL:withMetadata:error:] with the URL returned by
- +[NSFileProviderManager placeholderURLForURL:], then call the completion
- handler.
- */
-- (void)providePlaceholderAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler FILEPROVIDER_API_DEPRECATED_V3("No longer called");
-
-/**
- Should ensure that the actual file is in the position returned by
- URLForItemWithPersistentIdentifier:, then call the completion handler.
- */
-- (void)startProvidingItemAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(startProvidingItem(at:completionHandler:)) FILEPROVIDER_API_DEPRECATED_V3("fetchContentsForItemWithIdentifier:version:completionHandler:");
-
-/**
- Called after the last claim to the file has been released. At this point, it is
- safe for the file provider to remove the content file.
-
- Care should be taken that the corresponding placeholder file stays behind after
- the content file has been deleted.
- */
-- (void)stopProvidingItemAtURL:(NSURL *)url NS_SWIFT_NAME(stopProvidingItem(at:)) FILEPROVIDER_API_DEPRECATED_V3("No longer called");
-
-/**
- Called at some point after the file has changed; the provider may then trigger
- an upload.
- */
-- (void)itemChangedAtURL:(NSURL *)url FILEPROVIDER_API_DEPRECATED_V3("itemChanged:baseVersion:changedFields:contents:completionHandler:");
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-05-02 22:37:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-06-18 10:42:06.000000000 -0400
@@ -37,58 +37,11 @@
  remote changes.  When an item in the working set is remotely modified, the
  extension calls -signalEnumeratorForContainerItemIdentifier: on the identifier
  of the working set; the system will then enumerate changes and update its caches.
-
- Starting in iOS 12 and macOS 10.15, the system maintains a cache on the local
- file system of files and directories previously enumerated.  The working set
- is the container used to update that set of files.  The extension may know
- whether an item is in that set by checking whether its parentItemIdentifier
- is listed in the materialized containers, see the documentation on
- -materializedItemsDidChangeWithCompletionHandler:.
  */
 FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderWorkingSetContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.workingSet) FILEPROVIDER_API_AVAILABILITY_V2;
 
 
 /**
- A version blob, used for either structure or content.
-
- Version blobs are limited to 128 bytes in size.
- */
-typedef NSData *NSFileProviderVersionData NS_TYPED_EXTENSIBLE_ENUM;
-
-FILEPROVIDER_API_AVAILABILITY_V3
-@interface NSFileProviderItemVersion : NSObject
-
-/**
- Items versions have two distinct components, one for the file contents and one
- for metadata.  Bumping the right component on a change allows for important
- optimizations.
- */
-- (instancetype)initWithContentVersion:(NSFileProviderVersionData)contentVersion
-                       metadataVersion:(NSFileProviderVersionData)metadataVersion;
-
-/**
- Version data for the content of the file.  The system will typically ask for a
- new download of the file if this field changes and the file was already
- downloaded.
-
- This property is used to invalidate the thumbnail cache maintained by the system.
-
- Note that the resource fork of the file is considered content, so this version
- data should change when either the data fork or the resource fork changes.
- */
-@property (nonatomic, readonly) NSFileProviderVersionData contentVersion;
-
-/**
- Version data for the metadata of the item, i.e everything but the data fork and
- the resource fork.  The system will typically update a dataless representation
- of the file if this changes; but it will not ask for a new download.
- */
-@property (nonatomic, readonly) NSFileProviderVersionData metadataVersion;
-
-@end
-
-
-/**
  A special value for favorite ranks, to use when no rank was set when the item
  was favorited.
  */
@@ -140,16 +93,6 @@
         | NSFileProviderItemCapabilitiesAllowsDeleting
 };
 
-@protocol NSFileProviderItemFlags <NSObject>
-
-@property (nonatomic, readonly, getter=isUserExecutable) BOOL userExecutable;
-@property (nonatomic, readonly, getter=isUserReadable) BOOL userReadable;
-@property (nonatomic, readonly, getter=isUserWritable) BOOL userWritable;
-
-@property (nonatomic, readonly, getter=isHidden) BOOL hidden;
-@property (nonatomic, readonly, getter=isPathExtensionHidden) BOOL pathExtensionHidden;
-@end
-
 @protocol NSFileProviderItem <NSObject>
 
 @property (nonatomic, readonly, copy) NSFileProviderItemIdentifier itemIdentifier;
@@ -188,53 +131,11 @@
  */
 @property (nonatomic, readonly) NSFileProviderItemCapabilities capabilities;
 
-/**
- The flags of the item. Flags define on-disk properties of the item but are
- also taken into account by the UI to determine item actions.
- */
-@property (nonatomic, readonly, strong, nullable) id <NSFileProviderItemFlags> flags FILEPROVIDER_API_AVAILABILITY_V3;
-
 @property (nonatomic, readonly, copy, nullable) NSNumber *documentSize;
 @property (nonatomic, readonly, copy, nullable) NSNumber *childItemCount;
 @property (nonatomic, readonly, copy, nullable) NSDate *creationDate;
 @property (nonatomic, readonly, copy, nullable) NSDate *contentModificationDate;
 
-/**
- Syncable extended attributes on the file.
-
- The system decides which extended attributes should be synced from the device,
- based on a set of rules largely inferred from the name of the extended
- attribute.  Extended attributes named with xattr_name_with_flags(XATTR_FLAG_SYNCABLE)
- will be listed in this dictionary; some extended attributes introduced before
- this API are also whitelisted for sync.
-
- Syncable xattrs are capped in size to about 32KiB total for a given item.
- When the set of extended attributes on a file is larger than that, the system
- demotes some of the extended attributes to non-syncable.
-
- The system decides which non-syncable extended attributes should be preserved
- locally when the item is updated remotely, based on a set of rules again largely
- inferred from the name of the extended attribute.  Extended attributes named
- with xattr_name_with_flags(XATTR_FLAG_CONTENT_DEPENDENT) will be preserved only
- if itemVersion.contentVersion was not modified by the remote update.
-
- Some NSFileProviderItem properties (lastUsedDate, tagData...) happen to be
- stored on disk in extended attributes that won't be listed in this dictionary
- because that would be redundant.  The 32 bits of Finder info in the extended
- attribute named XATTR_FINDERINFO_NAME ("com.apple.FinderInfo") is not listed
- here for the same reason: the syncable Finder info bits are deserialized to
- other properties of NSFileProviderItem.
-
- The system will set extended attributes on dataless files, and will preserve
- them when a file is rendered dataless.  I.e extended attributes are considered
- metadata, not content.  The resource fork however is considered content and
- will not be included in this dictionary.  Local changes to the resource fork
- will be communicated under NSFileProviderItemFieldContents.  Remote changes to
- the resource fork should bump itemVersion.contentVersion.
- */
-@property (nonatomic, readonly, strong, nullable) NSDictionary <NSString *, NSData *> *extendedAttributes FILEPROVIDER_API_AVAILABILITY_V3;
-
-
 /*
  The three properties below (lastUsedDate, tagData and favoriteRank) are
  indications that the item is part of the working set.
@@ -313,16 +214,6 @@
 @property (nonatomic, readonly, getter=isDownloading) BOOL downloading;
 @property (nonatomic, readonly, copy, nullable) NSError *downloadingError;
 
-/**
- Indicates that the file or directory is excluded from sync, i.e that
- local changes won't be communicated to the server.
-
- \note This is reflected in the UI, but the actual sync semantics are left to
- the discretion of the file provider extension.
- */
-@property (nonatomic, readonly, getter=isExcludedFromSync) BOOL excludedFromSync
-    FILEPROVIDER_API_AVAILABILITY_V3;
-
 @property (nonatomic, readonly, getter=isMostRecentVersionDownloaded) BOOL mostRecentVersionDownloaded;
 
 @property (nonatomic, readonly, getter=isShared) BOOL shared;
@@ -340,15 +231,8 @@
  A content hash would be a reasonable choice.
 
  Version identifiers are limited to 1000 bytes.
-
- This property is deprecated in favor of the "itemVersion" property.
- */
-@property (nonatomic, strong, readonly, nullable) NSData *versionIdentifier API_DEPRECATED("itemVersion", ios(11.0, 13.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
-
-/**
- The version is used to track which version of an item has been modified when informing a provider about changes. It is also used to invalidate the thumbnail cache.
  */
-@property (nonatomic, strong, readonly, nullable) NSFileProviderItemVersion *itemVersion FILEPROVIDER_API_AVAILABILITY_V3;
+@property (nonatomic, strong, readonly, nullable) NSData *versionIdentifier;
 
 /**
  Use this dictionary to add state information to the item. It is accessible to
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h	2020-05-02 22:40:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,71 +0,0 @@
-//
-//  NSFileProviderItemDecoration.h
-//  FileProvider
-//
-//  Created by Johannes Fortmann on 1/16/19.
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <FileProvider/NSFileProviderDefines.h>
-#import <FileProvider/NSFileProviderItem.h>
-
-typedef NSString *NSFileProviderItemDecorationIdentifier NS_TYPED_EXTENSIBLE_ENUM;
-
-/**
- Decorations are defined in the extension's Info.plist by adding a
- NSFileProviderDecorations key with one or many entries to the NSExtension dictionary.
-
-    <key>NSFileProviderDecorations</key>
-    <array>
-    	<dict>
-    		<key>Identifier</key>
-    		<string>$(PRODUCT_BUNDLE_IDENTIFIER).hasComments</string>
-    		<key>BadgeImageType</key>
-    		<string>com.someone.item.decoration.unreadCommentIcon</string>
-    		<key>Category</key>
-    		<string>Badge</string>
-    		<key>LocalizedTitle</key>
-    		<dict>
-    			<key>NSStringFormat</key>
-    			<string>%@ unread comments</string>
-    			<key>NSStringFormatValues</key>
-    			<array>
-    				<string>item.userInfo.unreadCommentCount</string>
-    			</array>
-    		</dict>
-    	</dict>
-    </array>
-
- The keys for each entry are defined as follows:
- Key            | Property
- ---------------|----------
- Identifier     | The identifier used to refer to this decoration in the item definition (as type `NSFileProviderItemDecorationIdentifier`).
- BadgeImageType | The overlay UTI (see below)
- Label          | A localizable title, to be used in detail views, on mouse over and for voice over
- Category       | The position of the decoration: one of 'Badge', 'Sharing', 'FolderStatus' or 'FolderBadge'
-
- At rendering time, the icon for the UTI specified by 'BadgeImageType' will be looked up.
- The UTI must conform to 'com.apple.icon-decoration.badge'.
-
- Decorations from different categories are presented in different places in the UI:
-
- Category     | Location
- -------------|----------
- Badge        | On top of the icon; only the first badge is displayed.
- Sharing      | Below the icon. If multiple Sharing decorations are present, the first one that fits will be shown.
- FolderStatus | On open folders, below the folders items. All FolderStatus decorations will be shown, concatenated.
- FolderBadge  | Embossed on top of the folder icon. Only the first badge is displayed. Only valid for folders.
-
-
-*/
-
-@protocol NSFileProviderItemDecorating <NSFileProviderItem>
-/**
- Returns an array of decorations for the item.
-
- To adopt this protocol, implement the -decorations method on your NSFileProviderItem to return valid decoration identifiers
- from your Info.plist.
- */
- @property (nonatomic, nullable, readonly, strong) NSArray <NSFileProviderItemDecorationIdentifier> *decorations FILEPROVIDER_API_AVAILABILITY_V3;
-@end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-05-02 22:37:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-06-18 10:42:06.000000000 -0400
@@ -79,27 +79,6 @@
 - (void)registerURLSessionTask:(NSURLSessionTask *)task forItemWithIdentifier:(NSFileProviderItemIdentifier)identifier completionHandler:(void (^)(NSError * __nullable error))completion;
 
 /**
- Return the user visible URL for an item identifier.
-
- Calling this method marks the calling process in such a way that accessing
- files will not trigger materialization; instead, accesses to unmd
- files will fail with EDEADLK.
- */
-- (void)getUserVisibleURLForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier completionHandler:(void (^)(NSURL * __nullable userVisibleFile, NSError * __nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3 NS_SWIFT_NAME(getUserVisibleURL(for:completionHandler:));
-
-
-/**
- Return the identifier and domain for a user visible URL.
-
- This method returns the identifier and domain of a user visible URL if
- applicable. Calling this method on a file which doesn't reside in your
- provider/domain will return the Cocoa error NSFileNoSuchFileError.
- */
-+ (void)getIdentifierForUserVisibleFileAtURL:(NSURL *)url completionHandler:(void (^)(NSFileProviderItemIdentifier __nullable itemIdentifier, NSFileProviderDomainIdentifier __nullable domainIdentifier, NSError * __nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
-
-
-
-/**
  The purpose identifier of your file provider extension. A coordination using a
  file coordinator with this purpose identifier set will not trigger your file
  provider extension. You can use this to e.g. perform speculative work on behalf
@@ -170,130 +149,4 @@
 
 @end
 
-@interface NSFileProviderManager (Import)
-
-/** Request the creation of a new domain that will take ownership of on-disk data that
- were previously managed without a file provider.
-
- You can use this method in order to migrate from a software that managed a file hierarchy
- on disk to a NSFileProviderExtension without having to redownload the data that was
- already on disk.
-
- The URL is expected to point to a directory. That directory will be moved away, its
- ownership being taken by the system. From this point, your extension's
- createItemFromTemplate method will be called for every item found in the directory
- with the special NSFileProviderCreateItemOptionsItemMayAlreadyExist option.
-
- In case a domain with the same name already exists in the file provider manager, the
- call will fail with the code NSFileWriteFileExistsError. The URL will remain untouched.
- In case the system does not allow the extension to request a migration, the call will
- fail with NSFeatureUnsupportedError.
-
- In case of success, the URL will become invalid and the domain will be created. The
- completion handler is called as soon as the domain is created. Your provider will
- receive calls to createItemBasedOnTemplate afterward.
-
- When the import of the file hierarchy is finished, the system calls
- -[NSFileProviderExtension signalDidFinishImportingItemsFromDiskWithCompletionHandler:].
- In case -[NSFileProviderManager reimportItemsBelowItemWithIdentifier:completionHandler:]
- is called before the end of the import, a single call to importDidFinishWithCompletionHandler
- will be received for both the import and the scan.
- */
-+ (void)importDomain:(NSFileProviderDomain *)domain fromDirectoryAtURL:(NSURL *)url completionHandler:(void(^)(NSError * _Nullable error))completionHandler
-FILEPROVIDER_API_AVAILABILITY_V3;
-
-/** Notify the system that the itemIdentifiers known by the system are not valid anymore.
-
- This can be called by an extension in case it has lost track of its synchronisation state
- and as a consequence is not able to guarantee the stability of the itemIdentifiers anymore.
- In that case, the system will trigger a scan of any data that is cached on disk and call
- createItemBasedOnTemplate with the special NSFileProviderCreateItemOptionsItemMayAlreadyExist
- option so that the extension can specify the new itemIdentifier for those items. The provided
- item identifier is inclusive, meaning the specified item will be re-import as well as any
- children in case it is a container.
-
- In case the extension has lost its synchronisation state but is still able to guarantee the
- stability of the itemIdentifiers, it should make sure that querying the working set
- enumerator with an anchor that predates the synchronisation loss will cause a
- NSFileProviderErrorSyncAnchorExpired error.
-
- In case the extension has lost its synchronisation state and is not interested in preserving
- the data cached on disk, it can remove and re-add the affected domain.
-
- The completion handler is called immediately and does not reflect the end of the import.
- When the import of the file hierarchy is finished, the system calls
- -[NSFileProviderExtension importDidFinishWithCompletionHandler:].
-
- If this method succeeds, the system will reimport at least the requested sub-tree, but may
- import more.
-
- If the requested item has no on-disk representation, the completion handler will be called with
- a NSFileProviderErrorNoSuchItem error.
- */
-- (void)reimportItemsBelowItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-                           completionHandler:(void (^)(NSError * _Nullable error))completionHandler
-    NS_SWIFT_NAME(reimportItems(below:completionHandler:))
-    FILEPROVIDER_API_AVAILABILITY_V3;
-
-@end
-
-/**
- Policy regarding download and caching of an item by the system.
- */
-typedef NS_ENUM(NSUInteger, NSFileProviderDownloadPolicy) {
-    /**
-     By default, files are downloaded on demand (e.g. when explicitely open by
-     the user) and may be evicted when needed (e.g. on low disk pressure.)
-     */
-    NSFileProviderDownloadPolicyDefault = 0,
-
-    /**
-     Download this item when appropriate, minding shared resources like
-     available disk space.
-
-     Set this policy on files that are likely to be needed by the user in the
-     near future.
-     */
-    NSFileProviderDownloadPolicySpeculative = 1,
-
-    /**
-     Download this item and keep it downloaded forever.
-
-     This policy applies recursively to all the items in a directory.
-     Set this policy only on files that the user must keep locally available for
-     offline use; abusing this policy causes shared resources like availabe disk
-     space to run out.
-     */
-    NSFileProviderDownloadPolicyKeepDownloaded = 2,
-} FILEPROVIDER_API_AVAILABILITY_V3;
-
-@interface NSFileProviderManager (DownloadAndEviction)
-
-/**
- Trigger a download or change the download policy.
- See the documentation on the download policies for details.
-
- The completion handler is called to acknowledge the change of policy: the
- actual downloads are scheduled asynchronously when appropriate.
- */
-- (void)setDownloadPolicy:(NSFileProviderDownloadPolicy)downloadPolicy
-    forItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-        completionHandler:(void (^)(NSError * _Nullable))completionHandler
-    FILEPROVIDER_API_AVAILABILITY_V3;
-
-/**
- Request that the system removes an item from its cache.
-
- This removes the contents of a file, or the metadata and contents of all the
- files in a directory.  It resets the download policies of all the evicted
- items back to the default policy.
-
- The completion handler is called when the item has been evicted from disk.
- */
-- (void)evictItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-              completionHandler:(void (^)(NSError * _Nullable))completionHandler
-    FILEPROVIDER_API_AVAILABILITY_V3;
-
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h	2020-05-02 22:40:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,80 +0,0 @@
-//
-//  NSFileProviderMaterializedSet.h
-//  FileProvider
-//
-//  Copyright (c) 2018 Apple Inc. All rights reserved.
-//
-
-#import <FileProvider/NSFileProviderExtension.h>
-#import <FileProvider/NSFileProviderManager.h>
-
-@interface NSFileProviderExtension (MaterializedSet)
-
-/**
- Called by the system if the set of materialized items changes.
-
- Materialized items are items that have synced to disk and are not
- dataless.  They may contain a mix of dataless and materialized files and
- directories, but in any case, all their children are represented on disk.
- Traversals of dataless directories by applications trigger an enumeration
- against the file provider extension; traversals of materialized directories
- do not.  It is the responsability of the file provider extension to notify
- the system on remote changes of these files: there is no alternative cache
- invalidation mechanism.
-
- If the extension doesn't keep track of the materialized set, it will have to
- notify the system of all remote changes.  In that case the working set is the
- entire dataset.  The system may drop items whose parent isn't materialized, to
- avoid unnecessary disk usage.  This saves some I/O, but isn't optimal.  The
- filtering by parentItemIdentifier is better done in the extension;  ideally,
- it would even be done server-side.  A hybrid model is possible, where some
- filtering is done server-side, and some finer filtering is done client-side.
-
- The file provider extension should therefore keep a list of the identifiers of
- the materialized directories.  This method is called when a new directory is
- materialized or when a materialized directory is rendered dataless.
-
- To enumerate the set of materialized containers,
- - Call -enumeratorForMaterializedItems on the instance of
-   NSFileProviderManager corresponding to your domain;
- - Implement the NSFileProviderEnumerationObserver and
-   NSFileProviderChangeObserver on an object;
- - Pass that object to the enumerator;
- - Use the identifiers of items or changes you receive to note the
-   materialization status in your database.
-
- When an item is created, modified or deleted remotely, the file provider
- extension should check whether its parentItemIdentifier is in the materialized
- set.  If it is, the extension needs to inform the system so the system may
- create, modify or delete the file or directory (initially dataless) on disk.
- In the case when an item is reparented, the test should be that either the new
- or the old parentItemIdentifier is in the materialized set.  No need to pretend
- that the iten was deleted if the new parentItemIdentifier is no longer in the
- materialized set: the system will know what to do with an unknown parent
- identifier.
-
- To notify the system of this created, modified or deleted item,
- - Call -signalEnumeratorForContainerItemIdentifier: on the working set, i.e the
-   container identified by NSFileProviderWorkingSetContainerItemIdentifier;
- - Include this item in the next enumeration of the working set.
- */
-- (void)materializedItemsDidChangeWithCompletionHandler:(void (^)(void))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
-
-@end
-
-@interface NSFileProviderManager (MaterializedSet)
-
-/**
- Returns an enumerator for the set of materialized containers.
-
- This enumerator is unlike other enumerators because the roles of the system
- and the extension are reversed:
- - The system enumerates the working set after the extension calls
-   'signalEnumeratorForContainerItemIdentifier';
- - The extension enumerates the materialized set after the system calls
-   'materializedContainersDidChangeWithCompletionHandler'.
- */
-- (id<NSFileProviderEnumerator>)enumeratorForMaterializedItems FILEPROVIDER_API_AVAILABILITY_V3;
-
-@end
-
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-05-02 22:40:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,29 +0,0 @@
-//
-//  NSFileProviderRequest.h
-//  FileProvider
-//
-//  Copyright © 2018 Apple Inc. All rights reserved.
-//
-
-#import <FileProvider/NSFileProviderExtension.h>
-#import <FileProvider/NSFileProviderManager.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-FILEPROVIDER_API_AVAILABILITY_V3
-@interface NSFileProviderRequest : NSObject
-/**
- An identifier for the application. The identifier is system-specific and may
- change between different installations of the application.
- */
-@property (nonatomic, readonly, strong) NSUUID *requestingApplicationIdentifier;
-
-@end
-
-@interface NSFileProviderExtension (Request)
-- (nullable NSFileProviderRequest *)currentRequest FILEPROVIDER_API_AVAILABILITY_V3;
-@end
-
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h	2020-05-02 22:40:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,68 +0,0 @@
-//
-//  NSFileProviderSearchQuery.h
-//  FileProvider
-//
-//  Copyright © 2017 Apple Inc. All rights reserved.
-//
-
-#import <FileProvider/NSFileProviderDefines.h>
-#import <FileProvider/NSFileProviderExtension.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-FILEPROVIDER_API_AVAILABILITY_V3
-@interface NSFileProviderSearchQuery : NSObject
-
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-/**
- Specify that all result items must contain the provided string or some variant
- thereof (diacritics- and casing-insensitive) in their filename.
- */
-@property (nonatomic, copy, readonly, nullable) NSString *filename;
-
-/**
- Specify that all result items must be conform to at least one of the provided
- UTI.
-
- This property will always be nil unless the capability
- NSExtensionFileProviderSearchByContentType is listed in the provider's plist
- under NSExtensionFileProviderSupportedSearchCapabilities.
- */
-@property (nonatomic, copy, readonly, nullable) NSSet<NSString*> *allowedContentTypes;
-
-/**
- Returns the extensions corresponding to the allowedContentTypes defined above.
-
- This property will always be nil unless the capability
- NSExtensionFileProviderSearchByContentType is listed in the provider's plist
- under NSExtensionFileProviderSupportedSearchCapabilities.
-*/
-@property (nonatomic, copy, readonly, nullable) NSSet<NSString *> *allowedPathExtensions;
-
-/**
- Specify that all result items must have for parent the specified item
- identifier or be one of its descendants. In other words the scope of search is
- all items recursively parented to the provided identifier.
-
- This property will always be equal to NSFileProviderRootContainerItemIdentifier
- unless the capability NSExtensionFileProviderSearchScopedToDirectory is listed
- in the provider's plist under NSExtensionFileProviderSupportedSearchCapabilities.
- */
-@property (nonatomic, copy, readonly) NSFileProviderItemIdentifier scopedToItemIdentifier;
-
-#pragma mark -
-
-/**
- A unique identifier that may be used to signal an update in the list of results
- provided by the search enumerator. This identifier is valid as long as the
- search enumeration is alive. If used afterwards, the update is ignored.
-
- See signalEnumeratorForContainerItemIdentifier:completionHandler:.
- */
-@property (nonatomic, copy, readonly) NSFileProviderItemIdentifier searchContainerItemIdentifier;
-
-@end
-
-NS_ASSUME_NONNULL_END

```