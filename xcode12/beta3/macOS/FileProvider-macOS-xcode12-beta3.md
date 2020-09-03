# FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/9581

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h	2020-06-06 12:02:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h	2020-07-17 06:24:18.000000000 -0400
@@ -7,8 +7,6 @@
 
 #ifndef PREPROCESS_AVAILABILITY_MACROS
 
-// changing anything here? be sure to also change process-header.sh!
-
 #define FILEPROVIDER_SPI_AVAILABILITY API_UNAVAILABLE(watchos, tvos)
 
 // original API
@@ -16,9 +14,9 @@
 // iOS API with file enumeration
 #define FILEPROVIDER_API_AVAILABILITY_V2 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
 // iOS API with file enumeration and macOS API with FPFS
-#define FILEPROVIDER_API_AVAILABILITY_V2_V3 API_AVAILABLE(ios(11.0), macos(10.15)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos)
+#define FILEPROVIDER_API_AVAILABILITY_V2_V3 API_AVAILABLE(ios(11.0), macos(11.0)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos)
 // macOS API with FPFS
-#define FILEPROVIDER_API_AVAILABILITY_V3 API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macCatalyst)
+#define FILEPROVIDER_API_AVAILABILITY_V3 API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macCatalyst)
 
 #else
 // This file intentionally left blank.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2020-06-06 12:02:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2020-07-17 02:24:41.000000000 -0400
@@ -51,6 +51,20 @@
  */
 - (void)finishEnumeratingUpToPage:(nullable NSFileProviderPage)nextPage NS_SWIFT_NAME(finishEnumerating(upTo:));
 - (void)finishEnumeratingWithError:(NSError *)error;
+
+@optional
+/**
+ Size of the page suggested by the system for better performance.
+
+ The system will set that property to the value it considers is best suited for the current enumeration. The
+ system can enumerate a container in various cases (container presenter in the UI, file opened in an application,
+ materialization of the folder by the system, ...). Each case has its own performance profile.
+
+ By taking into account the suggested size, the enumeration will guarantee the best user experience possible. The
+ system does not enforce the size of the page.
+ */
+@property (nonatomic, readonly) NSInteger suggestedPageSize FILEPROVIDER_API_AVAILABILITY_V3;
+
 @end
 
 @protocol NSFileProviderChangeObserver <NSObject>
@@ -92,6 +106,24 @@
  nil.
  */
 - (void)finishEnumeratingWithError:(NSError *)error;
+
+@optional
+/**
+ Size of the batch suggested by the system for better performance.
+
+ The system will set that property to the value it considers is best suited for the current enumeration. The
+ system can enumerate changes on a container in various cases (container presenter in the UI, file opened in an
+ application, ...). Each case has its own performance profile.
+
+ In case the enumerator has already more than suggestedBatchSize pending changes ready to enumerate, it is suggested
+ it split the list of changes into several batches. If the enumerator does not have suggestedBatchSize ready to
+ enumerator, the enumerator should finish immediately and not wait for more incoming changes to enumerate.
+
+ By taking into account the suggested size, the enumeration will guarantee the best user experience possible. The
+ system does not enforce the size of the batch.
+ */
+@property (nonatomic, readonly) NSInteger suggestedBatchSize FILEPROVIDER_API_AVAILABILITY_V3;
+
 @end
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-06-06 12:02:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-07-17 06:24:18.000000000 -0400
@@ -8,6 +8,8 @@
 #import <FileProvider/NSFileProviderDefines.h>
 #import <Foundation/Foundation.h>
 
+@class UTType;
+
 NS_ASSUME_NONNULL_BEGIN
 
 typedef NSString *NSFileProviderItemIdentifier NS_EXTENSIBLE_STRING_ENUM;
@@ -57,23 +59,17 @@
  */
 FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderTrashContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.trashContainer) FILEPROVIDER_API_AVAILABILITY_V3;
 
-/**
- A version blob, used for either structure or content.
-
- Version blobs are limited to 128 bytes in size.
- */
-typedef NSData *NSFileProviderVersionData NS_TYPED_EXTENSIBLE_ENUM;
-
 FILEPROVIDER_API_AVAILABILITY_V3
 @interface NSFileProviderItemVersion : NSObject
 
 /**
  Items versions have two distinct components, one for the file contents and one
- for metadata.  Bumping the right component on a change allows for important
- optimizations.
+ for metadata.
+
+ Components are limited to 128 bytes in size.
  */
