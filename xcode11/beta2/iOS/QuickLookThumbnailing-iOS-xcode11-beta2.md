# QuickLookThumbnailing.framework
https://github.com/xamarin/xamarin-macios/pull/6789

``` diff
diff -ruN /tmp/59035-583/QuickLookThumbnailing.framework/Headers/QLThumbnailErrors.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailErrors.h
--- /tmp/59035-583/QuickLookThumbnailing.framework/Headers/QLThumbnailErrors.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailErrors.h	2019-06-14 04:57:01.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  QLThumbnailErrors.h
+//  Quick Look Thumbnailing
+//
+//  Copyright (c) 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <QuickLookThumbnailing/QLThumbnailingBase.h>
+
+QLT_EXPORT extern NSErrorDomain const QLThumbnailErrorDomain API_AVAILABLE(macos(10.15), ios(13.0));
+
+typedef NS_ERROR_ENUM(QLThumbnailErrorDomain, QLThumbnailError) {
+    QLThumbnailErrorGenerationFailed,
+    QLThumbnailErrorSavingToURLFailed,
+    QLThumbnailErrorNoCachedThumbnail,
+    QLThumbnailErrorNoCloudThumbnail,
+    QLThumbnailErrorRequestInvalid,
+    QLThumbnailErrorRequestCancelled,
+} API_AVAILABLE(macos(10.15), ios(13.0));
diff -ruN /tmp/59035-583/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerator.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerator.h
--- /tmp/59035-583/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerator.h	2019-06-17 14:06:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerator.h	2019-06-14 04:57:01.000000000 -0400
@@ -59,7 +59,7 @@
 - (void)saveBestRepresentationForRequest:(QLThumbnailGenerationRequest *)request
                              toFileAtURL:(NSURL*)fileURL
                          withContentType:(NSString*)contentType
-                       completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(saveBestRepresentation(for:toFileAt:contentType:completion:));
+                       completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(saveBestRepresentation(for:to:contentType:completion:));
 
 @end
 
diff -ruN /tmp/59035-583/QuickLookThumbnailing.framework/Headers/QLThumbnailGeneratorErrors.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGeneratorErrors.h
--- /tmp/59035-583/QuickLookThumbnailing.framework/Headers/QLThumbnailGeneratorErrors.h	2019-06-17 14:06:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGeneratorErrors.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,20 +0,0 @@
-//
-//  QLThumbnailGeneratorErrors.h
-//  Quick Look Thumbnailing
-//
-//  Copyright (c) 2019 Apple. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <QuickLookThumbnailing/QLThumbnailingBase.h>
-
-QLT_EXPORT extern NSErrorDomain const QLThumbnailGeneratorErrorDomain NS_SWIFT_NAME(QLThumbnailGenerator.ErrorDomain) API_AVAILABLE(macos(10.15), ios(13.0));
-
-typedef NS_ERROR_ENUM(QLThumbnailGeneratorErrorDomain, QLThumbnailGeneratorError) {
-    QLThumbnailGeneratorErrorGenerationFailed,
-    QLThumbnailGeneratorErrorSavingToURLFailed,
-    QLThumbnailGeneratorErrorNoCachedThumbnail,
-    QLThumbnailGeneratorErrorNoCloudThumbnail,
-    QLThumbnailGeneratorErrorRequestInvalid,
-    QLThumbnailGeneratorErrorRequestCancelled,
-} NS_SWIFT_NAME(QLThumbnailGenerator.Error) API_AVAILABLE(macos(10.15), ios(13.0));

```