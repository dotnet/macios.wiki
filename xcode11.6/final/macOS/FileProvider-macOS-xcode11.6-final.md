#FileProvider.framework

``` diff
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h	2020-07-01 16:46:25.000000000 -0400
@@ -2,7 +2,7 @@
 //  FileProvider.h
 //  FileProvider
 //
-//  Copyright (c) 2014-2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2020 Apple Inc. All rights reserved.
 //
 
 /**
@@ -23,3 +23,5 @@
 #import <FileProvider/NSFileProviderService.h>
 #import <FileProvider/NSFileProviderThumbnailing.h>
 #import <FileProvider/NSFileProviderItemDecoration.h>
+#import <FileProvider/NSFileProviderRequest.h>
+#import <FileProvider/NSFileProviderReplicatedExtension.h>
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderActions.h	2020-07-01 16:46:25.000000000 -0400
@@ -252,15 +252,6 @@
       forItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
       completionHandler:(void (^)(NSFileProviderItem _Nullable favoriteItem, NSError * _Nullable error))completionHandler;
 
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
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h	2020-03-07 11:19:30.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h	2020-07-01 16:46:25.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSFileProviderDefines.h
 //  FileProvider
 //
-//  Copyright © 2017 Apple Inc. All rights reserved.
+//  Copyright © 2017-2020 Apple Inc. All rights reserved.
 //
 
 #ifndef PREPROCESS_AVAILABILITY_MACROS
@@ -13,11 +13,8 @@
 
 #define FILEPROVIDER_CLASS_AVAILABILITY API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
 #define FILEPROVIDER_API_AVAILABILITY_V2 API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
-
-#define FILEPROVIDER_API_AVAILABILITY_V3 API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst)
-#define FILEPROVIDER_API_DEPRECATED_V3(message) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos, macCatalyst)
-#define FILEPROVIDER_API_AVAILABILITY_FPFS_CORE API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst)
-#define FILEPROVIDER_API_AVAILABILITY_FPFS_NEXT API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macos, macCatalyst)
+#define FILEPROVIDER_API_AVAILABILITY_V2_V3 API_AVAILABLE(ios(11.0), macos(10.15)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos)
+#define FILEPROVIDER_API_AVAILABILITY_V3 API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macCatalyst)
 
 #else
 // This file intentionally left blank.
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2020-07-01 16:46:25.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSFileProviderDomain.h
 //  FileProvider
 //
-//  Copyright © 2017 Apple Inc. All rights reserved.
+//  Copyright © 2017-2020 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -33,7 +33,7 @@
  common directory. That directory path is indicated by the
  @p pathRelativeToDocumentStorage property.
  */
-FILEPROVIDER_API_AVAILABILITY_V2
+FILEPROVIDER_API_AVAILABILITY_V2_V3
 @interface NSFileProviderDomain : NSObject
 
 /**
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2020-06-04 08:25:36.000000000 -0400
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderEnumerating.h	2020-07-01 16:46:25.000000000 -0400
@@ -2,12 +2,11 @@
 //  NSFileProviderEnumerating.h
 //  FileProvider
 //
-//  Copyright (c) 2014-2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2020 Apple Inc. All rights reserved.
 //
 
 #import <FileProvider/NSFileProviderExtension.h>
 #import <FileProvider/NSFileProviderItem.h>
-#import <FileProvider/NSFileProviderSearchQuery.h>
 #if TARGET_OS_OSX
 #import <CoreGraphics/CoreGraphics.h>
 #endif
@@ -31,9 +30,9 @@
  */
 typedef NSData *NSFileProviderPage NS_TYPED_EXTENSIBLE_ENUM;
 
-FOUNDATION_EXPORT FILEPROVIDER_API_AVAILABILITY_V2
+FOUNDATION_EXPORT FILEPROVIDER_API_AVAILABILITY_V2_V3
 NSFileProviderPage const NSFileProviderInitialPageSortedByDate;
-FOUNDATION_EXPORT FILEPROVIDER_API_AVAILABILITY_V2
+FOUNDATION_EXPORT FILEPROVIDER_API_AVAILABILITY_V2_V3
 NSFileProviderPage const NSFileProviderInitialPageSortedByName;
 
 @protocol NSFileProviderEnumerationObserver <NSObject>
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
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2020-07-01 16:46:25.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSFileProviderError.h
 //  FileProvider
 //
-//  Copyright (c) 2014-2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2020 Apple Inc. All rights reserved.
 //
 
 #import <FileProvider/NSFileProviderDefines.h>
@@ -11,11 +11,11 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-FOUNDATION_EXPORT NSErrorDomain const NSFileProviderErrorDomain FILEPROVIDER_API_AVAILABILITY_V2;
+FOUNDATION_EXPORT NSErrorDomain const NSFileProviderErrorDomain FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
 FOUNDATION_EXPORT NSString * const NSFileProviderErrorCollidingItemKey API_DEPRECATED("NSFileProviderErrorItemKey", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
-FOUNDATION_EXPORT NSString * const NSFileProviderErrorItemKey FILEPROVIDER_API_AVAILABILITY_V3;
-FOUNDATION_EXPORT NSString * const NSFileProviderErrorNonExistentItemIdentifierKey FILEPROVIDER_API_AVAILABILITY_V2;
+FOUNDATION_EXPORT NSString * const NSFileProviderErrorItemKey API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos);
+FOUNDATION_EXPORT NSString * const NSFileProviderErrorNonExistentItemIdentifierKey FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
 typedef NS_ERROR_ENUM(NSFileProviderErrorDomain, NSFileProviderErrorCode) {
     /** The user credentials cannot be verified */
@@ -52,28 +52,38 @@
      \note Please use -[NSError (NSFileProviderError) fileProviderErrorForOutOfDateItem:] to build an error with this code.
      \see -[NSError (NSFileProviderError) fileProviderErrorForOutOfDateItem:]
      */
-    NSFileProviderErrorVersionOutOfDate FILEPROVIDER_API_AVAILABILITY_FPFS_CORE = -1006,
+    NSFileProviderErrorVersionOutOfDate FILEPROVIDER_API_AVAILABILITY_V3 = -1006,
 
     /** We're trying to non-recursively delete a non-empty directory
      */
-    NSFileProviderErrorDirectoryNotEmpty FILEPROVIDER_API_AVAILABILITY_FPFS_CORE = -1007,
+    NSFileProviderErrorDirectoryNotEmpty FILEPROVIDER_API_AVAILABILITY_V3 = -1007,
 
 
     /**
      Returned by NSFileProviderManager if no provider could be found in the application
      */
-    NSFileProviderErrorProviderNotFound FILEPROVIDER_API_AVAILABILITY_FPFS_CORE = -2001,
+    NSFileProviderErrorProviderNotFound FILEPROVIDER_API_AVAILABILITY_V3 = -2001,
 
     /**
      Returned by NSFileProviderManager if the application's provider has been disabled due to app translocation
      */
-    NSFileProviderErrorProviderTranslocated FILEPROVIDER_API_AVAILABILITY_FPFS_CORE = -2002,
-} FILEPROVIDER_API_AVAILABILITY_V2;
+    NSFileProviderErrorProviderTranslocated FILEPROVIDER_API_AVAILABILITY_V3 = -2002,
+
+    /**
+     Returned by NSFileProviderManager if the provider registered in the system is an older version than the one corresponding to this app.
+     */
+    NSFileProviderErrorOlderExtensionVersionRunning FILEPROVIDER_API_AVAILABILITY_V3 = -2003,
+
+    /**
+     Returned by NSFileProviderManager if the provider registered in the system is a newer version than the one corresponding to this app.
+     */
+    NSFileProviderErrorNewerExtensionVersionFound FILEPROVIDER_API_AVAILABILITY_V3 = -2004,
+} FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
 @interface NSError (NSFileProviderError)
-+ (instancetype)fileProviderErrorForCollisionWithItem:(NSFileProviderItem)existingItem FILEPROVIDER_API_AVAILABILITY_V2;
-+ (instancetype)fileProviderErrorForNonExistentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier FILEPROVIDER_API_AVAILABILITY_V2;
-+ (instancetype)fileProviderErrorForOutOfDateItem:(NSFileProviderItem)updatedVersion NS_SWIFT_NAME(fileProviderErrorForOutOfDateItem(_:)) FILEPROVIDER_API_AVAILABILITY_FPFS_CORE;
++ (instancetype)fileProviderErrorForCollisionWithItem:(NSFileProviderItem)existingItem FILEPROVIDER_API_AVAILABILITY_V2_V3;
++ (instancetype)fileProviderErrorForNonExistentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier FILEPROVIDER_API_AVAILABILITY_V2_V3;
++ (instancetype)fileProviderErrorForOutOfDateItem:(NSFileProviderItem)updatedVersion NS_SWIFT_NAME(fileProviderErrorForOutOfDateItem(_:)) FILEPROVIDER_API_AVAILABILITY_V3;
 
 @end
 
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderExtension.h	2020-07-01 16:46:25.000000000 -0400
@@ -1,7 +1,7 @@
 //
 //  NSFileProviderExtension.h
 //
-//  Copyright (c) 2014-2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2014-2020 Apple Inc. All rights reserved.
 //
 #import <Foundation/Foundation.h>
 #import <FileProvider/NSFileProviderDefines.h>
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-07-01 16:46:25.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSFileProviderItem.h
 //  FileProvider
 //
-//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
 //
 
 #import <FileProvider/NSFileProviderDefines.h>
@@ -16,7 +16,7 @@
  The root of the hierarchical enumeration, i.e the container enumerated when the
  user starts browsing your file provider.
  */
-FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderRootContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.rootContainer) FILEPROVIDER_API_AVAILABILITY_V2;
+FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderRootContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.rootContainer) FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
 /**
  The item identifier of the working set, a synthetic container used by the
@@ -45,7 +45,7 @@
  is listed in the materialized containers, see the documentation on
  -materializedItemsDidChangeWithCompletionHandler:.
  */
-FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderWorkingSetContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.workingSet) FILEPROVIDER_API_AVAILABILITY_V2;
+FOUNDATION_EXPORT NSFileProviderItemIdentifier const NSFileProviderWorkingSetContainerItemIdentifier NS_SWIFT_NAME(NSFileProviderItemIdentifier.workingSet) FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
 /**
  The container containing all the trashed items.
@@ -64,7 +64,7 @@
  */
 typedef NSData *NSFileProviderVersionData NS_TYPED_EXTENSIBLE_ENUM;
 
-FILEPROVIDER_API_AVAILABILITY_FPFS_CORE
+FILEPROVIDER_API_AVAILABILITY_V3
 @interface NSFileProviderItemVersion : NSObject
 
 /**
@@ -101,7 +101,7 @@
  A special value for favorite ranks, to use when no rank was set when the item
  was favorited.
  */
-FOUNDATION_EXPORT unsigned long long const NSFileProviderFavoriteRankUnranked FILEPROVIDER_API_AVAILABILITY_V2;
+FOUNDATION_EXPORT unsigned long long const NSFileProviderFavoriteRankUnranked FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
 typedef NS_OPTIONS(NSUInteger, NSFileProviderItemCapabilities) {
     /**
@@ -201,7 +201,7 @@
  The flags of the item. Flags define on-disk properties of the item but are
  also taken into account by the UI to determine item actions.
  */
-@property (nonatomic, readonly, strong, nullable) id <NSFileProviderItemFlags> flags FILEPROVIDER_API_AVAILABILITY_FPFS_CORE;
+@property (nonatomic, readonly, strong, nullable) id <NSFileProviderItemFlags> flags FILEPROVIDER_API_AVAILABILITY_V3;
 
 @property (nonatomic, readonly, copy, nullable) NSNumber *documentSize;
 @property (nonatomic, readonly, copy, nullable) NSNumber *childItemCount;
@@ -241,7 +241,7 @@
  will be communicated under NSFileProviderItemFieldContents.  Remote changes to
  the resource fork should bump itemVersion.contentVersion.
  */
-@property (nonatomic, readonly, strong, nullable) NSDictionary <NSString *, NSData *> *extendedAttributes FILEPROVIDER_API_AVAILABILITY_FPFS_CORE;
+@property (nonatomic, readonly, strong, nullable) NSDictionary <NSString *, NSData *> *extendedAttributes FILEPROVIDER_API_AVAILABILITY_V3;
 
 
 /*
@@ -301,7 +301,7 @@
  trashed. As such, when the user decides to restore the item from trash, `parentItemIdentifier` will be used for
  the default restore location.
  */
-@property (nonatomic, readonly, getter=isTrashed) BOOL trashed FILEPROVIDER_API_DEPRECATED_V3("Set item.parentItemIdentifier to NSFileProviderTrashContainerItemIdentifier instead");
+@property (nonatomic, readonly, getter=isTrashed) BOOL trashed FILEPROVIDER_API_AVAILABILITY_V2;
 
 /*
  The download and upload properties below determine which of the cloud badges
@@ -356,12 +356,12 @@
 
  This property is deprecated in favor of the "itemVersion" property.
  */
-@property (nonatomic, strong, readonly, nullable) NSData *versionIdentifier API_DEPRECATED("itemVersion", ios(11.0, 13.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
+@property (nonatomic, strong, readonly, nullable) NSData *versionIdentifier API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos) API_UNAVAILABLE(macos);
 
 /**
  The version is used to track which version of an item has been modified when informing a provider about changes. It is also used to invalidate the thumbnail cache.
  */
-@property (nonatomic, strong, readonly, nullable) NSFileProviderItemVersion *itemVersion FILEPROVIDER_API_AVAILABILITY_FPFS_CORE;
+@property (nonatomic, strong, readonly, nullable) NSFileProviderItemVersion *itemVersion FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
  The target of a symlink.
@@ -370,7 +370,7 @@
  this field should contain the target of the symlink.
  */
 @property (nonatomic, readonly, copy, nullable) NSString *symlinkTargetPath
-    FILEPROVIDER_API_AVAILABILITY_FPFS_CORE;
+    FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
  Use this dictionary to add state information to the item. It is accessible to
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h	2020-07-01 16:46:25.000000000 -0400
@@ -2,8 +2,7 @@
 //  NSFileProviderItemDecoration.h
 //  FileProvider
 //
-//  Created by Johannes Fortmann on 1/16/19.
-//  Copyright © 2019 Apple Inc. All rights reserved.
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -67,5 +66,5 @@
  To adopt this protocol, implement the -decorations method on your NSFileProviderItem to return valid decoration identifiers
  from your Info.plist.
  */
- @property (nonatomic, nullable, readonly, strong) NSArray <NSFileProviderItemDecorationIdentifier> *decorations FILEPROVIDER_API_AVAILABILITY_FPFS_NEXT;
+ @property (nonatomic, nullable, readonly, strong) NSArray <NSFileProviderItemDecorationIdentifier> *decorations FILEPROVIDER_API_AVAILABILITY_V3;
 @end
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-07-01 16:46:25.000000000 -0400
@@ -2,12 +2,13 @@
 //  NSFileProviderManager.h
 //  FileProvider
 //
-//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
+//  Copyright (c) 2016-2020 Apple Inc. All rights reserved.
 //
 
 #import <FileProvider/NSFileProviderDefines.h>
 #import <FileProvider/NSFileProviderItem.h>
 #import <FileProvider/NSFileProviderDomain.h>
+#import <FileProvider/NSFileProviderEnumerating.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -26,7 +27,7 @@
  The class also provides methods to manage provider domains. Each domain has a
  corresponding manager.
  */
-FILEPROVIDER_API_AVAILABILITY_V2
+FILEPROVIDER_API_AVAILABILITY_V2_V3
 @interface NSFileProviderManager : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -71,6 +72,25 @@
 - (void)signalEnumeratorForContainerItemIdentifier:(NSFileProviderItemIdentifier)containerItemIdentifier completionHandler:(void (^)(NSError * __nullable error))completion NS_SWIFT_NAME(signalEnumerator(for:completionHandler:));
 
 /**
+ Return the user visible URL for an item identifier.
+
+ Calling this method marks the calling process in such a way that accessing
+ files will not trigger materialization; instead, accesses to unmd
+ files will fail with EDEADLK.
+ */
+- (void)getUserVisibleURLForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier completionHandler:(void (^)(NSURL * __nullable userVisibleFile, NSError * __nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3 NS_SWIFT_NAME(getUserVisibleURL(for:completionHandler:));
+
+/**
+ Return the identifier and domain for a user visible URL.
+
+ This method returns the identifier and domain of a user visible URL if
+ applicable. Calling this method on a file which doesn't reside in your
+ provider/domain, or which hasn't yet been assigned an identifier by
+ the provider will return the Cocoa error NSFileNoSuchFileError.
+ */
++ (void)getIdentifierForUserVisibleFileAtURL:(NSURL *)url completionHandler:(void (^)(NSFileProviderItemIdentifier __nullable itemIdentifier, NSFileProviderDomainIdentifier __nullable domainIdentifier, NSError * __nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
+
+/**
  Registers the given NSURLSessionTask to be responsible for the specified item.
  A given item can only have one task registered at a time. The task must be
  suspended at the time of calling.
@@ -152,4 +172,120 @@
 
 @end
 
+@interface NSFileProviderManager (MaterializedSet)
+
+/**
+ Returns an enumerator for the set of materialized containers.
+
+ This enumerator is unlike other enumerators because the roles of the system
+ and the app/extension are reversed:
+ - The system enumerates the working set after the extension calls
+   'signalEnumeratorForContainerItemIdentifier';
+ - The app/extension enumerates the materialized set after the system calls
+   'materializedItemsDidChangeWithCompletionHandler'.
+ */
+- (id<NSFileProviderEnumerator>)enumeratorForMaterializedItems FILEPROVIDER_API_AVAILABILITY_V3;
+
+@end
+
+@interface NSFileProviderManager (Import)
+
+/** Request the creation of a new domain that will take ownership of on-disk data that
+ were previously managed without a file provider.
+
+ You can use this method in order to migrate from a software that managed a file hierarchy
+ on disk to a NSFileProviderExtension without having to redownload the data that was
+ already on disk.
+
+ The URL is expected to point to a directory. That directory will be moved away, its
+ ownership being taken by the system. From this point, your extension's
+ createItemFromTemplate method will be called for every item found in the directory
+ with the special NSFileProviderCreateItemOptionsItemMayAlreadyExist option.
+
+ In case a domain with the same name already exists in the file provider manager, the
+ call will fail with the code NSFileWriteFileExistsError. The URL will remain untouched.
+ In case the system does not allow the extension to request a migration, the call will
+ fail with NSFeatureUnsupportedError.
+
+ In case of success, the URL will become invalid and the domain will be created. The
+ completion handler is called as soon as the domain is created. Your provider will
+ receive calls to createItemBasedOnTemplate afterward.
+
+ When the import of the file hierarchy is finished, the system calls
+ -[NSFileProviderExtension signalDidFinishImportingItemsFromDiskWithCompletionHandler:].
+ In case -[NSFileProviderManager reimportItemsBelowItemWithIdentifier:completionHandler:]
+ is called before the end of the import, a single call to importDidFinishWithCompletionHandler
+ will be received for both the import and the scan.
+ */
++ (void)importDomain:(NSFileProviderDomain *)domain fromDirectoryAtURL:(NSURL *)url completionHandler:(void(^)(NSError * _Nullable error))completionHandler
+    FILEPROVIDER_API_AVAILABILITY_V3;
+
+/** Notify the system that the itemIdentifiers known by the system are not valid anymore.
+
+ This can be called by an extension in case it has lost track of its synchronisation state
+ and as a consequence is not able to guarantee the stability of the itemIdentifiers anymore.
+ In that case, the system will trigger a scan of any data that is cached on disk and call
+ createItemBasedOnTemplate with the special NSFileProviderCreateItemOptionsItemMayAlreadyExist
+ option so that the extension can specify the new itemIdentifier for those items. The provided
+ item identifier is inclusive, meaning the specified item will be re-import as well as any
+ children in case it is a container.
+
+ In case the extension has lost its synchronisation state but is still able to guarantee the
+ stability of the itemIdentifiers, it should make sure that querying the working set
+ enumerator with an anchor that predates the synchronisation loss will cause a
+ NSFileProviderErrorSyncAnchorExpired error.
+
+ In case the extension has lost its synchronisation state and is not interested in preserving
+ the data cached on disk, it can remove and re-add the affected domain.
+
+ The completion handler is called immediately and does not reflect the end of the import.
+ When the import of the file hierarchy is finished, the system calls
+ -[NSFileProviderExtension importDidFinishWithCompletionHandler:].
+
+ If this method succeeds, the system will reimport at least the requested sub-tree, but may
+ import more.
+
+ If the requested item has no on-disk representation, the completion handler will be called with
+ a NSFileProviderErrorNoSuchItem error.
+ */
+- (void)reimportItemsBelowItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
+                           completionHandler:(void (^)(NSError * _Nullable error))completionHandler
+    NS_SWIFT_NAME(reimportItems(below:completionHandler:))
+    FILEPROVIDER_API_AVAILABILITY_V3;
+
+@end
+
+@interface NSFileProviderManager (Eviction)
+
+/**
+ Request that the system removes an item from its cache.
+
+ This removes the contents of a file, or the metadata and contents of all the
+ files in a directory.  It resets the download policies of all the evicted
+ items back to the default policy.
+
+ The completion handler is called when the item has been evicted from disk.
+ */
+- (void)evictItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
+              completionHandler:(void (^)(NSError * _Nullable error))completionHandler
+    FILEPROVIDER_API_AVAILABILITY_V3;
+
+@end
+
+
+@interface NSFileProviderManager (Stabilization)
+
+/**
+ Wait for stabilization of the domain.
+
+ The system will wait until it is caught up with the file system's changes up to
+ the time of the call, then wait until it is caught up with the provider's changes up to
+ the time of the call.
+
+ The completion handler is called when both sets of changes are caught up to at least the time
+ of the call. This is useful to enforce a consistent state for testing.
+ */
+- (void)waitForStabilizationWithCompletionHandler:(void(^)(NSError * _Nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2020-07-01 16:46:25.000000000 -0400
@@ -0,0 +1,496 @@
+//
+//  NSFileProviderReplicatedExtension.h
+//
+//  Copyright © 2019-2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <FileProvider/NSFileProviderDefines.h>
+#import <FileProvider/NSFileProviderItem.h>
+#import <FileProvider/NSFileProviderExtension.h>
+#import <FileProvider/NSFileProviderEnumerating.h>
+#import <FileProvider/NSFileProviderService.h>
+#import <FileProvider/NSFileProviderActions.h>
+#import <FileProvider/NSFileProviderRequest.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class NSFileProviderDomain;
+
+#pragma mark - Options
+
+/**
+ Options passed on item creation.
+ */
+typedef NS_OPTIONS(NSUInteger, NSFileProviderCreateItemOptions) {
+    /**
+     The imported item may already exists.
+
+     This can happen because:
+
+     1. The imported item was found on disk after the synchronisation state was
+     lost, for example following the restoration of a backup, or the migration
+     to a new device.
+
+     2. Two directories are merged together. Each child resulting of the merge
+     may be recreated with the mayAlreadyExist option. This allows the
+     extension to recursively merge directories.
+
+     The Extension should assess whether the item could actually be a disk
+     representation of an already existing item.
+
+     Since this can happens when the system has to reimport all the existing
+     item from disk, it is advised that the assessment method avoids
+     computational intensive tasks, such as checksumming the item.
+
+     When all the items pending reimport have been processed, the system
+     will call -[NSFileProviderExtension importDidFinishWithCompletionHandler:].
+     */
+    NSFileProviderCreateItemOptionsItemMayAlreadyExist = 1 << 0,
+} FILEPROVIDER_API_AVAILABILITY_V3;
+
+/**
+ Options passed on item deletion.
+ */
+typedef NS_OPTIONS(NSUInteger, NSFileProviderDeleteItemOptions) {
+    /**
+     The deletion of the item is recursive.
+     */
+    NSFileProviderDeleteItemOptionsRecursive = 1 << 0
+} FILEPROVIDER_API_AVAILABILITY_V3;
+
+typedef NS_OPTIONS(NSUInteger, NSFileProviderModifyItemOptions) {
+    /**
+     We're moving the item to a location where it may refer to an item that already exists. This may happen
+     when two directories are being merged together. When this happens some items may be merged to the
+     same directory and we end up in a situation where the merged contains may also exist.
+
+     This is similar to NSFileProviderCreateItemOptionsItemMayAlreadyExist
+     */
+    NSFileProviderModifyItemOptionsItemMayAlreadyExist = 1 << 0,
+} FILEPROVIDER_API_AVAILABILITY_V3;
+
+/**
+ NSFileProviderItemFieldContents corresponds to the item's contents.
+
+ Each subsequent field corresponds to a property on NSFileProviderItem that can
+ change.
+ */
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
+} FILEPROVIDER_API_AVAILABILITY_V3;
+
+#pragma mark - Extension with FPFS support
+
+FILEPROVIDER_API_AVAILABILITY_V3
+@protocol NSFileProviderEnumerating <NSObject>
+
+/**
+ Create an enumerator for an item.
+
+ When the user opens the browse tab of the UIDocumentsBrowserViewController and
+ selects a file provider, this is called with
+ NSFileProviderRootContainerItemIdentifier, and -[NSFileProviderEnumerator
+ enumerateItemsForObserver:startingAtPage:] is immediately called to list the
+ first items available under at the root level of the file provider.
+
+ As the user navigates down into directories, new enumerators are created with
+ this method, passing in the itemIdentifier of those directories.  Past
+ enumerators are then invalidated.
+
+ This method is also called with
+ NSFileProviderWorkingSetContainerItemIdentifier, which is enumerated with
+ -[NSFileProviderEnumerator enumerateChangesForObserver:fromSyncAnchor:].  That
+ enumeration is special in that it isn't driven by the
+ UIDocumentsBrowserViewController.  It happens in the background to sync the
+ working set down to the device.
+
+ This is also used to subscribe to live updates for a single document.  In that
+ case, -[NSFileProviderEnumerator enumerateChangesToObserver:fromSyncAnchor:]
+ will be called and the enumeration results shouldn't include items other than
+ the very item that the enumeration was started on.
+
+ If returning nil, you must set the error out parameter.
+ */
+- (nullable id<NSFileProviderEnumerator>)enumeratorForContainerItemIdentifier:(NSFileProviderItemIdentifier)containerItemIdentifier
+                                                                      request:(nullable NSFileProviderRequest *)request
+                                                                        error:(NSError **)error
+    NS_SWIFT_NAME(enumerator(for:request:));
+
+@end
+
+/**
+ FileProvider extension for which the system replicates the content on disk.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3
+@protocol NSFileProviderReplicatedExtension <NSObject, NSFileProviderEnumerating>
+
+/**
+ Create a new instance of the replicated provider for the specified domain.
+ */
+- (instancetype)initWithDomain:(NSFileProviderDomain *)domain;
+
+/**
+ Called before the instance is discarded.
+
+ Several instances of a replicated provider can be hosted by the same process, either because
+ the user has several active domains, or because an instance got discarded and a new one
+ is created by the system. This method is called before an instance is discarded and should
+ make sure that all references to the instance are released so that the instance can be
+ deallocated.
+ */
+- (void)invalidate;
+
+/**
+ Fetch the metadata for the item with the provider identifier.
+ */
+- (NSProgress *)itemForIdentifier:(NSFileProviderItemIdentifier)identifier
+                completionHandler:(void(^)(NSFileProviderItem _Nullable, NSError * _Nullable))completionHandler
+    NS_SWIFT_NAME(item(for:completionHandler:));
+
+/**
+ Download the item for the given identifier and return it via the completion handler.
+
+ The system learns of items through enumerations. Initially, this means that the
+ system is aware that an item (with a specific version) exists on the device.
+
+ When the user accesses the item, the system makes a request for the contents of
+ the item. The provider can then fulfill the request by providing the item.
+
+ The system takes ownership of the item and will move it out of the sandbox of
+ the provider.
+
+ The requestedVersion parameter specifies which version should be returned. A nil value
+ means that the latest known version should be returned. Except for the error case, the
+ version of the returned item is assumed to be identical to what was requested.
+ */
+- (NSProgress *)fetchContentsForItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
+                                           version:(nullable NSFileProviderItemVersion *)requestedVersion
+                                           request:(nullable NSFileProviderRequest *)request
+                                 completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler
+    NS_SWIFT_NAME(fetchContents(for:version:request:completionHandler:));
+
+/**
+ Create a new item.
+
+ The itemTemplate object describes the expected state of the newly created item,
+ including its location provided by parentItemIdentifier and filename. The list
+ of fields to conside in that object is defined by the fields parameter. Fields
+ not listed should be considered as not being defined.
+
+ If the item is a document, the contents should be fetched from provided
+ URL. Otherwise url will be nil. If the item is a symbolic link, the target
+ path is provided by the symlinkTargetPath of the itemTemplate.
+
+ The system is setting the itemIdentifier of the itemTemplate to a unique value that
+ is guaranteed to stay the same for a given item in case the creation is replayed
+ after a crash. That itemIdentifier is not intended to be the identifier assigned
+ to the item by the provider. In the completion block, the createdItem is expected
+ to have its properties matching the values of the item properties with the exception
+ of the itemIdentifier which should be the identifier assigned to that item by the
+ provider. If the provider reuses an existing identifier, the item that used that
+ identifier will be removed from disk, replaced by the createdItem. If the item is
+ directory, the two directories will be merged and the items from the existing one
+ will be modified with the NSFileProviderModifyItemOptionsItemMayAlreadyExist option set.
+
+ If the provider is not able to apply all the fields at once, it should return a
+ set of stillPendingFields in its completion handler. In that case, the system will
+ attempt to modify the item later by calling modifyItem with those fields.
+
+ If a field in the returned createdItem does not match the itemTemplate, and is
+ not in the list of stillPendingFields, the value from the createdItem will be
+ propagated to the disk. If the content of the item as described by createdItem
+ does not match the content from url, the provider should set shouldFetchContent
+ in the completion handler. The content from the provider will then be fetched
+ and propagated to disk.
+
+ In case the NSFileProviderCreateItemOptionsItemMayAlreadyExist option
+ is passed, the content may be nil if the item is found by the system without any
+ associated content. In that case, you should return a nil item if you are not
+ able to match the created item with an existing item from the provider.
+
+ In case of path collision with an already existing item, the provider
+ can either fail using -[NSError (NSFileProviderError) fileProviderErrorForCollisionWithItem:]
+ or resolve the collision by itself (e.g. by returning an item with a different name).
+ If the error is returned, the system will try to resolve the collision by itself by bouncing
+ away one of the items (renaming the item).
+
+ If the imported item is refused by the extension, it should return nil for the
+ createdItem without any error. In that case, the source item will be deleted
+ from disk. If the extension does not wish to synchronise the item, while still
+ keeping it on disk, it should still import it locally, but not sync it to its
+ server, and return a valid createItem object.
+
+ The progress returned by createItemBasedOnTemplate is expected to include the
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
+ */
+- (NSProgress *)createItemBasedOnTemplate:(NSFileProviderItem)itemTemplate
+                                   fields:(NSFileProviderItemField)fields
+                                 contents:(nullable NSURL *)url
+                                  options:(NSFileProviderCreateItemOptions)options
+                        completionHandler:(void (^)(NSFileProviderItem _Nullable createdItem,
+                                                    NSFileProviderItemField stillPendingFields,
+                                                    BOOL shouldFetchContent,
+                                                    NSError * _Nullable error))completionHandler
+NS_SWIFT_NAME(createItem(basedOn:fields:contents:options:completionHandler:));
+
+/**
+ Informs the provider that an item or its metadata have changed. More than one
+ property may have changed, e.g.  an item may have been renamed, moved and also
+ changed contents, in which case changedFields might contain [.contents,
+ .filename, .parentItemIdentifier, .contentModificationDate].
+
+ If the provider is not able to apply all the fields at once, it should return a
+ set of stillPendingFields in its completion handler. In that case, the system will
+ attempt to modify the item later by calling modifyItem with those fields.
+
+ If a field in the returned item does not match the itemTemplate, and is
+ not in the list of stillPendingFields, the value from the item will be
+ propagated to the disk. In case there is a content change and the content of
+ the returned item as described by item does not match the content from url,
+ the provider should set shouldFetchContent in the completion handler. The
+ content from the provider will then be fetched and propagated to disk.
+
+ If the item modification results from the parent directory being merged into another
+ directory, the NSFileProviderModifyItemOptionsItemMayAlreadyExist flag will be passed
+ to the call.
+
+ The provider can chose to merge two existing items when receiving modifyItem. In that
+ case, the item returned should carry the itemIdentifier of the item with which the
+ item will be merged and well as the resulting state of the item. The system will then
+ keep one of the items (the one whose itemIdentifier was returned) and remove
+ the other one from disk. In case of directories, the content of the two directories
+ is merged and sub-items will be modified with the
+ NSFileProviderModifyItemOptionsItemMayAlreadyExist flag set.
+
+ The progress returned by modifyItem is expected to include the upload progress if any,
+ even if the provider chose to call the completion handler before the upload finishes.
+ For example, the provider might decide to call the completion handler as soon as the
+ metadata have been stored in a local database.
+ */
+- (NSProgress *)modifyItem:(NSFileProviderItem)item
+               baseVersion:(NSFileProviderItemVersion *)version
+             changedFields:(NSFileProviderItemField)changedFields
+                  contents:(nullable NSURL *)newContents
+                   options:(NSFileProviderModifyItemOptions)options
+         completionHandler:(void(^)(NSFileProviderItem _Nullable item,
+                                    NSFileProviderItemField stillPendingFields,
+                                    BOOL shouldFetchContent,
+                                    NSError * _Nullable error))completionHandler;
+
+/**
+ Delete an item forever.
+
+ This is called when the user deletes an item that was already in the Trash and
+ the item should no longer appear there after this call.  This call should
+ remove the item from the working set.
+
+ This call receives an optional baseVersion which represent the version of the
+ item we are trying to delete.  The extension may fail with
+ NSFileProviderErrorVersionOutOfDate if the item does not match the provided
+ baseVersion.
+
+ Unless the NSFileProviderDeleteItemOptionsRecursive options is passed, the
+ deletion of a directory should be non-recursive and the call must fail with
+ NSFileProviderErrorDirectoryNotEmpty if the directory contains some children.
+
+ Delete is gated by the capabilities of the removed item with
+ NSFileProviderItemCapabilitiesAllowsDeleting.
+ */
+- (NSProgress *)deleteItemWithIdentifier:(NSFileProviderItemIdentifier)identifier
+                             baseVersion:(NSFileProviderItemVersion *)version
+                                 options:(NSFileProviderDeleteItemOptions)options
+                       completionHandler:(void (^)(NSError * _Nullable))completionHandler
+    NS_SWIFT_NAME(deleteItem(with:baseVersion:options:completionHandler:));
+
+
+#pragma mark - Optional selectors
+
+@optional
+
+/** Signal the end of import of on-disk items.
+
+ This is called after an import of on-disk items has been triggered by either
+ -[NSFileProviderManager reimportItemsBelowItemWithIdentifier:completionHandler:] or
+ +[NSFileProviderManager importDomain:fromDirectoryAtURL:completionHandler:]. A
+ reimport can also be started by the system independently from any request by the
+ provider.
+
+ During import, found items will be created via the
+ -[NSFileProviderExtension createItemBasedOnTemplate:fields:contents:options:completionHandler:]
+ call with the NSFileProviderCreateItemOptionsItemMayAlreadyExist flag set.
+ At the end of an import the -[NSFileProviderExtension importDidFinishWithCompletionHandler:]
+ is called.
+ */
+- (void)importDidFinishWithCompletionHandler:(void (^)(void))completionHandler;
+
+/**
+ Called by the system if the set of materialized items changes.
+
+ Materialized items are items that have synced to disk and are not
+ dataless.  They may contain a mix of dataless and materialized files and
+ directories, but in any case, all their children are represented on disk.
+ Traversals of dataless directories by applications trigger an enumeration
+ against the file provider extension; traversals of materialized directories
+ do not.  It is the responsability of the file provider extension to notify
+ the system on remote changes of these files: there is no alternative cache
+ invalidation mechanism.
+
+ If the extension doesn't keep track of the materialized set, it will have to
+ notify the system of all remote changes.  In that case the working set is the
+ entire dataset.  The system may drop items whose parent isn't materialized, to
+ avoid unnecessary disk usage.  This saves some I/O, but isn't optimal.  The
+ filtering by parentItemIdentifier is better done in the extension;  ideally,
+ it would even be done server-side.  A hybrid model is possible, where some
+ filtering is done server-side, and some finer filtering is done client-side.
+
+ The file provider extension should therefore keep a list of the identifiers of
+ the materialized directories.  This method is called when a new directory is
+ materialized or when a materialized directory is rendered dataless.
+
+ To enumerate the set of materialized containers,
+ - Call -enumeratorForMaterializedItems on the instance of
+   NSFileProviderManager corresponding to your domain;
+ - Implement the NSFileProviderEnumerationObserver and
+   NSFileProviderChangeObserver on an object;
+ - Pass that object to the enumerator;
+ - Use the identifiers of items or changes you receive to note the
+   materialization status in your database.
+
+ When an item is created, modified or deleted remotely, the file provider
+ extension should check whether its parentItemIdentifier is in the materialized
+ set.  If it is, the extension needs to inform the system so the system may
+ create, modify or delete the file or directory (initially dataless) on disk.
+ In the case when an item is reparented, the test should be that either the new
+ or the old parentItemIdentifier is in the materialized set.  No need to pretend
+ that the iten was deleted if the new parentItemIdentifier is no longer in the
+ materialized set: the system will know what to do with an unknown parent
+ identifier.
+
+ To notify the system of this created, modified or deleted item,
+ - Call -signalEnumeratorForContainerItemIdentifier: on the working set, i.e the
+   container identified by NSFileProviderWorkingSetContainerItemIdentifier;
+ - Include this item in the next enumeration of the working set.
+ */
+- (void)materializedItemsDidChangeWithCompletionHandler:(void (^)(void))completionHandler;
+
+@end
+
+#pragma mark - Additional protocols
+
+/**
+ Protocol to implement if the provider instance supports fetching incremental content changes.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3
+@protocol NSFileProviderIncrementalContentFetching <NSObject>
+
+/**
+ Update a previously provided item to a new version.
+
+ If the system already has a version of an item and learns that a new version is
+ available, it may call this method to update the existing version to a new
+ version.
+
+ The semantics of the requestedVersion parameter are the same as for the non-delta update method above.
+ */
+- (NSProgress *)fetchContentsForItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
+                                           version:(nullable NSFileProviderItemVersion *)requestedVersion
+                        usingExistingContentsAtURL:(NSURL *)existingContents
+                                   existingVersion:(NSFileProviderItemVersion *)existingVersion
+                                           request:(nullable NSFileProviderRequest *)request
+                                 completionHandler:(void(^)(NSURL * _Nullable fileContents, NSFileProviderItem _Nullable item, NSError * _Nullable error))completionHandler
+    NS_SWIFT_NAME(fetchContents(for:version:usingExistingContentsAt:existingVersion:request:completionHandler:));
+
+@end
+
+FILEPROVIDER_API_AVAILABILITY_V3
+@protocol NSFileProviderServicing <NSObject>
+
+/**
+ A file provider can implemement this method to return service sources that provide custom
+ communication channels to client applications.
+
+ The service sources must be tied to the item identified by @c itemIdentifier.
+ Client applications can retrieve the list of supported services by calling
+ @c -[NSFileManager getFileProviderServicesForItemAtURL:] for a specific item URL.
+*/
+- (NSProgress *)supportedServiceSourcesForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
+                                       completionHandler:(void (^)(NSArray <id <NSFileProviderServiceSource>> * _Nullable, NSError * _Nullable))completionHandler;
+
+@end
+
+/**
+ Protocol to implement if the provider supports fetching thumbnails for its items.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3
+@protocol NSFileProviderThumbnailing <NSObject>
+
+/**
+ The system calls this method to fetch thumbnails.
+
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
+
+ The system will cache the thumbnail for the item, and the cache will be
+ invalidated when itemVersion.contentVersion changes.
+ */
+- (NSProgress *)fetchThumbnailsForItemIdentifiers:(NSArray<NSFileProviderItemIdentifier> *)itemIdentifiers
+                                    requestedSize:(CGSize)size
+                    perThumbnailCompletionHandler:(void (^)(NSFileProviderItemIdentifier identifier, NSData * _Nullable imageData, NSError * _Nullable error))perThumbnailCompletionHandler
+                                completionHandler:(void (^)(NSError * _Nullable error))completionHandler
+    NS_SWIFT_NAME(fetchThumbnails(for:requestedSize:perThumbnailCompletionHandler:completionHandler:));
+
+@end
+
+FILEPROVIDER_API_AVAILABILITY_V3
+@protocol NSFileProviderCustomAction  <NSObject>
+
+/**
+ Perform a custom action identified by `actionIdentifier`, on items identified by
+ `itemIdentifiers`.
+
+ Custom actions are defined in the File Provider Extension's Info.plist.
+ */
+- (NSProgress *)performActionWithIdentifier:(NSFileProviderExtensionActionIdentifier)actionIdentifier
+                     onItemsWithIdentifiers:(NSArray <NSFileProviderItemIdentifier> *)itemIdentifiers
+                          completionHandler:(void (^)(NSError * _Nullable error))completionHandler
+    NS_SWIFT_NAME(performAction(with:onItemsWithIdentifiers:completionHandler:));
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-07-01 16:46:25.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  NSFileProviderRequest.h
+//  FileProvider
+//
+//  Copyright © 2018-2020 Apple Inc. All rights reserved.
+//
+
+#import <FileProvider/NSFileProviderExtension.h>
+#import <FileProvider/NSFileProviderManager.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+FILEPROVIDER_API_AVAILABILITY_V3
+@interface NSFileProviderRequest : NSObject
+/**
+ An identifier for the application. The identifier is system-specific and will
+ change between different installations of the application.
+ */
+@property (nonatomic, readonly, strong) NSUUID *requestingApplicationIdentifier;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderSearchQuery.h	1969-12-31 19:00:00.000000000 -0500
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
diff -ruN /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h
--- /Applications/Xcode_11.6.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h	2020-02-29 03:20:13.000000000 -0500
+++ /Applications/Xcode_11.6.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderService.h	2020-07-01 16:46:25.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSFileProviderService.h
 //  FileProvider
 //
-//  Copyright © 2017 Apple Inc. All rights reserved.
+//  Copyright © 2017-2020 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -14,7 +14,7 @@
 
 @class NSXPCListenerEndpoint;
 
-FILEPROVIDER_API_AVAILABILITY_V2
+FILEPROVIDER_API_AVAILABILITY_V2_V3
 @protocol NSFileProviderServiceSource
 
 /**

```