-- (instancetype)initWithContentVersion:(NSFileProviderVersionData)contentVersion
-                       metadataVersion:(NSFileProviderVersionData)metadataVersion;
+- (instancetype)initWithContentVersion:(NSData *)contentVersion
+                       metadataVersion:(NSData *)metadataVersion;
 
 /**
  Version data for the content of the file.  The system will typically ask for a
@@ -85,14 +81,14 @@
  Note that the resource fork of the file is considered content, so this version
  data should change when either the data fork or the resource fork changes.
  */
-@property (nonatomic, readonly) NSFileProviderVersionData contentVersion;
+@property (nonatomic, readonly) NSData *contentVersion;
 
 /**
  Version data for the metadata of the item, i.e everything but the data fork and
  the resource fork.  The system will typically update a dataless representation
  of the file if this changes; but it will not ask for a new download.
  */
-@property (nonatomic, readonly) NSFileProviderVersionData metadataVersion;
+@property (nonatomic, readonly) NSData *metadataVersion;
 
 @end
 
@@ -155,15 +151,23 @@
 #endif
 };
 
-@protocol NSFileProviderItemFlags <NSObject>
+FILEPROVIDER_API_AVAILABILITY_V3
+typedef NS_OPTIONS(NSUInteger, NSFileProviderFileSystemFlags) {
+    /// Item has the POSIX user-executable (u+x) permission.
+    NSFileProviderFileSystemUserExecutable      = 1 << 0,
 
-@property (nonatomic, readonly, getter=isUserExecutable) BOOL userExecutable;
-@property (nonatomic, readonly, getter=isUserReadable) BOOL userReadable;
-@property (nonatomic, readonly, getter=isUserWritable) BOOL userWritable;
+    /// Item has the POSIX user-readable (u+r) permission.
+    NSFileProviderFileSystemUserReadable        = 1 << 1,
 
-@property (nonatomic, readonly, getter=isHidden) BOOL hidden;
-@property (nonatomic, readonly, getter=isPathExtensionHidden) BOOL pathExtensionHidden;
-@end
+    /// Item has the POSIX user-writable (u+w) permission.
+    NSFileProviderFileSystemUserWritable        = 1 << 2,
+
+    /// Item should not be presented in the file viewers.
+    NSFileProviderFileSystemHidden              = 1 << 3,
+
+    /// The extension of the item should not be presented in the file viewers.
+    NSFileProviderFileSystemPathExtensionHidden = 1 << 4,
+};
 
 @protocol NSFileProviderItem <NSObject>
 
@@ -190,12 +194,25 @@
  */
 @property (nonatomic, readonly, copy) NSString *filename;
 
+@optional
+
 /**
- Uniform type identifier (UTI) for the item
+ ContentType (UTType) for the item.
+
+ An item should implement at least one of typeIdentifier and contentType. Note
+ that typeIdentifier is required on iOS 13 and earlier.
  */
-@property (nonatomic, readonly, copy) NSString *typeIdentifier;
+@property (nonatomic, readonly, copy) UTType *contentType API_AVAILABLE(ios(14.0), macos(11.0));
 
-@optional
+/**
+ Uniform type identifier (UTI) for the item.
+
+ An item should implement at least one of typeIdentifier and contentType. Note
+ that typeIdentifier is required on iOS 13 and earlier.
+ */
+@property (nonatomic, readonly, copy) NSString *typeIdentifier
+    API_DEPRECATED_WITH_REPLACEMENT("contentType", ios(11.0, API_TO_BE_DEPRECATED))
+    API_UNAVAILABLE(macos);
 
 /**
  The capabilities of the item.  This controls the list of actions that the UI
@@ -204,10 +221,11 @@
 @property (nonatomic, readonly) NSFileProviderItemCapabilities capabilities;
 
 /**
- The flags of the item. Flags define on-disk properties of the item but are
- also taken into account by the UI to determine item actions.
+ File System level flags.
+
+ This includes POSIX permissions and presentation options for the item.
  */
