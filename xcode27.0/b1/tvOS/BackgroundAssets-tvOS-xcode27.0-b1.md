#BackgroundAssets.framework
https://github.com/dotnet/macios/pull/26086

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPack.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPack.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPack.h	2026-04-18 19:57:08
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPack.h	2026-05-28 02:08:11
@@ -12,8 +12,8 @@
 /// An instance of this class can be invalidated when the asset pack that it represents is updated on the server.
 API_AVAILABLE(ios(26), macos(26), tvos(26), visionos(26))
 API_UNAVAILABLE(watchos)
-NS_SWIFT_SENDABLE
 NS_REFINED_FOR_SWIFT
+NS_SWIFT_SENDABLE
 @interface BAAssetPack : NSObject
 
 /// A unique identifier for the asset pack.
@@ -26,6 +26,13 @@
 
 /// The asset pack’s version number
 @property (readonly, assign) NSInteger version;
+
+/// The language, represented as a BCP-47 identifier, for which this asset pack is localized.
+///
+/// This property is `nil` if the asset pack isn’t localized and therefore isn’t language-specific.
+@property (nullable, readonly, copy) NSString* language
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+NS_SWIFT_NAME(languageID);
 
 /// JSON-encoded custom information that’s associated with the asset pack.
 ///
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPackManager.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPackManager.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPackManager.h	2026-04-19 00:05:42
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPackManager.h	2026-05-28 02:28:42
@@ -5,6 +5,7 @@
 //  Created by Gabriel Jacoby-Cooper on 3/10/25.
 //
 
+#import <BackgroundAssets/BAAssetPackManifest.h>
 #import <BackgroundAssets/BAAssetPackStatus.h>
 #import <BackgroundAssets/BAManagedAssetPackDownloadDelegate.h>
 
@@ -20,38 +21,34 @@
 @interface BAAssetPackManager : NSObject
 
 /// The shared asset-pack manager.
-@property (class, readonly, strong) BAAssetPackManager* sharedManager NS_SWIFT_NAME(shared);
+@property (class, readonly, strong) BAAssetPackManager* sharedManager
+NS_SWIFT_NAME(shared);
 
 /// An object that receives notifications about events that occur as an asset pack is downloaded.
 @property (nullable, readwrite, weak) id<BAManagedAssetPackDownloadDelegate> delegate;
 
+/// The language asset packs that are localized for which the system automatically makes available locally, represented as a BCP-47 identifier.
+///
+/// The user’s preferred languages inform the choice of resolved language, respecting any language that your app sets manually. This property may be `nil` if no localized asset packs are available. You can manually set this property to `nil` to revert to the user’s system-wide language preference. If the user recently changed their preferred language, then this property’s value could be temporarily out of sync with the set of asset packs that are available locally. Setting the language doesn’t immediately download or remove any asset packs; call ``BAAssetPackManager/reconcilePreferredLanguagesWithCompletionHandler:`` to reconcile the set of downloaded asset packs with the new configuration.
+@property (nullable, readwrite, copy) NSString* resolvedLanguage
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+NS_SWIFT_NAME(resolvedLanguageID);
+
 - (null_unspecified instancetype)init NS_UNAVAILABLE;
 
 + (null_unspecified instancetype)new NS_UNAVAILABLE;
 
-/// Gets the asset packs that are available to download.
-///
-/// This method might attempt to get the latest asset-pack information from the server.
-/// - Parameter completionHandler: A block that receives the asset packs or an error if one occurs.
-- (void)getAllAssetPacksWithCompletionHandler:(void (^)(NSSet<BAAssetPack*>* _Nullable assetPacks, NSError* _Nullable error))completionHandler
-NS_SWIFT_ASYNC_NAME(allAssetPacks());
+/// Gets the manifest of asset packs that are available to download.
+/// - Parameter completionHandler: A block that receives the manifest or an error if one occurs.
+- (void)getManifestWithCompletionHandler:(void (^)(BAAssetPackManifest* _Nullable manifest, NSError* _Nullable error))completionHandler
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27));
 
-/// Gets the asset pack with the given identifier.
+/// Gets the current status relative to a particular asset pack.
 ///
-/// If no asset pack with the given identifier is found, then the block will receive an `NSError` object with ``BAManagedErrorCode/BAManagedErrorCodeAssetPackNotFound`` as its code for the `error` parameter. This method might attempt to get the latest asset-pack information from the server. To force the system to get the latest information from the server unconditionally, send ``checkForUpdatesWithCompletionHandler:`` to the shared asset-pack manager.
-/// - Parameters:
-///   - assetPackIdentifier: The asset pack’s identifier.
-///   - completionHandler: A block that receives the asset pack or an error if one occurs.
-- (void)getAssetPackWithIdentifier:(NSString*)assetPackIdentifier
-                 completionHandler:(void (^)(BAAssetPack* _Nullable assetPack, NSError* _Nullable error))completionHandler
-NS_SWIFT_ASYNC_NAME(assetPack(withID:));
-
-/// Gets an asset pack’s status.
+/// This method checks whether any version of the specified asset pack is currently downloaded. If one is, then it determines the version relationship between the downloaded asset pack and the specified asset pack. If they have different version numbers, then the status value that it passes to the completion handler will contain ``BAAssetPackStatus/BAAssetPackStatusOutOfDate``. The status value will contain ``BAAssetPackStatus/BAAssetPackStatusUpdateAvailable`` only if the relevant asset pack on the server hasn’t been further updated since the initialization of the provided ``BAAssetPack`` instance.
 ///
