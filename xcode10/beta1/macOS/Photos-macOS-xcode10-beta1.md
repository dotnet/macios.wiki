#Photos.framework
https://github.com/xamarin/xamarin-macios/pull/4371

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2018-02-26 22:11:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Photos.framework/Headers/PHImageManager.h	2018-05-22 20:30:30.000000000 -0700
@@ -61,7 +61,7 @@
 extern NSString *const PHImageResultIsDegradedKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): result  is a degraded image (only with async requests), meaning other images will be sent unless the request is cancelled in the meanwhile (note that the other request may fail if, for example, data is not available locally and networkAccessAllowed was not specified)
 extern NSString *const PHImageResultRequestIDKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): Request ID of the request for this result
 extern NSString *const PHImageCancelledKey NS_AVAILABLE(10_13, 8_0); // key (NSNumber): result is not available because the request was cancelled
-extern NSString *const PHImageErrorKey NS_AVAILABLE(10_13, 8_0); // key (NSError): NSFileManager or iCloud Photo Library errors
+extern NSString *const PHImageErrorKey NS_AVAILABLE(10_13, 8_0); // key (NSError): NSFileManager or iCloud Photos errors
 
 
 NS_CLASS_AVAILABLE(10_13, 8_0) @interface PHImageManager : NSObject
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h	2018-02-26 22:11:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProject.h	2018-05-22 20:30:30.000000000 -0700
@@ -14,6 +14,12 @@
 
 @property (nonatomic, readonly) NSData *projectExtensionData;
 
+/**
+ Property to determine if a project preview was previously set.
+ Use -[PHProjectChangeRequest setProjectPreviewImage:] to set a project preview.
+ */
+@property (nonatomic, readonly) BOOL hasProjectPreview API_AVAILABLE(macos(10.14));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h	2018-02-26 22:11:59.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Photos.framework/Headers/PHProjectChangeRequest.h	2018-05-22 20:30:30.000000000 -0700
@@ -5,9 +5,11 @@
 //  Copyright © 2017 Apple, Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
+
 @class PHProject;
 @class PHAsset;
-
+@class NSImage;
 NS_ASSUME_NONNULL_BEGIN
 
 NS_CLASS_AVAILABLE(10_13, NA)
@@ -25,8 +27,22 @@
  */
 @property (nonatomic, copy, readwrite) NSData *projectExtensionData;
 
-- (void)setKeyAsset:(PHAsset * _Nullable)keyAsset;
+/**
+ Sets the key asset representing the project.
+ Deprecated in macOS 10.14, please use -[PHProjectChangeRequest setProjectPreviewImage:] to provide a rendered preview instead.
+ */
+- (void)setKeyAsset:(PHAsset * _Nullable)keyAsset API_DEPRECATED_WITH_REPLACEMENT("-setProjectPreviewImage:", macos(10.13, 10.14));
 
+/**
+ Use this method to update the project preview visible in Photos.
+ Extensions are expected to set a project preview:
+    - In or after -[id<PHProjectExtensionController> beginProjectWithExtensionContext:projectInfo:].
+    - In or after -[id<PHProjectExtensionController> resumeProjectWithExtensionContext:projectInfo:]
+      if -[PHProject hasProjectPreview] returns NO.
+    - Whenever the project changes in a way that a new preview is needed.
+ @param previewImage A rendered project preview, expected dimensions are 1024x1024.
+ */
+- (void)setProjectPreviewImage:(NSImage *)previewImage API_AVAILABLE(macos(10.14));
 @end
 
 NS_ASSUME_NONNULL_END

```