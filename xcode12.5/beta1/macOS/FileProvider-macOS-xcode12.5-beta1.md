#FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/10935
``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h	2020-11-30 03:56:26.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/FileProvider.h	2021-01-29 03:09:06.000000000 -0500
@@ -25,3 +25,4 @@
 #import <FileProvider/NSFileProviderItemDecoration.h>
 #import <FileProvider/NSFileProviderRequest.h>
 #import <FileProvider/NSFileProviderReplicatedExtension.h>
+#import <FileProvider/NSFileProviderTesting.h>
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h	2020-11-30 07:32:21.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDefines.h	2021-01-29 12:53:33.000000000 -0500
@@ -7,8 +7,6 @@
 
 #ifndef PREPROCESS_AVAILABILITY_MACROS
 
-#define FILEPROVIDER_SPI_AVAILABILITY API_UNAVAILABLE(watchos, tvos)
-
 // original API
 #define FILEPROVIDER_CLASS_AVAILABILITY API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos)
 // iOS API with file enumeration
@@ -17,6 +15,8 @@
 #define FILEPROVIDER_API_AVAILABILITY_V2_V3 API_AVAILABLE(ios(11.0), macos(11.0)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos)
 // macOS API with FPFS
 #define FILEPROVIDER_API_AVAILABILITY_V3 API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macCatalyst)
+// macOS API with first revision of FPFS
+#define FILEPROVIDER_API_AVAILABILITY_V3_1 API_AVAILABLE(macos(11.3)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(ios, macCatalyst)
 
 #else
 // This file intentionally left blank.
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2020-11-30 07:32:21.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2021-01-29 12:53:33.000000000 -0500
@@ -14,6 +14,58 @@
 typedef NSString *NSFileProviderDomainIdentifier NS_EXTENSIBLE_STRING_ENUM;
 
 /**
+ File provider domain version.
+
+ This object can be used by the `NSFileProviderReplicatedExtension` to describe the
+ current version of the domain. This object is immutable and can safely be used as
+ a key in a dictionary.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@interface NSFileProviderDomainVersion : NSObject <NSSecureCoding>
+
+/** Build a version that is strictly greater than the receiver.
+ */
+- (NSFileProviderDomainVersion *)next;
+
+/** Compare two domain versions.
+
+ This returns the NSComparisonResult of the comparison of the receiver and the
+ other version:
+  - NSOrderedAscending if the receiver predates the otherVersion
+  - NSOrderedDescending if the otherVersion predates the receiver
+  - NSOrderedSame if both versions are equal
+
+ In Swift, NSFileProviderDomainVersion is comparable.
+ */
+- (NSComparisonResult)compare:(NSFileProviderDomainVersion *)otherVersion NS_REFINED_FOR_SWIFT;
+
+@end
+
+/** Testing modes.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3_1
+typedef NS_OPTIONS(NSUInteger, NSFileProviderDomainTestingModes) {
+    /** Enable the domain without any user action required.
+     */
+    NSFileProviderDomainTestingModeAlwaysEnabledDomain = 1 << 0,
+
+    /** Enable interactive mode.
+
+     Disable the automatic scheduling from the system and allow external tools to
+     control the execution of operations.
+
+     When manual scheduling is enabled, an external tool should use
+     -[NSFileProviderManager listAvailableTestingOperationsWithError:] and
+     -[NSFileProviderManager runTestingOperations:error:] to control the system.
+
+     If that mode is enabled, some crash recovery guarantees are lost. For instance,
+     the system may lose any event that hasn't been ingested. The system does not
+     support removing this mode from a domain on which it has been enabled.
+     */
+    NSFileProviderDomainTestingModeInteractive = 1 << 1
+} NS_SWIFT_NAME(NSFileProviderDomain.TestingModes);
+
+/**
  File provider domain.
 
  A file provider domain can be used to represent accounts or different locations
@@ -40,7 +92,7 @@
  Initialize a new NSFileProviderDomain
 
  The file provider extension implementation can pick any @c identifier as it sees
- fit to identify the group of items.
+ fit to identify the group of items. The identifier must not contain any characters from this set: [/:]
 
  @param displayName a user visible string representing the group of items the
  file provider extension is using.
@@ -54,7 +106,7 @@
  Initialize a new NSFileProviderDomain
 
  The file provider extension implementation can pick any @c identifier as it sees
- fit to identify the group of items.
+ fit to identify the group of items. The identifier must not contain any characters from this set: [/:]
 
  @param displayName a user visible string representing the group of items the
  file provider extension is using.
@@ -99,6 +151,17 @@
 */
 @property (readwrite, assign, getter=isHidden) BOOL hidden FILEPROVIDER_API_AVAILABILITY_V3;
 