-/// This method checks whether any version of the specified asset pack is currently downloaded. If one is, then it determines the version relationship between the downloaded asset pack and the specified asset pack. If they have different version numbers, then the status value that it passes to `completionHandler` will contain ``BAAssetPackStatus/BAAssetPackStatusOutOfDate``. The status value will contain ``BAAssetPackStatus/BAAssetPackStatusUpdateAvailable`` only if the relevant asset pack on the server hasn’t been further updated since the initialization of the provided ``BAAssetPack`` instance.
-///
 /// For example, consider the following sequence of events, assuming that version 1 of the relevant asset pack is already available locally:
-/// 1.	Your application calls ``getAssetPackWithIdentifier:completionHandler:`` to obtain a ``BAAssetPack`` instance.
+/// 1.	Your application calls ``BAAssetPackManifest/assetPackWithIdentifier:`` on the ``BAAssetPackManifest`` object that ``BAAssetPackManager/getManifestWithCompletionHandler:`` passes to its completion handler to obtain a ``BAAssetPack`` instance.
 /// 2.	The asset pack is updated to version 2 on the server.
 /// 3.	Your application calls this method, passing the ``BAAssetPack`` instance from step 1.
 ///
@@ -60,7 +57,7 @@
 /// This method doesn’t automatically trigger any downloads, updates, or removals.
 /// - Parameters:
 ///   - assetPack: The asset pack.
-///   - completionHandler: A block that receives the asset pack’s status or an error if one occurs.
+///   - completionHandler: A block that receives the current status relative to the asset pack or an error if one occurs.
 - (void)getStatusRelativeToAssetPack:(BAAssetPack*)assetPack
                    completionHandler:(void (^)(BAAssetPackStatus status, NSError* _Nullable error))completionHandler
 API_AVAILABLE(ios(26.4), macos(26.4), tvos(26.4), visionos(26.4));
@@ -72,7 +69,7 @@
 /// - ``BAAssetPackStatus/BAAssetPackStatusObsolete`` (in some situations)
 /// - ``BAAssetPackStatus/BAAssetPackStatusDownloaded``
 ///
-/// Because this method doesn’t communicate with the server, it can’t determine whether a particular asset pack exists in the first place. Instead, it returns an empty status value when provided a nonexistent asset-pack ID, which is indistinguishable from the situation in which the asset pack does indeed exist but hasn’t yet been downloaded. Use ``getStatusOfAssetPackWithIdentifier:completionHandler:`` to get a full view of an asset pack’s status.
+/// Because this method doesn’t communicate with the server, it can’t determine whether a particular asset pack exists in the first place. Instead, it returns an empty status value when provided a nonexistent asset-pack ID, which is indistinguishable from the situation in which the asset pack does indeed exist but hasn’t yet been downloaded. Use ``BAAssetPackManager/getStatusRelativeToAssetPack:completionHandler:`` to get a full view of the current status.
 /// - Parameters:
 ///   - assetPackIdentifier: The asset pack’s identifier.
 ///   - completionHandler: A block that receives the asset pack’s local status.
@@ -87,18 +84,31 @@
 API_AVAILABLE(ios(26.4), macos(26.4), tvos(26.4), visionos(26.4))
 NS_SWIFT_NAME(assetPackIsAvailableLocally(withID:));
 
+/// Gets the languages asset packs that are localized for which are available locally.
+/// - Parameter completionHandler: A block that receives an array of BCP-47 language identifiers.
+- (void)getLocallyAvailableLanguagesWithCompletionHandler:(void (^)(NSArray<NSString*>* languageIdentifiers))completionHandler
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27));
+
+/// Reconciles the set of locally available asset packs with the user’s preferred languages.
+///
+/// This method downloads any missing localized asset packs, waits for those downloads to finish, and removes any unneeded ones. If you’ve overridden the preferred languages, then this method will respect that. Don’t use this method if your application offers split-language functionality; instead, you’ll need to handle the reconciliation manually.
+/// - Parameter completionHandler: A block that’s called when the the system has successfully reconciled the set of locally available asset packs with the user’s preferred languages or that receives an error if one occurs.
+- (void)reconcilePreferredLanguagesWithCompletionHandler:(void (^)(NSError* _Nullable error))completionHandler
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27));
+
 /// Ensures that the specified asset pack be available locally.
 ///
-/// This method checks if the asset pack is currently downloaded. If it isn’t, then it schedules it to be downloaded and calls the block with `nil` for the block’s `error` parameter when the download completes. It’s guaranteed that the requested asset pack will be available locally once the block is called with `nil` for its `error` parameter. If a non-`nil` value is provided to the block’s `error` parameter, then the asset pack is **not** guaranteed to be available locally. You can optionally monitor download progress by attaching a delegate object to ``delegate``.
+/// This method checks whether the asset pack is currently downloaded. If it isn’t, then the system schedules it to be downloaded and calls the completion handler with `nil` for the the completion handler’s `error` parameter when the download finishes. It’s guaranteed that the requested asset pack will be available locally once the completion handler is called with `nil` for the `error` parameter. If a non-`nil` value is provided to the completion handler’s `error` parameter, then the asset pack is **not** guaranteed to be available locally. You can optionally monitor download progress by attaching a delegate object to ``BAAssetPackManager/delegate``.
 /// - Parameters:
 ///   - assetPack: The asset pack the local availability of which to ensure.
 ///   - completionHandler: A block that’s called when the asset pack is available locally or that receives an error if one occurs.
