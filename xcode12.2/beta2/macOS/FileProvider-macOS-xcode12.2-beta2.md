#FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/9791
``` diff
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-09-14 12:40:23.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-09-24 13:31:21.000000000 -0400
@@ -330,7 +330,7 @@
 
  This property must not be shared between users, even if the item is.
  */
-@property (nonatomic, readonly, copy, nullable) NSNumber *favoriteRank;
+@property (nonatomic, readonly, copy, nullable) NSNumber *favoriteRank FILEPROVIDER_API_AVAILABILITY_V2;
 
 /**
  Set on a directory or a document if it should appear in the trash.
@@ -347,9 +347,13 @@
  */
 @property (nonatomic, readonly, getter=isTrashed) BOOL trashed FILEPROVIDER_API_AVAILABILITY_V2;
 
-/*
- The download and upload properties below determine which of the cloud badges
- (uploading, downloading, pending) will be shown on the item.
+/**
+ Uploaded and uploading are used to inform the cloud badge which will be shown on the item.
+
+ When using NSFileProviderReplicatedExtension, uploaded is used to inform whether the item may be
+ evicted from the local disk. If you choose to finish uploading items after calling the completion handler
+ of creteItem/modifyItem, you must set the uploaded flag to false, in order for the item to be excluded from
+ eviction.
  */
 @property (nonatomic, readonly, getter=isUploaded) BOOL uploaded;
 @property (nonatomic, readonly, getter=isUploading) BOOL uploading;
@@ -366,8 +370,19 @@
  */
 @property (nonatomic, readonly, copy, nullable) NSError *uploadingError;
 
+/**
+ When using NSFileProviderExtension, downloaded and downloading are used to inform the cloud badge
+ which will be shown on the item.
+
+ When using NSFileProviderReplicatedExtension, downloaded and downloading are ignored, as they can be
+ inferred from the result of calls to fetchContentsForItemWithIdentifier.
+ */
 @property (nonatomic, readonly, getter=isDownloaded) BOOL downloaded;
 @property (nonatomic, readonly, getter=isDownloading) BOOL downloading;
+
+/**
+ An error that occurred while downloading from your remote server.
+ */
 @property (nonatomic, readonly, copy, nullable) NSError *downloadingError;
 
 /**
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h	2020-09-13 01:05:58.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItemDecoration.h	2020-09-24 03:38:03.000000000 -0400
@@ -42,20 +42,20 @@
  Identifier     | The identifier used to refer to this decoration in the item definition (as type `NSFileProviderItemDecorationIdentifier`).
  BadgeImageType | The overlay UTI (see below)
  Label          | A localizable title, to be used in detail views, on mouse over and for voice over
- Category       | The position of the decoration: one of 'Badge', 'Sharing', 'FolderStatus' or 'FolderBadge'
+ Category       | The position of the decoration: one of 'Badge', 'Sharing', or 'FolderBadge'
 
  At rendering time, the icon for the UTI specified by 'BadgeImageType' will be looked up.
  The UTI must conform to 'com.apple.icon-decoration.badge'.
 
- Decorations from different categories are presented in different places in the UI:
+ Decorations from different categories are presented in different places in the UI.
+
+ Note that regardless of the dictionary key used for the visual decoration, the Label key will be used for mouse over / voice over.
 
  Category     | Location
  -------------|----------
- Badge        | On top of the icon; only the first badge is displayed.
- Sharing      | Below the icon. If multiple Sharing decorations are present, the first one that fits will be shown.
- FolderStatus | On open folders, below the folders items. All FolderStatus decorations will be shown, concatenated.
- FolderBadge  | Embossed on top of the folder icon. Only the first badge is displayed. Only valid for folders.
-
+ Badge        | On top of the icon. The decoration is an image, taken from the BadgeImageType key. Only the first badge is displayed.
+ Sharing      | Adjacent to the icon. The decoration is a string, taken from the Label key. Only the first label is displayed.
+ FolderBadge  | Embossed on top of the folder icon. The image from the BadgeImageType key will be embossed. Only the first badge is displayed. Only valid for folders.
 
 */
 
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-09-13 01:05:58.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-09-24 03:38:03.000000000 -0400
@@ -11,17 +11,9 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSUUID *NSFileProviderRequestingApplicationIdentifier NS_TYPED_EXTENSIBLE_ENUM NS_SWIFT_NAME(NSFileProviderRequest.ApplicationIdentifier);
-
 FILEPROVIDER_API_AVAILABILITY_V3
 @interface NSFileProviderRequest : NSObject
 /**
- An identifier for the application. The identifier is system-specific and will
- change between different installations of the application as well as user sessions.
- */
-@property (nonatomic, readonly, strong) NSFileProviderRequestingApplicationIdentifier requestingApplicationIdentifier;
-
-/**
  The request was made by the sync system, e.g. to update a file to its latest version after a remote update was pushed.
  */
 @property (nonatomic, readonly) BOOL isSystemRequest;
@@ -32,38 +24,11 @@
 @property (nonatomic, readonly) BOOL isFileViewerRequest;
 
 /**
- The URL of the requesting executable. This will always be nil unless an MDM profile key is set.
- You can request a one-off lookup gated by a user prompt using -NSFileProviderManager lookupRequestingApplicationIdentifier:
+ The URL of the requesting executable. This will always be nil unless both an MDM profile key is set, and the
+ provider's application is installed by an MDM profile.
 */
 @property (nonatomic, readonly, copy, nullable) NSURL *requestingExecutable API_UNAVAILABLE(ios);
 
 @end
 
-/**
- The reason why attribution is requested. A predefined set of reasons is defined in
- the NSExtensionFileProviderAttributionReasons dictionary in the extension's NSExtension dictionary
- and selected via their key.
- */
-typedef NSString *NSFileProviderRequestAttributionReason NS_TYPED_EXTENSIBLE_ENUM NS_SWIFT_NAME(NSFileProviderRequest.AttributionReason);
-
-@interface NSFileProviderManager (Attribution)
-/**
- Request a one-off lookup of the executable corresponding to a request identifier.
-
- Each lookup is gated by a user prompt; the prompt displays a reason selected from a predefined list (see above).
- Request identifiers are not persistent across login sessions.
- The path returned will reflect the location of the executable at the time the request was made.
-
- Error cases:
- ------------
- NSFileNoSuchFileError - the identifier could not be found
- NSUserCancelledError - the user declined attribution
- NSFeatureUnsupportedError - the attribution reason was not defined in the extension's Info.plist
- */
-- (void)lookupRequestingApplicationIdentifier:(NSFileProviderRequestingApplicationIdentifier)app
-                                       reason:(NSFileProviderRequestAttributionReason)reason
-                            completionHandler:(void(^)(NSURL * _Nullable requestingExecutable, NSError * _Nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3;
-@end
-
-
 NS_ASSUME_NONNULL_END

```