+/** Testing modes.
+
+ Testing modes are exposed as a mean for the provider to have more control on the system in
+ a testing environment. Enabling a testing mode alters the behavior of the system and enable
+ some APIs for that mode.
+
+ A process must have the com.apple.developer.fileprovider.testing-mode entitlement in order to
+ configure a domain with non-empty testing modes.
+ */
+@property (readwrite, assign) NSFileProviderDomainTestingModes testingModes FILEPROVIDER_API_AVAILABILITY_V3_1;
+
 @end
 
 FILEPROVIDER_API_AVAILABILITY_V2
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2020-11-30 07:32:20.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2021-01-29 12:53:33.000000000 -0500
@@ -16,6 +16,8 @@
 FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorCollidingItemKey API_DEPRECATED("NSFileProviderErrorItemKey", ios(8.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
 FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorItemKey API_AVAILABLE(ios(13.0), macos(10.15)) API_UNAVAILABLE(macCatalyst) API_UNAVAILABLE(watchos, tvos);
 FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorNonExistentItemIdentifierKey FILEPROVIDER_API_AVAILABILITY_V2_V3;
+FOUNDATION_EXPORT NSErrorUserInfoKey const NSFileProviderErrorCausedByErrorsKey FILEPROVIDER_API_AVAILABILITY_V3_1;
+
 
 typedef NS_ERROR_ENUM(NSFileProviderErrorDomain, NSFileProviderErrorCode) {
     /** The user credentials cannot be verified */
@@ -84,14 +86,34 @@
      If the failure is caused by a specific item, the NSFileProviderErrorItemKey will be set to the corresponding item identifier
      and the NSUnderlyingErrorKey will be set to the error encountered by that item.
      */
-    NSFileProviderErrorCannotSynchronize FILEPROVIDER_API_AVAILABILITY_V3 = -2005
+    NSFileProviderErrorCannotSynchronize FILEPROVIDER_API_AVAILABILITY_V3 = -2005,
+
+    /**
+     Returned by NSFileProviderManager if directory eviction failed because the target contains non-evictable items.
+
+     The NSFileProviderErrorCausedByErrorsKey will be set to an array of the underlying errors, which in turn will have NSURLErrorKey set
+     to identify the particular file or directory affected by this error. The number of reported failing items is limited to an
+     implementation-defined number.
+
+      + domain: NSFileProviderErrorDomain errorCode: NSFileProviderErrorItemHasUnsyncedEdits error: if the item had unsynced content.
+      + domain: NSPOSIXErrorDomain errorCode: EBUSY - if the item had open file descriptors on it.
+      + domain: NSCocoaErrorDomain errorCode: NSFeatureUnsupportedError error: if the item had not been made evictable by the provider.
+      + domain: NSPOSIXErrorDomain errorCode: EMLINK : if the item had several hardlinks.
+     */
+    NSFileProviderErrorNonEvictableChildren FILEPROVIDER_API_AVAILABILITY_V3_1 = -2006,
+    
+    /**
+     Returned by NSFileProviderManager if item eviction is failing because the item has edits that have not been synced yet.
+
+     The NSURLErrorKey will be set to with the item URL that has unsynced content..
+     */
+    NSFileProviderErrorItemHasUnsyncedEdits FILEPROVIDER_API_AVAILABILITY_V3_1 = -2007,
 } FILEPROVIDER_API_AVAILABILITY_V2_V3;
 
 @interface NSError (NSFileProviderError)
 + (instancetype)fileProviderErrorForCollisionWithItem:(NSFileProviderItem)existingItem FILEPROVIDER_API_AVAILABILITY_V2_V3;
 + (instancetype)fileProviderErrorForNonExistentItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier FILEPROVIDER_API_AVAILABILITY_V2_V3;
 + (instancetype)fileProviderErrorForRejectedDeletionOfItem:(NSFileProviderItem)updatedVersion NS_SWIFT_NAME(fileProviderErrorForRejectedDeletion(of:)) FILEPROVIDER_API_AVAILABILITY_V3;
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-11-30 07:32:20.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2021-01-29 12:53:33.000000000 -0500
@@ -132,10 +132,33 @@
     /** Indicates that the item can be deleted */
     NSFileProviderItemCapabilitiesAllowsDeleting    = 1 << 5,
 
-    /** Indicates that the item can be evicted. */
+    /**
+     Indicates that the item can be evicted.
+
+     If this capability is set on an item, the item will become evictable when the item is fully uploaded
+     (-[NSFileProviderItem isUploaded] not implemented or set to YES), is not actively used and contains no
+     local changes. The eviction can happen either because the user selected the "Remove Download" option
+     in Finder, because the provider decided to evict the item using `-[NSFileProviderManager evictItemWithIdentifier:completionHandler:]`,
+     or because the system ran into a low-disk space scenario.
+
+     If this capability is not present, the item will never be evicted.
+     If the provider wishes to only suppress the user's ability to evict the item in the UI (but retain the ability
+     of the OS or the provider's program to evict items), the provider can set the following key to false in
+     their Info.plist, in the NSExtension section: NSExtensionFileProviderAllowsUserControlledEviction
+     */
     NSFileProviderItemCapabilitiesAllowsEvicting FILEPROVIDER_API_AVAILABILITY_V3 = 1 << 6,
 
     /**
+     Indicates that the item can be excluded from sync.
+
+     The user can choose to exclude the item in the UI (Finder), in which case the system will stop
+     monitoring changes for the item and its children and will remove the item from the provider.
+
+     This capability can be used to allow an item to be excluded from sync.
+     */
+    NSFileProviderItemCapabilitiesAllowsExcludingFromSync FILEPROVIDER_API_AVAILABILITY_V3_1 = 1 << 7,
+
+    /**
      Indicates that items can be imported to the folder. If set on a file,
      this is equivalent to @c .allowsWriting.
      */
@@ -154,9 +177,6 @@
         | NSFileProviderItemCapabilitiesAllowsRenaming
         | NSFileProviderItemCapabilitiesAllowsTrashing
         | NSFileProviderItemCapabilitiesAllowsDeleting
-#if TARGET_OS_OSX
-        | NSFileProviderItemCapabilitiesAllowsEvicting
-#endif
 };
 
 FILEPROVIDER_API_AVAILABILITY_V3
@@ -241,6 +261,8 @@
  File System level flags.
 
  This includes POSIX permissions and presentation options for the item.
+
+ Prior to macOS 11.3, fileSystemFlags are not honored for directories.
  */
 @property (nonatomic, readonly) NSFileProviderFileSystemFlags fileSystemFlags FILEPROVIDER_API_AVAILABILITY_V3;
 
@@ -439,10 +461,12 @@
                  'MoveIn'    : importing item(s) into a folder/root of the provider
                  'Trash'      : trashing item(s)
                  'Delete'     : deleting item(s)
-            - `sourceItem` : current item that the predicate is evaluating (only present for Move/Export)
+                 'ExcludeFromSync' : deleting items(s) because the user chose to exclude those from sync
+            - `sourceItem` : current item that the predicate is evaluating (only present for Move/Export/ExcludeFromSync)
             - `sourceItemsCount` :
                 - In userInteraction, represents the count of sourceItems of an action operation
                 - In subUserInteraction: represents the count of items that matched the previous predicate
+            - `domainUserInfo`: The latest dictionary returned from -[NSFileProviderDomainState userInfo]
     - `Alert` *dictionary*
         - `LocalizedTitle` *string*, title of the alert
         - `LocalizedSubTitle` *string*, sub title of the alert
@@ -458,6 +482,8 @@
         - `RecoveryOptions` (optional)
             - `Continue` *bool*, the boolean for whether to have a continue button - default value is YES if not specified
             - `Destructive` *bool*, the boolean for whether continuing is a destructive action - default value is NO if not specified
+    - `CanBeSuppressed` *bool*: If true, when this predicate matches and the Alert is shown, the user will have an option to suppress future Alert's from the same predicate
+    - `HelpURL` *string*: If present, when this predicate matches and the Alert is shown, a help button will appear. If the user clicks the help button, this help URL will be opened in their browser.
     - `SubInteractions `: *dictionary* (same as `NSFileProviderUserInteractions`)
 
  For each interaction, either Alert or SubInteractions must be specified. SubInteractions will be evaluated if the main ActivationRule evaluates to
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2020-11-30 07:32:20.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2021-01-29 12:53:33.000000000 -0500
@@ -209,12 +209,53 @@
 - (void)signalErrorResolved:(NSError *)error completionHandler:(void(^)(NSError *_Nullable error))completionHandler
     FILEPROVIDER_API_AVAILABILITY_V3;
 
+/**
+ Returns the global progress for the specified kind of operations
+
+ This progress tracks all the ongoing kind of operations (from disk to the provider).
+ Uploading operations are the operations from disk to the provider.
+ Downloading operations are the operations from the provider to the disk.
+
+ The global progress exposes the two following data:
+ - Number of items with an ongoing matching kind operation along with the grand total;
+ - Number of bytes already transfered along with the total amount of bytes to transfer.
+
+ The grand total will only be reset to 0 when there are no operations left. If new operations of the matching kind arrive while
+ the global progress is already ongoing, they will just be summed to the existing global progress.
+
+ By default, when no matching kind operations are active, the progress has its values set to 1 and its state set to finished.
+
+ The progress will be updated on the main queue. It is to be retained by the caller and to be observed through KVO.
+
+ The two only supported values for kind are:
+ - NSProgressFileOperationKindUploading
+ - NSProgressFileOperationKindDownloading
+
+ The returned progress will have its fileOperationKind property set.
+ */
+- (NSProgress *)globalProgressForKind:(NSProgressFileOperationKind)kind NS_SWIFT_NAME(globalProgress(for:)) FILEPROVIDER_API_AVAILABILITY_V3_1;
+
 @end
 
+/** Posted when the materialized set has changed.
+
+ Interested clients can then use the materialized set enumerator returned by -enumeratorForMaterializedItems to enumerate changes on the materialized set.
+
+ Note, this notification starts to be posted only after `+[NSFileProviderManager getDomainsWithCompletionHandler:]` is called.
+ */
+
+FOUNDATION_EXPORT NSNotificationName const NSFileProviderMaterializedSetDidChange
+FILEPROVIDER_API_AVAILABILITY_V3_1;
+
 @interface NSFileProviderManager (MaterializedSet)
 
 /**
- Returns an enumerator for the set of materialized containers.
+ Returns an enumerator for the set of materialized items.
+
+ When calling -[NSFileProviderEnumerator enumerateItemsForObserver:startingAtPage:] on the returned
+ enumerator, pass the result of [NSData new] as the starting page. The sorting page constants
+ (NSFileProviderInitialPageSortedByName and NSFileProviderInitialPageSortedByDate) will not influence
+ the order of the items enumerated from the materialized set.
 
  This enumerator is unlike other enumerators because the roles of the system
  and the app/extension are reversed:
@@ -227,6 +268,43 @@
 
 @end
 
+/** Posted when the pending set has changed.
+
+ Interested clients can then use the pending set enumerator returned by -enumeratorForPendingItems to enumerate changes on the pending set.
+
+ Note, this notification starts to be posted only after `+[NSFileProviderManager getDomainsWithCompletionHandler:]` is called.
+ */
+FOUNDATION_EXPORT NSNotificationName const NSFileProviderPendingSetDidChange
+FILEPROVIDER_API_AVAILABILITY_V3_1;
+
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderPendingSetEnumerator <NSFileProviderEnumerator>
+
+/**
+ The version of the domain when the pending set was last refreshed by the system.
+ */
+@property (nonatomic, readonly, nullable) NSFileProviderDomainVersion *domainVersion;
+
+/**
+ The amount of time in seconds at which the pending set is refreshed on modifications.
+ */
+@property (nonatomic, readonly) NSTimeInterval refreshInterval;
+
+@end
+
+@interface NSFileProviderManager (PendingSet)
+
+/**
+ Returns an enumerator for the set of pending items.
+
+ This enumerator behaves like the materialized set enumerator.
+ On later modifications in the set, the system will call
+ 'pendingItemsDidChangeWithCompletionHandler'.
+ */
+- (id<NSFileProviderPendingSetEnumerator>)enumeratorForPendingItems FILEPROVIDER_API_AVAILABILITY_V3_1;
+
+@end
+
 @interface NSFileProviderManager (Import)
 
 /** Request the creation of a new domain that will take ownership of on-disk data that
@@ -297,15 +375,17 @@
 @interface NSFileProviderManager (Eviction)
 
 /**
- Request that the system removes an item from its cache.
+ Request that the system remove an item from its cache.
 
- This removes the contents of a file, or the metadata and contents of all the
- files in a directory.
+ When called on a file, this will remove the contents of the file. When called
+ on a directory, this will remove the contents of all its children, then the directory
+ itself.
 
- Note that directory eviction is not available yet. Attempt to evict a directory will
- fail with NSCocoaErrorDomain.NSFeatureUnsupportedError.
+ If some items could not be removed, the call will return the NSFileProviderErrorNonEvictableChildren
+ error. The error will include information on why and which children could not be removed. The materialization
+ state of the remaining items may be either materialized or evicted, depending on the traversal order.
 
- The completion handler is called when the item has been evicted from disk.
+ The completion handler is called after the items have been evicted from disk.
  */
 - (void)evictItemWithIdentifier:(NSFileProviderItemIdentifier)itemIdentifier
               completionHandler:(void (^)(NSError * _Nullable error))completionHandler
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2020-11-30 03:56:26.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2021-01-29 03:09:06.000000000 -0500
@@ -48,6 +48,16 @@
      will call -[NSFileProviderExtension importDidFinishWithCompletionHandler:].
      */
     NSFileProviderCreateItemMayAlreadyExist = 1 << 0,
+
+    /**
+     The deletion from the disk of an item conflicted.
+
+     If the provider declares that an item has been deleted but the deletion of the
+     item by the system on disk conflicts with local edits of the item, the system will
+     attempt to create the edited item by calling createItemBasedOnTemplate with this
+     option specified.
+     */
+    NSFileProviderCreateItemDeletionConflicted FILEPROVIDER_API_AVAILABILITY_V3_1 = 1 << 1,
 } FILEPROVIDER_API_AVAILABILITY_V3;
 
 /**
@@ -57,7 +67,7 @@
     /**
      The deletion of the item is recursive.
      */