+/// - Note: This method doesn’t check for updates. It’s equivalent to calling ``BAAssetPackManager/ensureLocalAvailabilityOfAssetPack:requireLatestVersion:completionHandler:`` and passing `NO` to the `shouldUpdate` parameter.
 - (void)ensureLocalAvailabilityOfAssetPack:(BAAssetPack*)assetPack
                          completionHandler:(void (^)(NSError* _Nullable error))completionHandler;
 
 /// Ensures that the specified asset pack be available locally.
 ///
-/// This method checks if the asset pack is currently downloaded. If it isn’t, then it schedules it to be downloaded and calls the block with `nil` for the block’s `error` parameter when the download completes. It’s guaranteed that the requested asset pack will be available locally once the block is called with `nil` for its `error` parameter. If a non-`nil` value is provided to the block’s `error` parameter, then the asset pack is **not** guaranteed to be available locally. You can optionally monitor download progress by attaching a delegate object to ``delegate``.
+/// This method checks whether the asset pack is currently downloaded. If it isn’t, then the system schedules it to be downloaded and calls the completion handler with `nil` for the completion handler’s `error` parameter when the download finishes. It’s guaranteed that the requested asset pack will be available locally once the completion handler is called with `nil` for the `error` parameter. If a non-`nil` value is provided to the completion handler’s `error` parameter, then the asset pack is **not** guaranteed to be available locally. You can optionally monitor download progress by attaching a delegate object to ``BAAssetPackManager/delegate``.
 /// - Parameters:
 ///   - assetPack: The asset pack the local availability of which to ensure.
 ///   - shouldUpdate: Whether to require that the latest version be available locally. When `YES` is passed to this parameter, the method will wait for the update (if there indeed is one available) to be downloaded before returning. When `NO` is passed, the method won’t check for updates and won’t attempt to download any.
@@ -108,6 +118,29 @@
                          completionHandler:(void (^)(NSError* _Nullable error))completionHandler
 API_AVAILABLE(ios(26.4), macos(26.4), tvos(26.4), visionos(26.4));
 
+/// Ensures that the specified asset packs be available locally.
+///
+/// This method checks whether the asset packs are currently downloaded. If any aren’t, then the system schedules them to be downloaded and calls the completion handler with `nil` for the completion handler’s `error` parameter when all of the downloads finish. It’s guaranteed that the requested asset packs will be available locally once the completion handler is called with `nil` for the `error` parameter. If a non-`nil` value is provided to the completion handler’s `error` parameter, then the asset packs are **not** all guaranteed to be available locally, though some might be; inspect the thrown error for more details. You can optionally monitor download progress by attaching a delegate object to ``BAAssetPackManager/delegate``.
+/// - Parameters:
+///   - assetPacks: The asset packs the local availability of which to ensure.
+///   - completionHandler: A block that’s called when the asset packs are all available locally or that receives an error if one occurs.
+/// - Note: This method doesn’t check for updates. It’s equivalent to calling ``BAAssetPackManager/ensureLocalAvailabilityOfAssetPacks:requireLatestVersions:completionHandler:`` and passing `NO` to the `shouldUpdate` parameter.
+- (void)ensureLocalAvailabilityOfAssetPacks:(NSSet<BAAssetPack*>*)assetPacks
+                          completionHandler:(void (^)(NSError* _Nullable error))completionHandler
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27));
+
+/// Ensures that the specified asset packs be available locally.
+///
+/// This method checks whether the asset packs are currently downloaded. If any aren’t, then the system schedules them to be downloaded and calls the completion handler with `nil` for the completion handler’s `error` parameter when all of the downloads finish. It’s guaranteed that the requested asset packs will be available locally once the completion handler is called with `nil` for the `error` parameter. If a non-`nil` value is provided to the completion handler’s `error` parameter, then the asset packs are **not** all guaranteed to be available locally, though some might be; inspect the thrown error for more details. You can optionally monitor download progress by attaching a delegate object to ``BAAssetPackManager/delegate``.
+/// - Parameters:
+///   - assetPacks: The asset packs the local availability of which to ensure.
+///   - shouldUpdate: Whether to require that the respective latest versions be available locally. When `YES` is passed to this parameter, the method will wait for the updates (if there indeed are any available) to be downloaded before returning. When `NO` is passed, the method won’t check for updates and won’t attempt to download any.
+///   - completionHandler: A block that’s called when the asset packs are all available locally or that receives an error if one occurs.
+- (void)ensureLocalAvailabilityOfAssetPacks:(NSSet<BAAssetPack*>*)assetPacks
+                      requireLatestVersions:(BOOL)shouldUpdate
+                          completionHandler:(void (^)(NSError* _Nullable error))completionHandler
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27));
+
 /// Gets the latest asset-pack information from the server, updates outdated asset packs, and removes obsolete asset packs.
 /// - Parameter completionHandler: A block that receives a set of identifiers of asset packs that are being updated and a set of identifiers of removed asset packs or an error if one occurs.
 - (void)checkForUpdatesWithCompletionHandler:(nullable void (^)(NSSet<NSString*>* _Nullable updatingIdentifiers, NSSet<NSString*>* _Nullable removedIdentifiers, NSError* _Nullable error))completionHandler;