-@property (nonatomic, readonly, strong, nullable) id <NSFileProviderItemFlags> flags FILEPROVIDER_API_AVAILABILITY_V3;
+@property (nonatomic, readonly) NSFileProviderFileSystemFlags fileSystemFlags FILEPROVIDER_API_AVAILABILITY_V3;
 
 @property (nonatomic, readonly, copy, nullable) NSNumber *documentSize;
 @property (nonatomic, readonly, copy, nullable) NSNumber *childItemCount;
@@ -221,7 +239,10 @@
  based on a set of rules largely inferred from the name of the extended
  attribute.  Extended attributes named with xattr_name_with_flags(XATTR_FLAG_SYNCABLE)
  will be listed in this dictionary; some extended attributes introduced before
- this API are also whitelisted for sync.
+ this API are also whitelisted for sync. The provider can declare of list of
+ attributes it wants to sync even if the system heuristic won't consider those
+ as syncable. For this, it can add a list of xattr names in the Info.plist of the
+ extension under the key NSExtensionFileProviderAdditionalSyncableExtendedAttributes.
 
  Syncable xattrs are capped in size to about 32KiB total for a given item.
  When the set of extended attributes on a file is larger than that, the system
@@ -244,10 +265,10 @@
  them when a file is rendered dataless.  I.e extended attributes are considered
  metadata, not content.  The resource fork however is considered content and
  will not be included in this dictionary.  Local changes to the resource fork
- will be communicated under NSFileProviderItemFieldContents.  Remote changes to
+ will be communicated under NSFileProviderItemContents.  Remote changes to
  the resource fork should bump itemVersion.contentVersion.
  */
-@property (nonatomic, readonly, strong, nullable) NSDictionary <NSString *, NSData *> *extendedAttributes FILEPROVIDER_API_AVAILABILITY_V3;
+@property (nonatomic, readonly, strong) NSDictionary <NSString *, NSData *> *extendedAttributes FILEPROVIDER_API_AVAILABILITY_V3;
 
 
 /*
@@ -367,7 +388,7 @@
 /**
  The version is used to track which version of an item has been modified when informing a provider about changes. It is also used to invalidate the thumbnail cache.
  */
-@property (nonatomic, strong, readonly, nullable) NSFileProviderItemVersion *itemVersion FILEPROVIDER_API_AVAILABILITY_V3;
+@property (nonatomic, strong, readonly) NSFileProviderItemVersion *itemVersion FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
  The target of a symlink.
@@ -417,8 +438,8 @@
             - `Continue` *string*, the string for the continue button - default value if not specified
             - `Cancel` *string*, the string for the cancel button - default value if not specified
         - `RecoveryOptions` (optional)
-            - Can only remove continue button
             - `Continue` *bool*, the boolean for whether to have a continue button - default value is YES if not specified
