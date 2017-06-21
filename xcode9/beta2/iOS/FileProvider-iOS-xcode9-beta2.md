#FileProvider.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h	2017-05-24 23:50:47.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h	2017-06-09 21:02:01.000000000 -0400
@@ -12,7 +12,7 @@
 #import <FileProvider/NSFileProviderItem.h>
 #import <FileProvider/NSFileProviderManager.h>
 #import <FileProvider/NSFileProviderActions.h>
-#import <FileProvider/NSFileProviderMessaging.h>
+#import <FileProvider/NSFileProviderService.h>
 #import <FileProvider/NSFileProviderThumbnailing.h>
 
 #import <FileProvider/Suppress_UIKit_Declaration.h>
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h	2017-05-24 23:50:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h	2017-06-09 21:27:58.000000000 -0400
@@ -10,12 +10,12 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-/*
+/**
  This category encapsulates common user-driven actions on FileProvider's items.
  */
 @interface NSFileProviderExtension (NSFileProviderActions)
 
-/*
+/**
  Import a document.
 
  The file or package at fileURL should be moved on disk into the file provider's
@@ -75,7 +75,7 @@
      toParentItemIdentifier:(NSFileProviderItemIdentifier)parentItemIdentifier
           completionHandler:(void (^)(NSFileProviderItem _Nullable importedDocumentItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  Create a directory.
 
  This is expected to complete before doing any network.
@@ -97,7 +97,7 @@
          inParentItemIdentifier:(NSFileProviderItemIdentifier)parentItemIdentifier
               completionHandler:(void (^)(NSFileProviderItem _Nullable createdDirectoryItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  Rename a document or a directory.
 
  This is expected to complete before doing any network.
@@ -115,7 +115,7 @@
                           toName:(NSString *)itemName
                completionHandler:(void (^)(NSFileProviderItem _Nullable renamedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  Move an item to a new directory.
 
  This is expected to complete before doing any network.
@@ -129,7 +129,7 @@
         toParentItemWithIdentifier:(NSFileProviderItemIdentifier)parentItemIdentifier
                  completionHandler:(void (^)(NSFileProviderItem _Nullable reparentedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  Move an item to the trash.
 
  In the completion block, property trashedItem.isTrashed should be set to YES.
@@ -153,7 +153,7 @@
 - (void)trashItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
               completionHandler:(void (^)(NSFileProviderItem _Nullable trashedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  Move an item out of the trash.
 
  If parentItemIdentifier is nil, the file provider should attempt to put the
@@ -172,7 +172,7 @@
            toParentItemIdentifier:(nullable NSFileProviderItemIdentifier)parentItemIdentifier
                 completionHandler:(void (^)(NSFileProviderItem _Nullable untrashedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  Delete an item forever.
 
  This is called when the user deletes an item that was already in the Trash and
@@ -185,7 +185,7 @@
 - (void)deleteItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                completionHandler:(void (^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  Mark an item as recently used, or clear its lastUsedDate if nil.
 
  This last used date is the sort key for the recent lists.  It is the primary
@@ -203,7 +203,7 @@
       forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
       completionHandler:(void (^)(NSFileProviderItem _Nullable recentlyUsedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  Tag an item, or untag it if tagData is nil.
 
  The file provider is asked to persist the new tag data on disk, then call the
@@ -223,7 +223,7 @@
  forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
  completionHandler:(void(^)(NSFileProviderItem _Nullable taggedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  Mark a directory as favorite (or no longer favorite if favoriteRank is nil.)
 
  The favorite rank is used to represent the relative order of two favorite
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2017-05-24 23:50:47.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2017-06-09 21:02:01.000000000 -0400
@@ -12,55 +12,54 @@
 
 typedef NSString *NSFileProviderDomainIdentifier NS_EXTENSIBLE_STRING_ENUM;
 
-/*
+/**
  File provider domain.
 
  A file provider domain can be used to represent accounts or different locations
  exposed within a given file provider.
 
  Domains can be registered to the system using
- `-[NSFileProviderMananger addDomain:completionHandler:]`).
+ @c -[NSFileProviderMananger addDomain:completionHandler:]
 
  By default, a file provider extension does not have any domain.
 
  On the extension side, a separate instance of NSFileProviderExtension will be
- created for each `NSFileProviderDomain` registered.  In that case, the
- `NSFileProviderExtension.domain` properties will indicate which domain the
+ created for each @c NSFileProviderDomain registered.  In that case, the
+ @c NSFileProviderExtension.domain properties will indicate which domain the
  NSFileProviderExtension belongs to (or nil if none).
 
  All the files on disk belonging to the same domain must be grouped inside a
  common directory. That directory path is indicated by the
- `pathRelativeToDocumentStorage` property.
+ @p pathRelativeToDocumentStorage property.
  */
 API_AVAILABLE(ios(11.0), macos(10.13))
 @interface NSFileProviderDomain : NSObject
 