@@ -118,42 +151,102 @@
 /// - Parameters:
 ///   - path: The relative file path.
 ///   - assetPackIdentifier: The identifier of the asset pack in which you want to search for the file or `nil` if you want to search in all asset packs.
-///   - options: Options for how to read the contents of the file into a data object.
+///   - options: Options for how to read the file’s contents into a data object.
 ///   - error: A pointer to an error that will be set if an error occurs. If no file is found at `path`, then `error` will point to an `NSError` object with ``BAManagedErrorCode/BAManagedErrorCodeFileNotFound`` as its code.
-/// - Returns: The file’s contents.
+/// - Returns: The file’s contents or `nil` if an error occurred.
 - (nullable NSData*)contentsAtPath:(NSString*)path
 searchingInAssetPackWithIdentifier:(nullable NSString*)assetPackIdentifier
                            options:(NSDataReadingOptions)options
                              error:(NSError* _Nullable *)error
 NS_SWIFT_NAME(contents(atPath:searchingInAssetPackWithID:options:));
 
+/// Returns the contents of a localized asset file at the specified relative path.
+///
+/// All asset packs share the same namespace, so you can treat the overall collection of downloaded asset packs as if it were a single root directory that contains all of your subdirectories and asset files, regardless of the specific asset pack in which any particular file resides. This method searches in only the downloaded asset packs that are localized in the specified language. If there’s a file-path collision across multiple such asset packs, then it’s undefined from which asset pack the file will be read.
+///
+/// This method is most useful if you intentionally induce a file-path collision across multiple differently localized asset packs. For example, you may include an English-localized version of `Videos/Introduction.m4v` in an `en` asset pack, a Hebrew-localized version of `Videos/Introduction.m4v` in a `he` asset pack, and an American Spanish–localized version of `Videos/Introduction.m4v` in an `es-US` asset pack. If you offer split-language functionality to users, then you may want to download two or more of those asset packs on the same device. In that scenario, the specific choice of file that ``BAAssetPackManager/contentsAtPath:searchingInAssetPackWithIdentifier:options:error:`` reads would be undefined unless you determine the appropriate asset pack’s identifier and pass it to that method’s `assetPackIdentifier` parameter. With this method, merely passing a language identifier to the `languageIdentifier` parameter is sufficient to resolve the ambiguity without requiring that you determine the asset pack’s identifier. ``BAAssetPackManager/contentsAtPath:searchingInAssetPackWithIdentifier:options:error:`` is more suitable in most other situations.
+/// - Note: Language matching considers implicit script and region tags per Unicode’s Common Locale Data Repository. For example, `en` is equivalent to `en-US` and `en-Latn-US` but not `en-CA`.
+/// - Parameters:
+///   - path: The relative path.
+///   - language: The language in asset packs that are localized for which to search, represented as a BCP-47 identifier.
+///   - options: Options for how to read the file’s contents into a data object.
+///   - error: A pointer to an error that will be set if an error occurs. If no file is found at `path`, then `error` will point to an `NSError` object with ``BAManagedErrorCode/BAManagedErrorCodeFileNotFound`` as its code.
+/// - Returns: The file’s contents or `nil` if an error occurred.
+- (nullable NSData*)contentsAtPath:(NSString*)path
+            asLocalizedForLanguage:(NSString*)languageIdentifier
+                           options:(NSDataReadingOptions)options
+                             error:(NSError* _Nullable *)error
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+NS_SWIFT_NAME(contents(atPath:asLocalizedForLanguageWithID:options:));
+
 /// Opens and returns a file descriptor for the asset file at the specified relative path.
+/// - Important: It’s your responsibility to close the file descriptor when you’re done using it.
 ///
-/// All asset packs share the same namespace, so you can treat the overall collection of downloaded asset packs as if it were a single root directory that contains all of your subdirectories and asset files, regardless of the specific asset pack in which any particular file resides. If there’s a file-path collision across multiple asset packs, then it’s undefined from which asset pack the file will be opened unless you explicitly limit the search to a particular asset pack by passing a non-`nil` identifier to the `assetPackIdentifier` parameter. A return value of `-1` indicates that an error occurred.
+/// All asset packs share the same namespace, so you can treat the overall collection of downloaded asset packs as if it were a single root directory that contains all of your subdirectories and asset files, regardless of the specific asset pack in which any particular file resides. If there’s a file-path collision across multiple asset packs, then it’s undefined from which asset pack the file will be opened unless you explicitly limit the search to a particular asset pack by passing a non-`nil` identifier to the `assetPackIdentifier` parameter.
 /// - Parameters:
 ///   - path: The relative file path.
 ///   - assetPackIdentifier: The identifier of the asset pack in which you want to search for the file or `nil` if you want to search in all asset packs.
 ///   - error: A pointer to an error that will be set if an error occurs. If no file is found at `path`, then it will point to an `NSError` object with ``BAManagedErrorCode/BAManagedErrorCodeFileNotFound`` as its code.
