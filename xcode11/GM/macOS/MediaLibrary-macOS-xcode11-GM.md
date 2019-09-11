#MediaLibrary.framework
https://github.com/xamarin/xamarin-macios/pull/6977

``` diff
diff -ruN /tmp/4000-14591/MediaLibrary.framework/Headers/MLMediaGroup.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaGroup.h
--- /tmp/4000-14591/MediaLibrary.framework/Headers/MLMediaGroup.h	2019-09-10 16:32:03.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaGroup.h	2019-08-19 21:36:45.000000000 -0400
@@ -12,6 +12,8 @@
 @class MLMediaObject;
 @class NSImage;
 
+API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version", macos(10.9, 10.15))
+
 NS_ASSUME_NONNULL_BEGIN
 @interface MLMediaGroup : NSObject
 
@@ -38,3 +40,5 @@
 
 @end
 NS_ASSUME_NONNULL_END
+
+API_DEPRECATED_END
diff -ruN /tmp/4000-14591/MediaLibrary.framework/Headers/MLMediaLibrary.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaLibrary.h
--- /tmp/4000-14591/MediaLibrary.framework/Headers/MLMediaLibrary.h	2019-09-10 16:32:03.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaLibrary.h	2019-08-19 21:36:45.000000000 -0400
@@ -9,6 +9,8 @@
 
 @class MLMediaSource;
 
+API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version", macos(10.9, 10.15))
+
 NS_ASSUME_NONNULL_BEGIN
 @interface MLMediaLibrary : NSObject
 
@@ -80,3 +82,5 @@
 extern NSString* const MLMediaLoadAppFoldersKey;
 
 NS_ASSUME_NONNULL_END
+
+API_DEPRECATED_END
diff -ruN /tmp/4000-14591/MediaLibrary.framework/Headers/MLMediaObject.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaObject.h
--- /tmp/4000-14591/MediaLibrary.framework/Headers/MLMediaObject.h	2019-09-10 16:32:03.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaObject.h	2019-08-19 21:36:45.000000000 -0400
@@ -11,6 +11,8 @@
 @class MLMediaLibrary;
 @class NSImage;
 
+API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version", macos(10.9, 10.15))
+
 NS_ASSUME_NONNULL_BEGIN
 @interface MLMediaObject : NSObject
 
@@ -34,3 +36,5 @@
 
 @end
 NS_ASSUME_NONNULL_END
+
+API_DEPRECATED_END
diff -ruN /tmp/4000-14591/MediaLibrary.framework/Headers/MLMediaSource.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaSource.h
--- /tmp/4000-14591/MediaLibrary.framework/Headers/MLMediaSource.h	2019-09-10 16:32:03.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaSource.h	2019-08-19 21:36:45.000000000 -0400
@@ -12,6 +12,8 @@
 @class MLMediaGroup;
 @class MLMediaObject;
 
+API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version", macos(10.9, 10.15))
+
 NS_ASSUME_NONNULL_BEGIN
 @interface MLMediaSource : NSObject
 
@@ -34,3 +36,5 @@
 
 @end
 NS_ASSUME_NONNULL_END
+
+API_DEPRECATED_END
diff -ruN /tmp/4000-14591/MediaLibrary.framework/Headers/MLMediaTypes.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h
--- /tmp/4000-14591/MediaLibrary.framework/Headers/MLMediaTypes.h	2019-09-10 16:32:03.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h	2019-08-19 21:36:45.000000000 -0400
@@ -5,6 +5,8 @@
 //  Copyright (c) 2012-2015 Apple Inc. All rights reserved.
 //
 
+API_DEPRECATED_BEGIN("MediaLibrary.framework will be removed in a future OS version", macos(10.9, 10.15))
+
 typedef NS_OPTIONS(NSUInteger, MLMediaSourceType)
 {
 	MLMediaSourceTypeAudio = 1 << 0,
@@ -175,3 +177,5 @@
 extern NSString* const MLMediaObjectProtectedKey;		// NSNumber (BOOL)
 
 NS_ASSUME_NONNULL_END
+
+API_DEPRECATED_END
diff -ruN /tmp/4000-14591/MediaLibrary.framework/Headers/MediaLibrary.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MediaLibrary.h
--- /tmp/4000-14591/MediaLibrary.framework/Headers/MediaLibrary.h	2019-09-10 16:32:03.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MediaLibrary.h	2019-08-19 21:36:45.000000000 -0400
@@ -7,6 +7,8 @@
 
 #import <Foundation/Foundation.h>
 
+// NOTE: MediaLibrary.framework is deprecated as of macOS 10.15 and will be removed in a future OS version
+
 #import <MediaLibrary/MLMediaTypes.h>
 #import <MediaLibrary/MLMediaLibrary.h>
 #import <MediaLibrary/MLMediaSource.h>

```