-    NSFileProviderDeleteItemRecursive = 1 << 0
+    NSFileProviderDeleteItemRecursive = 1 << 0,
 } FILEPROVIDER_API_AVAILABILITY_V3;
 
 typedef NS_OPTIONS(NSUInteger, NSFileProviderModifyItemOptions) {
@@ -98,22 +108,14 @@
 /**
  Create an enumerator for an item.
 
- When the user opens the browse tab of the UIDocumentsBrowserViewController and
- selects a file provider, this is called with
- NSFileProviderRootContainerItemIdentifier, and -[NSFileProviderEnumerator
- enumerateItemsForObserver:startingAtPage:] is immediately called to list the
- first items available under at the root level of the file provider.
-
- As the user navigates down into directories, new enumerators are created with
- this method, passing in the itemIdentifier of those directories.  Past
- enumerators are then invalidated.
-
- This method is also called with
- NSFileProviderWorkingSetContainerItemIdentifier, which is enumerated with
- -[NSFileProviderEnumerator enumerateChangesForObserver:fromSyncAnchor:].  That
- enumeration is special in that it isn't driven by the
- UIDocumentsBrowserViewController.  It happens in the background to sync the
- working set down to the device.
+ This method is called when the user lists the content of folder it never accessed
+ before. This can happen either when using Finder or when listing the content of
+ the directory from a Terminal (for instance using the `ls` command line tool). The
+ system will use the enumerator to list the children of the directory by calling
+ -[NSFileProviderEnumerator enumerateItemsForObserver:startingAtPage:] until nil
+ is passed to -[NSFileProviderEnumerationObserver finishEnumeratingUpToPage:].
+ Once this has been called, the directory and its children should be included in the
+ working set.
 
  This is also used to subscribe to live updates for a single document.  In that
  case, -[NSFileProviderEnumerator enumerateChangesToObserver:fromSyncAnchor:]
@@ -122,6 +124,33 @@
 
  If returning nil, you must set the error out parameter.
 
+ Working set enumerator:
+ -----------------------
+ The working set enumerator is a special enumerator (NSFileProviderWorkingSetContainerItemIdentifier)
+ the system uses to detect changes that should be synced to the disk and/or searchable
+ in Spotlight. Because that enumerator is by definition used for change detection, the
+ working set enumerator must implement
+ -[NSFileProviderEnumerator enumerateChangesForObserver:fromSyncAnchor:] and
+ -[NSFileProviderEnumerator currentSyncAnchorWithCompletionHandler:].
+
+ The system guarantees that it has a single consumer for the working set. This means there
+ will never be two concurrent enumerations of the working set and will always do forward
+ progress: the system will only ask for changes from the last requested sync anchor or
+ the last returned sync anchor and the extension should be prepared for it.
+
+ The expiration of the sync anchor of the working set will cause a very expensive scan
+ of all the items known by the system.
+
+ The system ingests the changes from the working set and applies the changes to the
+ disk replicate and the spotlight index. Before ingesting the update for an item,
+ the system will check if the enumeration of the item races against a call to
+ createItemBasedOnTemplate, modifyItem, ... that may affect the item. If a potential race
+ is detected, the system will call itemForItemIdentifier in order to resolve the race.
+
+ If the provider exposes the key NSExtensionFileProviderAppliesChangesAtomically with value
+ YES in its Info.plist, it is considered to apply the changes atomically, in which case the
+ system does not need to check for potential races.
+
  Error cases:
  ------------
  If containerItemIdentifier is NSFileProviderTrashContainerItemIdentifier and
@@ -152,6 +181,20 @@
 
 /**
  FileProvider extension for which the system replicates the content on disk.
+
+ The extension exposes a hierarchy of NSFileProviderItem instances that the system
+ will replicate on disk as a file hierarchy. The file hierarchy reflects the filename,
+ parent, content, and metadata described by the NSFileProviderItem. In case two items
+ are at the same disk location (same parent and filename), the system may choose to
+ "bounce" an item.
+
+ The system lazily replicates the item hierarchy: items are created "dataless" on disk
+ and the content (for files) or list of children (for folders) is fetched on first
+ access by calling fetchContentsForItemWithIdentifier, or enumeratorForContainerItemIdentifier.
+
+ The provider can notify the system of changes on the items by publishing those on the
+ enumerator for the working set. The system notifies the extension of changes made by the
+ user on disk by calling createItemBasedOnTemplate, modifyItem, or deleteItemWithIdentifier.
  */
 FILEPROVIDER_API_AVAILABILITY_V3
 @protocol NSFileProviderReplicatedExtension <NSObject, NSFileProviderEnumerating>
@@ -209,10 +252,33 @@
  The system takes ownership of the item and will move it out of the sandbox of
  the provider.
 
+ If the provider wishes to force materialization of a given item, the provider should use the NSFileCoordinator
+ API to coordinate a read on the user visible URL of the item, retrieved using
+ -[NSFileProviderManager getUserVisibleURLForItemIdentifier:completionHandler:]
+
  The requestedVersion parameter specifies which version should be returned. A nil value
  means that the latest known version should be returned. Except for the error case, the
  version of the returned item is assumed to be identical to what was requested.
 
+ requestedVersion is currently always set to nil.
+
+ Concurrent Downloads:
+ ----------
+ The system will call fetchContents concurrently if there are multiple outstanding file download requests.
+ The provider can control the concurrency by setting the key NSExtensionFileProviderDownloadPipelineDepth
+ in the Info.plist of the extension to the number of concurrent downloads that the system should create
+ per domain. This number must be between 1 and 128, inclusive.
+
+ File ownership:
+ ---------------
+ The system clones and unlinks the received fileContents. The extension should not mutate the corresponding
+ file after calling the completion handler. If the extension wishes to keep a copy of the content, it must
+ provide a clone of the that content as the URL passed to the completion handler.
+
+ In case the extension or the system crashes between the moment the completion handler is called and the
+ moment the system unlinks the file, the file may unexpectedly still be on disk the next time an instance
+ of the extension is created. The extension is then responsible for deleting that file.
+
  Error cases:
  ------------
  If the download fails because the item is unknown, the call should
@@ -246,9 +312,12 @@
  of fields to conside in that object is defined by the fields parameter. Fields
  not listed should be considered as not being defined.
 
- If the item is a document, the contents should be fetched from the provided
- URL. Otherwise url will be nil. If the item is a symbolic link, the target
- path is provided by the symlinkTargetPath of the itemTemplate.
+ The url is used to transfer the content of the file from the system to the
+ extension. It can be nil if the item has no content. This will be the case if
+ the item is a folder or if the item is being reimported (flag
+ NSFileProviderCreateItemMayAlreadyExist set) and the file is dataless on disk.
+ If the item is a symbolic link, the target path is provided by the symlinkTargetPath
+ of the itemTemplate.
 
  The system is setting the itemIdentifier of the itemTemplate to a unique value that
  is guaranteed to stay the same for a given item in case the creation is replayed
@@ -275,6 +344,14 @@
  in the completion handler. The content from the provider will then be fetched
  and propagated to disk.
 
+ In case the deletion of an item from the working set could not be applied to the
+ disk by the system because it conflicted with a local edit of the file, the system
+ will attempt the create the edited item. In that case the creation call will receive
+ the NSFileProviderCreateItemDeletionConflicted option and the itemIdentifier in the
+ template will be set to the itemIdentifier of the item deleted from the working set.
+ The itemVersion will also be set to the last itemVersion of the item that was made
+ available on disk before the item was edited locally.
+
  In case the NSFileProviderCreateItemMayAlreadyExist option
  is passed, the content may be nil if the item is found by the system without any
  associated content. In that case, you should return a nil item if you are not
@@ -301,6 +378,34 @@
  capability on the parent folder on a UI level, but direct file system changes
  (e.g. from Terminal) can still result in changes that must be handled.
 
+ Structural consistency:
+ -----------------------
+ The system guarantees that the creation is called after the creation of the
+ parent completed.
+
+ File ownership:
+ ---------------
+ The file at `url` is owned by the system and is unlinked after the completion
+ handler is called. If the extension wishes to keep access to the content of
+ file after calling the completion handler, it should clone the file in its
+ container.
+
+ Atomicity:
+ ----------
+ By default, the system assumes all the changes are applied non-atomically, which
+ means that the change or an intermediary state from the change can be observed
+ (for instance while enumerating the working set) while the call is in progress
+ (before the completion handler is called). The provider can indicate to the system
+ that it applies changes atomically (that is, the change cannot be observed before
+ the completion handler is called) by setting the key NSExtensionFileProviderAppliesChangesAtomically
+ in the Info.plist of the extension to YES.
+
+ The atomicity declaration only describes the visibility of the changes, not
+ the ability of the provider to apply all the fields at once: a provider that applies
+ changes atomically might still apply a subset of the changedFields communicated
+ by the system and defer the remaining fields by setting the stillPendingFields
+ parameter in the completion handler.
+
  Error cases:
  ------------
  If the creation fails because the target directory does not exist, the extension
@@ -373,8 +478,12 @@
  but direct file system changes (e.g. from Terminal) can still result in changes that
  must be handled.
 
- Cycle handling:
- ---------------
+ Structural consistency and Cycle handling:
+ ------------------------------------------
+ In case the parentItemIdentifier is modified, the system guarantees that the new
+ parent has been created and the creation completed before the call to modifyItem
+ is issued.
+
  The system guarantees that modifyItem called after local changes from the user will
  never create a cycle: that is all items will always be a descendent of either the
  root item or the trash item.
@@ -387,6 +496,29 @@
  state of the item after resolving that conflict. If the resolution affects other
  items as well, updates for those other items must be published on the working set.
 
+ File ownership:
+ ---------------
+ The file at `url` is owned by the system and is unlinked after the completion
+ handler is called. If the extension wishes to keep access to the content of
+ file after calling the completion handler, it should clone the file in its
+ container.
+
+ Atomicity:
+ ----------
+ By default, the system assumes all the changes are applied non-atomically, which
+ means that the change or an intermediary state from the change can be observed
+ (for instance while enumerating the working set) while the call is in progress
+ (before the completion handler is called). The provider can indicate to the system
+ that it applies changes atomically (that is, the change cannot be observed before
+ the completion handler is called) by setting the key NSExtensionFileProviderAppliesChangesAtomically
+ in the Info.plist of the extension to YES.
+
+ The atomicity declaration only describes the visibility of the changes, not
+ the ability of the provider to apply all the fields at once: a provider that applies
+ changes atomically might still apply a subset of the changedFields communicated
+ by the system and defer the remaining fields by setting the stillPendingFields
+ parameter in the completion handler.
+
  Error cases:
  ------------
  The extension may fail the modification if the modified item does not exist
@@ -448,6 +580,16 @@
  of the item on a UI level, but direct file system changes (e.g. from Terminal)
  can still result in changes that must be handled.
 
+ Atomicity:
+ ----------
+ By default, the system assumes all the changes are applied non-atomically, which
+ means that the change or an intermediary state from the change can be observed
+ (for instance while enumerating the working set) while the call is in progress
+ (before the completion handler is called). The provider can indicate to the system
+ that it applies changes atomically (that is, the change cannot be observed before
+ the completion handler is called) by setting the key NSExtensionFileProviderAppliesChangesAtomically
+ in the Info.plist of the extension to YES.
+
  Error cases:
  ------------
  The extension may fail the deletion in different scenarios, for instance because
@@ -560,6 +702,42 @@
  */
 - (void)materializedItemsDidChangeWithCompletionHandler:(void (^)(void))completionHandler;
 
+/**
+ Called by the system when the set of pending items is refreshed.
+
+ The pending enumerator lists all the items for which a change has been observed either
+ on the disk or in the working set more than one second ago and that change hasn't been
+ applied on the other side yet. An item can appear in the pending set for various reasons:
+ - the system is under load and cannot process all the events in a timely fashion
+ - a long running operation is needed for the item to be in sync (for instance, the download
+    or the upload of a new content)
+ - an error occurred, in which case the error will be set on the item as `downloadError` if
+    it occurred when applying a change to the disk, or `uploadError` in the other way around.
+
+ The pending set will only include items that comply to the following rules:
+ - They have been queued for changes for more time than the refresh interval;
+ - The items are already known by the provider.
+
+ The pending set is refreshed regurlary but only if there are meaningful changes:
+ new pending items, items that were pending but are not anymore (deletions from the set),
+ or domain version changed and set is not empty
+
+ To enumerate the set of pending items,
+ - Call -enumeratorForPendingItems on the instance of
+   NSFileProviderManager corresponding to your domain;
+ - Implement the NSFileProviderEnumerationObserver and
+   NSFileProviderChangeObserver on an object;
+ - Pass that object to the enumerator;
+ - It will get called upon change to the set.
+
+ This method is regularly called when changes happen to the pending set.
+ implementeers are advised that this call will not happen as soon as an item is pending.
+ Thus, implementeers should not use the pending set to detect when a change happens.
+ The pending set will only contain items that were pending for a least one second before the
+ last refresh date.
+ */
+- (void)pendingItemsDidChangeWithCompletionHandler:(void (^)(void))completionHandler FILEPROVIDER_API_AVAILABILITY_V3_1;
+
 @end
 
 #pragma mark - Additional protocols
@@ -660,5 +838,41 @@
 
 @end
 
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderDomainState <NSObject>
+
+/**
+ Version of the domain.
+
+ The domain version is an opaque value assigned by the provider. It is read by the system in the
+ completion handler for createItemBasedOnTemplate, modifyItem, deleteItem and itemForIdentifier, as
+ well as in the finish calls when enumerating the working set. The read is guaranteed to happen
+ on the same dispatch queue the completion handler was called on.
+
+ When the system discovers a change on disk, it associates that change to the currently known
+ domain version. When that change get communicated to the extension, that version is included in
+ the NSFileProviderRequest object passed by the system to the extension. As a consequence, the
+ provider can use the domain version to identify the state of the system when a change was made on disk.
+
+ The provider is responsible for defining when the domain version changes. When that value is
+ updated, the provider must notify the system by signaling the working set.
+
+ The system ignore any domain version that is smaller than the previously known version.
+ */
+@property (nonatomic, readonly) NSFileProviderDomainVersion *domainVersion;
+
+/**
+ Global state of the domain.
+
+ Use this dictionary to add state information to the domain. It is accessible to
+ FileProviderUI action predicates and user interaction predicates.
+
+ The system expects the domainVersion to be updated when the value of the userInfo property
+ changes.
+ */
+@property (nonatomic, strong, readonly, nonnull) NSDictionary *userInfo;
+
+@end
+
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2020-11-30 03:56:26.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2021-01-29 03:09:06.000000000 -0500
@@ -29,6 +29,13 @@
 */
 @property (nonatomic, readonly, copy, nullable) NSURL *requestingExecutable API_UNAVAILABLE(ios);
 
+/**
+ The version of the domain when the event that triggered the request was observed.
+
+ If the extension doesn't implement the NSFileProviderDomainState protocol, this will be nil.
+ */
+@property (nonatomic, readonly, nullable) NSFileProviderDomainVersion *domainVersion FILEPROVIDER_API_AVAILABILITY_V3_1;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderTesting.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderTesting.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderTesting.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderTesting.h	2021-01-29 03:09:06.000000000 -0500
@@ -0,0 +1,205 @@
+//
+//  NSFileProviderTesting.h
+//  FileProvider
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <FileProvider/NSFileProviderManager.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+#pragma mark - Manual Scheduling Calls
+
+/** An operation that can scheduled.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderTestingOperation <NSObject>
+@end
+
+/** Control the scheduling of operation.
+
+ This methods are available on domain with the NSFileProviderDomainTestingModeInteractive
+ enabled.
+
+ In order to manually schedule the operation, the testing harness will first call
+ -listAvailableTestingOperationWithError and get a list of operation that can be scheduled.
+ It can pick one or more operations from that list and call -runTestingOperations:error: to
+ schedule those operations.
+
+ From that point, it should get the new list of available operations and iterate between listing,
+ picking operation, running those operation and so on.
+
+ A process must have the com.apple.developer.fileprovider.testing-mode entitlement in order to
+ call the methods from this category.
+ */
+@interface NSFileProviderManager (TestingModeInteractive)
+
+/** List the available operations.
+
+ This lists all of the operations that are ready to be scheduled by the system. The system waits
+ for all the pending disk and working set updates to be known before returning.
+
+ The operations that are returned may become invalid if the system receives new disk or working
+ set events, or if some operation are scheduled using -runTestingOperations:error:.
+ */
+- (nullable NSArray <id<NSFileProviderTestingOperation>> *)listAvailableTestingOperationsWithError:(NSError **)error
+    FILEPROVIDER_API_AVAILABILITY_V3_1;
+
+/** Run a set of operations.
+
+ Ask the system to schedule the execution of the listed operations. The system will wait until all
+ those operations have completed and report a per-operation error in case an operation fails.
+ */
+- (nullable NSDictionary<id<NSFileProviderTestingOperation>, NSError *> *)runTestingOperations:(NSArray<id<NSFileProviderTestingOperation>> *)operations
+                                                                                         error:(NSError **)error
+    FILEPROVIDER_API_AVAILABILITY_V3_1;
+
+@end
+
+#pragma mark - Testing Operations
+
+/** Side affected by the operation.
+ */
+typedef NS_ENUM(NSUInteger, NSFileProviderTestingOperationSide) {
+    /** The operation reads or writes the disk.
+     */
+    NSFileProviderTestingOperationSideDisk         = 0,
+
+    /** The operation reads or writes the file provider extension.
+     */
+    NSFileProviderTestingOperationSideFileProvider = 1,
+} FILEPROVIDER_API_AVAILABILITY_V3_1;
+
+
+/** This operation causes the system to ingest a change.
+
+ When running this operation, the system will discover a change from the disk or the provider.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderTestingIngestion <NSFileProviderTestingOperation>
+
+/** Side of the event.
+ */
+@property (readonly, nonatomic) NSFileProviderTestingOperationSide side;
+
+/** Identifier of the affected item.
+ */
+@property (readonly, nonatomic) NSFileProviderItemIdentifier itemIdentifier;
+
+/** The metadata of the item.
+
+ This will be nil if the item is being deleted.
+ */
+@property (readonly, nullable, nonatomic) NSFileProviderItem item;
+
+@end
+
+
+/** This operation causes the system to lookup an item.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderTestingLookup <NSFileProviderTestingOperation>
+
+/** Side of the event.
+ */
+@property (readonly, nonatomic) NSFileProviderTestingOperationSide side;
+
+/** Identifier of the affected item.
+ */
+@property (readonly, nonatomic) NSFileProviderItemIdentifier itemIdentifier;
+
+@end
+
+
+/** This operation causes the system to propagate a change.
+
+ When running this operation, the system will apply changes discovered on the source side to
+ the target side.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderTestingPropagation <NSFileProviderTestingOperation>
+
+/** The target side of the operation.
+ */
+@property (readonly, nonatomic) NSFileProviderTestingOperationSide targetSide;
+
+/** The identifier of the source item.
+ */
+@property (readonly, nonatomic) NSFileProviderItemIdentifier sourceItemIdentifier;
+
+/** The description of the item.
+
+ This will be nil if the propagation is a deletion.
+ */
+@property (readonly, nonatomic, nullable) NSFileProviderItem sourceItem;
+
+/** The identifier of the target item.
+
+ This will be nil if the propagation is a creation and the identifier of the target item is thus unknown.
+ */
+@property (readonly, nonatomic, nullable) NSFileProviderItemIdentifier targetItemIdentifier;
+
+/** The version of the target item on top of which the propagation is applied
+
+ This will be nil if the propagation is a creation.
+ */
+@property (readonly, nonatomic, nullable) NSFileProviderItemVersion *targetItemBaseVersion;
+
+/** The list of updated fiels.
+ */
+@property (readonly, nonatomic) NSFileProviderItemFields changedFields;
+
+@end
+
+
+/** This operation causes the system to fetch the content of an item.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderTestingContentFetch <NSFileProviderTestingOperation>
+
+/** The side of the operation.
+ */
+@property (readonly, nonatomic) NSFileProviderTestingOperationSide side;
+
+/** The identifier of item.
+ */
+@property (readonly, nonatomic) NSFileProviderItemIdentifier itemIdentifier;
+
+@end
+
+
+/** This operation causes the system to list the children of an item
+ */
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderTestingChildrenEnumeration <NSFileProviderTestingOperation>
+
+/** The side of the operation.
+ */
+@property (readonly, nonatomic) NSFileProviderTestingOperationSide side;
+
+/** The identifier of item.
+ */
+@property (readonly, nonatomic) NSFileProviderItemIdentifier itemIdentifier;
+
+@end
+
+
+/** This operation causes the system to bounce a colliding item
+ */
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderTestingBounce <NSFileProviderTestingOperation>
+
+/** The side of the operation.
+ */
+@property (readonly, nonatomic) NSFileProviderTestingOperationSide side;
+
+/** The state of the item.
+ */
+@property (readonly, nonatomic) NSFileProviderItem bouncedItem;
+
+@end
+
+
+NS_ASSUME_NONNULL_END

```