+            - `Destructive` *bool*, the boolean for whether continuing is a destructive action - default value is NO if not specified
     - `SubInteractions `: *dictionary* (same as `NSFileProviderUserInteractions`)
 
  For each interaction, either Alert or SubInteractions must be specified. SubInteractions will be evaluated if the main ActivationRule evaluates to
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-06-06 12:02:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-07-17 06:24:18.000000000 -0400
@@ -74,9 +74,11 @@
 /**
  Return the user visible URL for an item identifier.
 
- Calling this method marks the calling process in such a way that accessing
- files will not trigger materialization; instead, accesses to unmd
- files will fail with EDEADLK.
+ The caller must use file coordination (see NSFileCoordinator) if it wishes to read the
+ content or list the children of the URL. The caller should not try to manipulate files
+ in the user visible location. All changes coming from the provider should go through
+ updates in the working set that will be applied to the user visible items by the
+ system.
  */
 - (void)getUserVisibleURLForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier completionHandler:(void (^)(NSURL * __nullable userVisibleFile, NSError * __nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3 NS_SWIFT_NAME(getUserVisibleURL(for:completionHandler:));
 
@@ -121,6 +123,22 @@
 @property(nonatomic, readonly) NSURL *documentStorageURL;
 
 /**
+ A temporary directory suitable to store files that will be exchanged with the system.
+
+ The returned URL is guaranteed to be on the same volume as the user visible URL, making sure the system
+ can atomatically clone/move files from that location to the user visible URL. The provider can also use
+ that directory as a target for moves and clones of content URL passed to createItemBasedOnTemplate
+ or modifyItem.
+
+ If the system cannot find a suitable directory, this calls will fail. This could happen e.g. if the domain
+ does not exist.
+
+ This call will not fail when called from the extension process with an active instance of the extension
+ for that domain.
+ */
+- (nullable NSURL *)temporaryDirectoryURLWithError:(NSError **)error FILEPROVIDER_API_AVAILABILITY_V3;
+
+/**
  Writes out a placeholder at the specified URL. The placeholder is used in place
  of the actual file for operations that do not require the file's actual data to
  be on disk:
@@ -178,7 +196,8 @@
  - NSFileProviderErrorInsufficientQuota
  - NSFileProviderErrorServerUnreachable
  */
-- (void)signalResolvedForError:(NSError *)error completionHandler:(void(^)(NSError *_Nullable error))completionHandler;
+- (void)signalErrorResolved:(NSError *)error completionHandler:(void(^)(NSError *_Nullable error))completionHandler
+    FILEPROVIDER_API_AVAILABILITY_V3;
 
 @end
 
@@ -210,7 +229,7 @@
  The URL is expected to point to a directory. That directory will be moved away, its
  ownership being taken by the system. From this point, your extension's
  createItemFromTemplate method will be called for every item found in the directory
- with the special NSFileProviderCreateItemOptionsItemMayAlreadyExist option.
+ with the special NSFileProviderCreateItemMayAlreadyExist option.
 
  In case a domain with the same name already exists in the file provider manager, the
  call will fail with the code NSFileWriteFileExistsError. The URL will remain untouched.
@@ -235,7 +254,7 @@
  This can be called by an extension in case it has lost track of its synchronisation state
  and as a consequence is not able to guarantee the stability of the itemIdentifiers anymore.
  In that case, the system will trigger a scan of any data that is cached on disk and call
- createItemBasedOnTemplate with the special NSFileProviderCreateItemOptionsItemMayAlreadyExist
+ createItemBasedOnTemplate with the special NSFileProviderCreateItemMayAlreadyExist
  option so that the extension can specify the new itemIdentifier for those items. The provided
  item identifier is inclusive, meaning the specified item will be re-import as well as any
  children in case it is a container.
@@ -280,6 +299,7 @@
  */
 - (void)evictItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
               completionHandler:(void (^)(NSError * _Nullable error))completionHandler
+    NS_SWIFT_NAME(evictItem(identifier:completionHandler:))
     FILEPROVIDER_API_AVAILABILITY_V3;
 
 @end
@@ -325,12 +345,13 @@
      A temporary disconnection would be used during e.g. an update; a non-temporary disconnection would be used in preparation of a log-out.
      */
     NSFileProviderManagerDisconnectionOptionsTemporary = 1 << 0,
-} FILEPROVIDER_API_AVAILABILITY_V3;
+} FILEPROVIDER_API_AVAILABILITY_V3 NS_SWIFT_NAME(NSFileProviderManager.DisconnectionOptions);
 
 @interface NSFileProviderManager (Disconnection)
 - (void)disconnectWithReason:(NSString *)localizedReason
                      options:(NSFileProviderManagerDisconnectionOptions)options