-/*
+/**
  Initialize a new NSFileProviderDomain
 
- The file provider extension implementation can pick any `identifier` as it sees
+ The file provider extension implementation can pick any @c identifier as it sees
  fit to identify the group of items.
 
- The `displayName` is a user visible string representing the group of items the
+ @param displayName a user visible string representing the group of items the
  file provider extension is using.
 
- The `pathRelativeToDocumentStorage` is a path relative to
- `NSFileProviderExtension.documentStorageURL`.
-
+ @param pathRelativeToDocumentStorage a path relative to
+ @c NSFileProviderExtension.documentStorageURL.
  */
 - (instancetype)initWithIdentifier:(NSFileProviderDomainIdentifier)identifier displayName:(NSString *)displayName pathRelativeToDocumentStorage:(NSString *)pathRelativeToDocumentStorage;
 
-/*
+/**
  The identifier - as provided by the file provider extension.
  */
 @property (readonly, copy) NSFileProviderDomainIdentifier identifier;
 
-/*
+/**
  The display name shown by the system to represent this domain.
  */
 @property (readonly, copy) NSString *displayName;
 
-/*
+/**
  The path relative to the document storage of the file provider extension.
  Files belonging to this domains should be stored under this path.
  */
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2017-05-24 23:50:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2017-06-09 21:02:01.000000000 -0400
@@ -10,14 +10,14 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-/*
+/**
  A user-defined chunk of data that defines a starting point to enumerate changes from.
 
  The size of a sync anchor should not exceed a combined 500 bytes.
  */
 typedef NSData *NSFileProviderSyncAnchor;
 
-/*
+/**
  A user- or system-defined chunk of data that defines a page to continue the enumeration from.
  Initial enumeration is started from one of the below system-defined pages.
 
@@ -34,7 +34,7 @@
 
 - (void)didEnumerateItems:(NSArray <id<NSFileProviderItem>> *)updatedItems;
 
-/*
+/**
  Call this method after enumerating a full page of items.  If you set a non-nil
  nextPage, -[NSFileProviderEnumerator enumerateItemsToObserver:startingAtPage:]
  might be called with nextPage to enumerate more items.  This is typically
@@ -50,17 +50,17 @@
 
 @protocol NSFileProviderChangeObserver <NSObject>
 
-/*
+/**
  Send updates to existing items, or insert new items.
  */
 - (void)didUpdateItems:(NSArray <id<NSFileProviderItem>> *)updatedItems;
 
-/*
+/**
  Delete existing items.  No-op if the item was unknown.
  */
 - (void)didDeleteItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)deletedItemIdentifiers;
 
