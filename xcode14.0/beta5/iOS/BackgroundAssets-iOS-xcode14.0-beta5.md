#BackgroundAssets.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAppExtensionInfo.h /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAppExtensionInfo.h
--- /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAppExtensionInfo.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAAppExtensionInfo.h	2022-08-05 16:55:41.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  BAAppExtensionInfo.h
+//  BackgroundAssets
+//
+//  Copyright (c) 2022, Apple Inc.
+//  All rights reserved.
+//
+
+#import <BackgroundAssets/BackgroundAssets.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
+@interface BAAppExtensionInfo : NSObject <NSSecureCoding>
+
+/// @brief The application identifer that this code is being called to handle.
+@property (readonly) NSString               *applicationIdentifier;
+
+/// @brief The date the extension's periodic check was invoked.
+@property (readonly, nullable) NSDate       *lastPeriodicCheckTime;
+
+/// @brief The date the last time that appliction launched and checked in to check for downloads.
+@property (readonly, nullable) NSDate       *lastApplicationLaunchTime;
+
+/// @brief The download size is currently restricted. This is most likely because the application has not been launched yet.
+@property (readonly) BOOL                   downloadSizeRestricted;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAApplicationExtensionInfo.h /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAApplicationExtensionInfo.h
--- /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAApplicationExtensionInfo.h	2022-07-25 15:36:28.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BAApplicationExtensionInfo.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,30 +0,0 @@
-//
-//  BAApplicationExtensionInfo.h
-//  BackgroundAssets
-//
-//  Copyright (c) 2022, Apple Inc.
-//  All rights reserved.
-//
-
-#import <BackgroundAssets/BackgroundAssets.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
-@interface BAApplicationExtensionInfo : NSObject <NSSecureCoding>
-
-/// @brief The application identifer that this code is being called to handle.
-@property (readonly) NSString               *applicationIdentifier;
-
-/// @brief The date the extension's periodic check was invoked.
-@property (readonly, nullable) NSDate       *lastPeriodicCheckTime;
-
-/// @brief The date the last time that appliction launched and checked in to check for downloads.
-@property (readonly, nullable) NSDate       *lastApplicationLaunchTime;
-
-/// @brief The download size is currently restricted. This is most likely because the application has not been launched yet.
-@property (readonly) BOOL                   downloadSizeRestricted;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloadManager.h /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloadManager.h
--- /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloadManager.h	2022-07-22 10:05:20.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloadManager.h	2022-08-05 16:53:25.000000000 -0400
@@ -65,7 +65,7 @@
 - (void)fetchCurrentDownloadsWithCompletionHandler:(void(^)(NSArray<BADownload *> *downloads, NSError *_Nullable error))completionHandler
 API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
 NS_SWIFT_NAME(currentDownloads(completionHandler:))
-NS_SWIFT_ASYNC_NAME(currentDownloads());
+NS_SWIFT_ASYNC_NAME(getter:currentDownloads());
 
 /// @brief Schedules a download to be done at some point in the future.
 /// @discussion Specifies a download to schedule at a priority to be downloaded some point in the future.
diff -ruN /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloaderExtension.h /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloaderExtension.h
--- /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloaderExtension.h	2022-07-25 15:36:28.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BADownloaderExtension.h	2022-08-05 16:55:41.000000000 -0400
@@ -12,49 +12,42 @@
 NS_ASSUME_NONNULL_BEGIN
 
 API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
+NS_REFINED_FOR_SWIFT
 @protocol BADownloaderExtension <NSObject>
 
 @optional
 
 /// @brief This method is invoked when a containing application was installled.
-- (void)applicationDidInstallWithMetadata:(BAApplicationExtensionInfo *)metadata
-API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
+- (void)applicationDidInstallWithMetadata:(BAAppExtensionInfo *)metadata
 NS_SWIFT_NAME(applicationDidInstall(metadata:));
 
 /// @brief This method is invoked when the containing application has been updated.
