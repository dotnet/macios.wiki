#FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/10935
``` diff
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2021-02-12 12:29:20.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2021-02-25 11:15:08.000000000 -0500
@@ -16,7 +16,6 @@
 FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorCollidingItemKey API_DEPRECATED("NSFileProviderErrorItemKey", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
 FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorItemKey API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos);
 FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorNonExistentItemIdentifierKey FILEPROVIDER_API_AVAILABILITY_V2_V3;
-FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorCausedByErrorsKey FILEPROVIDER_API_AVAILABILITY_V3_1;
 
 
 typedef NS_ERROR_ENUM(NSFileProviderErrorDomain, NSFileProviderErrorCode) {
@@ -89,25 +88,32 @@
     NSFileProviderErrorCannotSynchronize FILEPROVIDER_API_AVAILABILITY_V3 = -2005,
 
     /**
-     Returned by NSFileProviderManager if directory eviction failed because the target contains non-evictable items.
+    Returned by NSFileProviderManager if directory eviction failed because the target contains non-evictable items.
 
-     The NSFileProviderErrorCausedByErrorsKey will be set to an array of the underlying errors, which in turn will have NSURLErrorKey set
-     to identify the particular file or directory affected by this error. The number of reported failing items is limited to an
-     implementation-defined number.
+    -[NSError underlyingErrors] is set to an array of the underlying errors. Each one has NSURLErrorKey set
+    to identify the particular file or directory affected by this error. The number of reported failing items is capped to an
+    implementation-defined number.
+
+    + domain: NSFileProviderErrorDomain errorCode: NSFileProviderErrorUnsyncedEdits error: if the item had unsynced content.
+    + domain: NSFileProviderErrorDomain errorCode: NSFileProviderErrorNonEvictable error: if the item has been marked as non-purgeable by the provider.
+    + domain: NSPOSIXErrorDomain errorCode: EBUSY - if the item had open file descriptors on it.
+    + domain: NSPOSIXErrorDomain errorCode: EMLINK : if the item had several hardlinks.
+    */
+    NSFileProviderErrorNonEvictableChildren API_AVAILABLE(macos(11.3)) = -2006,
 
-      + domain: NSFileProviderErrorDomain errorCode: NSFileProviderErrorItemHasUnsyncedEdits error: if the item had unsynced content.
-      + domain: NSPOSIXErrorDomain errorCode: EBUSY - if the item had open file descriptors on it.
-      + domain: NSCocoaErrorDomain errorCode: NSFeatureUnsupportedError error: if the item had not been made evictable by the provider.
-      + domain: NSPOSIXErrorDomain errorCode: EMLINK : if the item had several hardlinks.
-     */
-    NSFileProviderErrorNonEvictableChildren FILEPROVIDER_API_AVAILABILITY_V3_1 = -2006,
-    
     /**
-     Returned by NSFileProviderManager if item eviction is failing because the item has edits that have not been synced yet.
+     Returned by NSFileProviderManager if item eviction is failing because the item has edits that have not been synced yet
 
-     The NSURLErrorKey will be set to with the item URL that has unsynced content..
-     */
-    NSFileProviderErrorItemHasUnsyncedEdits FILEPROVIDER_API_AVAILABILITY_V3_1 = -2007,
+     The NSURLErrorKey will be set to with the item URL that has unsynced content.
+    */
+    NSFileProviderErrorUnsyncedEdits API_AVAILABLE(macos(11.3)) = -2007,
+
+    /**
+     Returned by NSFileProviderManager if item eviction is failing because the item has not been assigned the evictable capability.
+
+     The NSURLErrorKey will be set to with the corresponding item URL.
+    */
+    NSFileProviderErrorNonEvictable API_AVAILABLE(macos(11.3)) = -2008,
 } FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
 @interface NSError (NSFileProviderError)
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2021-02-12 12:29:20.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2021-02-25 11:15:08.000000000 -0500
@@ -191,6 +191,10 @@
     NSFileProviderFileSystemUserWritable        = 1 << 2,
 
     /// Item should not be presented in the file viewers.
+    ///
+    /// This includes both the UF_HIDDEN BSD flag and the Invisible bit from the
+    /// FinderInfo. When syncing down, the system only sets the UF_HIDDEN
+    /// flag.
     NSFileProviderFileSystemHidden              = 1 << 3,
 
     /// The extension of the item should not be presented in the file viewers.
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2021-02-12 12:29:20.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2021-02-25 11:15:08.000000000 -0500
@@ -386,15 +386,24 @@
 /**
  Request that the system remove an item from its cache.
 
- When called on a file, this will remove the contents of the file. When called
- on a directory, this will remove the contents of all its children, then the directory
- itself.
-
- If some items could not be removed, the call will return the NSFileProviderErrorNonEvictableChildren
- error. The error will include information on why and which children could not be removed. The materialization
- state of the remaining items may be either materialized or evicted, depending on the traversal order.
+ When called on a file, the file will be made dataless.
 
- The completion handler is called after the items have been evicted from disk.
+ When called on a directory, first each of the directory's children will be evicted (child files are made
+ dataless, child directories are recursively evicted). Then the directory itself will be made dataless.
+ If a non-evictable child is encountered, eviction will stop immediately and the completionHandler will be called with
+ the NSFileProviderErrorNonEvictableChildren error. The error will include information on why and which
+ children could not be evicted in -[NSError underlyingErrors].
+
+ The materialization state of the remaining items may be either materialized or evicted, depending on the traversal order.
+
+ The completion handler is called after the items have been evicted from disk or immediately when an error occurs.
+
+ Eviction might fail with the following errors :
+   - NSFileProviderErrorDomain.NSFileProviderErrorUnsyncedEdits if the item had non-uploaded changes.
+   - NSFileProviderErrorDomain.NSFileProviderErrorNonEvictable if the item has been marked as non-purgeable by the provider.
+   - NSPOSIXErrorDomain.EBUSY : if the item has open file descriptors on it.
+   - NSPOSIXErrorDomain.EMLINK : if the item has several hardlinks.
+   - other NSPOSIXErrorDomain error codes if the system was unable to access or manipulate the corresponding file.
  */
 - (void)evictItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
               completionHandler:(void (^)(NSError * _Nullable error))completionHandler
@@ -413,10 +422,15 @@
  If any error is met during that process, an error will be raised, in which case the caller should not
  assume all the changes have been received.
 
- This call will only wait for changes affecting items that were descendents (recursively) of the requested
- item, but will not consider the item itself. As a consequence, that call can be used from within a call
+ This call will only wait for changes affecting items that were already descendents of the requested item
+ in the provider, or items that have been newly created on disk. It will not wait for items that are already
+ known from the provider and are being moved in the directory. As a consequence, that call can be used from within a call
  to -[NSFileProviderReplicatedExtension modifyItem:baseVersion:changedFields:contents:options:completionHandler:].
  Also note that the call will return immediately on items that are not directories.
+
+ In case a change cannot be applied to the provider, the call will fail with NSFileProviderErrorCannotSynchronize
+ including the NSFileProviderErrorItemKey with the identifier of the item that could not be synced if that item
+ is known by the provider.
  */
 - (void)waitForChangesOnItemsBelowItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                                    completionHandler:(void (^)(NSError * _Nullable error))completionHandler
diff -ruN /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h
--- /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2021-02-12 08:46:12.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2021-02-25 07:13:37.000000000 -0500
@@ -234,6 +234,12 @@
 
  Any other error will be considered to be transient and will cause the
  lookup to be retried.
+
+ Cancellations:
+ ------------
+ If the NSProgress returned by this method is cancelled, the extension should
+ call the completion handler with (nil, NSUserCancelledError) in the NSProgress
+ cancellation handler.
  */
 - (NSProgress *)itemForIdentifier:(NSFileProviderItemIdentifier)identifier
                           request:(NSFileProviderRequest *)request
@@ -297,6 +303,16 @@
 
  Any other error will be considered to be transient and will cause the
  download to be retried.
+
+ Cancellations:
+ ------------
+ If the NSProgress returned by this method is cancelled, the extension should
+ call the completion handler with (nil, nil, NSUserCancelledError) in the NSProgress
+ cancellation handler.
+
+ The returned NSProgress is used to show progress to the user. If the user cancels the
+ fetch, the extension should stop fetching the item, as it is no longer required.
+
  */
 - (NSProgress *)fetchContentsForItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                                            version:(nullable NSFileProviderItemVersion *)requestedVersion
@@ -346,11 +362,13 @@
 
  In case the deletion of an item from the working set could not be applied to the
  disk by the system because it conflicted with a local edit of the file, the system
- will attempt the create the edited item. In that case the creation call will receive
+ will attempt to create the edited item. In that case the creation call will receive
  the NSFileProviderCreateItemDeletionConflicted option and the itemIdentifier in the
  template will be set to the itemIdentifier of the item deleted from the working set.
  The itemVersion will also be set to the last itemVersion of the item that was made
- available on disk before the item was edited locally.
+ available on disk before the item was edited locally. If such a conflict happens
+ on a dataless item on disk, the item will be immediately deleted from the disk instead
+ of issuing a new creation.
 
  In case the NSFileProviderCreateItemMayAlreadyExist option
  is passed, the content may be nil if the item is found by the system without any
@@ -365,10 +383,10 @@
 
  If the imported item is refused by the extension, it should return nil for the
  createdItem without any error. In that case, the source item will be deleted
- from disk. If the extension does not wish to synchronise the item, while still
+ from disk. In case the item represents a directory, the content will be deleted
+ recursively. If the extension does not wish to synchronise the item, while still
  keeping it on disk, it should still import it locally, but not sync it to its
- server, and return a valid createItem object. The non-imported item should be
- marked as being excluded from sync and should not declare the evictable capability.
+ server, and return a valid createItem object.
 
  The progress returned by createItemBasedOnTemplate is expected to include the
  upload progress of the item and will be presented in the user interface until
@@ -428,6 +446,12 @@
 
  Any other error will be considered to be transient and will cause the
  creation to be retried.
+
+ Cancellations:
+ ------------
+ If the NSProgress returned by this method is cancelled, the extension should
+ call the completion handler with (nil, [], NO, NSUserCancelledError) in the NSProgress
+ cancellation handler.
  */
 - (NSProgress *)createItemBasedOnTemplate:(NSFileProviderItem)itemTemplate
                                    fields:(NSFileProviderItemFields)fields
@@ -469,6 +493,13 @@
  is merged and sub-items will be modified with the
  NSFileProviderModifyItemMayAlreadyExist flag set.
 
+ If the extension wishes the modify item to cause the deletion of the item on disk,
+ it can call the completion handler with nil in place of the resulting item. If the
+ item is directory, the item will be kept on disk until all its children has been deleted
+ from the working set. The system will only apply the deletion on the disk if this
+ does not conflict with local edits. Otherwise, the system will attempt to re-create
+ the item with the NSFileProviderCreateItemDeletionConflicted option set.
+
  The progress returned by modifyItem is expected to include the upload progress if any,
  even if the provider chose to call the completion handler before the upload finishes.
  For example, the provider might decide to call the completion handler as soon as the
@@ -546,6 +577,12 @@
 
  Any other error will be considered to be transient and will cause the
  modification to be retried.
+
+ Cancellations:
+ ------------
+ If the NSProgress returned by this method is cancelled, the extension should
+ call the completion handler with (nil, [], NO, NSUserCancelledError) in the NSProgress
+ cancellation handler.
  */
 - (NSProgress *)modifyItem:(NSFileProviderItem)item
                baseVersion:(NSFileProviderItemVersion *)version
@@ -619,6 +656,12 @@
 
  Any other error will be considered to be transient and will cause the
  deletion to be retried.
+
+ Cancellations:
+ ------------
+ If the NSProgress returned by this method is cancelled, the extension should
+ call the completion handler with (NSUserCancelledError) in the NSProgress
+ cancellation handler.
  */
 - (NSProgress *)deleteItemWithIdentifier:(NSFileProviderItemIdentifier)identifier
                              baseVersion:(NSFileProviderItemVersion *)version
@@ -780,6 +823,12 @@
  The service sources must be tied to the item identified by @c itemIdentifier.
  Client applications can retrieve the list of supported services by calling
  @c -[NSFileManager getFileProviderServicesForItemAtURL:] for a specific item URL.
+
+ Cancellations:
+ ------------
+ If the NSProgress returned by this method is cancelled, the extension should
+ call the completion handler with (nil, NSUserCancelledError) in the NSProgress
+ cancellation handler.
 */
 - (NSProgress *)supportedServiceSourcesForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                                        completionHandler:(void (^)(NSArray <id <NSFileProviderServiceSource>> * _Nullable, NSError * _Nullable))completionHandler
@@ -814,6 +863,12 @@
 
  The system will cache the thumbnail for the item, and the cache will be
  invalidated when itemVersion.contentVersion changes.
+
+ Cancellations:
+ ------------
+ If the NSProgress returned by this method is cancelled, the extension should
+ call the completion handler with (NSUserCancelledError) in the NSProgress
+ cancellation handler.
  */
 - (NSProgress *)fetchThumbnailsForItemIdentifiers:(NSArray<NSFileProviderItemIdentifier> *)itemIdentifiers
                                     requestedSize:(CGSize)size
@@ -833,6 +888,12 @@
  Custom actions are defined in the File Provider Extension's Info.plist, under the
  `NSExtensionFileProviderActions` key. The format of this key is identical to actions
  defined in a FileProviderUI extension.
+
+ Cancellations:
+ ------------
+ If the NSProgress returned by this method is cancelled, the extension should
+ call the completion handler with (NSUserCancelledError) in the NSProgress
+ cancellation handler.
  */
 - (NSProgress *)performActionWithIdentifier:(NSFileProviderExtensionActionIdentifier)actionIdentifier
                      onItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers

```