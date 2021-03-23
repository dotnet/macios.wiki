#FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/10935
``` diff
diff -ruN /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h
--- /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2021-01-29 12:53:33.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2021-02-12 12:29:20.000000000 -0500
@@ -47,7 +47,7 @@
 typedef NS_OPTIONS(NSUInteger, NSFileProviderDomainTestingModes) {
     /** Enable the domain without any user action required.
      */
-    NSFileProviderDomainTestingModeAlwaysEnabledDomain = 1 << 0,
+    NSFileProviderDomainTestingModeAlwaysEnabled = 1 << 0,
 
     /** Enable interactive mode.
 
@@ -153,8 +153,8 @@
 
 /** Testing modes.
 
- Testing modes are exposed as a mean for the provider to have more control on the system in
- a testing environment. Enabling a testing mode alters the behavior of the system and enable
+ Testing modes are exposed as a means for the provider to have more control over the system in
+ a testing environment. Enabling a testing mode alters the behavior of the system and enables
  some APIs for that mode.
 
  A process must have the com.apple.developer.fileprovider.testing-mode entitlement in order to
diff -ruN /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2021-01-29 12:53:33.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2021-02-12 12:29:20.000000000 -0500
@@ -462,7 +462,8 @@
                  'Trash'      : trashing item(s)
                  'Delete'     : deleting item(s)
                  'ExcludeFromSync' : deleting items(s) because the user chose to exclude those from sync
-            - `sourceItem` : current item that the predicate is evaluating (only present for Move/Export/ExcludeFromSync)
+                 'Rename'  : renaming item(s) (available in macOS 11.3 and later)
+            - `sourceItem` : current item that the predicate is evaluating
             - `sourceItemsCount` :
                 - In userInteraction, represents the count of sourceItems of an action operation
                 - In subUserInteraction: represents the count of items that matched the previous predicate
@@ -482,8 +483,6 @@
         - `RecoveryOptions` (optional)
             - `Continue` *bool*, the boolean for whether to have a continue button - default value is YES if not specified
             - `Destructive` *bool*, the boolean for whether continuing is a destructive action - default value is NO if not specified
-    - `CanBeSuppressed` *bool*: If true, when this predicate matches and the Alert is shown, the user will have an option to suppress future Alert's from the same predicate
-    - `HelpURL` *string*: If present, when this predicate matches and the Alert is shown, a help button will appear. If the user clicks the help button, this help URL will be opened in their browser.
     - `SubInteractions `: *dictionary* (same as `NSFileProviderUserInteractions`)
 
  For each interaction, either Alert or SubInteractions must be specified. SubInteractions will be evaluated if the main ActivationRule evaluates to
diff -ruN /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h
--- /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2021-01-29 12:53:33.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderManager.h	2021-02-12 12:29:20.000000000 -0500
@@ -89,6 +89,15 @@
  in the user visible location. All changes coming from the provider should go through
  updates in the working set that will be applied to the user visible items by the
  system.
+
+ The location may differ from the logical parentURL/filename.
+ If an item on disk cannot be assigned the requested name (e.g. because the local
+ file system has different case collision rules from the provider), one of the items can be assigned
+ a different local name. In that case, the "com.apple.fileprovider.before-bounce#P" extended
+ attribute will contain the filename before collision resolution.
+ This attribute is only set if the item has been assigned a different local name following
+ a collision. Such local names are not synced up to the provider; the purpose of the attribute is
+ to enable consistency checkers to detect this case.
  */
 - (void)getUserVisibleURLForItemIdentifier:(NSFileProviderItemIdentifier)itemIdentifier completionHandler:(void (^)(NSURL * __nullable userVisibleFile, NSError * __nullable error))completionHandler FILEPROVIDER_API_AVAILABILITY_V3 NS_SWIFT_NAME(getUserVisibleURL(for:completionHandler:));
 
diff -ruN /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h
--- /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2021-01-29 03:09:06.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2021-02-12 08:46:12.000000000 -0500
@@ -709,8 +709,8 @@
  on the disk or in the working set more than one second ago and that change hasn't been
  applied on the other side yet. An item can appear in the pending set for various reasons:
  - the system is under load and cannot process all the events in a timely fashion
- - a long running operation is needed for the item to be in sync (for instance, the download
-    or the upload of a new content)
+ - a long running operation is scheduled or running for the item to be in sync (for instance,
+    the download or the upload of a new content)
  - an error occurred, in which case the error will be set on the item as `downloadError` if
     it occurred when applying a change to the disk, or `uploadError` in the other way around.
 
@@ -718,6 +718,9 @@
  - They have been queued for changes for more time than the refresh interval;
  - The items are already known by the provider.
 
+ These constraints imply that initial transfer of a file from the disk to the provider will not
+ be listed in the pending set, even though the transfer could take several minutes to complete
+
  The pending set is refreshed regurlary but only if there are meaningful changes:
  new pending items, items that were pending but are not anymore (deletions from the set),
  or domain version changed and set is not empty
@@ -865,7 +868,10 @@
  Global state of the domain.
 
  Use this dictionary to add state information to the domain. It is accessible to
- FileProviderUI action predicates and user interaction predicates.
+ user interaction predicates via the `domainUserInfo` context key.
+
+ This dictionary must only contain key and value classes in the following list:
+ NSString, NSNumber, NSDate, and NSPersonNameComponents.
 
  The system expects the domainVersion to be updated when the value of the userInfo property
  changes.
diff -ruN /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h
--- /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2021-01-29 03:09:06.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderRequest.h	2021-02-12 08:46:12.000000000 -0500
@@ -15,11 +15,25 @@
 @interface NSFileProviderRequest : NSObject
 /**
  The request was made by the sync system, e.g. to update a file to its latest version after a remote update was pushed.
+
+ This is only valid for NSFileProviderRequest objects passed to these methods:
+ - [NSFileProviderEnumerating enumeratorForContainerItemIdentifier:]
+ - [NSFileProviderReplicatedExtension fetchContentsForItemWithIdentifier:]
+
+ For sync up methods (createItem/modifyItem/deleteItem), the system does not know which actor made the
+ modifications to the file, so it cannot supply this information.
  */
 @property (nonatomic, readonly) BOOL isSystemRequest;
 
 /**
  The request was made by Finder or one of its helpers.
+
+ This is only valid for NSFileProviderRequest objects passed to these methods:
+ - [NSFileProviderEnumerating enumeratorForContainerItemIdentifier:]
+ - [NSFileProviderReplicatedExtension fetchContentsForItemWithIdentifier:]
+
+ For sync up methods (createItem/modifyItem/deleteItem), the system does not know which actor made the
+ modifications to the file, so it cannot supply this information.
  */
 @property (nonatomic, readonly) BOOL isFileViewerRequest;
 
diff -ruN /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderTesting.h /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderTesting.h
--- /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderTesting.h	2021-01-29 03:09:06.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderTesting.h	2021-02-12 08:46:12.000000000 -0500
@@ -12,19 +12,109 @@
 
 #pragma mark - Manual Scheduling Calls
 
+/** Type of the operation
+ */
+typedef NS_ENUM(NSInteger, NSFileProviderTestingOperationType) {
+    // A testing operation of type Ingestion
+    NSFileProviderTestingOperationTypeIngestion = 0,
+
+    // A testing operation of type Lookup
+    NSFileProviderTestingOperationTypeLookup = 1,
+
+    // A testing operation of type Creation
+    NSFileProviderTestingOperationTypeCreation = 2,
+
+    // A testing operation of type Modification
+    NSFileProviderTestingOperationTypeModification = 3,
+
+    // A testing operation of type Deletion
+    NSFileProviderTestingOperationTypeDeletion = 4,
+
+    // A testing operation of type ContentFetch
+    NSFileProviderTestingOperationTypeContentFetch = 5,
+
+    // A testing operation of type ChildrenEnumeration
+    NSFileProviderTestingOperationTypeChildrenEnumeration = 6,
+
+    // A testing operation of type CollisionResolution
+    NSFileProviderTestingOperationTypeCollisionResolution = 7
+} FILEPROVIDER_API_AVAILABILITY_V3_1;
+
+@protocol NSFileProviderTestingIngestion;
+@protocol NSFileProviderTestingLookup;
+@protocol NSFileProviderTestingCreation;
+@protocol NSFileProviderTestingModification;
+@protocol NSFileProviderTestingDeletion;
+@protocol NSFileProviderTestingContentFetch;
+@protocol NSFileProviderTestingChildrenEnumeration;
+@protocol NSFileProviderTestingCollisionResolution;
+
 /** An operation that can scheduled.
  */
 FILEPROVIDER_API_AVAILABILITY_V3_1
 @protocol NSFileProviderTestingOperation <NSObject>
+
+/** The operation type
+ */
+@property (nonatomic, readonly) NSFileProviderTestingOperationType type;
+
+/** Returns the operation as an Ingestion.
+
+ Returns the operation if it conforms to NSFileProviderTestingIngestion, otherwise returns nil.
+ */
+- (nullable id<NSFileProviderTestingIngestion>)asIngestion NS_SWIFT_UNAVAILABLE("use Swift's `as` operator");
+
+/** Returns the operation as an Lookup.
+
+ Returns the operation if it conforms to NSFileProviderTestingLookup, otherwise returns nil.
+ */
+- (nullable id<NSFileProviderTestingLookup>)asLookup NS_SWIFT_UNAVAILABLE("use Swift's `as` operator");
+
+/** Returns the operation as an Creation.
+
+ Returns the operation if it conforms to NSFileProviderTestingCreation, otherwise returns nil.
+ */
+- (nullable id<NSFileProviderTestingCreation>)asCreation NS_SWIFT_UNAVAILABLE("use Swift's `as` operator");
+
+/** Returns the operation as an Modification.
+
+ Returns the operation if it conforms to NSFileProviderTestingModification, otherwise returns nil.
+ */
+- (nullable id<NSFileProviderTestingModification>)asModification NS_SWIFT_UNAVAILABLE("use Swift's `as` operator");
+
+/** Returns the operation as an Deletion.
+
+ Returns the operation if it conforms to NSFileProviderTestingDeletion, otherwise returns nil.
+ */
+- (nullable id<NSFileProviderTestingDeletion>)asDeletion NS_SWIFT_UNAVAILABLE("use Swift's `as` operator");
+
+/** Returns the operation as an ContentFetch.
+
+ Returns the operation if it conforms to NSFileProviderTestingContentFetch, otherwise returns nil.
+ */
+- (nullable id<NSFileProviderTestingContentFetch>)asContentFetch NS_SWIFT_UNAVAILABLE("use Swift's `as` operator");
+
+/** Returns the operation as an ChildrenEnumeration.
+
+ Returns the operation if it conforms to NSFileProviderTestingChildrenEnumeration, otherwise returns nil.
+ */
+- (nullable id<NSFileProviderTestingChildrenEnumeration>)asChildrenEnumeration NS_SWIFT_UNAVAILABLE("use Swift's `as` operator");
+
+/** Returns the operation as an Bounce.
+
+ Returns the operation if it conforms to NSFileProviderTestingCollisionResolution, otherwise returns nil.
+ */
+- (nullable id<NSFileProviderTestingCollisionResolution>)asCollisionResolution NS_SWIFT_UNAVAILABLE("use Swift's `as` operator");
+
 @end
 
 /** Control the scheduling of operation.
 
- This methods are available on domain with the NSFileProviderDomainTestingModeInteractive
+ These methods are available on domain with the NSFileProviderDomainTestingModeInteractive
  enabled.
 
  In order to manually schedule the operation, the testing harness will first call
- -listAvailableTestingOperationWithError and get a list of operation that can be scheduled.
+ -listAvailableTestingOperationWithError and get a list of operations that can be scheduled.
  It can pick one or more operations from that list and call -runTestingOperations:error: to
  schedule those operations.
 
@@ -113,44 +203,87 @@
 @end
 
 
-/** This operation causes the system to propagate a change.
-
- When running this operation, the system will apply changes discovered on the source side to
- the target side.
+/** This operation causes the system to propagate a creation of an item from a source side to a target side.
  */
 FILEPROVIDER_API_AVAILABILITY_V3_1
-@protocol NSFileProviderTestingPropagation <NSFileProviderTestingOperation>
+@protocol NSFileProviderTestingCreation <NSFileProviderTestingOperation>
 
 /** The target side of the operation.
  */
 @property (readonly, nonatomic) NSFileProviderTestingOperationSide targetSide;
 
-/** The identifier of the source item.
+/** The description of the item.
  */
-@property (readonly, nonatomic) NSFileProviderItemIdentifier sourceItemIdentifier;
+@property (readonly, nonatomic) NSFileProviderItem sourceItem;
+
+/** The domain version at the time the creation was discovered on the source side.
+ */
+@property (readonly, nonatomic, nullable) NSFileProviderDomainVersion *domainVersion;
+
+@end
 
-/** The description of the item.
 
- This will be nil if the propagation is a deletion.
+/** This operation causes the system to propagate a modification of an existing item from a source side to a target side.
+
+ The modification happens if a change is identified on an item that is already known by both sides.
  */
-@property (readonly, nonatomic, nullable) NSFileProviderItem sourceItem;
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderTestingModification <NSFileProviderTestingOperation>
 
-/** The identifier of the target item.
+/** The target side of the operation.
+ */
+@property (readonly, nonatomic) NSFileProviderTestingOperationSide targetSide;
 
- This will be nil if the propagation is a creation and the identifier of the target item is thus unknown.
+/** The description of the item.
  */
-@property (readonly, nonatomic, nullable) NSFileProviderItemIdentifier targetItemIdentifier;
+@property (readonly, nonatomic) NSFileProviderItem sourceItem;
 
-/** The version of the target item on top of which the propagation is applied
+/** The identifier of the target item.
+ */
+@property (readonly, nonatomic) NSFileProviderItemIdentifier targetItemIdentifier;
 
- This will be nil if the propagation is a creation.
+/** The version of the target item on top of which the modification is applied
  */
-@property (readonly, nonatomic, nullable) NSFileProviderItemVersion *targetItemBaseVersion;
+@property (readonly, nonatomic) NSFileProviderItemVersion *targetItemBaseVersion;
 
-/** The list of updated fiels.
+/** The list of updated fields.
  */
 @property (readonly, nonatomic) NSFileProviderItemFields changedFields;
 
+/** The domain version at the time the change was discovered on the source side.
+ */
+@property (readonly, nonatomic, nullable) NSFileProviderDomainVersion *domainVersion;
+
+@end
+
+
+/** This operation causes the system to propagate a deletion from a source side to a target side.
+
+ The deletion happens if an item that is known by the target side is deleted on the source side.
+ */
+FILEPROVIDER_API_AVAILABILITY_V3_1
+@protocol NSFileProviderTestingDeletion <NSFileProviderTestingOperation>
+
+/** The target side of the operation.
+ */
+@property (readonly, nonatomic) NSFileProviderTestingOperationSide targetSide;
+
+/** The identifier of the source item.
+ */
+@property (readonly, nonatomic) NSFileProviderItemIdentifier sourceItemIdentifier;
+
+/** The identifier of the target item.
+ */
+@property (readonly, nonatomic) NSFileProviderItemIdentifier targetItemIdentifier;
+
+/** The version of the target item on top of which the deletion is applied
+ */
+@property (readonly, nonatomic) NSFileProviderItemVersion *targetItemBaseVersion;
+
+/** The domain version at the time the change was discovered on the source side.
+ */
+@property (readonly, nonatomic, nullable) NSFileProviderDomainVersion *domainVersion;
+
 @end
 
 
@@ -163,7 +296,7 @@
  */
 @property (readonly, nonatomic) NSFileProviderTestingOperationSide side;
 
-/** The identifier of item.
+/** The identifier of the item.
  */
 @property (readonly, nonatomic) NSFileProviderItemIdentifier itemIdentifier;
 
@@ -179,17 +312,23 @@
  */
 @property (readonly, nonatomic) NSFileProviderTestingOperationSide side;
 
-/** The identifier of item.
+/** The identifier of the item.
  */
 @property (readonly, nonatomic) NSFileProviderItemIdentifier itemIdentifier;
 
 @end
 
 
-/** This operation causes the system to bounce a colliding item
+/** This operation causes the system to resolve a collision by rename a colliding item.
+
+ In case two items claim the same disk location because the have the same parent and filename,
+ the system will choose to rename one of those items away from that location. The renamed item will
+ have the same parent, but a slightly modified name (for instance "a.txt" will be renamed to "a 2.txt").
+
+ This can for instance happen if the case sensitivity of the local filesystem and of the provider differs.
  */
 FILEPROVIDER_API_AVAILABILITY_V3_1
-@protocol NSFileProviderTestingBounce <NSFileProviderTestingOperation>
+@protocol NSFileProviderTestingCollisionResolution <NSFileProviderTestingOperation>
 
 /** The side of the operation.
  */
@@ -197,7 +336,7 @@
 
 /** The state of the item.
  */
-@property (readonly, nonatomic) NSFileProviderItem bouncedItem;
+@property (readonly, nonatomic) NSFileProviderItem renamedItem;
 
 @end
 

```