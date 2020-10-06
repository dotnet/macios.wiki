#FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/9791
``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2020-09-14 12:40:23.000000000 -0400
@@ -48,7 +48,18 @@
  @param pathRelativeToDocumentStorage a path relative to
  @c NSFileProviderExtension.documentStorageURL.
  */
-- (instancetype)initWithIdentifier:(NSFileProviderDomainIdentifier)identifier displayName:(NSString *)displayName pathRelativeToDocumentStorage:(NSString *)pathRelativeToDocumentStorage;
+- (instancetype)initWithIdentifier:(NSFileProviderDomainIdentifier)identifier displayName:(NSString *)displayName pathRelativeToDocumentStorage:(NSString *)pathRelativeToDocumentStorage FILEPROVIDER_API_AVAILABILITY_V2;
+
+/**
+ Initialize a new NSFileProviderDomain
+
+ The file provider extension implementation can pick any @c identifier as it sees
+ fit to identify the group of items.
+
+ @param displayName a user visible string representing the group of items the
+ file provider extension is using.
+ */
+- (instancetype)initWithIdentifier:(NSFileProviderDomainIdentifier)identifier displayName:(NSString *)displayName FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
  The identifier - as provided by the file provider extension.
@@ -64,7 +75,7 @@
  The path relative to the document storage of the file provider extension.
  Files belonging to this domains should be stored under this path.
  */
-@property (readonly, copy) NSString *pathRelativeToDocumentStorage;
+@property (readonly, copy) NSString *pathRelativeToDocumentStorage FILEPROVIDER_API_AVAILABILITY_V2;
 
 
 /** If set, the domain is present, but disconnected from its extension.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-09-14 12:40:23.000000000 -0400
@@ -207,16 +207,25 @@
 /**
  ContentType (UTType) for the item.
 
- An item should implement at least one of typeIdentifier and contentType. Note
- that typeIdentifier is required on iOS 13 and earlier.
+ On macOS, items must implement contentType.
+
+ On iOS, items must implement either contentType or typeIdentifier. Note
+ that contentType is not available on iOS 13 and earlier, so typeIdentifier
+ is required in order to target iOS 13 and earlier.
  */
 @property (nonatomic, readonly, copy) UTType *contentType API_AVAILABLE(ios(14.0), macos(11.0));
 
 /**
  Uniform type identifier (UTI) for the item.
 
- An item should implement at least one of typeIdentifier and contentType. Note
- that typeIdentifier is required on iOS 13 and earlier.
+ This property is deprecated in favor of the "contentType" property.
+
+ On macOS, typeIdentifier is not available. Items must implement contentType
+ on macOS.
+
+ On iOS, items must implement either contentType or typeIdentifier. Note
+ that contentType is not available on iOS 13 and earlier, so typeIdentifier
+ is required in order to target iOS 13 and earlier.
  */
 @property (nonatomic, readonly, copy) NSString *typeIdentifier
     API_DEPRECATED_WITH_REPLACEMENT("contentType", ios(11.0, API_TO_BE_DEPRECATED))
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-08-13 13:18:10.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-09-14 12:40:23.000000000 -0400
@@ -18,8 +18,18 @@
 
 /**
  The file provider manager allows you to communicate with the file provider
- framework for purposes that may be relevant from both the extension and
- the containing application (or sibling extensions).
+ framework from both the extension and related processes.
+
+ NSFileProviderManager can be used from the following processes:
+ - the extension
+ - the main app containing the extension
+ - sibling extensions to the extension
+ - executables contained in the main app bundle (on macOS only)
+
+ Executables contained in the main app bundle need to have a bundle identifier that is
+ prefixed by the bundle identifier of the main app (note that this is generally required
+ for extensions). They must also have access to the document group defined for the provider
+ (via its `NSExtensionFileProviderDocumentGroup` key).
 
  The file provider framework will invoke your file provider extension in response
  to those calls if appropriate.
@@ -109,7 +119,7 @@
  provider extension. You can use this to e.g. perform speculative work on behalf
  of the file provider from the main app.
  */