-/// - Returns: A descriptor for the opened file.
-/// - Important: It’s your responsibility to close the file descriptor when you’re done using it.
+/// - Returns: A descriptor for the opened file. A return value of `-1` indicates that an error occurred.
 /// - Remark: Use this method if you need low-level access to the file descriptor. If you don’t, then use ``BAAssetPackManager/contentsAtPath:searchingInAssetPackWithIdentifier:options:error:`` instead.
 - (signed int)fileDescriptorForPath:(NSString*)path
  searchingInAssetPackWithIdentifier:(nullable NSString*)assetPackIdentifier
                               error:(NSError* _Nullable *)error
 NS_SWIFT_NAME(descriptor(forPath:searchingInAssetPackWithID:error:));
 
+/// Opens and returns a file descriptor for a localized asset file at the specified relative path.
+/// - Important: It’s your responsibility to close the file descriptor when you’re done using it.
+///
+/// All asset packs share the same namespace, so you can treat the overall collection of downloaded asset packs as if it were a single root directory that contains all of your subdirectories and asset files, regardless of the specific asset pack in which any particular file resides. This method searches in only the downloaded asset packs that are localized in the specified language. If there’s a file-path collision across multiple such asset packs, then it’s undefined from which asset pack the file will be read.
+///
+/// This method is most useful if you intentionally induce a file-path collision across multiple differently localized asset packs. For example, you may include an English-localized version of `Videos/Introduction.m4v` in an `en` asset pack, a Hebrew-localized version of `Videos/Introduction.m4v` in a `he` asset pack, and an American Spanish–localized version of `Videos/Introduction.m4v` in an `es-US` asset pack. If you offer split-language functionality to users, then you may want to download two or more of those asset packs on the same device. In that scenario, the specific choice of file that ``BAAssetPackManager/fileDescriptorForPath:searchingInAssetPackWithIdentifier:error:`` opens would be undefined unless you determine the appropriate asset pack’s identifier and pass it to that method’s `assetPackIdentifier` parameter. With this method, merely passing a language identifier to the `languageIdentifier` parameter is sufficient to resolve the ambiguity without requiring that you determine the asset pack’s identifier. ``BAAssetPackManager/fileDescriptorForPath:searchingInAssetPackWithIdentifier:error:`` is more suitable in most other situations.
+/// - Note: Language matching considers implicit script and region tags per Unicode’s Common Locale Data Repository. For example, `en` is equivalent to `en-US` and `en-Latn-US` but not `en-CA`.
+/// - Parameters:
+///   - path: The relative path
+///   - languageIdentifier: The language in asset packs that are localized for which to search, represented as a BCP-47 identifier.
+///   - error: A pointer to an error that will be set if an error occurs. If no file is found at `path`, then it will point to an `NSError` object with ``BAManagedErrorCode/BAManagedErrorCodeFileNotFound`` as its code.
+/// - Returns: A descriptor for the opened file. A return value of `-1` indicates that an error occurred.
+/// - Remark: Use this method if you need low-level access to the file descriptor. If you don’t, then use ``BAAssetPackManager/contentsAtPath:asLocalizedForLanguage:options:error:`` instead.
+- (signed int)fileDescriptorForPath:(NSString*)path
+             asLocalizedForLanguage:(NSString*)languageIdentifier
+                              error:(NSError* _Nullable *)error
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+NS_SWIFT_NAME(descriptor(forPath:asLocalizedForLanguageWithID:error:));
+
 /// Returns a URL for the specified relative path.
+/// - Warning: Don’t persist the returned URL beyond the lifetime of the current process.
+/// - Note: This method will return a well formed URL even if no item exists at the specified relative path in any asset pack, in which case any attempts to get its contents—whether it’s a file or a directory—will fail.
 ///
 /// All asset packs share the same namespace, so you can treat the overall collection of downloaded asset packs as if it were a single root directory that contains all of your subdirectories and asset files, regardless of the specific asset pack in which any particular file resides. Unlike ``BAAssetPackManager/contentsAtPath:searchingInAssetPackWithIdentifier:options:error:`` and ``BAAssetPackManager/fileDescriptorForPath:searchingInAssetPackWithIdentifier:error:``, this method supports retrieving entire directories—including packages—in which case it merges the corresponding slices of the shared logical directory from all downloaded asset packs that contain such slices. If there’s a file-path collision across multiple asset packs, then it’s undefined from which asset pack an individual file will be resolved.
+/// - Warning: This method is less efficient than are ``BAAssetPackManager/contentsAtPath:searchingInAssetPackWithIdentifier:options:error:`` and ``BAAssetPackManager/fileDescriptorForPath:searchingInAssetPackWithIdentifier:error:``; use those methods instead if you can do so. In particular, this method shouldn’t be used to get the URL to the root of the shared asset-pack namespace. Don’t use this method to block the main thread.
 /// - Parameters:
 ///   - path: The relative file path.
 ///   - error: A pointer to an error that will be set if an error occurs.
-/// - Warning: Don’t persist the returned URL beyond the lifetime of the current process.
-/// - Warning: This method is less efficient than are ``BAAssetPackManager/contentsAtPath:searchingInAssetPackWithIdentifier:options:error:`` and ``BAAssetPackManager/fileDescriptorForPath:searchingInAssetPackWithIdentifier:error:``; use those methods instead if you can do so. In particular, this method shouldn’t be used to get the URL to the root of the shared asset-pack namespace. Don’t use this method to block the main thread.
-/// - Note: This method will return a well formed URL even if no item exists at the specified relative path in any asset pack, in which case any attempts to get its contents—whether it’s a file or a directory—will fail.
-- (nullable NSURL*)URLForPath:(NSString*)path error:(NSError* _Nullable *)error
+/// - Returns: The URL to the item or `nil` if an error occurred.
+- (nullable NSURL*)URLForPath:(NSString*)path
+                        error:(NSError* _Nullable *)error
 NS_SWIFT_NAME(url(forPath:));
 
