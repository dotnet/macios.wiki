#FileProvider.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h	2020-08-10 13:41:02.000000000 -0400
@@ -7,16 +7,14 @@
 
 #ifndef PREPROCESS_AVAILABILITY_MACROS
 
+// changing anything here? be sure to also change process-header.sh!
+
 #define FILEPROVIDER_SPI_AVAILABILITY API_UNAVAILABLE(watchos, tvos)
 
-// original API
 #define FILEPROVIDER_CLASS_AVAILABILITY API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
-// iOS API with file enumeration
 #define FILEPROVIDER_API_AVAILABILITY_V2 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
-// iOS API with file enumeration and macOS API with FPFS
-#define FILEPROVIDER_API_AVAILABILITY_V2_V3 API_AVAILABLE(ios(11.0), macos(11.0)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos)
-// macOS API with FPFS
-#define FILEPROVIDER_API_AVAILABILITY_V3 API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macCatalyst)
+#define FILEPROVIDER_API_AVAILABILITY_V2_V3 API_AVAILABLE(ios(11.0), macos(10.15)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos)
+#define FILEPROVIDER_API_AVAILABILITY_V3 API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macCatalyst)
 
 #else
 // This file intentionally left blank.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2020-08-10 13:41:02.000000000 -0400
@@ -72,10 +72,10 @@
  but the extension doesn't receive updates on modifications to the files, nor is
  it consulted to update folder's contents.
 
- The disconnected state can be modified on an existing domain via the disconnectWithReason method
- on NSFileProviderManager.
+ The disconnected state can be modified on an existing domain by recreating a domain
+ with the same identifier, then passing it to addDomain.
  */
-@property (readonly, getter=isDisconnected) BOOL disconnected FILEPROVIDER_API_AVAILABILITY_V3;
+@property (readwrite, getter=isDisconnected) BOOL disconnected FILEPROVIDER_API_AVAILABILITY_V3;
 
 /** If user has disabled this domain from Files.app on iOS or System Preferences on macOS, this will bet set
  to NO.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2020-08-13 09:32:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2020-07-01 16:46:25.000000000 -0400
@@ -51,20 +51,6 @@
  */
 - (void)finishEnumeratingUpToPage:(nullable NSFileProviderPage)nextPage NS_SWIFT_NAME(finishEnumerating(upTo:));
 - (void)finishEnumeratingWithError:(NSError *)error;
-
-@optional
-/**
- Size of the page suggested by the system for better performance.
-
- The system will set that property to the value it considers is best suited for the current enumeration. The
- system can enumerate a container in various cases (container presenter in the UI, file opened in an application,
- materialization of the folder by the system, ...). Each case has its own performance profile.
-
- By taking into account the suggested size, the enumeration will guarantee the best user experience possible. The
- system does not enforce the size of the page.
- */
-@property (nonatomic, readonly) NSInteger suggestedPageSize FILEPROVIDER_API_AVAILABILITY_V3;
-
 @end
 
 @protocol NSFileProviderChangeObserver <NSObject>
@@ -106,24 +92,6 @@
  nil.
  */
 - (void)finishEnumeratingWithError:(NSError *)error;
-
-@optional
-/**
- Size of the batch suggested by the system for better performance.
-
- The system will set that property to the value it considers is best suited for the current enumeration. The
- system can enumerate changes on a container in various cases (container presenter in the UI, file opened in an
- application, ...). Each case has its own performance profile.
-
- In case the enumerator has already more than suggestedBatchSize pending changes ready to enumerate, it is suggested
- it split the list of changes into several batches. If the enumerator does not have suggestedBatchSize ready to
- enumerator, the enumerator should finish immediately and not wait for more incoming changes to enumerate.
-
- By taking into account the suggested size, the enumeration will guarantee the best user experience possible. The
- system does not enforce the size of the batch.
- */
-@property (nonatomic, readonly) NSInteger suggestedBatchSize FILEPROVIDER_API_AVAILABILITY_V3;
-
 @end
 
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2020-08-10 13:41:01.000000000 -0400
@@ -13,9 +13,9 @@
 
 FOUNDATION_EXPORT NSErrorDomain const NSFileProviderErrorDomain FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
-FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorCollidingItemKey API_DEPRECATED("NSFileProviderErrorItemKey", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
-FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorItemKey API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos);
-FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorNonExistentItemIdentifierKey FILEPROVIDER_API_AVAILABILITY_V2_V3;
+FOUNDATION_EXPORT NSString * const NSFileProviderErrorCollidingItemKey API_DEPRECATED("NSFileProviderErrorItemKey", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+FOUNDATION_EXPORT NSString * const NSFileProviderErrorItemKey API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos);
+FOUNDATION_EXPORT NSString * const NSFileProviderErrorNonExistentItemIdentifierKey FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
 typedef NS_ERROR_ENUM(NSFileProviderErrorDomain, NSFileProviderErrorCode) {
     /** The user credentials cannot be verified */
@@ -47,17 +47,18 @@
      */
     NSFileProviderErrorNoSuchItem        = -1005,
 
-    /** The provider disallowed the deletion of the item.
+    /** The requested version is not the latest version of the file.
 
-     \note Please use -[NSError (NSFileProviderError) fileProviderErrorForRejectedDeletionOfItem:] to build an error with this code.
-     \see -[NSError (NSFileProviderError) fileProviderErrorForRejectedDeletionOfItem:]
+     \note Please use -[NSError (NSFileProviderError) fileProviderErrorForOutOfDateItem:] to build an error with this code.
+     \see -[NSError (NSFileProviderError) fileProviderErrorForOutOfDateItem:]
      */
-    NSFileProviderErrorDeletionRejected FILEPROVIDER_API_AVAILABILITY_V3 = -1006,
+    NSFileProviderErrorVersionOutOfDate FILEPROVIDER_API_AVAILABILITY_V3 = -1006,
 
     /** We're trying to non-recursively delete a non-empty directory
      */
     NSFileProviderErrorDirectoryNotEmpty FILEPROVIDER_API_AVAILABILITY_V3 = -1007,
 
+
     /**
      Returned by NSFileProviderManager if no provider could be found in the application
      */
@@ -77,20 +78,12 @@
      Returned by NSFileProviderManager if the provider registered in the system is a newer version than the one corresponding to this app.
      */
     NSFileProviderErrorNewerExtensionVersionFound FILEPROVIDER_API_AVAILABILITY_V3 = -2004,
-
-    /**
-     Returned by NSFileProviderManager if a barrier failed for a sync-related error.
-
-     If the failure is caused by a specific item, the NSFileProviderErrorItemKey will be set to the corresponding item identifier
-     and the NSUnderlyingErrorKey will be set to the error encountered by that item.
-     */
-    NSFileProviderErrorCannotSynchronize FILEPROVIDER_API_AVAILABILITY_V3 = -2005
 } FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
 @interface NSError (NSFileProviderError)
 + (instancetype)fileProviderErrorForCollisionWithItem:(NSFileProviderItem)existingItem FILEPROVIDER_API_AVAILABILITY_V2_V3;
 + (instancetype)fileProviderErrorForNonExistentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier FILEPROVIDER_API_AVAILABILITY_V2_V3;