-@property(nonatomic, readonly) NSString *providerIdentifier;
+@property(nonatomic, readonly) NSString *providerIdentifier FILEPROVIDER_API_AVAILABILITY_V2;
 
 /**
  The root URL for provided documents. This URL is derived by consulting the
@@ -120,7 +130,7 @@
  If the NSExtensionFileProviderDocumentGroup property is not set, calling this
  method will result in an error.
  */
-@property(nonatomic, readonly) NSURL *documentStorageURL;
+@property(nonatomic, readonly) NSURL *documentStorageURL FILEPROVIDER_API_AVAILABILITY_V2;
 
 /**
  A temporary directory suitable to store files that will be exchanged with the system.
@@ -160,13 +170,13 @@
  */
 + (BOOL)writePlaceholderAtURL:(NSURL *)placeholderURL
                  withMetadata:(NSFileProviderItem)metadata
-                        error:(NSError **)error;
+                        error:(NSError **)error FILEPROVIDER_API_AVAILABILITY_V2;
 
 /**
  Returns the designated placeholder URL for a given file URL. Used in
  conjunction with writePlaceholderAtURL.
  */
-+ (NSURL *)placeholderURLForURL:(NSURL *)url;
++ (NSURL *)placeholderURLForURL:(NSURL *)url FILEPROVIDER_API_AVAILABILITY_V2;
 
 /**
  Register a domain in which items can be stored.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2020-08-13 09:32:59.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2020-09-13 01:05:58.000000000 -0400
@@ -373,6 +373,20 @@
  but direct file system changes (e.g. from Terminal) can still result in changes that
  must be handled.
 
+ Cycle handling:
+ ---------------
+ The system guarantees that modifyItem called after local changes from the user will
+ never create a cycle: that is all items will always be a descendent of either the
+ root item or the trash item.
+
+ However, cycles that are caused by concurrent local changes by the user and changes
+ on the remote server can also create cycles. This is handled by the system as a
+ conflict. This means the provider must validate that the call of modifyItem is not
+ creating a cycle with a change it observed from the server. If such a cycle is
+ detected, the provider must fix the conflict by breaking the cycle, and return the
+ state of the item after resolving that conflict. If the resolution affects other
+ items as well, updates for those other items must be published on the working set.
+
  Error cases:
  ------------
  The extension may fail the modification if the modified item does not exist
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-08-13 09:32:59.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-09-13 01:05:58.000000000 -0400
@@ -33,7 +33,7 @@
 
 /**
  The URL of the requesting executable. This will always be nil unless an MDM profile key is set.
- You can request a one-off lookup gated by a user prompt using - NSFileProviderManager lookupRequestingApplicationIdentifier:
+ You can request a one-off lookup gated by a user prompt using -NSFileProviderManager lookupRequestingApplicationIdentifier:
 */
 @property (nonatomic, readonly, copy, nullable) NSURL *requestingExecutable API_UNAVAILABLE(ios);
 
@@ -41,7 +41,7 @@
 
 /**
  The reason why attribution is requested. A predefined set of reasons is defined in
- the NSExtensionFileProviderAttributionReasons dictionary in the extension's Info.plist,
+ the NSExtensionFileProviderAttributionReasons dictionary in the extension's NSExtension dictionary
  and selected via their key.
  */
 typedef NSString *NSFileProviderRequestAttributionReason NS_TYPED_EXTENSIBLE_ENUM NS_SWIFT_NAME(NSFileProviderRequest.AttributionReason);
@@ -50,7 +50,7 @@
 /**
  Request a one-off lookup of the executable corresponding to a request identifier.
 
- Each lookup is gated by a user prompt.
+ Each lookup is gated by a user prompt; the prompt displays a reason selected from a predefined list (see above).
  Request identifiers are not persistent across login sessions.
  The path returned will reflect the location of the executable at the time the request was made.
 
@@ -58,7 +58,7 @@
  ------------
  NSFileNoSuchFileError - the identifier could not be found
  NSUserCancelledError - the user declined attribution
- NSFeatureUnsupportedError - the attribution reason was undefined
+ NSFeatureUnsupportedError - the attribution reason was not defined in the extension's Info.plist
  */
 - (void)lookupRequestingApplicationIdentifier:(NSFileProviderRequestingApplicationIdentifier)app
                                        reason:(NSFileProviderRequestAttributionReason)reason

```