+/// Returns a URL for the specified relative path.
+/// - Important: Don’t persist the returned URL beyond the lifetime of the current process.
+/// - Note: This method will return a well formed URL even if no item exists at the specified relative path in any relevant asset pack, in which case any attempts to get its contents—whether it’s a file or a directory—will fail.
+///
+/// All asset packs share the same namespace, so you can treat the overall collection of downloaded asset packs as if it were a single root directory that contains all of your subdirectories and asset files, regardless of the specific asset pack in which any particular file resides. Unlike ``BAAssetPackManager/contentsAtPath:asLocalizedForLanguage:options:error:`` and ``BAAssetPackManager/fileDescriptorForPath:asLocalizedForLanguage:error:``, this method supports retrieving entire directories—including packages—in which case it merges the corresponding slices of the shared logical directory from all downloaded asset packs that are localized in the specified language and that contain such slices. If there’s a path collision across multiple such asset packs, then it’s undefined from which asset pack an individual file will be resolved.
+/// - Warning: This method is less efficient than are ``BAAssetPackManager/contentsAtPath:asLocalizedForLanguage:options:error:`` and ``BAAssetPackManager/fileDescriptorForPath:asLocalizedForLanguage:error:``; use those methods instead if you can do so. In particular, this method shouldn’t be used to get the URL to the root of the shared asset-pack namespace. Don’t use this method to block the main thread.
+///
+/// This method is most useful if you intentionally induce a file-path collision across multiple differently localized asset packs. For example, you may include an English-localized version of `Videos/Introduction.m4v` in an `en` asset pack, a Hebrew-localized version of `Videos/Introduction.m4v` in a `he` asset pack, and an American Spanish–localized version of `Videos/Introduction.m4v` in an `es-US` asset pack. If you offer split-language functionality to users, then you may want to download two or more of those asset packs on the same device. In that scenario, the specific choice of item the URL to which ``BAAssetPackManager/URLForPath:error:`` returns would be undefined. With this method, merely passing a language identifier to the `languageIdentifier` parameter is sufficient to resolve the ambiguity. ``BAAssetPackManager/URLForPath:error:`` is more suitable in most other situations.
+/// - Note: Language matching considers implicit script and region tags per Unicode’s Common Locale Data Repository. For example, `en` is equivalent to `en-US` and `en-Latn-US` but not `en-CA`.
+/// - Parameters:
+///   - path: The relative path.
+///   - languageIdentifier: The language in asset packs that are localized for which to search, represented as a BCP-47 identifier.
+///   - error: A pointer to an error that will be set if an error occurs.
+/// - Returns: The URL to the item or `nil` if an error occurred.
+- (nullable NSURL*)URLForPath:(NSString *)path
+       asLocalizedForLanguage:(NSString*)languageIdentifier
+                        error:(NSError * _Nullable *)error
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+NS_SWIFT_NAME(url(forPath:asLocalizedForLanguageWithID:));
+
 /// Removes the specified asset pack from the device.
 /// - Parameters:
 ///   - assetPackIdentifier: The asset pack’s identifier.
@@ -164,6 +257,23 @@
 
 // MARK: Deprecated
 
+/// Gets the asset packs that are available to download.
+///
+/// This method may attempt to get the latest asset-pack information from the server.
+/// - Parameter completionHandler: A block that receives the asset packs or an error if one occurs.
+- (void)getAllAssetPacksWithCompletionHandler:(void (^)(NSSet<BAAssetPack*>* _Nullable assetPacks, NSError* _Nullable error))completionHandler
+API_DEPRECATED("Send -getManifestWithCompletionHandler: to obtain a manifest, and send -assetPacks to that manifest to obtain the set of asset packs.", ios(26, 27), macos(26, 27), tvos(26, 27), visionos(26, 27));
+
+/// Gets the asset pack with the given identifier.
+///
+/// If no asset pack with the given identifier is found, then the block will receive an `NSError` object with ``BAManagedErrorCode/BAManagedErrorCodeAssetPackNotFound`` as its code for the `error` parameter. This method may attempt to get the latest asset-pack information from the server. To force the system to get the latest information from the server unconditionally, send ``BAAssetPackManager/checkForUpdatesWithCompletionHandler:`` to the shared asset-pack manager.
+/// - Parameters:
+///   - assetPackIdentifier: The asset pack’s identifier.
+///   - completionHandler: A block that receives the asset pack or an error if one occurs.
+- (void)getAssetPackWithIdentifier:(NSString*)assetPackIdentifier
+                 completionHandler:(void (^)(BAAssetPack* _Nullable assetPack, NSError* _Nullable error))completionHandler
+API_DEPRECATED("Send -getManifestWithCompletionHandler: to obtain a manifest, and send -assetPackWithIdentifier: to that manifest to obtain an asset pack.", ios(26, 27), macos(26, 27), tvos(26, 27), visionos(26, 27));
+
 /// Gets an asset pack’s status.
 ///
 /// If no asset pack with the specified identifier is found, then the block will receive an `NSError` object with ``BAManagedErrorCode/BAManagedErrorCodeAssetPackNotFound`` as its code for the `error` parameter. This method attempts to get the latest asset-pack information from the server. It doesn’t automatically trigger any downloads, updates, or removals.
