#FileProvider.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2023-03-09 19:09:32
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderDomain.h	2023-05-19 21:23:38
@@ -227,8 +227,6 @@
  */
 @property (readwrite, assign) BOOL supportsSyncingTrash FILEPROVIDER_API_AVAILABILITY_V5_0;
 
-@property (nonatomic, readonly, nullable) NSUUID *volumeUUID;
-
 @end
 
 FILEPROVIDER_API_AVAILABILITY_V2
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2023-03-09 23:50:40
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderError.h	2023-05-20 03:36:42
@@ -87,11 +87,14 @@
 
      This is returned by NSFileProviderManager if a barrier failed for a sync-related error.
 
-     If the failure is caused by a specific item, the NSFileProviderErrorItemKey will be set to the corresponding item identifier
+     If the failure is caused by a specific item, the system will set the NSFileProviderErrorItemKey to the corresponding item identifier
      and the NSUnderlyingErrorKey will be set to the error encountered by that item.
 
-     When a provider returns that error, it means the syncing an item is definitively broken, and cannot be resolved without an update of
-     either the provider or the system.
+     When a provider returns this error on createItem or updateItem, it means that syncing that item is definitively broken.
+     The system will not retry syncing those items, until either:
+     * The operating system has been updated.
+     * The FileProvider extension has been updated.
+     * The item is modified on disk.
      */
     NSFileProviderErrorCannotSynchronize FILEPROVIDER_API_AVAILABILITY_V3_IOS = -2005,
 
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2023-03-09 23:53:46
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/FileProvider.framework/Headers/NSFileProviderReplicatedExtension.h	2023-05-20 03:36:42
@@ -317,9 +317,9 @@
  The system takes ownership of the item and will move it out of the sandbox of
  the provider.
 
- If the provider wishes to force materialization of a given item, the provider should use the NSFileCoordinator
- API to coordinate a read on the user visible URL of the item, retrieved using
- -[NSFileProviderManager getUserVisibleURLForItemIdentifier:completionHandler:]
+ If the provider wishes to force materialization of a given item, the provider should use
+ `-[NSFileProviderManager requestDownloadForItemWithIdentifier:requestedRange:completionHandler:]`,
+ or configure the `-[NSFileProviderItem contentPolicy]`.
 
  The requestedVersion parameter specifies which version should be returned. A nil value
  means that the latest known version should be returned. Except for the error case, the

```