-           completionHandler:(void(^)(NSError * _Nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
+           completionHandler:(void(^)(NSError * _Nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3
+    NS_SWIFT_NAME(disconnect(reason:options:completionHandler:));
 
 - (void)reconnectWithCompletionHandler:(void(^)(NSError * _Nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2020-06-06 12:02:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2020-07-17 02:24:41.000000000 -0400
@@ -47,7 +47,7 @@
      When all the items pending reimport have been processed, the system
      will call -[NSFileProviderExtension importDidFinishWithCompletionHandler:].
      */
-    NSFileProviderCreateItemOptionsItemMayAlreadyExist = 1 << 0,
+    NSFileProviderCreateItemMayAlreadyExist = 1 << 0,
 } FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
@@ -57,7 +57,7 @@
     /**
      The deletion of the item is recursive.
      */
-    NSFileProviderDeleteItemOptionsRecursive = 1 << 0
+    NSFileProviderDeleteItemRecursive = 1 << 0
 } FILEPROVIDER_API_AVAILABILITY_V3;
 
 typedef NS_OPTIONS(NSUInteger, NSFileProviderModifyItemOptions) {
@@ -66,28 +66,28 @@
      when two directories are being merged together. When this happens some items may be merged to the
      same directory and we end up in a situation where the merged contains may also exist.
 
-     This is similar to NSFileProviderCreateItemOptionsItemMayAlreadyExist
+     This is similar to NSFileProviderCreateItemMayAlreadyExist
      */
-    NSFileProviderModifyItemOptionsItemMayAlreadyExist = 1 << 0,
+    NSFileProviderModifyItemMayAlreadyExist = 1 << 0,
 } FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
- NSFileProviderItemFieldContents corresponds to the item's contents.
+ NSFileProviderItemContents corresponds to the item's contents.
 
  Each subsequent field corresponds to a property on NSFileProviderItem that can
  change.
  */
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
-    NSFileProviderItemFieldExtendedAttributes = 1 << 9,
+typedef NS_OPTIONS(NSUInteger, NSFileProviderItemFields) {
+    NSFileProviderItemContents = 1 << 0,
+    NSFileProviderItemFilename = 1 << 1,
+    NSFileProviderItemParentItemIdentifier = 1 << 2,
+    NSFileProviderItemLastUsedDate = 1 << 3,
+    NSFileProviderItemTagData = 1 << 4,
+    NSFileProviderItemFavoriteRank = 1 << 5,
+    NSFileProviderItemCreationDate = 1 << 6,
+    NSFileProviderItemContentModificationDate = 1 << 7,
+    NSFileProviderItemFileSystemFlags = 1 << 8,
+    NSFileProviderItemExtendedAttributes = 1 << 9,
 } FILEPROVIDER_API_AVAILABILITY_V3;
 
 #pragma mark - Extension with FPFS support
@@ -144,7 +144,7 @@
  enumeration to be retried.
  */
 - (nullable id<NSFileProviderEnumerator>)enumeratorForContainerItemIdentifier:(NSFileProviderItemIdentifier)containerItemIdentifier
-                                                                      request:(nullable NSFileProviderRequest *)request
+                                                                      request:(NSFileProviderRequest *)request
                                                                         error:(NSError **)error
     NS_SWIFT_NAME(enumerator(for:request:));
 
@@ -193,8 +193,9 @@
  lookup to be retried.
  */
 - (NSProgress *)itemForIdentifier:(NSFileProviderItemIdentifier)identifier
+                          request:(NSFileProviderRequest *)request
                 completionHandler:(void(^)(NSFileProviderItem _Nullable, NSError * _Nullable))completionHandler
-    NS_SWIFT_NAME(item(for:completionHandler:));
+    NS_SWIFT_NAME(item(for:request:completionHandler:));
 
 /**
  Download the item for the given identifier and return it via the completion handler.
@@ -233,7 +234,7 @@
  */
 - (NSProgress *)fetchContentsForItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                                            version:(nullable NSFileProviderItemVersion *)requestedVersion
-                                           request:(nullable NSFileProviderRequest *)request
+                                           request:(NSFileProviderRequest *)request
                                  completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler
     NS_SWIFT_NAME(fetchContents(for:version:request:completionHandler:));
 
@@ -261,7 +262,7 @@
  If the provider reuses an existing identifier, the item that used that identifier will
  be removed from disk, replaced by the createdItem. If the item is a directory, the two
  directories will be merged and the items from the existing one will be modified with
- the NSFileProviderModifyItemOptionsItemMayAlreadyExist option set.
+ the NSFileProviderModifyItemMayAlreadyExist option set.
 
  If the provider is not able to apply all the fields at once, it should return a
  set of stillPendingFields in its completion handler. In that case, the system will
@@ -274,7 +275,7 @@
  in the completion handler. The content from the provider will then be fetched
  and propagated to disk.
 
- In case the NSFileProviderCreateItemOptionsItemMayAlreadyExist option
+ In case the NSFileProviderCreateItemMayAlreadyExist option
  is passed, the content may be nil if the item is found by the system without any
  associated content. In that case, you should return a nil item if you are not
  able to match the created item with an existing item from the provider.
@@ -318,20 +319,21 @@
  in case the modification cannot be applied because of the current state of the
  system / domain. In that case, the system will present an appropriate error
  message and back off until the next time it is signalled.
- The provider can signal the error resolution by calling signalResolvedForError:completionHandler:.
+ The provider can signal the error resolution by calling signalErrorResolved:completionHandler:.
 
  Any other error will be considered to be transient and will cause the
  creation to be retried.
  */
 - (NSProgress *)createItemBasedOnTemplate:(NSFileProviderItem)itemTemplate
-                                   fields:(NSFileProviderItemField)fields
+                                   fields:(NSFileProviderItemFields)fields
                                  contents:(nullable NSURL *)url
                                   options:(NSFileProviderCreateItemOptions)options
+                                  request:(NSFileProviderRequest *)request
                         completionHandler:(void (^)(NSFileProviderItem _Nullable createdItem,
-                                                    NSFileProviderItemField stillPendingFields,
+                                                    NSFileProviderItemFields stillPendingFields,
                                                     BOOL shouldFetchContent,
                                                     NSError * _Nullable error))completionHandler
-NS_SWIFT_NAME(createItem(basedOn:fields:contents:options:completionHandler:));
+NS_SWIFT_NAME(createItem(basedOn:fields:contents:options:request:completionHandler:));
 
 /**
  Informs the provider that an item or its metadata have changed. More than one
@@ -351,7 +353,7 @@
  content from the provider will then be fetched and propagated to disk.
 
  If the item modification results from the parent directory being merged into another
- directory, the NSFileProviderModifyItemOptionsItemMayAlreadyExist flag will be passed
+ directory, the NSFileProviderModifyItemMayAlreadyExist flag will be passed
  to the call.
 
  The provider can chose to merge two existing items when receiving modifyItem. In that
@@ -360,7 +362,7 @@
  keep one of the items (the one whose itemIdentifier was returned) and remove
  the other one from disk. In case of directories, the content of the two directories
  is merged and sub-items will be modified with the
- NSFileProviderModifyItemOptionsItemMayAlreadyExist flag set.
+ NSFileProviderModifyItemMayAlreadyExist flag set.
 
  The progress returned by modifyItem is expected to include the upload progress if any,
  even if the provider chose to call the completion handler before the upload finishes.
@@ -394,18 +396,19 @@
  in case the modification cannot be applied because of the current state of the
  system / domain. In that case, the system will present an appropriate error
  message and back off until the next time it is signalled.
- The provider can signal the error resolution by calling signalResolvedForError:completionHandler:.
+ The provider can signal the error resolution by calling signalErrorResolved:completionHandler:.
 
  Any other error will be considered to be transient and will cause the
  modification to be retried.
  */
 - (NSProgress *)modifyItem:(NSFileProviderItem)item
                baseVersion:(NSFileProviderItemVersion *)version
-             changedFields:(NSFileProviderItemField)changedFields
+             changedFields:(NSFileProviderItemFields)changedFields
                   contents:(nullable NSURL *)newContents
                    options:(NSFileProviderModifyItemOptions)options
+                   request:(NSFileProviderRequest *)request
          completionHandler:(void(^)(NSFileProviderItem _Nullable item,
-                                    NSFileProviderItemField stillPendingFields,
+                                    NSFileProviderItemFields stillPendingFields,
                                     BOOL shouldFetchContent,
                                     NSError * _Nullable error))completionHandler;
 
@@ -419,7 +422,7 @@
  This call receives an optional baseVersion which represent the version of the
  item we are trying to delete.
 
- Unless the NSFileProviderDeleteItemOptionsRecursive options is passed, the
+ Unless the NSFileProviderDeleteItemRecursive options is passed, the
  deletion of a directory should be non-recursive. If the deletion is recursive
  the provider should take care of reporting the deletion of all the deleted
  items through the working set.
@@ -440,11 +443,11 @@
  re-create the deleted item on disk based on the latest metadata available from
  the extension.
 
- If the options don't include NSFileProviderDeleteItemOptionsRecursive and the
+ If the options don't include NSFileProviderDeleteItemRecursive and the
  deletion targets a non-empty directory, the extension must reject the deletion
  with the NSFileProviderErrorDirectoryNotEmpty error code. This error can also
  be reported in case some children of the directory cannot be deleted when
- receiving the NSFileProviderDeleteItemOptionsRecursive option. In both cases,
+ receiving the NSFileProviderDeleteItemRecursive option. In both cases,
  the system will re-create the deleted item on disk based on the latest metadata
  available from the extension.
 
@@ -464,8 +467,9 @@
 - (NSProgress *)deleteItemWithIdentifier:(NSFileProviderItemIdentifier)identifier
                              baseVersion:(NSFileProviderItemVersion *)version
                                  options:(NSFileProviderDeleteItemOptions)options
+                                 request:(NSFileProviderRequest *)request
                        completionHandler:(void (^)(NSError * _Nullable))completionHandler
-    NS_SWIFT_NAME(deleteItem(with:baseVersion:options:completionHandler:));
+    NS_SWIFT_NAME(deleteItem(identifier:baseVersion:options:request:completionHandler:));
 
 
 #pragma mark - Optional selectors
@@ -482,7 +486,7 @@
 
  During import, found items will be created via the
  -[NSFileProviderExtension createItemBasedOnTemplate:fields:contents:options:completionHandler:]
- call with the NSFileProviderCreateItemOptionsItemMayAlreadyExist flag set.
+ call with the NSFileProviderCreateItemMayAlreadyExist flag set.
  At the end of an import the -[NSFileProviderExtension importDidFinishWithCompletionHandler:]
  is called.
  */
@@ -565,7 +569,7 @@
                                            version:(nullable NSFileProviderItemVersion *)requestedVersion
                         usingExistingContentsAtURL:(NSURL *)existingContents
                                    existingVersion:(NSFileProviderItemVersion *)existingVersion
-                                           request:(nullable NSFileProviderRequest *)request
+                                           request:(NSFileProviderRequest *)request
                                  completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler
     NS_SWIFT_NAME(fetchContents(for:version:usingExistingContentsAt:existingVersion:request:completionHandler:));
 
@@ -583,7 +587,8 @@
  @c -[NSFileManager getFileProviderServicesForItemAtURL:] for a specific item URL.
 */
 - (NSProgress *)supportedServiceSourcesForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-                                       completionHandler:(void (^)(NSArray <id <NSFileProviderServiceSource>> * _Nullable, NSError * _Nullable))completionHandler;
+                                       completionHandler:(void (^)(NSArray <id <NSFileProviderServiceSource>> * _Nullable, NSError * _Nullable))completionHandler
+    NS_SWIFT_NAME(supportedServiceSources(for:completionHandler:));
 
 @end
 
@@ -637,7 +642,7 @@
 - (NSProgress *)performActionWithIdentifier:(NSFileProviderExtensionActionIdentifier)actionIdentifier
                      onItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers
                           completionHandler:(void (^)(NSError * _Nullable error))completionHandler
-    NS_SWIFT_NAME(performAction(with:onItemsWithIdentifiers:completionHandler:));
+    NS_SWIFT_NAME(performAction(identifier:onItemsWithIdentifiers:completionHandler:));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-06-06 12:02:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-07-17 02:24:41.000000000 -0400
@@ -16,20 +16,20 @@
 FILEPROVIDER_API_AVAILABILITY_V3
 @interface NSFileProviderRequest : NSObject
 /**
- The request was made by the sync system, e.g. to update a file to its latest version after a remote update was pushed.
+ An identifier for the application. The identifier is system-specific and will
+ change between different installations of the application as well as user sessions.
  */
-@property (class, readonly) NSArray<NSFileProviderRequestingApplicationIdentifier> *systemIdentifiers;
+@property (nonatomic, readonly, strong) NSFileProviderRequestingApplicationIdentifier requestingApplicationIdentifier;
 
 /**
- The request was made by Finder or one of its helpers.
+ The request was made by the sync system, e.g. to update a file to its latest version after a remote update was pushed.
  */
-@property (class, readonly) NSArray<NSFileProviderRequestingApplicationIdentifier> *fileViewerIdentifiers;
+@property (nonatomic, readonly) BOOL isSystemRequest;
 
 /**
- An identifier for the application. The identifier is system-specific and will
- change between different installations of the application as well as user sessions.
+ The request was made by Finder or one of its helpers.
  */
-@property (nonatomic, readonly, strong) NSFileProviderRequestingApplicationIdentifier requestingApplicationIdentifier;
+@property (nonatomic, readonly) BOOL isFileViewerRequest;
 
 /**
  The URL of the requesting executable. This will always be nil unless an MDM profile key is set.

```