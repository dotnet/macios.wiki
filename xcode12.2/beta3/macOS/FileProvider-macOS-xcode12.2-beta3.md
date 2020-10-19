#FileProvider.framework
https://github.com/xamarin/xamarin-macios/pull/9918

``` diff
diff -ruN /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h /Applications/Xcode_12.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h
--- /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-09-24 13:31:21.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderItem.h	2020-10-08 11:55:52.000000000 -0400
@@ -385,16 +385,6 @@
  */
 @property (nonatomic, readonly, copy, nullable) NSError *downloadingError;
 
-/**
- Indicates that the file or directory is excluded from sync, i.e that
- local changes won't be communicated to the server.
-
- \note This is reflected in the UI, but the actual sync semantics are left to
- the discretion of the file provider extension.
- */
-@property (nonatomic, readonly, getter=isExcludedFromSync) BOOL excludedFromSync
-    FILEPROVIDER_API_AVAILABILITY_V3;
-
 @property (nonatomic, readonly, getter=isMostRecentVersionDownloaded) BOOL mostRecentVersionDownloaded;
 
 @property (nonatomic, readonly, getter=isShared) BOOL shared;
@@ -443,8 +433,6 @@
     - `ActivationRule ` *string*, the predicate.
         @parameters predicates
             - `destinationItem`: the destination item for an action (only present for Move/Import)
-            - `destinationItemHierarchy` : represents destinationItem and all its parent chain to allow for search
-                on first item in hierarchy that has a given value. (only present for Move/ImportHere)
             - `action` : the action that is being performed
                  'Move'       : moving items within the same provider
                  'MoveOut' : moving items out of the provider
@@ -452,8 +440,6 @@
                  'Trash'      : trashing item(s)
                  'Delete'     : deleting item(s)
             - `sourceItem` : current item that the predicate is evaluating (only present for Move/Export)
-            - `sourceItemHierarchy` : represents sourceItem and all its parent chain to allow for search
-                on first item in hierarchy that has a given value. (only present for Move/Export)
             - `sourceItemsCount` :
                 - In userInteraction, represents the count of sourceItems of an action operation
                 - In subUserInteraction: represents the count of items that matched the previous predicate

```