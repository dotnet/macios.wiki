#MediaPlayer.framework
## Rachel

``` diff
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h	2021-03-16 13:57:11.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaLibrary.h	2021-06-02 05:36:11.000000000 -0400
@@ -44,7 +44,7 @@
 - (void)endGeneratingLibraryChangeNotifications;
 
 + (MPMediaLibraryAuthorizationStatus)authorizationStatus MP_API(ios(9.3));
-+ (void)requestAuthorization:(void (^)(MPMediaLibraryAuthorizationStatus status))handler MP_API(ios(9.3));
++ (void)requestAuthorization:(void (^)(MPMediaLibraryAuthorizationStatus status))completionHandler MP_API(ios(9.3));
 
 - (void)addItemWithProductID:(NSString *)productID completionHandler:(nullable void (^)(NSArray <__kindof MPMediaEntity *> *entities, NSError * __nullable error))completionHandler MP_API(ios(9.3));
 
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h	2021-03-16 13:57:11.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPickerController.h	2021-06-02 05:36:12.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <MediaPlayer/MediaPlayerDefines.h>
 
-#if MP_HAS_UIKIT
+#if MP_HAS_HEADER(UIKit, UIViewController.h)
 
 #import <UIKit/UIKit.h>
 #import <MediaPlayer/MPMediaItem.h>
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h	2021-03-16 13:57:11.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaPlaylist.h	2021-06-02 05:36:11.000000000 -0400
@@ -56,10 +56,10 @@
 
 - (void)addItemWithProductID:(NSString *)productID completionHandler:(nullable void (^)(NSError * __nullable error))completionHandler
     MP_API(ios(9.3))
-    MP_UNAVAILABLE(macos);
+    API_UNAVAILABLE(macos);
 - (void)addMediaItems:(NSArray<MPMediaItem *> *)mediaItems completionHandler:(nullable void (^)(NSError * __nullable error))completionHandler
     MP_API(ios(9.3))
-    MP_UNAVAILABLE(macos);
+    API_UNAVAILABLE(macos);
 
 @end
 
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h	2021-03-16 13:59:23.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerController.h	2021-06-02 07:36:17.000000000 -0400
@@ -7,12 +7,16 @@
 
 #import <MediaPlayer/MediaPlayerDefines.h>
 
-#if MP_HAS_UIKIT
+#if MP_HAS_HEADER(UIKit, UIView.h)
 
 #import <Foundation/Foundation.h>
 #import <MediaPlayer/MPMediaPlayback.h>
 #import <UIKit/UIKit.h>
 
+#ifndef MP_DEPRECATED_BEGIN
+#define MP_DEPRECATED_BEGIN(...)
+#define MP_DEPRECATED_END
+#endif
 MP_DEPRECATED_BEGIN("Use AVPlayerViewController in AVKit", ios(3.2, 9.0))
 MP_UNAVAILABLE_BEGIN(watchos, macos)
 
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h	2021-03-16 13:57:12.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMoviePlayerViewController.h	2021-06-02 05:36:12.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <MediaPlayer/MediaPlayerDefines.h>
 
-#if MP_HAS_UIKIT
+#if MP_HAS_HEADER(UIKit, UIViewController.h)
 
 #import <UIKit/UIViewController.h>
 
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h	2021-03-16 13:57:11.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPVolumeView.h	2021-06-02 05:36:11.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <MediaPlayer/MediaPlayerDefines.h>
 
-#if MP_HAS_UIKIT
+#if MP_HAS_HEADER(UIKit, UIView.h)
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKit.h>
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2021-03-16 13:57:11.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MediaPlayerDefines.h	2021-06-02 05:36:12.000000000 -0400
@@ -2,9 +2,12 @@
 //  MediaPlayerDefines.h
 //  MediaPlayer
 //
-//  Copyright 2008-2019 Apple Inc. All rights reserved.
+//  Copyright © 2021 Apple Inc. All rights reserved.
 //
 
+#ifndef MP_DEFINES
+#define MP_DEFINES
+
 #import <Availability.h>
 #import <TargetConditionals.h>
 
@@ -14,7 +17,6 @@
 #define _MP_EXTERN extern
 #endif
 #define _MP_VISIBLE                                 __attribute__((visibility("default")))
-#define _MP_VISIBLE_BEGIN                           _Pragma("(clang attribute _MP_VISIBLE)")
 #define _MP_HIDDEN                                  __attribute__((visibility("hidden")))
 
 #ifndef MP_EXTERN
@@ -24,7 +26,7 @@
 #pragma mark - Availability
 
 #define MP_API(...)                                 __API_AVAILABLE(__VA_ARGS__) _MP_VISIBLE
-#define MP_API_BEGIN(...)                           __API_AVAILABLE_BEGIN(__VA_ARGS__) _MP_VISIBLE_BEGIN
+#define MP_API_BEGIN                                __API_AVAILABLE_BEGIN
 #define MP_API_END                                  __API_AVAILABLE_END
 
 #define MP_UNAVAILABLE(...)                         __API_UNAVAILABLE(__VA_ARGS__)
@@ -32,19 +34,40 @@
 #define MP_UNAVAILABLE_END                          __API_UNAVAILABLE_END
 
 #define MP_DEPRECATED(...)                          __API_DEPRECATED(__VA_ARGS__) _MP_VISIBLE
-#define MP_DEPRECATED_BEGIN(...)                    __API_DEPRECATED_BEGIN(__VA_ARGS__) _MP_VISIBLE_BEGIN
+#define MP_DEPRECATED_BEGIN                         __API_DEPRECATED_BEGIN
 #define MP_DEPRECATED_END                           __API_DEPRECATED_END
 
 #define MP_DEPRECATED_WITH_REPLACEMENT(...)         __API_DEPRECATED_WITH_REPLACEMENT(__VA_ARGS__)
 #define MP_DEPRECATED_WITH_REPLACEMENT_BEGIN(...)   __API_DEPRECATED_WITH_REPLACEMENT_BEGIN(__VA_ARGS__)
 #define MP_DEPRECATED_WITH_REPLACEMENT_END          __API_DEPRECATED_WITH_REPLACEMENT_END
 
-#pragma mark - Framework Availability
-
-#define MP_HAS_UIKIT                                __has_include(<UIKit/UIView.h>)
+#if defined(__has_attribute) && __has_attribute(objc_subclassing_restricted)
+#define MP_FINAL_CLASS __attribute__((objc_subclassing_restricted))
+#else
+#define MP_FINAL_CLASS
+#endif
 
 #pragma mark - Utility
 
+#define __MP_OVERRIDE_HAS(FRAMEWORK)                ((defined(MP_HAS_##FRAMEWORK) && MP_HAS_##FRAMEWORK) || (!defined(MP_HAS_##FRAMEWORK) && 1))
+#define MP_HAS(FRAMEWORK)                           __has_include(<FRAMEWORK/FRAMEWORK.h>) && __MP_OVERRIDE_HAS(FRAMEWORK)
+#define MP_HAS_HEADER(FRAMEWORK, HEADER)            __has_include(<FRAMEWORK/HEADER>)
+
+
+#if defined(__OBJC__) && __OBJC__
+
 #define MP_INIT_UNAVAILABLE \
     + (instancetype)new NS_UNAVAILABLE; \
     - (instancetype)init NS_UNAVAILABLE;
+
+#endif
+
+
+
+#pragma mark - Additions
+
+#if __has_include(<MediaPlayer/MediaPlayerDefines_Additions.h>)
+#import <MediaPlayer/MediaPlayerDefines_Additions.h>
+#endif
+
+#endif

```