-/*
+/**
  Call the following method every so often while sending changes, particularly
  while enumerating changes to NSFileProviderWorkingSetContainerItemIdentifier.
  If the device reboots during an enumeration, it would later resume starting
@@ -81,7 +81,7 @@
 - (void)finishEnumeratingChangesUpToSyncAnchor:(NSFileProviderSyncAnchor)anchor
                                     moreComing:(BOOL)moreComing NS_SWIFT_NAME(finishEnumeratingChanges(upTo:moreComing:));
 
-/*
+/**
  If the enumeration fails with NSFileProviderErrorSyncAnchorExpired, we will
  drop all cached data and start the enumeration over starting with sync anchor
  nil.
@@ -95,7 +95,7 @@
 
 - (void)invalidate;
 
-/*
+/**
  Enumerate items starting from the specified page, typically
  NSFileProviderInitialPageSortedByDate or NSFileProviderInitialPageSortedByName.
 
@@ -115,7 +115,8 @@
 - (void)enumerateItemsForObserver:(id<NSFileProviderEnumerationObserver>)observer
                    startingAtPage:(NSFileProviderPage)page;
 
-/*
+@optional
+/**
  Enumerate changes starting from a sync anchor. This should enumerate /all/
  changes (not restricted to a specific page) since the given sync anchor.
 
@@ -136,11 +137,10 @@
  to receives changes to reconstruct the list of items in this enumeration as if
  starting from an empty list.
  */
-@optional
 - (void)enumerateChangesForObserver:(id<NSFileProviderChangeObserver>)observer
                      fromSyncAnchor:(NSFileProviderSyncAnchor)anchor;
 
-/*
+/**
  Request the current sync anchor.
 
  To keep an enumeration updated, the system will typically
@@ -161,13 +161,11 @@
  */
 - (void)currentSyncAnchorWithCompletionHandler:(void(^)(_Nullable NSFileProviderSyncAnchor currentAnchor))completionHandler;
 
-- (void)currentSyncAnchorWithCompletion:(void(^)(_Nullable NSFileProviderSyncAnchor currentAnchor))completion API_DEPRECATED_WITH_REPLACEMENT("currentSyncAnchorWithCompletionHandler:", ios(11.0, 11.0), macos(10.13, 10.13));
-
 @end
 
 @interface NSFileProviderExtension (NSFileProviderEnumeration)
 
-/*
+/**
  Create an enumerator for an item.
 
  When the user opens the browse tab of the UIDocumentsBrowserViewController and
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2017-05-24 23:50:47.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2017-06-09 21:02:01.000000000 -0400
@@ -13,18 +13,22 @@
 FOUNDATION_EXPORT NSString * const NSFileProviderErrorDomain API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 FOUNDATION_EXPORT NSString * const NSFileProviderErrorCollidingItemKey API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+FOUNDATION_EXPORT NSString * const NSFileProviderErrorNonExistentItemIdentifierKey API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 typedef NS_ENUM(NSInteger, NSFileProviderErrorCode) {
-    NSFileProviderErrorNotAuthenticated  = -1000, /* The user credentials cannot be verified */
-    NSFileProviderErrorFilenameCollision = -1001, /* An item already exists with the same parentItemIdentifier and filename (or with a filename differing only in case.)
-                                                      Please use -[NSError (NSFileProviderError) fileProviderErrorForCollisionWithItem:] to build an error with this code. */
-    NSFileProviderErrorSyncAnchorExpired = -1002, /* The value of the sync anchor is too old, and the system must re-sync from scratch */
-    NSFileProviderErrorInsufficientQuota = -1003, /* The item has not been uploaded because it would push the account over quota */
-    NSFileProviderErrorServerUnreachable = -1004, /* Connecting to the servers failed */
+    NSFileProviderErrorNotAuthenticated  = -1000, /**< The user credentials cannot be verified */
+    NSFileProviderErrorFilenameCollision = -1001, /**< An item already exists with the same parentItemIdentifier and filename (or with a filename differing only in case.)
+                                                       Please use -[NSError (NSFileProviderError) fileProviderErrorForCollisionWithItem:] to build an error with this code. */
+    NSFileProviderErrorSyncAnchorExpired = -1002, /**< The value of the sync anchor is too old, and the system must re-sync from scratch */
+    NSFileProviderErrorInsufficientQuota = -1003, /**< The item has not been uploaded because it would push the account over quota */
+    NSFileProviderErrorServerUnreachable = -1004, /**< Connecting to the servers failed */
+    NSFileProviderErrorNoSuchItem        = -1005  /**< The requested item doesn't exist
+                                                       Please use -[NSError (NSFileProviderError) fileProviderErrorForNonExistentItemWithIdentifier:] to build an error with this code. */
 } API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @interface NSError (NSFileProviderError)
 + (instancetype)fileProviderErrorForCollisionWithItem:(NSFileProviderItem)existingItem API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
++ (instancetype)fileProviderErrorForNonExistentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h	2017-05-24 23:50:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h	2017-06-09 21:02:01.000000000 -0400
@@ -3,9 +3,8 @@
 //
 //  Copyright (c) 2014-2017 Apple Inc. All rights reserved.
 //
-
-#import <FileProvider/NSFileProviderDefines.h>
 #import <Foundation/Foundation.h>
+#import <FileProvider/NSFileProviderDefines.h>
 #import <FileProvider/NSFileProviderItem.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -15,27 +14,34 @@
 API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface NSFileProviderExtension : NSObject
 
-// Should return the URL corresponding to a specific identifier. Fail if it's not a subpath of documentStorageURL.
-// This is a static mapping; each identifier must always return a path corresponding to the same file.
-// By default, this returns the path relative to the path returned by documentStorageURL.
+/**
+ Should return the URL corresponding to a specific identifier. Fail if it's not a subpath of documentStorageURL.
+
+ This is a static mapping; each identifier must always return a path corresponding to the same file. By default, this returns the path relative to the path returned by documentStorageURL.
+ */
 - (nullable NSURL *)URLForItemWithPersistentIdentifier:(NSFileProviderItemIdentifier)identifier;
 - (nullable NSFileProviderItemIdentifier)persistentIdentifierForItemAtURL:(NSURL *)url;
 
 - (nullable NSFileProviderItem)itemForIdentifier:(NSFileProviderItemIdentifier)identifier error:(NSError * _Nullable *)error NS_SWIFT_NAME(item(for:)) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-// This method is called when a placeholder URL should be provided for the item at the given URL.
-//
-// The implementation of this method should call +[NSFileProviderManager writePlaceholderAtURL:withMetadata:error:] with the URL returned by +[NSFileProviderManager placeholderURLForURL:], then call the completion handler.
+/**
+ This method is called when a placeholder URL should be provided for the item at the given URL.
+
+ The implementation of this method should call +[NSFileProviderManager writePlaceholderAtURL:withMetadata:error:] with the URL returned by +[NSFileProviderManager placeholderURLForURL:], then call the completion handler.
+ */
 - (void)providePlaceholderAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler;
 
-// Should ensure that the actual file is in the position returned by URLForItemWithPersistentIdentifier:, then call the completion handler
+/** Should ensure that the actual file is in the position returned by URLForItemWithPersistentIdentifier:, then call the completion handler */
 - (void)startProvidingItemAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(startProvidingItem(at:completionHandler:));
 
-// Called after the last claim to the file has been released. At this point, it is safe for the file provider to remove the content file.
-// Care should be taken that the corresponding placeholder file stays behind after the content file has been deleted.
+/**
+ Called after the last claim to the file has been released. At this point, it is safe for the file provider to remove the content file.
+
+ Care should be taken that the corresponding placeholder file stays behind after the content file has been deleted.
+ */
 - (void)stopProvidingItemAtURL:(NSURL *)url NS_SWIFT_NAME(stopProvidingItem(at:));
 
-// Called at some point after the file has changed; the provider may then trigger an upload
+/** Called at some point after the file has changed; the provider may then trigger an upload */
 - (void)itemChangedAtURL:(NSURL *)url;
 
 @end
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2017-05-24 23:50:30.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2017-06-09 21:02:01.000000000 -0400
@@ -12,13 +12,13 @@
 
 typedef NSString *NSFileProviderItemIdentifier NS_EXTENSIBLE_STRING_ENUM;
 
-/*
+/**
  The root of the hierarchical enumeration, i.e the container enumerated when the
  user starts browsing your file provider.
  */
 FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderRootContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.rootContainer) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  The item identifier representing the working set of documents and directories.
  The working set is the set of items that is relevant to the user on this
  device and should include recently used documents, favorite directories, tagged