@@ -172,7 +282,7 @@
 ///   - completionHandler: A block that receives the asset pack’s status or an error if one occurs.
 - (void)getStatusOfAssetPackWithIdentifier:(NSString*)assetPackIdentifier
                          completionHandler:(void (^)(BAAssetPackStatus status, NSError* _Nullable error))completionHandler
-API_DEPRECATED_WITH_REPLACEMENT("-getStatusRelativeToAssetPack:completionHandler:", ios(26, 26.4), macos(26, 26.4), tvos(26, 26.4), visionos(26, 26.4));
+API_DEPRECATED_WITH_REPLACEMENT("Send -getStatusRelativeToAssetPack:completionHandler: instead.", ios(26, 26.4), macos(26, 26.4), tvos(26, 26.4), visionos(26, 26.4));
 
 @end
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPackManifest.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPackManifest.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPackManifest.h	2026-04-18 19:57:08
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAssetPackManifest.h	2026-05-28 01:47:37
@@ -9,18 +9,39 @@
 
 NS_HEADER_AUDIT_BEGIN(nullability, sendability)
 
-/// A representation of a manifest that lists asset packs that are available to download.
-///
-/// This class applies only when you want to manage your asset packs manually. Don’t use this class if you want to opt in to automatic management of asset packs.
+/// A manifest of asset packs that are available to download.
 API_AVAILABLE(ios(26), macos(26), tvos(26), visionos(26))
 API_UNAVAILABLE(watchos)
-NS_SWIFT_SENDABLE
 NS_REFINED_FOR_SWIFT
+NS_SWIFT_SENDABLE
 @interface BAAssetPackManifest : NSObject
 
-/// The asset packs that are available to download.
+/// The asset packs in this manifest that are available to download.
 @property (readonly, copy) NSSet<BAAssetPack*>* assetPacks;
 
+/// The application’s primary language, represented as a BCP-47 identifier, as configured in App Store Connect.
+///
+/// If no available localized asset packs match the user’s preferred languages, then the system will fall back on the application’s primary language.
+@property (nullable, readonly, copy) NSString* primaryLanguage
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+NS_SWIFT_NAME(primaryLanguageID);
+
+/// The languages, represented as their respective BCP-47 identifiers, for which asset packs in this manifest are localized.
+@property (readonly, copy) NSArray<NSString*>* availableLanguages
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+NS_SWIFT_NAME(availableLanguageIDs);
+
+/// The language, represented as a BCP-47 identifier, asset packs in this manifest that are localized for which the system automatically makes available locally.
+///
+/// The user’s preferred languages inform the choice of resolved language, respecting any language that your application sets manually via ``BAAssetPackManager/resolvedLanguage``. This property may be `nil` if no localized asset packs are available. If the user recently changed their preferred language or if this manifest is outdated, then this property’s value may be out of sync with the set of asset packs that are available locally.
+@property (nullable, readonly, copy) NSString* resolvedLanguage
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+NS_SWIFT_NAME(resolvedLanguageID);
+
+/// The subset of asset packs in this manifest that best match the user’s preferred languages.
+@property (readonly, copy) NSSet<BAAssetPack*>* localizedAssetPacks
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27));
+
 - (null_unspecified instancetype)init NS_UNAVAILABLE;
 
 /// Initializes a representation of a manifest in memory given a URL to the manifest’s representation as a JSON file on disk.
@@ -44,6 +65,22 @@
 NS_SWIFT_NAME(init(from:appGroupID:));
 
 + (null_unspecified instancetype)new NS_UNAVAILABLE;
+
+/// Returns the asset pack in this manifest with the given identifier.
+/// - Parameter assetPackIdentifier: The asset pack’s identifier.
+/// - Returns: The asset pack, if it could be found in this manifest; otherwise, `nil`.
+- (nullable BAAssetPack*)assetPackWithIdentifier:(NSString*)assetPackIdentifier
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+NS_SWIFT_NAME(assetPack(withID:));
+
+/// Returns the subset of asset packs in this manifest that are available to download and that best match the specified language.
+///
+/// Depending on which languages are available, the returned asset packs’ respective languages may not exactly match the specified language.
+/// - Parameter languageIdentifier: The language’s BCP-47 identifier.
+/// - Returns: The localized asset packs.
+- (NSSet<BAAssetPack*>*)localizedAssetPacksForLanguage:(NSString*)languageIdentifier
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+NS_SWIFT_NAME(localizedAssetPacks(forLanguageWithID:));
 
 /// Creates download objects for every asset pack in this manifest.
 ///
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAManagedAssetPackDownloadDelegate.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAManagedAssetPackDownloadDelegate.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAManagedAssetPackDownloadDelegate.h	2026-04-18 19:57:08
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAManagedAssetPackDownloadDelegate.h	2026-05-28 02:08:11
@@ -12,8 +12,8 @@
 /// An object that handles status updates when downloading an asset pack.
 API_AVAILABLE(ios(26), macos(26), tvos(26), visionos(26))
 API_UNAVAILABLE(watchos)
-NS_SWIFT_SENDABLE
 NS_REFINED_FOR_SWIFT