-+ (instancetype)fileProviderErrorForRejectedDeletionOfItem:(NSFileProviderItem)updatedVersion NS_SWIFT_NAME(fileProviderErrorForRejectedDeletion(of:)) FILEPROVIDER_API_AVAILABILITY_V3;
++ (instancetype)fileProviderErrorForOutOfDateItem:(NSFileProviderItem)updatedVersion NS_SWIFT_NAME(fileProviderErrorForOutOfDateItem(_:)) FILEPROVIDER_API_AVAILABILITY_V3;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-08-10 13:41:01.000000000 -0400
@@ -8,8 +8,6 @@
 #import <FileProvider/NSFileProviderDefines.h>
 #import <Foundation/Foundation.h>
 
-@class UTType;
-
 NS_ASSUME_NONNULL_BEGIN
 
 typedef NSString *NSFileProviderItemIdentifier NS_EXTENSIBLE_STRING_ENUM;
@@ -59,44 +57,42 @@
  */
 FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderTrashContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.trashContainer) FILEPROVIDER_API_AVAILABILITY_V3;
 
+/**
+ A version blob, used for either structure or content.
+
+ Version blobs are limited to 128 bytes in size.
+ */
+typedef NSData *NSFileProviderVersionData NS_TYPED_EXTENSIBLE_ENUM;
+
 FILEPROVIDER_API_AVAILABILITY_V3
 @interface NSFileProviderItemVersion : NSObject
 
 /**
  Items versions have two distinct components, one for the file contents and one
- for metadata.
-
- Components are limited to 128 bytes in size.
+ for metadata.  Bumping the right component on a change allows for important
+ optimizations.
  */
-- (instancetype)initWithContentVersion:(NSData *)contentVersion
-                       metadataVersion:(NSData *)metadataVersion;
+- (instancetype)initWithContentVersion:(NSFileProviderVersionData)contentVersion
+                       metadataVersion:(NSFileProviderVersionData)metadataVersion;
 
 /**
- Version data for the content of the file.
- 
- This property is used by the system for two purposes: if the contentVersion changes,
- - the system assumes that the contents have changed and will trigger a redownload if
-   necessary. The exception to this is the case where the extension accepts a content
-   sent by the system when replying to a createItemBasedOnTemplate or modifyItem call
-   with shouldFetchContent set to NO.
- - the thumbnail cache is invalidated
+ Version data for the content of the file.  The system will typically ask for a
+ new download of the file if this field changes and the file was already
+ downloaded.
+
+ This property is used to invalidate the thumbnail cache maintained by the system.
 
  Note that the resource fork of the file is considered content, so this version
  data should change when either the data fork or the resource fork changes.
  */
-@property (nonatomic, readonly) NSData *contentVersion;
+@property (nonatomic, readonly) NSFileProviderVersionData contentVersion;
 
 /**
  Version data for the metadata of the item, i.e everything but the data fork and
- the resource fork.
- 
- The system will store this version, but otherwise ignore it:
- - metadata changes on an item will be applied even if the metadataVersion remains unchanged
- - if the metadata version changes without any corresponding observable changes in the metadata returned
-   to the system, the system will simply store the updated metadata version (to return it as the base version
-   of a possible future change request).
+ the resource fork.  The system will typically update a dataless representation
+ of the file if this changes; but it will not ask for a new download.
  */
-@property (nonatomic, readonly) NSData *metadataVersion;
+@property (nonatomic, readonly) NSFileProviderVersionData metadataVersion;
 
 @end
 
@@ -132,9 +128,6 @@
     /** Indicates that the item can be deleted */
     NSFileProviderItemCapabilitiesAllowsDeleting    = 1 << 5,
 
-    /** Indicates that the item can be evicted. */
-    NSFileProviderItemCapabilitiesAllowsEvicting FILEPROVIDER_API_AVAILABILITY_V3 = 1 << 6,
-
     /**
      Indicates that items can be imported to the folder. If set on a file,
      this is equivalent to @c .allowsWriting.
@@ -154,28 +147,17 @@
         | NSFileProviderItemCapabilitiesAllowsRenaming
         | NSFileProviderItemCapabilitiesAllowsTrashing
         | NSFileProviderItemCapabilitiesAllowsDeleting
-#if TARGET_OS_OSX
-        | NSFileProviderItemCapabilitiesAllowsEvicting
-#endif
 };
 
-FILEPROVIDER_API_AVAILABILITY_V3
-typedef NS_OPTIONS(NSUInteger, NSFileProviderFileSystemFlags) {
-    /// Item has the POSIX user-executable (u+x) permission.
-    NSFileProviderFileSystemUserExecutable      = 1 << 0,
-
-    /// Item has the POSIX user-readable (u+r) permission.
-    NSFileProviderFileSystemUserReadable        = 1 << 1,
-
-    /// Item has the POSIX user-writable (u+w) permission.
-    NSFileProviderFileSystemUserWritable        = 1 << 2,
+@protocol NSFileProviderItemFlags <NSObject>
 
-    /// Item should not be presented in the file viewers.
-    NSFileProviderFileSystemHidden              = 1 << 3,
+@property (nonatomic, readonly, getter=isUserExecutable) BOOL userExecutable;
+@property (nonatomic, readonly, getter=isUserReadable) BOOL userReadable;
+@property (nonatomic, readonly, getter=isUserWritable) BOOL userWritable;
 
-    /// The extension of the item should not be presented in the file viewers.
-    NSFileProviderFileSystemPathExtensionHidden = 1 << 4,
-};
+@property (nonatomic, readonly, getter=isHidden) BOOL hidden;
+@property (nonatomic, readonly, getter=isPathExtensionHidden) BOOL pathExtensionHidden;
+@end
 
 @protocol NSFileProviderItem <NSObject>
 
@@ -202,25 +184,12 @@
  */
 @property (nonatomic, readonly, copy) NSString *filename;
 