@@ -30,26 +30,54 @@
  */
 FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderWorkingSetContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.workingSet) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
-/*
+/**
  The item identifier representing the set of all the directories, used for the
  directory picker presented when the user wants to pick a destination for a
  move or an import.
  */
 FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderAllDirectoriesContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.allDirectories) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
+/**
+ A special value for favorite ranks, to use when no rank was set when the item
+ was favorited.
+ */
+FOUNDATION_EXPORT unsigned long long const NSFileProviderFavoriteRankUnranked API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
 typedef NS_OPTIONS(NSUInteger, NSFileProviderItemCapabilities) {
+    /**
+     Indicates that the file can be opened for reading.  If set on a folder
+     this is equivalent to @c .allowsContentEnumerating.
+     */
     NSFileProviderItemCapabilitiesAllowsReading     = 1 << 0,
+
+    /**
+     Indicates that the file can be opened for writing. If set on a folder,
+     this is equivalent to @c .allowsAddingSubItems.
+     */
     NSFileProviderItemCapabilitiesAllowsWriting     = 1 << 1,
+
+    /** Indicates that the item can be moved to another folder */
     NSFileProviderItemCapabilitiesAllowsReparenting = 1 << 2,
+
+    /** Indicates that the item can be renamed */
     NSFileProviderItemCapabilitiesAllowsRenaming    = 1 << 3,
+
+    /** Indicates that the item can be moved to the trash */
     NSFileProviderItemCapabilitiesAllowsTrashing    = 1 << 4,
+
+    /** Indicates that the item can be deleted */
     NSFileProviderItemCapabilitiesAllowsDeleting    = 1 << 5,
 
-    /*
-     If a folder is not writable then the UI won't allow creating sub folders,
-     importing documents or dropping any item in it.
+    /**
+     Indicates that items can be imported to the folder. If set on a file,
+     this is equivalent to @c .allowsWriting.
      */
     NSFileProviderItemCapabilitiesAllowsAddingSubItems = NSFileProviderItemCapabilitiesAllowsWriting,
+
+    /**
+     Indicates that the folder can be enumerated. If set on a file, this is
+     equivalent to @c .allowsReading.
+     */
     NSFileProviderItemCapabilitiesAllowsContentEnumerating = NSFileProviderItemCapabilitiesAllowsReading,
 
     NSFileProviderItemCapabilitiesAllowsAll =
@@ -65,31 +93,32 @@
 
 @property (nonatomic, readonly, copy) NSFileProviderItemIdentifier itemIdentifier;
 
-/*
+/**
  The parent identifier specifies the parent of the item in the hierarchy.
- 
- When enumerating the root container or a generic container, the parentItemIdentifier of the
- enumerated items is expected to match the enumerated item's identifier.
- When enumerating the working set, the parentItemIdentifier is expected to match the actual
- parent of the item in the hierarchy (ie. it is not NSFileProviderWorkingSetContainerItemIdentifier).
- 
+
+ When enumerating the root container or a generic container, the
+ parentItemIdentifier of the enumerated items is expected to match the
+ enumerated item's identifier.  When enumerating the working set, the
+ parentItemIdentifier is expected to match the actual parent of the item in the
+ hierarchy (ie. it is not NSFileProviderWorkingSetContainerItemIdentifier).
+
  The parent of trashed items and of the root item is ignored.
  */
 @property (nonatomic, readonly, copy) NSFileProviderItemIdentifier parentItemIdentifier;
 
-/*
+/**
  The file or directory name, complete with its file extension.
  */
 @property (nonatomic, readonly, copy) NSString *filename;
 
-/*
+/**
  Uniform type identifier (UTI) for the item
  */
 @property (nonatomic, readonly, copy) NSString *typeIdentifier;
 
 @optional
 
-/*
+/**
  The capabilities of the item.  This controls the list of actions that the UI
  will allow for the item.
  */
@@ -105,7 +134,7 @@
  indications that the item is part of the working set.
  */
 
-/*
+/**
  The date this item was last used.  This is neither the modification date nor
  the last access date exposed in traditional file system APIs, and indicates a
  very clear user intent to use the document.  For example, this is set when the
@@ -118,7 +147,7 @@
  */
 @property (nonatomic, readonly, copy, nullable) NSDate *lastUsedDate;
 
-/*
+/**
  An abstract data blob reprenting the tags associated with the item.  The same
  tags that are available via -[NSURL getResourceValue:forKey:error:] with key
  NSURLTagNamesKey on macOS, except that this data blob may transport more
@@ -128,7 +157,7 @@
  */
 @property (nonatomic, readonly, copy, nullable) NSData *tagData;
 
-/*
+/**
  The presence of a favorite rank indicates that a directory is a favorite.
  Favorite ranks are 64-bit unsigned integers.  The initial value for the first
  item is the time since the unix epoch in milliseconds, but subsequent items are
@@ -136,14 +165,15 @@
  reorders favorites.
 
  When favoriting folders on other platforms, set the rank to the time since the
- unix epoch in milliseconds.  If you set the special value 1, the system will
- figure out the best rank and set it:  please persist and sync the new value.
+ unix epoch in milliseconds.  Special value @(NSFileProviderFavoriteRankUnranked)
+ may be used if no rank is available: the system will then figure out the best
+ rank and set it.  Please persist and sync the new value.
 
  This property must not be shared between users, even if the item is.
  */
 @property (nonatomic, readonly, copy, nullable) NSNumber *favoriteRank;
 
-/*
+/**
  Set on a directory or a document if it should appear in the trash.
  */
 @property (nonatomic, readonly, getter=isTrashed) BOOL trashed;
@@ -154,7 +184,8 @@
  */
 @property (nonatomic, readonly, getter=isUploaded) BOOL uploaded;
 @property (nonatomic, readonly, getter=isUploading) BOOL uploading;
-/*
+
+/**
  Typical uploading errors include
  - NSFileProviderErrorInsufficientQuota
  - NSFileProviderErrorServerUnreachable
@@ -170,13 +201,13 @@
 @property (nonatomic, readonly, getter=isShared) BOOL shared;
 @property (nonatomic, readonly, getter=isSharedByCurrentUser) BOOL sharedByCurrentUser;
 
-/*
+/**
  ownerNameComponents should be nil when sharedByCurrentUser is or the item is not shared.
  */
 @property (nonatomic, strong, readonly, nullable) NSPersonNameComponents *ownerNameComponents;
 @property (nonatomic, strong, readonly, nullable) NSPersonNameComponents *mostRecentEditorNameComponents;
 
-/*
+/**
  The versionIdentifier is used to invalidate the thumbnail in the thumbnail cache.
  A content hash would be a reasonable choice.
 
@@ -184,7 +215,7 @@
  */
 @property (nonatomic, strong, readonly, nullable) NSData *versionIdentifier;
 
-/*
+/**
  This dictionary should be a property list.  This can be used add state
  information to the item.  FileProviderUI actions predicates can access this
  dictionary.
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2017-05-24 23:50:47.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2017-06-09 21:27:58.000000000 -0400
@@ -18,7 +18,7 @@
 
 - (instancetype)init NS_UNAVAILABLE;
 
-/*
+/**
  Call this method either in the app or in the extension.
 
  The file provider manager is the objects that lets you communicate with the file
@@ -26,9 +26,9 @@
  push or when an NSURLSessionTask starts or completes.)  The file provider
  framework will invoke your file provider extension in response to those calls if appropriate.
  */
-+ (instancetype)defaultManager;
+@property (class, readonly, strong) NSFileProviderManager *defaultManager;
 
-/*
+/**
  Call this method either in the app or in the extension to trigger an enumeration,
  typically in response to a push.
 
@@ -57,7 +57,7 @@
  */
 - (void)signalEnumeratorForContainerItemIdentifier:(NSFileProviderItemIdentifier)containerItemIdentifier completionHandler:(void (^)(NSError * __nullable error))completion;
 
-/*
+/**
  Registers the given NSURLSessionTask to be responsible for the specified item.
  A given item can only have one task registered at a time. The task must be suspended
  at the time of calling.
@@ -65,7 +65,7 @@
  */
 - (void)registerURLSessionTask:(NSURLSessionTask *)task forItemWithIdentifier:(NSFileProviderItemIdentifier)identifier completionHandler:(void (^)(NSError * __nullable error))completion;
 
-/*
+/**
  The purpose identifier of your file provider extension. A coordination using a
  file coordinator with this purpose identifier set will not trigger your file
  provider extension. You can use this to e.g. perform speculative work on behalf
@@ -73,7 +73,7 @@
  */
 @property(nonatomic, readonly) NSString *providerIdentifier;
 
-/*
+/**
  The root URL for provided documents. This URL is derived by consulting the
  NSExtensionFileProviderDocumentGroup property on your extension. The document
  storage URL is the folder "File Provider Storage" in the corresponding
@@ -81,7 +81,7 @@
  */
 @property(nonatomic, readonly) NSURL *documentStorageURL;
 
-/*
+/**
  Writes out a placeholder at the specified URL. The placeholder is used in place
  of the actual file for operations that do not require the file's actual data to
  be on disk:
@@ -105,42 +105,34 @@
                  withMetadata:(NSFileProviderItem)metadata
                         error:(NSError **)error;
 
-/*
+/**
  Returns the designated placeholder URL for a given file URL. Used in
  conjunction with writePlaceholderAtURL.
  */
 + (NSURL *)placeholderURLForURL:(NSURL *)url;
 
-/*
+/**
  Register a domain in which items can be stored.
  */
 + (void)addDomain:(NSFileProviderDomain *)domain completionHandler:(void(^)(NSError *_Nullable))completionHandler;
 
-/*
+/**
  Remove a domain.
  */
 + (void)removeDomain:(NSFileProviderDomain *)domain completionHandler:(void(^)(NSError *_Nullable))completionHandler;
 
-/*
+/**
  Get all registered domains.
  */
 + (void)getDomainsWithCompletionHandler:(void (^)(NSArray<NSFileProviderDomain *> *domains, NSError * _Nullable error))completionHandler;
 
-/*
+/**
  Remove all registered domains.
  */
 + (void)removeAllDomainsWithCompletionHandler:(void(^)(NSError *_Nullable))completionHandler;
 
 + (nullable instancetype)managerForDomain:(NSFileProviderDomain *)domain;
 
-/*
- Deprecated methods
- */
-+ (void)addDomain:(NSFileProviderDomain *)domain completion:(void(^)(NSError *_Nullable))completion API_DEPRECATED_WITH_REPLACEMENT("addDomain:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0));
-+ (void)removeDomain:(NSFileProviderDomain *)domain completion:(void(^)(NSError *_Nullable))completion API_DEPRECATED_WITH_REPLACEMENT("removeDomain:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0));
-- (void)signalEnumeratorForContainerItemIdentifier:(NSFileProviderItemIdentifier)containerItemIdentifier  API_DEPRECATED_WITH_REPLACEMENT("signalEnumeratorForContainerItemIdentifier:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0));
-- (void)registerURLSessionTask:(NSURLSessionTask *)task forItemWithIdentifier:(NSFileProviderItemIdentifier)identifier API_DEPRECATED_WITH_REPLACEMENT("registerURLSessionTask:forItemWithIdentifier:completionHandler:", macos(10.13, 10.13), ios(11.0, 11.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMessaging.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMessaging.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMessaging.h	2017-05-24 23:50:47.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMessaging.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,32 +0,0 @@
-//
-//  NSFileProviderMessaging.h
-//  FileProvider
-//
-//  Copyright © 2017 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <FileProvider/NSFileProviderExtension.h>
-#import <FileProvider/NSFileProviderItem.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-// A file provider can override the methods in this category to provide a custom communication
-// channel to client applications.
-
-// The application and the file provider must have agreed on an identifier
-// (NSFileProviderMessageInterfaceName) and a protocol. The app can request a list of available
-// identifiers to verify availability, and request a connection to the exported object.
-
-@interface NSFileProviderExtension (NSFileProviderMessaging)
-
-- (NSArray <NSFileProviderMessageInterfaceName> *)supportedMessageInterfaceNamesForItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-
-- (Protocol *)protocolForMessageInterface:(NSFileProviderMessageInterface *)messageInterface API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-
-- (nullable id)exportedObjectForMessageInterface:(NSFileProviderMessageInterface *)messageInterface itemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier error:(NSError **)error API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
-
-@end
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h	2017-06-09 21:02:01.000000000 -0400
@@ -0,0 +1,56 @@
+//
+//  NSFileProviderService.h
+//  FileProvider
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <FileProvider/NSFileProviderDefines.h>
+#import <FileProvider/NSFileProviderExtension.h>
+#import <FileProvider/NSFileProviderItem.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// TODO: remove me before integrating once Foundation submits
+typedef NSString *NSFileProviderServiceName;
+@class NSXPCListenerEndpoint;
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol NSFileProviderServiceSource
+
+/**
+ The service name that uniquely identifies the service (using reverse domain
+ name notation for you service name is recommended).
+ */
+@property (readonly, copy, nonatomic) NSFileProviderServiceName serviceName;
+
+/**
+ Return an endpoint object to allow the client application to connect to the
+ file provider.
+ The endpoint is retrieved from an anonymous @c NSXPCListener that the file
+ provider creates. The file provider is in charge of accepting incoming
+ @c NSXPCConnection's via @c -[NSXPCListenerDelegate listener:shouldAcceptNewConnection:],
+ and setting up properties on the new connection, like its exported object and
+ interfaces (that both the file provider and the client application have agreed
+ on).
+ */
+- (nullable NSXPCListenerEndpoint *)makeListenerEndpointAndReturnError:(NSError **)error;
+
+@end
+
+/**
+ A file provider can override the method in this category to return service
+ sources that provide custom communication channels to client applications.
+ The service sources must be tied to the item identified by @c itemIdentifier.
+ Client applications can retrieve the list of supported services by calling
+ @c -[NSFileManager getFileProviderServicesForItemAtURL:] for a specific item URL.
+ */
+@interface NSFileProviderExtension (NSFileProviderService)
+
+- (nullable NSArray <id <NSFileProviderServiceSource>> *)supportedServiceSourcesForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier error:(NSError **)error NS_SWIFT_NAME(supportedServiceSources(for:)) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderThumbnailing.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderThumbnailing.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderThumbnailing.h	2017-05-24 23:50:47.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderThumbnailing.h	2017-06-09 21:02:01.000000000 -0400
@@ -14,15 +14,24 @@
 
 @interface NSFileProviderExtension (NSFileProviderThumbnailing)
 
-/*
- The system calls this methods to get thumbnails for the previously enumerated
- items.
-
- If there is a thumbnail request in flight and the system decides it's not
- needed anymore, the system will call the `NSProgress.cancel` method of the
- returned `NSProgress` object.
- The implementation should cleanup resources in the -cancel method.
+/**
+ The system calls this method to fetch thumbnails.
 
+ The @p perThumbnailCompletionHandler should be called for each thumbnail, and
+ @p completionHandler only after all the per thumbnail completion blocks.
+
+ In the event of a global error, the implementation is allowed to skip calling
+ the @p perThumbnailCompletionHandler for individual thumbnails. In that case,
+ the @p completionHandler's error parameter would apply to all item identifiers
+ for which @p perThumbnailCompletionHandler had not been called.
+
+ If there is no thumbnail for a given item, the @p perThumbnailCompletionHandler
+ should be called with its @p imageData and @p error parameters both
+ set to nil.
+
+ If the system decides that an in-flight thumbnail request is not needed anymore,
+ it will call the returned @p NSProgress object's @p -cancel method,
+ at which time the implementation should clean up any held resources.
  */
 - (NSProgress *)fetchThumbnailsForItemIdentifiers:(NSArray<NSFileProviderItemIdentifier> *)itemIdentifiers
                                     requestedSize:(CGSize)size

```