+NS_SWIFT_SENDABLE
 @protocol BAManagedAssetPackDownloadDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAManagedError.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAManagedError.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAManagedError.h	2026-04-18 19:57:08
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAManagedError.h	2026-05-28 02:08:11
@@ -11,25 +11,52 @@
 NS_HEADER_AUDIT_BEGIN(nullability, sendability)
 
 /// The error domain for managed asset packs.
-BA_EXPORT NSErrorDomain const BAManagedErrorDomain API_AVAILABLE(ios(26), macos(26), tvos(26), visionos(26)) API_UNAVAILABLE(watchos) NS_REFINED_FOR_SWIFT;
+BA_EXPORT NSErrorDomain const BAManagedErrorDomain
+API_AVAILABLE(ios(26), macos(26), tvos(26), visionos(26))
+API_UNAVAILABLE(watchos)
+NS_REFINED_FOR_SWIFT;
 
 /// The `-[NSError userInfo]` key for an asset pack’s identifier.
 ///
-/// This key is relevant when the error code is ``BAManagedErrorCode/BAManagedErrorCodeAssetPackNotFound``.
-BA_EXPORT NSErrorUserInfoKey const BAAssetPackIdentifierErrorKey API_AVAILABLE(ios(26), macos(26), tvos(26), visionos(26)) API_UNAVAILABLE(watchos) NS_REFINED_FOR_SWIFT;
+/// This key is relevant when the error code is ``BAManagedErrorCode/BAManagedErrorCodeAssetPackNotFound``. Its value should be an `NSString` object.
+BA_EXPORT NSErrorUserInfoKey const BAAssetPackIdentifierErrorKey
+API_AVAILABLE(ios(26), macos(26), tvos(26), visionos(26))
+API_UNAVAILABLE(watchos)
+NS_REFINED_FOR_SWIFT;
 
+/// The `-[NSError userInfo]` key for the set of asset packs the local availability of which the system successfully ensured.
+///
+/// This key is relevant when the error code is ``BAManagedErrorCode/BAManagedErrorCodeLocalAvailabilityFailure``. Its value should be an `NSSet<BAAssetPack*>` object.
+BA_EXPORT NSErrorUserInfoKey const BASuccessesErrorKey
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+API_UNAVAILABLE(watchos)
+NS_REFINED_FOR_SWIFT;
+
+/// The `-[NSError userInfo]` key for the set of asset packs the local availability of which the system couldn’t ensure and their respective associated underlying errors.
+///
+/// This key is relevant when the error code is ``BAManagedErrorCode/BAManagedErrorCodeLocalAvailabilityFailure``. Its value should be an `NSDictionary<BAAssetPack*, NSError*>` object.
+BA_EXPORT NSErrorUserInfoKey const BAFailuresErrorKey
+API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+API_UNAVAILABLE(watchos)
+NS_REFINED_FOR_SWIFT;
+
 /// An error code for a managed asset pack.
 typedef NS_ENUM(NSInteger, BAManagedErrorCode) {
     
-    /// An error code that indicates the system can’t find an asset pack with the given identifier.
+    /// An error code that indicates the system couldn’t find an asset pack with the given identifier.
     ///
-    /// Refer to the value in `-[NSError userInfo]` for the key `BAAssetPackIdentifierErrorKey` for the asset pack’s identifier.
+    /// Refer to the value in `-[NSError userInfo]` for the key ``BAAssetPackIdentifierErrorKey`` for the asset pack’s identifier.
     BAManagedErrorCodeAssetPackNotFound,
     
-    /// An error code that indicates the system can’t find a file at the specified path.
+    /// An error code that indicates the system couldn’t find a file at the specified path.
     ///
     /// Refer to the value in `-[NSError userInfo]` for the key `NSFilePathErrorKey` for the file path.
-    BAManagedErrorCodeFileNotFound
+    BAManagedErrorCodeFileNotFound,
+    
+    /// An error code that indicates that the system couldn’t ensure the local availability of some or all of the requested asset packs.
+    ///
+    /// Refer to the values in `-[NSError userInfo]` for the keys ``BASuccessesErrorKey`` and ``BAFailuresErrorKey`` for, respectively, the asset packs the local availability of which the system ensured successfully and the asset packs the local availability of which the system couldn’t ensure with associated underlying errors for the latter.
+    BAManagedErrorCodeLocalAvailabilityFailure
     
 } API_AVAILABLE(ios(26), macos(26), tvos(26), visionos(26)) API_UNAVAILABLE(watchos) NS_REFINED_FOR_SWIFT;
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BATypes.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BATypes.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BATypes.h	2026-04-18 19:57:08
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BATypes.h	2026-05-28 02:08:11
@@ -15,10 +15,12 @@
 /// @constant BAContentRequestInstall  Content is being requested because the application was installed.
 /// @constant BAContentRequestUpdate Content is being requested because the application was updated.
 /// @constant BAContentRequestPeriodic Content is being requested because the system is asking for updated content for your application.
+/// @constant BAContentRequestLanguageChange Content is being requested because the user changed their preferred language for your application.
 typedef NS_ENUM(NSInteger, BAContentRequest) {
     BAContentRequestInstall = 1,
     BAContentRequestUpdate,
     BAContentRequestPeriodic,
-};
+    BAContentRequestLanguageChange API_AVAILABLE(ios(27), macos(27), tvos(27), visionos(27))
+} API_AVAILABLE(ios(16.1), macos(13), tvos(18.4), visionos(2.4)) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_END

```