-@optional
-
 /**
- ContentType (UTType) for the item.
-
- An item should implement at least one of typeIdentifier and contentType. Note
- that typeIdentifier is required on iOS 13 and earlier.
+ Uniform type identifier (UTI) for the item
  */
-@property (nonatomic, readonly, copy) UTType *contentType API_AVAILABLE(ios(14.0), macos(11.0));
+@property (nonatomic, readonly, copy) NSString *typeIdentifier;
 
-/**
- Uniform type identifier (UTI) for the item.
-
- An item should implement at least one of typeIdentifier and contentType. Note
- that typeIdentifier is required on iOS 13 and earlier.
- */
-@property (nonatomic, readonly, copy) NSString *typeIdentifier
-    API_DEPRECATED_WITH_REPLACEMENT("contentType", ios(11.0, API_TO_BE_DEPRECATED))
-    API_UNAVAILABLE(macos);
+@optional
 
 /**
  The capabilities of the item.  This controls the list of actions that the UI
@@ -229,11 +198,10 @@
 @property (nonatomic, readonly) NSFileProviderItemCapabilities capabilities;
 
 /**
- File System level flags.
-
- This includes POSIX permissions and presentation options for the item.
+ The flags of the item. Flags define on-disk properties of the item but are
+ also taken into account by the UI to determine item actions.
  */
-@property (nonatomic, readonly) NSFileProviderFileSystemFlags fileSystemFlags FILEPROVIDER_API_AVAILABILITY_V3;
+@property (nonatomic, readonly, strong, nullable) id <NSFileProviderItemFlags> flags FILEPROVIDER_API_AVAILABILITY_V3;
 
 @property (nonatomic, readonly, copy, nullable) NSNumber *documentSize;
 @property (nonatomic, readonly, copy, nullable) NSNumber *childItemCount;
@@ -247,10 +215,7 @@
  based on a set of rules largely inferred from the name of the extended
  attribute.  Extended attributes named with xattr_name_with_flags(XATTR_FLAG_SYNCABLE)
  will be listed in this dictionary; some extended attributes introduced before
- this API are also whitelisted for sync. The provider can declare of list of
- attributes it wants to sync even if the system heuristic won't consider those
- as syncable. For this, it can add a list of xattr names in the Info.plist of the
- extension under the key NSExtensionFileProviderAdditionalSyncableExtendedAttributes.
+ this API are also whitelisted for sync.
 
  Syncable xattrs are capped in size to about 32KiB total for a given item.
  When the set of extended attributes on a file is larger than that, the system
@@ -273,10 +238,10 @@
  them when a file is rendered dataless.  I.e extended attributes are considered
  metadata, not content.  The resource fork however is considered content and
  will not be included in this dictionary.  Local changes to the resource fork
- will be communicated under NSFileProviderItemContents.  Remote changes to
+ will be communicated under NSFileProviderItemFieldContents.  Remote changes to
  the resource fork should bump itemVersion.contentVersion.
  */
-@property (nonatomic, readonly, strong) NSDictionary <NSString *, NSData *> *extendedAttributes FILEPROVIDER_API_AVAILABILITY_V3;
+@property (nonatomic, readonly, strong, nullable) NSDictionary <NSString *, NSData *> *extendedAttributes FILEPROVIDER_API_AVAILABILITY_V3;
 
 
 /*
@@ -396,7 +361,7 @@
 /**
  The version is used to track which version of an item has been modified when informing a provider about changes. It is also used to invalidate the thumbnail cache.
  */
-@property (nonatomic, strong, readonly) NSFileProviderItemVersion *itemVersion FILEPROVIDER_API_AVAILABILITY_V3;
+@property (nonatomic, strong, readonly, nullable) NSFileProviderItemVersion *itemVersion FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
  The target of a symlink.
@@ -423,8 +388,8 @@
                 on first item in hierarchy that has a given value. (only present for Move/ImportHere)
             - `action` : the action that is being performed
                  'Move'       : moving items within the same provider
-                 'MoveOut' : moving items out of the provider
-                 'MoveIn'    : importing item(s) into a folder/root of the provider
+                 'Export'     : moving items out of the provider
+                 'ImportHere' : importing item(s) into a folder/root of the provider
                  'Trash'      : trashing item(s)
                  'Delete'     : deleting item(s)
             - `sourceItem` : current item that the predicate is evaluating (only present for Move/Export)
@@ -446,8 +411,8 @@
             - `Continue` *string*, the string for the continue button - default value if not specified
             - `Cancel` *string*, the string for the cancel button - default value if not specified
         - `RecoveryOptions` (optional)
+            - Can only remove continue button
             - `Continue` *bool*, the boolean for whether to have a continue button - default value is YES if not specified
-            - `Destructive` *bool*, the boolean for whether continuing is a destructive action - default value is NO if not specified
     - `SubInteractions `: *dictionary* (same as `NSFileProviderUserInteractions`)
 
  For each interaction, either Alert or SubInteractions must be specified. SubInteractions will be evaluated if the main ActivationRule evaluates to
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-08-10 13:41:01.000000000 -0400
@@ -14,7 +14,7 @@
 
 @class NSURLSessionTask;
 @class NSFileProviderDomain;