-- (void)applicationDidUpdateWithMetadata:(BAApplicationExtensionInfo *)metadata
-API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
+- (void)applicationDidUpdateWithMetadata:(BAAppExtensionInfo *)metadata
 NS_SWIFT_NAME(applicationDidUpdate(metadata:));
 
-/// @brief This method is invoked when a periodic timer invokes the plugin.
-- (void)checkForUpdatesWithMetadata:(BAApplicationExtensionInfo *)metadata
-API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
+/// @brief This method is invoked when the extension is notified that it should check for available updates.
+- (void)checkForUpdatesWithMetadata:(BAAppExtensionInfo *)metadata
 NS_SWIFT_NAME(checkForUpdates(metadata:));
 
-/// @brief A download is ready but needs to know if its permitted
+/// @brief Download is about to begin but requires an authentication challenge to continue.
 - (void)receivedAuthenticationChallenge:(NSURLAuthenticationChallenge *)challenge
                                download:(BADownload *)download
-                      completionHandler:(void (^)(NSURLSessionAuthChallengeDisposition, NSURLCredential * _Nullable))completionHandler
-API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos);
+                      completionHandler:(void (^)(NSURLSessionAuthChallengeDisposition, NSURLCredential * _Nullable))completionHandler;
 
-/// @brief This method is called when a download, or multiple downloads fail but there is no currently BADownloadManager to handle the completion event.
+/// @brief This method is called when a download has failed but there is no `BADownloadManager` delegate to handle the completion event.
 /// @param failedDownload The download object that has failed.
-- (void)backgroundDownloadDidFail:(BADownload *)failedDownload
-API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos);
+- (void)backgroundDownloadDidFail:(BADownload *)failedDownload;
 
-/// @brief This method is called when a download has finished but there is no currently BADownloadManager to handle the completion event.
+/// @brief This method is called when a download has finished but there is no `BADownloadManager` delegate to handle the completion event.
 /// @param finishedDownload Download that has completed successfully.
-/// @param fileURL A location to the file that has been downloaded. The caller must move or copy this file before this method exits scope or the file will be destroyed.
+/// @param fileURL A location to the file that has been downloaded. If the file is not moved from this location, then it may be purged by the operating system if the device becomes low on space.
 - (void)backgroundDownloadDidFinish:(BADownload *)finishedDownload
-                            fileURL:(NSURL *)fileURL
-API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos);
+                            fileURL:(NSURL *)fileURL;
 
-/// @brief This method will be called shortly before the extension is terminated.
-/// @discussion This method is called asyncronously from the other methods in the protocol. This method is invoked if all applicable
-/// callbacks have been called and returned. This method is also invoked if the extension has run over it's alotted runtime and is now about to
-/// be killed. This gives users a last changes to tidy up their state before process termination.
-- (void)extensionWillTerminate
-API_AVAILABLE(macos(13.0), ios(16.0)) API_UNAVAILABLE(tvos, watchos);
+/// @brief This method may be called shortly before the extension is terminated.
+/// @discussion This method is invoked if all extension callbacks have returned or if the extension has run over it's alotted runtime.
+/// This callback provides a last chance to tidy up state before process termination.
+- (void)extensionWillTerminate;
 
 @end
 
diff -ruN /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BackgroundAssets.h /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BackgroundAssets.h
--- /Applications/Xcode_14.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BackgroundAssets.h	2022-07-17 20:36:08.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/BackgroundAssets.framework/Headers/BackgroundAssets.h	2022-08-03 03:20:30.000000000 -0400
@@ -15,7 +15,7 @@
 #import <BackgroundAssets/BABase.h>
 #import <BackgroundAssets/BATypes.h>
 #import <BackgroundAssets/BADownload.h>
-#import <BackgroundAssets/BAApplicationExtensionInfo.h>
+#import <BackgroundAssets/BAAppExtensionInfo.h>
 #import <BackgroundAssets/BADownloaderExtension.h>
 #import <BackgroundAssets/BADownloadManager.h>
 #import <BackgroundAssets/BAURLDownload.h>

```
