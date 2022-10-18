#BackgroundAssets.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloadManager.h /Applications/Xcode_14.1.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloadManager.h
--- /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloadManager.h	2022-09-22 10:18:40.000000000 -0400
+++ /Applications/Xcode_14.1.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloadManager.h	2022-10-06 14:46:16.000000000 -0400
@@ -33,11 +33,12 @@
 /// @brief A download has failed with a specific error.
 - (void)download:(BADownload *)download failedWithError:(NSError *)error;
 
-/// @brief Called when a download has been completed and the file has placed at it's destination path.
+/// @brief Download has finished.
 /// @param fileURL A location to the file that has been downloaded.
-/// @discussion The caller should attempt to use the URL provided by the API so that the system will
-/// properly purge the file as storage fills up on the device. Only move this file if it is critical that it should
-/// never be purged. It is recommended to leave the file in /Library/Caches so that it stays purgeable.
+/// @discussion The file located at `fileURL` must be moved before this method exits scope, or it will be deleted.
+/// It is strongly advised to move the file to its permanent destination rather than copy it.
+/// @warning The file is marked by the system for deletion when the device becomes low on storage. Avoid copying or modifying
+/// the file, as this may remove the system's ability to delete the file.
 - (void)download:(BADownload *)download finishedWithFileURL:(NSURL *)fileURL;
 
 @end
diff -ruN /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloaderExtension.h /Applications/Xcode_14.1.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloaderExtension.h
--- /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloaderExtension.h	2022-09-23 15:03:14.000000000 -0400
+++ /Applications/Xcode_14.1.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloaderExtension.h	2022-10-06 14:46:16.000000000 -0400
@@ -48,9 +48,14 @@
 /// @param error The error that caused the failure.
 - (void)backgroundDownload:(BADownload *)download failedWithError:(NSError *)error;
 
-/// @brief This method is called when a download has finished but there is no `BADownloadManager` delegate to handle the completion event.
+/// @abstract This method is called when a download has finished but there is no `BADownloadManager` delegate to handle the completion event.
 /// @param download Download that has completed successfully.
-/// @param fileURL A location to the file that has been downloaded. If the file is not moved from this location, then it may be purged by the operating system if the device becomes low on space.
+/// @param fileURL A location to the file that has been downloaded.
+/// @discussion When a download succeeds, this method will be invoked; however it is only invoked if there is no other client using `BADownloadManager`
+/// with a hooked in `delegate`. The file located at `fileURL` must be moved before this method exits scope, or it will be deleted.
+/// It is strongly advised to move the file to its permanent destination rather than copy it.
+/// @warning The file is marked by the system for deletion when the device becomes low on storage. Avoid copying or modifying
+/// the file, as this may remove the system's ability to delete the file.
 - (void)backgroundDownload:(BADownload *)download finishedWithFileURL:(NSURL *)fileURL;
 
 /// @brief This method may be called shortly before the extension is terminated.
diff -ruN /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BackgroundAssets.h /Applications/Xcode_14.1.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BackgroundAssets.h
--- /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BackgroundAssets.h	2022-09-19 10:18:06.000000000 -0400
+++ /Applications/Xcode_14.1.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BackgroundAssets.h	2022-09-30 08:45:20.000000000 -0400
@@ -8,10 +8,6 @@
 
 #import <Foundation/Foundation.h>
 
-#ifndef __BA_FRAMEWORK_INDIRECT__
-#define __BA_FRAMEWORK_INDIRECT__
-#endif
-
 #import <BackgroundAssets/BABase.h>
 #import <BackgroundAssets/BATypes.h>
 #import <BackgroundAssets/BADownload.h>
@@ -19,5 +15,3 @@
 #import <BackgroundAssets/BADownloaderExtension.h>
 #import <BackgroundAssets/BADownloadManager.h>
 #import <BackgroundAssets/BAURLDownload.h>
-
-#undef __BA_FRAMEWORK_INDIRECT__

```