-@class NSFileProviderRequest;
+
 
 /**
  The file provider manager allows you to communicate with the file provider
@@ -74,11 +74,9 @@
 /**
  Return the user visible URL for an item identifier.
 
- The caller must use file coordination (see NSFileCoordinator) if it wishes to read the
- content or list the children of the URL. The caller should not try to manipulate files
- in the user visible location. All changes coming from the provider should go through
- updates in the working set that will be applied to the user visible items by the
- system.
+ Calling this method marks the calling process in such a way that accessing
+ files will not trigger materialization; instead, accesses to unmd
+ files will fail with EDEADLK.
  */
 - (void)getUserVisibleURLForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier completionHandler:(void (^)(NSURL * __nullable userVisibleFile, NSError * __nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3 NS_SWIFT_NAME(getUserVisibleURL(for:completionHandler:));
 
@@ -123,22 +121,6 @@
 @property(nonatomic, readonly) NSURL *documentStorageURL;
 
 /**
- A temporary directory suitable to store files that will be exchanged with the system.
-
- The returned URL is guaranteed to be on the same volume as the user visible URL, making sure the system
- can atomatically clone/move files from that location to the user visible URL. The provider can also use
- that directory as a target for moves and clones of content URL passed to createItemBasedOnTemplate
- or modifyItem.
-
- If the system cannot find a suitable directory, this calls will fail. This could happen e.g. if the domain
- does not exist.
-
- This call will not fail when called from the extension process with an active instance of the extension
- for that domain.
- */
-- (nullable NSURL *)temporaryDirectoryURLWithError:(NSError **)error FILEPROVIDER_API_AVAILABILITY_V3;
-
-/**
  Writes out a placeholder at the specified URL. The placeholder is used in place
  of the actual file for operations that do not require the file's actual data to
  be on disk:
@@ -188,17 +170,6 @@
  */
 + (void)removeAllDomainsWithCompletionHandler:(void(^)(NSError *_Nullable error))completionHandler;
 
-/**
- Cancel throttling applied by the system to any item because of that error.
- 
- This call supports 3 types of errors:
- - NSFileProviderErrorNotAuthenticated
- - NSFileProviderErrorInsufficientQuota
- - NSFileProviderErrorServerUnreachable
- */
-- (void)signalErrorResolved:(NSError *)error completionHandler:(void(^)(NSError *_Nullable error))completionHandler
-    FILEPROVIDER_API_AVAILABILITY_V3;
-
 @end
 
 @interface NSFileProviderManager (MaterializedSet)
@@ -229,7 +200,7 @@
  The URL is expected to point to a directory. That directory will be moved away, its
  ownership being taken by the system. From this point, your extension's
  createItemFromTemplate method will be called for every item found in the directory
- with the special NSFileProviderCreateItemMayAlreadyExist option.
+ with the special NSFileProviderCreateItemOptionsItemMayAlreadyExist option.
 
  In case a domain with the same name already exists in the file provider manager, the
  call will fail with the code NSFileWriteFileExistsError. The URL will remain untouched.
@@ -254,7 +225,7 @@
  This can be called by an extension in case it has lost track of its synchronisation state
  and as a consequence is not able to guarantee the stability of the itemIdentifiers anymore.
  In that case, the system will trigger a scan of any data that is cached on disk and call
- createItemBasedOnTemplate with the special NSFileProviderCreateItemMayAlreadyExist
+ createItemBasedOnTemplate with the special NSFileProviderCreateItemOptionsItemMayAlreadyExist
  option so that the extension can specify the new itemIdentifier for those items. The provided
  item identifier is inclusive, meaning the specified item will be re-import as well as any
  children in case it is a container.
@@ -290,40 +261,17 @@
  Request that the system removes an item from its cache.
 
  This removes the contents of a file, or the metadata and contents of all the
- files in a directory.
-
- Note that directory eviction is not available yet. Attempt to evict a directory will
- fail with NSCocoaErrorDomain.NSFeatureUnsupportedError.
+ files in a directory.  It resets the download policies of all the evicted
+ items back to the default policy.
 
  The completion handler is called when the item has been evicted from disk.
  */
 - (void)evictItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
               completionHandler:(void (^)(NSError * _Nullable error))completionHandler
-    NS_SWIFT_NAME(evictItem(identifier:completionHandler:))
     FILEPROVIDER_API_AVAILABILITY_V3;
 
 @end
 
-@interface NSFileProviderManager (Barrier)
-
-/**
- Wait for all changes on disk in the sub-hierarchy of the item to be acknowledged by the extension.
-
- This call can be used to guarantee operation ordering in a sub-hierarchy of the provider. The completion
- handler is called when all the changes for descendents of the item have been acknowledged by the extension.
- If any error is met during that process, an error will be raised, in which case the caller should not
- assume all the changes have been received.
-
- This call will only wait for changes affecting items that were descendents (recursively) of the requested
- item, but will not consider the item itself. As a consequence, that call can be used from within a call
- to -[NSFileProviderReplicatedExtension modifyItem:baseVersion:changedFields:contents:options:completionHandler:].
- Also note that the call will return immediately on items that are not directories.
- */
-- (void)waitForChangesOnItemsBelowItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-                                   completionHandler:(void (^)(NSError * _Nullable error))completionHandler
-    NS_SWIFT_NAME(waitForChanges(below:completionHandler:))
-    FILEPROVIDER_API_AVAILABILITY_V3;
-@end
 
 @interface NSFileProviderManager (Stabilization)
 
@@ -340,20 +288,4 @@
 - (void)waitForStabilizationWithCompletionHandler:(void(^)(NSError * _Nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
 @end
 
-typedef NS_OPTIONS(NSUInteger, NSFileProviderManagerDisconnectionOptions) {
-    /*
-     A temporary disconnection would be used during e.g. an update; a non-temporary disconnection would be used in preparation of a log-out.
-     */
-    NSFileProviderManagerDisconnectionOptionsTemporary = 1 << 0,
-} FILEPROVIDER_API_AVAILABILITY_V3 NS_SWIFT_NAME(NSFileProviderManager.DisconnectionOptions);
-
-@interface NSFileProviderManager (Disconnection)
-- (void)disconnectWithReason:(NSString *)localizedReason
-                     options:(NSFileProviderManagerDisconnectionOptions)options
-           completionHandler:(void(^)(NSError * _Nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3
-    NS_SWIFT_NAME(disconnect(reason:options:completionHandler:));
-
-- (void)reconnectWithCompletionHandler:(void(^)(NSError * _Nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2020-08-13 09:32:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2020-07-01 16:46:25.000000000 -0400
@@ -47,7 +47,7 @@
      When all the items pending reimport have been processed, the system
      will call -[NSFileProviderExtension importDidFinishWithCompletionHandler:].
      */
-    NSFileProviderCreateItemMayAlreadyExist = 1 << 0,
+    NSFileProviderCreateItemOptionsItemMayAlreadyExist = 1 << 0,
 } FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
@@ -57,7 +57,7 @@
     /**
      The deletion of the item is recursive.
      */
-    NSFileProviderDeleteItemRecursive = 1 << 0
+    NSFileProviderDeleteItemOptionsRecursive = 1 << 0
 } FILEPROVIDER_API_AVAILABILITY_V3;
 
 typedef NS_OPTIONS(NSUInteger, NSFileProviderModifyItemOptions) {
@@ -66,28 +66,28 @@
      when two directories are being merged together. When this happens some items may be merged to the
      same directory and we end up in a situation where the merged contains may also exist.
 
-     This is similar to NSFileProviderCreateItemMayAlreadyExist
+     This is similar to NSFileProviderCreateItemOptionsItemMayAlreadyExist
      */
-    NSFileProviderModifyItemMayAlreadyExist = 1 << 0,
+    NSFileProviderModifyItemOptionsItemMayAlreadyExist = 1 << 0,
 } FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
- NSFileProviderItemContents corresponds to the item's contents.
+ NSFileProviderItemFieldContents corresponds to the item's contents.
 
  Each subsequent field corresponds to a property on NSFileProviderItem that can
  change.
  */
-typedef NS_OPTIONS(NSUInteger, NSFileProviderItemFields) {
-    NSFileProviderItemContents = 1 << 0,
-    NSFileProviderItemFilename = 1 << 1,
-    NSFileProviderItemParentItemIdentifier = 1 << 2,
-    NSFileProviderItemLastUsedDate = 1 << 3,
-    NSFileProviderItemTagData = 1 << 4,
-    NSFileProviderItemFavoriteRank = 1 << 5,
-    NSFileProviderItemCreationDate = 1 << 6,
-    NSFileProviderItemContentModificationDate = 1 << 7,
-    NSFileProviderItemFileSystemFlags = 1 << 8,
-    NSFileProviderItemExtendedAttributes = 1 << 9,
+typedef NS_OPTIONS(NSUInteger, NSFileProviderItemField) {
+    NSFileProviderItemFieldContents = 1 << 0,
+    NSFileProviderItemFieldFilename = 1 << 1,
+    NSFileProviderItemFieldParentItemIdentifier = 1 << 2,
+    NSFileProviderItemFieldLastUsedDate = 1 << 3,
+    NSFileProviderItemFieldTagData = 1 << 4,
+    NSFileProviderItemFieldFavoriteRank = 1 << 5,
+    NSFileProviderItemFieldCreationDate = 1 << 6,
+    NSFileProviderItemFieldContentModificationDate = 1 << 7,
+    NSFileProviderItemFieldFlags = 1 << 8,
+    NSFileProviderItemFieldExtendedAttributes = 1 << 9,
 } FILEPROVIDER_API_AVAILABILITY_V3;
 
 #pragma mark - Extension with FPFS support
@@ -121,30 +121,9 @@
  the very item that the enumeration was started on.
 
  If returning nil, you must set the error out parameter.
-
- Error cases:
- ------------
- If containerItemIdentifier is NSFileProviderTrashContainerItemIdentifier and
- the extension does not support trashing items, then it should fail the call
- with the NSFeatureUnsupportedError error code from the NSCocoaErrorDomain
- domain.
-
- If the item requested containerItemIdentifier does not exist in the provider,
- the extension should fail with NSFileProviderErrorNoSuchItem. In that case,
- the system will consider the item has been deleted and attempt to delete the
- item from disk.
-
- The extension can also report the NSFileProviderErrorNotAuthenticated,
- NSFileProviderErrorServerUnreachable in case the item cannot be fetched
- because of the current state of the system / domain. In that case, the
- system will present an appropriate error message and back off until the
- next time it is signalled.
-
- Any other error will be considered to be transient and will cause the
- enumeration to be retried.
  */
 - (nullable id<NSFileProviderEnumerator>)enumeratorForContainerItemIdentifier:(NSFileProviderItemIdentifier)containerItemIdentifier
-                                                                      request:(NSFileProviderRequest *)request
+                                                                      request:(nullable NSFileProviderRequest *)request
                                                                         error:(NSError **)error
     NS_SWIFT_NAME(enumerator(for:request:));
 
@@ -174,28 +153,10 @@
 
 /**
  Fetch the metadata for the item with the provider identifier.
-
- Error cases:
- ------------
- If the metadata lookup fails because the item is unknown, the call should
- fail with the NSFileProviderErrorNoSuchItem error. In that case, the system
- will consider the item has been removed from the domain and will attempt to
- delete it from disk. In case that deletion fails because there are local
- changes on this item, the system will re-create the item using createItemBasedOnTemplate.
-
- The extension can also report the NSFileProviderErrorNotAuthenticated,
- NSFileProviderErrorServerUnreachable in case the item cannot be fetched
- because of the current state of the system / domain. In that case, the
- system will present an appropriate error message and back off until the
- next time it is signalled.
-
- Any other error will be considered to be transient and will cause the
- lookup to be retried.
  */
 - (NSProgress *)itemForIdentifier:(NSFileProviderItemIdentifier)identifier
-                          request:(NSFileProviderRequest *)request
                 completionHandler:(void(^)(NSFileProviderItem _Nullable, NSError * _Nullable))completionHandler
-    NS_SWIFT_NAME(item(for:request:completionHandler:));
+    NS_SWIFT_NAME(item(for:completionHandler:));
 
 /**
  Download the item for the given identifier and return it via the completion handler.
@@ -212,29 +173,10 @@
  The requestedVersion parameter specifies which version should be returned. A nil value
  means that the latest known version should be returned. Except for the error case, the
  version of the returned item is assumed to be identical to what was requested.
-
- Error cases:
- ------------
- If the download fails because the item is unknown, the call should
- fail with the NSFileProviderErrorNoSuchItem error. In that case, the system
- will consider the item has been removed from the domain and will attempt to
- delete it from disk. In case that deletion fails because there are local
- changes on this item, the system will re-create the item using createItemBasedOnTemplate.
-
- If the user does not have access to the content of the file, the provider
- can fail the call with NSCocoaErrorDomain and code NSFileReadNoPermissionError.
- That error will then be presented to the user. The extension can also report
- the NSFileProviderErrorNotAuthenticated, NSFileProviderErrorServerUnreachable
- in case the item cannot be fetched because of the current state of the system / domain.
- In those cases, the system will present an appropriate error message and back off
- until the next time it is signalled.
-
- Any other error will be considered to be transient and will cause the
- download to be retried.
  */
 - (NSProgress *)fetchContentsForItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                                            version:(nullable NSFileProviderItemVersion *)requestedVersion
-                                           request:(NSFileProviderRequest *)request
+                                           request:(nullable NSFileProviderRequest *)request
                                  completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler
     NS_SWIFT_NAME(fetchContents(for:version:request:completionHandler:));
 
@@ -246,23 +188,20 @@
  of fields to conside in that object is defined by the fields parameter. Fields
  not listed should be considered as not being defined.
 
- If the item is a document, the contents should be fetched from the provided
+ If the item is a document, the contents should be fetched from provided
  URL. Otherwise url will be nil. If the item is a symbolic link, the target
  path is provided by the symlinkTargetPath of the itemTemplate.
 
  The system is setting the itemIdentifier of the itemTemplate to a unique value that
  is guaranteed to stay the same for a given item in case the creation is replayed
  after a crash. That itemIdentifier is not intended to be the identifier assigned
- to the item by the provider.
-
- In the completion block, the createdItem is expected to reflect the properties of the
- newly created item, which usually means matching the properties passed in by the
- template. An exception is the itemIdentifier which should be the identifier assigned
- to that item by the provider rather than the identifier passed in through the template.
- If the provider reuses an existing identifier, the item that used that identifier will
- be removed from disk, replaced by the createdItem. If the item is a directory, the two
- directories will be merged and the items from the existing one will be modified with
- the NSFileProviderModifyItemMayAlreadyExist option set.
+ to the item by the provider. In the completion block, the createdItem is expected
+ to have its properties matching the values of the item properties with the exception
+ of the itemIdentifier which should be the identifier assigned to that item by the
+ provider. If the provider reuses an existing identifier, the item that used that
+ identifier will be removed from disk, replaced by the createdItem. If the item is
+ directory, the two directories will be merged and the items from the existing one
+ will be modified with the NSFileProviderModifyItemOptionsItemMayAlreadyExist option set.
 
  If the provider is not able to apply all the fields at once, it should return a
  set of stillPendingFields in its completion handler. In that case, the system will
@@ -275,7 +214,7 @@
  in the completion handler. The content from the provider will then be fetched
  and propagated to disk.
 
- In case the NSFileProviderCreateItemMayAlreadyExist option
+ In case the NSFileProviderCreateItemOptionsItemMayAlreadyExist option
  is passed, the content may be nil if the item is found by the system without any
  associated content. In that case, you should return a nil item if you are not
  able to match the created item with an existing item from the provider.
@@ -290,50 +229,31 @@
  createdItem without any error. In that case, the source item will be deleted
  from disk. If the extension does not wish to synchronise the item, while still
  keeping it on disk, it should still import it locally, but not sync it to its
- server, and return a valid createItem object. The non-imported item should be
- marked as being excluded from sync and should not declare the evictable capability.
+ server, and return a valid createItem object.
 
  The progress returned by createItemBasedOnTemplate is expected to include the
- upload progress of the item and will be presented in the user interface until
- the completion handler is called.
-
- Creation is gated by the NSFileProviderItemCapabilitiesAllowsAddingSubItems
- capability on the parent folder on a UI level, but direct file system changes
- (e.g. from Terminal) can still result in changes that must be handled.
-
- Error cases:
- ------------
- If the creation fails because the target directory does not exist, the extension
- must fail the creation using the NSFileProviderErrorNoSuchItem error code. In
- that case, the system will attempt the re-create the parent directory.
-
- In case the location of the new item is already in use by another item, the extension
- can chose to either resolve the collision by moving one of the items
- away, or reject the creation with the NSFileProviderErrorFilenameCollision
- error code. In that error case, the system will be responsible for resolving the
- collision, by renaming one of the colliding items. When the collision is resolved,
- the system will call createItemBasedOnTemplate again.
-
- The extension can also report the NSFileProviderErrorNotAuthenticated,
- NSFileProviderErrorServerUnreachable or NSFileProviderErrorInsufficientQuota
- in case the modification cannot be applied because of the current state of the
- system / domain. In that case, the system will present an appropriate error
- message and back off until the next time it is signalled.
- The provider can signal the error resolution by calling signalErrorResolved:completionHandler:.
-
- Any other error will be considered to be transient and will cause the
- creation to be retried.
+ upload progress if any, even if the provider chose to call the completion handler
+ before the upload finishes. For example, the provider might decide to call the
+ completion handler as soon as the metadata have been stored in a local database.
+
+ Upload errors (such as NSFileProviderErrorInsufficientQuota) should be handled
+ with a subsequent update to the item, setting its uploadingError property.
+ Upload errors should not prevent creating or importing a document, because they
+ can be resolved at a later date (for example, when the user has quota again.)
+
+ Other errors will be presented to the user, but are unexpected.  If you want to
+ prevent creation in a given directory, then the directory item's capacities
+ should exclude NSFileProviderItemCapabilitiesAllowsAddingSubItems.
  */
 - (NSProgress *)createItemBasedOnTemplate:(NSFileProviderItem)itemTemplate
-                                   fields:(NSFileProviderItemFields)fields
+                                   fields:(NSFileProviderItemField)fields
                                  contents:(nullable NSURL *)url
                                   options:(NSFileProviderCreateItemOptions)options
-                                  request:(NSFileProviderRequest *)request
                         completionHandler:(void (^)(NSFileProviderItem _Nullable createdItem,
-                                                    NSFileProviderItemFields stillPendingFields,
+                                                    NSFileProviderItemField stillPendingFields,
                                                     BOOL shouldFetchContent,
                                                     NSError * _Nullable error))completionHandler
-NS_SWIFT_NAME(createItem(basedOn:fields:contents:options:request:completionHandler:));
+NS_SWIFT_NAME(createItem(basedOn:fields:contents:options:completionHandler:));
 
 /**
  Informs the provider that an item or its metadata have changed. More than one
@@ -353,62 +273,29 @@
  content from the provider will then be fetched and propagated to disk.
 
  If the item modification results from the parent directory being merged into another
- directory, the NSFileProviderModifyItemMayAlreadyExist flag will be passed
+ directory, the NSFileProviderModifyItemOptionsItemMayAlreadyExist flag will be passed
  to the call.
 
  The provider can chose to merge two existing items when receiving modifyItem. In that
  case, the item returned should carry the itemIdentifier of the item with which the
- item will be merged and well as the resulting state of that item. The system will then
+ item will be merged and well as the resulting state of the item. The system will then
  keep one of the items (the one whose itemIdentifier was returned) and remove
  the other one from disk. In case of directories, the content of the two directories
  is merged and sub-items will be modified with the
- NSFileProviderModifyItemMayAlreadyExist flag set.
+ NSFileProviderModifyItemOptionsItemMayAlreadyExist flag set.
 
  The progress returned by modifyItem is expected to include the upload progress if any,
  even if the provider chose to call the completion handler before the upload finishes.
  For example, the provider might decide to call the completion handler as soon as the
  metadata have been stored in a local database.
-
- Modifications are gated by the corresponding capabilities of the item on a UI level,
- but direct file system changes (e.g. from Terminal) can still result in changes that
- must be handled.
-
- Error cases:
- ------------
- The extension may fail the modification if the modified item does not exist
- anymore. In that case, the extension should fail the call the
- NSFileProviderErrorNoSuchItem error code. The system will attempt to delete
- the item on disk. If the item on disk actually has changes since this call
- to modifyItem, then it will be re-created by a call to createItemBasedOnTemplate.
- Likewise, if the item is reparented to a parent that no longer exists, the extension
- may return a NSFileProviderErrorNoSuchItem error with the parent item.
-
- In case the modification updates the location of the item and another item is
- already known at this location, the extension can chose to either resolve the
- collision by moving one of the items away, or reject the modification with
- the NSFileProviderErrorFilenameCollision error code. In that error case,
- the system will be responsible for resolving the collision, by renaming one of
- the colliding items. When the collision is resolved, the system will call
- modifyItem again.
-
- The extension can also report the NSFileProviderErrorNotAuthenticated,
- NSFileProviderErrorServerUnreachable or NSFileProviderErrorInsufficientQuota
- in case the modification cannot be applied because of the current state of the
- system / domain. In that case, the system will present an appropriate error
- message and back off until the next time it is signalled.
- The provider can signal the error resolution by calling signalErrorResolved:completionHandler:.
-
- Any other error will be considered to be transient and will cause the
- modification to be retried.
  */
 - (NSProgress *)modifyItem:(NSFileProviderItem)item
                baseVersion:(NSFileProviderItemVersion *)version
-             changedFields:(NSFileProviderItemFields)changedFields
+             changedFields:(NSFileProviderItemField)changedFields
                   contents:(nullable NSURL *)newContents
                    options:(NSFileProviderModifyItemOptions)options
-                   request:(NSFileProviderRequest *)request
          completionHandler:(void(^)(NSFileProviderItem _Nullable item,
-                                    NSFileProviderItemFields stillPendingFields,
+                                    NSFileProviderItemField stillPendingFields,
                                     BOOL shouldFetchContent,
                                     NSError * _Nullable error))completionHandler;
 
@@ -420,56 +307,22 @@
  remove the item from the working set.
 
  This call receives an optional baseVersion which represent the version of the
- item we are trying to delete.
-
- Unless the NSFileProviderDeleteItemRecursive options is passed, the
- deletion of a directory should be non-recursive. If the deletion is recursive
- the provider should take care of reporting the deletion of all the deleted
- items through the working set.
+ item we are trying to delete.  The extension may fail with
+ NSFileProviderErrorVersionOutOfDate if the item does not match the provided
+ baseVersion.
+
+ Unless the NSFileProviderDeleteItemOptionsRecursive options is passed, the
+ deletion of a directory should be non-recursive and the call must fail with
+ NSFileProviderErrorDirectoryNotEmpty if the directory contains some children.
 
  Delete is gated by the capabilities of the removed item with
  NSFileProviderItemCapabilitiesAllowsDeleting.
-
- Modifications are gated by NSFileProviderItemCapabilitiesAllowsDeleting
- of the item on a UI level, but direct file system changes (e.g. from Terminal)
- can still result in changes that must be handled.
-
- Error cases:
- ------------
- The extension may fail the deletion in different scenarios, for instance because
- the baseVersion is out of date or because the user does not have permissions to
- delete the item. In that case the extension should fail the call with the
- NSFileProviderErrorDeletionRejected error code which will cause the system to
- re-create the deleted item on disk based on the latest metadata available from
- the extension.
-
- If the options don't include NSFileProviderDeleteItemRecursive and the
- deletion targets a non-empty directory, the extension must reject the deletion
- with the NSFileProviderErrorDirectoryNotEmpty error code. This error can also
- be reported in case some children of the directory cannot be deleted when
- receiving the NSFileProviderDeleteItemRecursive option. In both cases,
- the system will re-create the deleted item on disk based on the latest metadata
- available from the extension.
-
- If the deletion targets an item that is unknown from the extension because
- that item may have already been deleted remotely, then the extension should
- report a success.
-
- The extension can also report the NSFileProviderErrorNotAuthenticated and
- NSFileProviderErrorServerUnreachable in case the deletion cannot be applied
- because of the current state of the system / domain. In that case, the system
- will present an appropriate error message and back off until the next time it
- is signalled.
-
- Any other error will be considered to be transient and will cause the
- deletion to be retried.
  */
 - (NSProgress *)deleteItemWithIdentifier:(NSFileProviderItemIdentifier)identifier
                              baseVersion:(NSFileProviderItemVersion *)version
                                  options:(NSFileProviderDeleteItemOptions)options
-                                 request:(NSFileProviderRequest *)request
                        completionHandler:(void (^)(NSError * _Nullable))completionHandler
-    NS_SWIFT_NAME(deleteItem(identifier:baseVersion:options:request:completionHandler:));
+    NS_SWIFT_NAME(deleteItem(with:baseVersion:options:completionHandler:));
 
 
 #pragma mark - Optional selectors
@@ -486,7 +339,7 @@
 
  During import, found items will be created via the
  -[NSFileProviderExtension createItemBasedOnTemplate:fields:contents:options:completionHandler:]
- call with the NSFileProviderCreateItemMayAlreadyExist flag set.
+ call with the NSFileProviderCreateItemOptionsItemMayAlreadyExist flag set.
  At the end of an import the -[NSFileProviderExtension importDidFinishWithCompletionHandler:]
  is called.
  */
@@ -539,10 +392,6 @@
  - Call -signalEnumeratorForContainerItemIdentifier: on the working set, i.e the
    container identified by NSFileProviderWorkingSetContainerItemIdentifier;
  - Include this item in the next enumeration of the working set.
-
- Since this method is called on every change of the set of materialized items,
- it is advisable to use it to set a flag and perform any resulting work as a
- timed task rather than performing any work directly.
  */
 - (void)materializedItemsDidChangeWithCompletionHandler:(void (^)(void))completionHandler;
 
@@ -569,7 +418,7 @@
                                            version:(nullable NSFileProviderItemVersion *)requestedVersion
                         usingExistingContentsAtURL:(NSURL *)existingContents
                                    existingVersion:(NSFileProviderItemVersion *)existingVersion
-                                           request:(NSFileProviderRequest *)request
+                                           request:(nullable NSFileProviderRequest *)request
                                  completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler
     NS_SWIFT_NAME(fetchContents(for:version:usingExistingContentsAt:existingVersion:request:completionHandler:));
 
@@ -587,8 +436,7 @@
  @c -[NSFileManager getFileProviderServicesForItemAtURL:] for a specific item URL.
 */
 - (NSProgress *)supportedServiceSourcesForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-                                       completionHandler:(void (^)(NSArray <id <NSFileProviderServiceSource>> * _Nullable, NSError * _Nullable))completionHandler
-    NS_SWIFT_NAME(supportedServiceSources(for:completionHandler:));
+                                       completionHandler:(void (^)(NSArray <id <NSFileProviderServiceSource>> * _Nullable, NSError * _Nullable))completionHandler;
 
 @end
 
@@ -635,14 +483,12 @@
  Perform a custom action identified by `actionIdentifier`, on items identified by
  `itemIdentifiers`.
 
- Custom actions are defined in the File Provider Extension's Info.plist, under the
- `NSExtensionFileProviderActions` key. The format of this key is identical to actions
- defined in a FileProviderUI extension.
+ Custom actions are defined in the File Provider Extension's Info.plist.
  */
 - (NSProgress *)performActionWithIdentifier:(NSFileProviderExtensionActionIdentifier)actionIdentifier
                      onItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers
                           completionHandler:(void (^)(NSError * _Nullable error))completionHandler
-    NS_SWIFT_NAME(performAction(identifier:onItemsWithIdentifiers:completionHandler:));
+    NS_SWIFT_NAME(performAction(with:onItemsWithIdentifiers:completionHandler:));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-08-13 09:32:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-07-01 16:46:25.000000000 -0400
@@ -5,65 +5,19 @@
 //  Copyright © 2018-2020 Apple Inc. All rights reserved.
 //
 
-#import <Foundation/Foundation.h>
-#import <FileProvider/NSFileProviderDefines.h>
+#import <FileProvider/NSFileProviderExtension.h>
 #import <FileProvider/NSFileProviderManager.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSUUID *NSFileProviderRequestingApplicationIdentifier NS_TYPED_EXTENSIBLE_ENUM NS_SWIFT_NAME(NSFileProviderRequest.ApplicationIdentifier);
-
 FILEPROVIDER_API_AVAILABILITY_V3
 @interface NSFileProviderRequest : NSObject
 /**
  An identifier for the application. The identifier is system-specific and will
- change between different installations of the application as well as user sessions.
- */
-@property (nonatomic, readonly, strong) NSFileProviderRequestingApplicationIdentifier requestingApplicationIdentifier;
-
-/**
- The request was made by the sync system, e.g. to update a file to its latest version after a remote update was pushed.
- */
-@property (nonatomic, readonly) BOOL isSystemRequest;
-
-/**
- The request was made by Finder or one of its helpers.
+ change between different installations of the application.
  */
-@property (nonatomic, readonly) BOOL isFileViewerRequest;
-
-/**
- The URL of the requesting executable. This will always be nil unless an MDM profile key is set.
- You can request a one-off lookup gated by a user prompt using - NSFileProviderManager lookupRequestingApplicationIdentifier:
-*/
-@property (nonatomic, readonly, copy, nullable) NSURL *requestingExecutable API_UNAVAILABLE(ios);
+@property (nonatomic, readonly, strong) NSUUID *requestingApplicationIdentifier;
 
 @end
 
-/**
- The reason why attribution is requested. A predefined set of reasons is defined in
- the NSExtensionFileProviderAttributionReasons dictionary in the extension's Info.plist,
- and selected via their key.
- */
-typedef NSString *NSFileProviderRequestAttributionReason NS_TYPED_EXTENSIBLE_ENUM NS_SWIFT_NAME(NSFileProviderRequest.AttributionReason);
-
-@interface NSFileProviderManager (Attribution)
-/**
- Request a one-off lookup of the executable corresponding to a request identifier.
-
- Each lookup is gated by a user prompt.
- Request identifiers are not persistent across login sessions.
- The path returned will reflect the location of the executable at the time the request was made.
-
- Error cases:
- ------------
- NSFileNoSuchFileError - the identifier could not be found
- NSUserCancelledError - the user declined attribution
- NSFeatureUnsupportedError - the attribution reason was undefined
- */
-- (void)lookupRequestingApplicationIdentifier:(NSFileProviderRequestingApplicationIdentifier)app
-                                       reason:(NSFileProviderRequestAttributionReason)reason
-                            completionHandler:(void(^)(NSURL * _Nullable requestingExecutable, NSError * _Nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
-@end
-
-
 NS_ASSUME_NONNULL_END

```