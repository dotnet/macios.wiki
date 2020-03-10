#FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/8075

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h	2019-10-09 00:40:42.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h	2020-01-29 02:22:46.000000000 -0500
@@ -12,6 +12,7 @@
    and storage services to provide files to file browsers and applications.
  */
 
+#import <FileProvider/NSFileProviderDefines.h>
 #import <FileProvider/NSFileProviderDomain.h>
 #import <FileProvider/NSFileProviderExtension.h>
 #import <FileProvider/NSFileProviderEnumerating.h>
@@ -21,6 +22,4 @@
 #import <FileProvider/NSFileProviderActions.h>
 #import <FileProvider/NSFileProviderService.h>
 #import <FileProvider/NSFileProviderThumbnailing.h>
-#import <FileProvider/NSFileProviderMaterializedSet.h>
-#import <FileProvider/NSFileProviderRequest.h>
 #import <FileProvider/NSFileProviderItemDecoration.h>
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h	2020-01-29 02:22:46.000000000 -0500
@@ -81,7 +81,7 @@
  */
 - (void)importDocumentAtURL:(NSURL *)fileURL
      toParentItemIdentifier:(NSFileProviderItemIdentifier)parentItemIdentifier
-          completionHandler:(void (^)(NSFileProviderItem _Nullable importedDocumentItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
+          completionHandler:(void (^)(NSFileProviderItem _Nullable importedDocumentItem, NSError * _Nullable error))completionHandler;
 
 /**
  Create a directory.
@@ -103,7 +103,7 @@
  */
 - (void)createDirectoryWithName:(NSString *)directoryName
          inParentItemIdentifier:(NSFileProviderItemIdentifier)parentItemIdentifier
-              completionHandler:(void (^)(NSFileProviderItem _Nullable createdDirectoryItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
+              completionHandler:(void (^)(NSFileProviderItem _Nullable createdDirectoryItem, NSError * _Nullable error))completionHandler;
 
 
 /**
@@ -122,7 +122,7 @@
  */
 - (void)renameItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
                           toName:(NSString *)itemName
-               completionHandler:(void (^)(NSFileProviderItem _Nullable renamedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
+               completionHandler:(void (^)(NSFileProviderItem _Nullable renamedItem, NSError * _Nullable error))completionHandler;
 
 /**
  Move an item to a new directory.
@@ -139,7 +139,7 @@
 - (void)reparentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
         toParentItemWithIdentifier:(NSFileProviderItemIdentifier)parentItemIdentifier
                            newName:(nullable NSString *)newName
-                 completionHandler:(void (^)(NSFileProviderItem _Nullable reparentedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
+                 completionHandler:(void (^)(NSFileProviderItem _Nullable reparentedItem, NSError * _Nullable error))completionHandler;
 
 /**
  Move an item to the trash.
@@ -162,7 +162,7 @@
  NSFileProviderItemCapabilitiesAllowsTrashing.
  */
 - (void)trashItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-              completionHandler:(void (^)(NSFileProviderItem _Nullable trashedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
+              completionHandler:(void (^)(NSFileProviderItem _Nullable trashedItem, NSError * _Nullable error))completionHandler;
 
 /**
  Move an item out of the trash.
@@ -180,7 +180,7 @@
  */
 - (void)untrashItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
            toParentItemIdentifier:(nullable NSFileProviderItemIdentifier)parentItemIdentifier
-                completionHandler:(void (^)(NSFileProviderItem _Nullable untrashedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
+                completionHandler:(void (^)(NSFileProviderItem _Nullable untrashedItem, NSError * _Nullable error))completionHandler;
 
 /**
  Delete an item forever.
@@ -193,7 +193,7 @@
  NSFileProviderItemCapabilitiesAllowsDeleting.
  */
 - (void)deleteItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-               completionHandler:(void (^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
+               completionHandler:(void (^)(NSError * _Nullable error))completionHandler;
 
 /**
  Mark an item as recently used, or clear its lastUsedDate if nil.
@@ -211,7 +211,7 @@
  */
 - (void)setLastUsedDate:(nullable NSDate *)lastUsedDate
       forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-      completionHandler:(void (^)(NSFileProviderItem _Nullable recentlyUsedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
+      completionHandler:(void (^)(NSFileProviderItem _Nullable recentlyUsedItem, NSError * _Nullable error))completionHandler;
 
 /**
  Tag an item, or untag it if tagData is nil.
@@ -231,7 +231,7 @@
  */
 - (void)setTagData:(nullable NSData *)tagData
  forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
- completionHandler:(void (^)(NSFileProviderItem _Nullable taggedItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
+ completionHandler:(void (^)(NSFileProviderItem _Nullable taggedItem, NSError * _Nullable error))completionHandler;
 
 /**
  Mark a directory as favorite (or no longer favorite if favoriteRank is nil.)
@@ -250,7 +250,7 @@
  */
 - (void)setFavoriteRank:(nullable NSNumber *)favoriteRank
       forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-      completionHandler:(void (^)(NSFileProviderItem _Nullable favoriteItem, NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
+      completionHandler:(void (^)(NSFileProviderItem _Nullable favoriteItem, NSError * _Nullable error))completionHandler;
 
 
 /**
@@ -259,7 +259,7 @@
 
  Custom actions are defined in the File Provider Extension's Info.plist.
  */
-- (NSProgress *)performActionWithIdentifier:(NSFileProviderExtensionActionIdentifier)actionIdentifier onItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(performAction(with:onItemsWithIdentifiers:completionHandler:)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+- (NSProgress *)performActionWithIdentifier:(NSFileProviderExtensionActionIdentifier)actionIdentifier onItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(performAction(with:onItemsWithIdentifiers:completionHandler:)) FILEPROVIDER_API_AVAILABILITY_V3;
 
 @end
 
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h	2019-10-09 00:40:42.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h	2020-02-03 03:28:44.000000000 -0500
@@ -5,4 +5,20 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
+#ifndef PREPROCESS_AVAILABILITY_MACROS
+
+// changing anything here? be sure to also change process-header.sh!
+
+#define FILEPROVIDER_SPI_AVAILABILITY API_UNAVAILABLE(watchos, tvos)
+
+#define FILEPROVIDER_CLASS_AVAILABILITY API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
+#define FILEPROVIDER_API_AVAILABILITY_V2 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
+
+#define FILEPROVIDER_API_AVAILABILITY_V3 API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst)
+#define FILEPROVIDER_API_DEPRECATED_V3(message) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst)
+#define FILEPROVIDER_API_AVAILABILITY_FPFS_CORE API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst)
+#define FILEPROVIDER_API_AVAILABILITY_FPFS_NEXT API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst)
+
+#else
 // This file intentionally left blank.
+#endif
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2020-01-29 02:22:46.000000000 -0500
@@ -33,7 +33,7 @@
  common directory. That directory path is indicated by the
  @p pathRelativeToDocumentStorage property.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
+FILEPROVIDER_API_AVAILABILITY_V2
 @interface NSFileProviderDomain : NSObject
 
 /**
@@ -67,7 +67,7 @@
 @property (readonly, copy) NSString *pathRelativeToDocumentStorage;
 
 
-/* If set, the domain is present, but disconnected from its extension.
+/** If set, the domain is present, but disconnected from its extension.
  In this state, the user continues to be able to browse the domain's contents,
  but the extension doesn't receive updates on modifications to the files, nor is
  it consulted to update folder's contents.
@@ -75,14 +75,36 @@
  The disconnected state can be modified on an existing domain by recreating a domain
  with the same identifier, then passing it to addDomain.
  */
-@property (readwrite, getter=isDisconnected) BOOL disconnected API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+@property (readwrite, getter=isDisconnected) BOOL disconnected FILEPROVIDER_API_AVAILABILITY_V3;
+
+/** If user has disabled this domain from Files.app on iOS or System Preferences on macOS, this will bet set
+ to NO.
+*/
+@property (readonly) BOOL userEnabled FILEPROVIDER_API_AVAILABILITY_V3;
+
+/** If this domain is not user visible.
+
+ Typically, this can be used for dry-run migration. The files are still on disk though.
+*/
+@property (readwrite, assign, getter=isHidden) BOOL hidden FILEPROVIDER_API_AVAILABILITY_V3;
 
 @end
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
+FILEPROVIDER_API_AVAILABILITY_V2
 @interface NSFileProviderExtension (NSFileProviderDomain)
 @property(nonatomic, readonly, nullable) NSFileProviderDomain *domain;
 @end
 
+/** Posted when any domain changed.
+
+Interested client should then call `+[NSFileProviderManager getDomainsWithCompletionHandler:]` and see
+ what changed.
+
+ Note, this notification starts to be posted only after `+[NSFileProviderManager getDomainsWithCompletionHandler:]` is
+ called.
+ */
+FOUNDATION_EXPORT NSNotificationName const NSFileProviderDomainDidChange
+FILEPROVIDER_API_AVAILABILITY_V3;
+
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2019-11-04 22:27:33.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2020-02-03 05:16:36.000000000 -0500
@@ -31,9 +31,9 @@
  */
 typedef NSData *NSFileProviderPage NS_TYPED_EXTENSIBLE_ENUM;
 
-FOUNDATION_EXPORT API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
+FOUNDATION_EXPORT FILEPROVIDER_API_AVAILABILITY_V2
 NSFileProviderPage const NSFileProviderInitialPageSortedByDate;
-FOUNDATION_EXPORT API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
+FOUNDATION_EXPORT FILEPROVIDER_API_AVAILABILITY_V2
 NSFileProviderPage const NSFileProviderInitialPageSortedByName;
 
 @protocol NSFileProviderEnumerationObserver <NSObject>
@@ -223,7 +223,7 @@
  If returning nil, you must set the error out parameter.
  */
 - (nullable id<NSFileProviderEnumerator>)enumeratorForSearchQuery:(NSFileProviderSearchQuery *)searchQuery
-                                                            error:(NSError **)error API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+                                                            error:(NSError **)error FILEPROVIDER_API_AVAILABILITY_V3;
 
 @end
 
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2020-01-29 02:22:46.000000000 -0500
@@ -11,11 +11,11 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-FOUNDATION_EXPORT NSErrorDomain const NSFileProviderErrorDomain API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
+FOUNDATION_EXPORT NSErrorDomain const NSFileProviderErrorDomain FILEPROVIDER_API_AVAILABILITY_V2;
 
 FOUNDATION_EXPORT NSString * const NSFileProviderErrorCollidingItemKey API_DEPRECATED("NSFileProviderErrorItemKey", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
-FOUNDATION_EXPORT NSString * const NSFileProviderErrorItemKey API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
-FOUNDATION_EXPORT NSString * const NSFileProviderErrorNonExistentItemIdentifierKey API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
+FOUNDATION_EXPORT NSString * const NSFileProviderErrorItemKey FILEPROVIDER_API_AVAILABILITY_V3;
+FOUNDATION_EXPORT NSString * const NSFileProviderErrorNonExistentItemIdentifierKey FILEPROVIDER_API_AVAILABILITY_V2;
 
 typedef NS_ERROR_ENUM(NSFileProviderErrorDomain, NSFileProviderErrorCode) {
     /** The user credentials cannot be verified */
@@ -52,18 +52,28 @@
      \note Please use -[NSError (NSFileProviderError) fileProviderErrorForOutOfDateItem:] to build an error with this code.
      \see -[NSError (NSFileProviderError) fileProviderErrorForOutOfDateItem:]
      */
-    NSFileProviderErrorVersionOutOfDate API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst) = -1006,
+    NSFileProviderErrorVersionOutOfDate FILEPROVIDER_API_AVAILABILITY_FPFS_CORE = -1006,
 
     /** We're trying to non-recursively delete a non-empty directory
      */
-    NSFileProviderErrorDirectoryNotEmpty API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst) = -1007,
+    NSFileProviderErrorDirectoryNotEmpty FILEPROVIDER_API_AVAILABILITY_FPFS_CORE = -1007,
 
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
+
+    /**
+     Returned by NSFileProviderManager if no provider could be found in the application
+     */
+    NSFileProviderErrorProviderNotFound FILEPROVIDER_API_AVAILABILITY_FPFS_CORE = -2001,
+
+    /**
+     Returned by NSFileProviderManager if the application's provider has been disabled due to app translocation
+     */
+    NSFileProviderErrorProviderTranslocated FILEPROVIDER_API_AVAILABILITY_FPFS_CORE = -2002,
+} FILEPROVIDER_API_AVAILABILITY_V2;
 
 @interface NSError (NSFileProviderError)
-+ (instancetype)fileProviderErrorForCollisionWithItem:(NSFileProviderItem)existingItem API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
-+ (instancetype)fileProviderErrorForNonExistentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
-+ (instancetype)fileProviderErrorForOutOfDateItem:(NSFileProviderItem)updatedVersion NS_SWIFT_NAME(fileProviderErrorForOutOfDateItem(_:)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
++ (instancetype)fileProviderErrorForCollisionWithItem:(NSFileProviderItem)existingItem FILEPROVIDER_API_AVAILABILITY_V2;
++ (instancetype)fileProviderErrorForNonExistentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier FILEPROVIDER_API_AVAILABILITY_V2;
++ (instancetype)fileProviderErrorForOutOfDateItem:(NSFileProviderItem)updatedVersion NS_SWIFT_NAME(fileProviderErrorForOutOfDateItem(_:)) FILEPROVIDER_API_AVAILABILITY_FPFS_CORE;
 
 @end
 
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h	2020-01-29 02:22:46.000000000 -0500
@@ -11,251 +11,53 @@
 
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
-} API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
-
-API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
+FILEPROVIDER_CLASS_AVAILABILITY
 @interface NSFileProviderExtension : NSObject
 
-- (nullable NSFileProviderItem)itemForIdentifier:(NSFileProviderItemIdentifier)identifier error:(NSError * _Nullable *)error NS_SWIFT_NAME(item(for:)) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
+- (nullable NSFileProviderItem)itemForIdentifier:(NSFileProviderItemIdentifier)identifier error:(NSError * _Nullable *)error NS_SWIFT_NAME(item(for:)) FILEPROVIDER_API_AVAILABILITY_V2;
 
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
-                                 completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler  NS_SWIFT_NAME(fetchContents(for:version:completionHandler:)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+- (nullable NSURL *)URLForItemWithPersistentIdentifier:(NSFileProviderItemIdentifier)identifier;
+- (nullable NSFileProviderItemIdentifier)persistentIdentifierForItemAtURL:(NSURL *)url;
 
 /**
- Update a previously provided item to a new version.
-
- If the system already has a version of an item and learns that a new version is
- available, it may call this method to update the existing version to a new
- version.
+ This method is called when a placeholder URL should be provided for the item at
+ the given URL.
 
- The semantics of the requestedVersion parameter are the same as for the non-delta update method above.
+ The implementation of this method should call +[NSFileProviderManager
+ writePlaceholderAtURL:withMetadata:error:] with the URL returned by
+ +[NSFileProviderManager placeholderURLForURL:], then call the completion
+ handler.
  */
-- (NSProgress *)fetchContentsForItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-                                           version:(nullable NSFileProviderItemVersion *)requestedVersion
-                        usingExistingContentsAtURL:(NSURL *)existingContents
-                                   existingVersion:(NSFileProviderItemVersion *)existingVersion
-                                 completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler
-NS_SWIFT_NAME(fetchContents(for:version:usingExistingContentsAt:existingVersion:completionHandler:))
-API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+- (void)providePlaceholderAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler;
 
 /**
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
- */
-- (void)itemChanged:(NSFileProviderItem)item
-        baseVersion:(NSFileProviderItemVersion *)version
-      changedFields:(NSFileProviderItemField)changedFields
-           contents:(nullable NSURL *)newContents
-  completionHandler:(void(^)(NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
-
-@end
-
-/**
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
-} API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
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
-    API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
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
-} API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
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
- */
-- (void)deleteItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
-                     baseVersion:(NSFileProviderItemVersion *)version
-                         options:(NSFileProviderDeleteItemOptions)options
-               completionHandler:(void (^)(NSError * _Nullable))completionHandler API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
-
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
+ Called at some point after the file has changed; the provider may then trigger
+ an upload.
  */
-- (void)importDidFinishWithCompletionHandler:(void (^)(void))completionHandler
-API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+- (void)itemChangedAtURL:(NSURL *)url;
 
 @end
 
@@ -295,49 +97,6 @@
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
-- (nullable NSURL *)URLForItemWithPersistentIdentifier:(NSFileProviderItemIdentifier)identifier API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
-- (nullable NSFileProviderItemIdentifier)persistentIdentifierForItemAtURL:(NSURL *)url API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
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
-- (void)providePlaceholderAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
-
-/**
- Should ensure that the actual file is in the position returned by
- URLForItemWithPersistentIdentifier:, then call the completion handler.
- */
-- (void)startProvidingItemAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(startProvidingItem(at:completionHandler:)) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
-
-/**
- Called after the last claim to the file has been released. At this point, it is
- safe for the file provider to remove the content file.
-
- Care should be taken that the corresponding placeholder file stays behind after
- the content file has been deleted.
- */
-- (void)stopProvidingItemAtURL:(NSURL *)url NS_SWIFT_NAME(stopProvidingItem(at:)) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
-
-/**
- Called at some point after the file has changed; the provider may then trigger
- an upload.
- */
-- (void)itemChangedAtURL:(NSURL *)url API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst);
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2019-11-04 22:27:40.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-01-29 02:22:46.000000000 -0500
@@ -16,7 +16,7 @@
  The root of the hierarchical enumeration, i.e the container enumerated when the
  user starts browsing your file provider.
  */
-FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderRootContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.rootContainer) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
+FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderRootContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.rootContainer) FILEPROVIDER_API_AVAILABILITY_V2;
 
 /**
  The item identifier of the working set, a synthetic container used by the
@@ -45,8 +45,17 @@
  is listed in the materialized containers, see the documentation on
  -materializedItemsDidChangeWithCompletionHandler:.
  */
-FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderWorkingSetContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.workingSet) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
+FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderWorkingSetContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.workingSet) FILEPROVIDER_API_AVAILABILITY_V2;
 
+/**
+ The container containing all the trashed items.
+
+ When an item is trashed, its `parentItemIdentifier` becomes `NSFileProviderTrashContainerItemIdentifier`.
+
+ Extension should be able to return all trashed items by supporting the creation of a NSFileProviderEnumerator
+ for the trashed items.
+ */
+FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderTrashContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.trashContainer) FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
  A version blob, used for either structure or content.
@@ -55,7 +64,7 @@
  */
 typedef NSData *NSFileProviderVersionData NS_TYPED_EXTENSIBLE_ENUM;
 
-API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst)
+FILEPROVIDER_API_AVAILABILITY_FPFS_CORE
 @interface NSFileProviderItemVersion : NSObject
 
 /**
@@ -92,7 +101,7 @@
  A special value for favorite ranks, to use when no rank was set when the item
  was favorited.
  */
-FOUNDATION_EXPORT unsigned long long const NSFileProviderFavoriteRankUnranked API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
+FOUNDATION_EXPORT unsigned long long const NSFileProviderFavoriteRankUnranked FILEPROVIDER_API_AVAILABILITY_V2;
 
 typedef NS_OPTIONS(NSUInteger, NSFileProviderItemCapabilities) {
     /**
@@ -192,7 +201,7 @@
  The flags of the item. Flags define on-disk properties of the item but are
  also taken into account by the UI to determine item actions.
  */
-@property (nonatomic, readonly, strong, nullable) id <NSFileProviderItemFlags> flags API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+@property (nonatomic, readonly, strong, nullable) id <NSFileProviderItemFlags> flags FILEPROVIDER_API_AVAILABILITY_FPFS_CORE;
 
 @property (nonatomic, readonly, copy, nullable) NSNumber *documentSize;
 @property (nonatomic, readonly, copy, nullable) NSNumber *childItemCount;
@@ -232,7 +241,7 @@
  will be communicated under NSFileProviderItemFieldContents.  Remote changes to
  the resource fork should bump itemVersion.contentVersion.
  */
-@property (nonatomic, readonly, strong, nullable) NSDictionary <NSString *, NSData *> *extendedAttributes API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+@property (nonatomic, readonly, strong, nullable) NSDictionary <NSString *, NSData *> *extendedAttributes FILEPROVIDER_API_AVAILABILITY_FPFS_CORE;
 
 
 /*
@@ -287,8 +296,12 @@
 
  Trashed items should remain in the working set; however, children of trashed
  directories should be removed from the working set.
+
+ Additionally, when an item is trashed, the `parentItemIdentifier` refers to the location the item was before being
+ trashed. As such, when the user decides to restore the item from trash, `parentItemIdentifier` will be used for
+ the default restore location.
  */
-@property (nonatomic, readonly, getter=isTrashed) BOOL trashed;
+@property (nonatomic, readonly, getter=isTrashed) BOOL trashed FILEPROVIDER_API_DEPRECATED_V3("Set item.parentItemIdentifier to NSFileProviderTrashContainerItemIdentifier instead");
 
 /*
  The download and upload properties below determine which of the cloud badges
@@ -321,7 +334,7 @@
  the discretion of the file provider extension.
  */
 @property (nonatomic, readonly, getter=isExcludedFromSync) BOOL excludedFromSync
-    API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+    FILEPROVIDER_API_AVAILABILITY_V3;
 
 @property (nonatomic, readonly, getter=isMostRecentVersionDownloaded) BOOL mostRecentVersionDownloaded;
 
@@ -348,7 +361,16 @@
 /**
  The version is used to track which version of an item has been modified when informing a provider about changes. It is also used to invalidate the thumbnail cache.
  */
-@property (nonatomic, strong, readonly, nullable) NSFileProviderItemVersion *itemVersion API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+@property (nonatomic, strong, readonly, nullable) NSFileProviderItemVersion *itemVersion FILEPROVIDER_API_AVAILABILITY_FPFS_CORE;
+
+/**
+ The target of a symlink.
+
+ If a replicated extension expose an item with the typeIdentifier public.symlink (kUTTypeSymLink),
+ this field should contain the target of the symlink.
+ */
+@property (nonatomic, readonly, copy, nullable) NSString *symlinkTargetPath
+    FILEPROVIDER_API_AVAILABILITY_FPFS_CORE;
 
 /**
  Use this dictionary to add state information to the item. It is accessible to
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h	2020-01-29 02:22:46.000000000 -0500
@@ -67,5 +67,5 @@
  To adopt this protocol, implement the -decorations method on your NSFileProviderItem to return valid decoration identifiers
  from your Info.plist.
  */
- @property (nonatomic, nullable, readonly, strong) NSArray <NSFileProviderItemDecorationIdentifier> *decorations API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
+ @property (nonatomic, nullable, readonly, strong) NSArray <NSFileProviderItemDecorationIdentifier> *decorations FILEPROVIDER_API_AVAILABILITY_FPFS_NEXT;
 @end
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-01-29 02:22:46.000000000 -0500
@@ -26,7 +26,7 @@
  The class also provides methods to manage provider domains. Each domain has a
  corresponding manager.
  */
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
+FILEPROVIDER_API_AVAILABILITY_V2
 @interface NSFileProviderManager : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -78,24 +78,6 @@
  */
 - (void)registerURLSessionTask:(NSURLSessionTask *)task forItemWithIdentifier:(NSFileProviderItemIdentifier)identifier completionHandler:(void (^)(NSError * __nullable error))completion;
 
-/**
- Return the user visible URL for an item identifier.
-
- Calling this method marks the calling process in such a way that accessing
- files will not trigger materialization; instead, accesses to unmd
- files will fail with EDEADLK.
- */
-- (void)getUserVisibleURLForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier completionHandler:(void (^)(NSURL * __nullable userVisibleFile, NSError * __nullable error))completionHandler API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst) NS_SWIFT_NAME(getUserVisibleURL(for:completionHandler:));
-
-
-/**
- Return the identifier and domain for a user visible URL.
-
- This method returns the identifier and domain of a user visible URL if
- applicable. Calling this method on a file which doesn't reside in your
- provider/domain will return the Cocoa error NSFileNoSuchFileError.
- */
-+ (void)getIdentifierForUserVisibleFileAtURL:(NSURL *)url completionHandler:(void (^)(NSFileProviderItemIdentifier __nullable itemIdentifier, NSFileProviderDomainIdentifier __nullable domainIdentifier, NSError * __nullable error))completionHandler API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
 
 
 
@@ -170,130 +152,4 @@
 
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
-API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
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
-    API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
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
-} API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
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
-    API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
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
-    API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
-
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderMaterializedSet.h	1969-12-31 19:00:00.000000000 -0500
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
-- (void)materializedItemsDidChangeWithCompletionHandler:(void (^)(void))completionHandler API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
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
-- (id<NSFileProviderEnumerator>)enumeratorForMaterializedItems API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
-
-@end
-
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	1969-12-31 19:00:00.000000000 -0500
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
-API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst)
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
-- (nullable NSFileProviderRequest *)currentRequest API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst);
-@end
-
-
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h	2020-01-29 02:22:46.000000000 -0500
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst)
+FILEPROVIDER_API_AVAILABILITY_V3
 @interface NSFileProviderSearchQuery : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h	2020-01-29 02:22:46.000000000 -0500
@@ -14,7 +14,7 @@
 
 @class NSXPCListenerEndpoint;
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
+FILEPROVIDER_API_AVAILABILITY_V2
 @protocol NSFileProviderServiceSource
 
 /**
@@ -46,7 +46,7 @@
  */
 @interface NSFileProviderExtension (NSFileProviderService)
 
-- (nullable NSArray <id <NSFileProviderServiceSource>> *)supportedServiceSourcesForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier error:(NSError **)error NS_SWIFT_NAME(supportedServiceSources(for:)) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
+- (nullable NSArray <id <NSFileProviderServiceSource>> *)supportedServiceSourcesForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier error:(NSError **)error NS_SWIFT_NAME(supportedServiceSources(for:)) FILEPROVIDER_API_AVAILABILITY_V2;
 
 @end
 
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderThumbnailing.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderThumbnailing.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderThumbnailing.h	2019-11-07 12:17:22.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderThumbnailing.h	2020-01-29 02:22:46.000000000 -0500
@@ -39,7 +39,7 @@
 - (NSProgress *)fetchThumbnailsForItemIdentifiers:(NSArray<NSFileProviderItemIdentifier> *)itemIdentifiers
                                     requestedSize:(CGSize)size
                     perThumbnailCompletionHandler:(void (^)(NSFileProviderItemIdentifier identifier, NSData * _Nullable imageData, NSError * _Nullable error))perThumbnailCompletionHandler
-                                completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(fetchThumbnails(for:requestedSize:perThumbnailCompletionHandler:completionHandler:)) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
+                                completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(fetchThumbnails(for:requestedSize:perThumbnailCompletionHandler:completionHandler:)) FILEPROVIDER_API_AVAILABILITY_V2;
 
 @end
 

```