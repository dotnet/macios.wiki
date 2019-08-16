# QuickLookThumbnailing.framework
https://github.com/xamarin/xamarin-macios/pull/6789

``` diff
diff -ruN /tmp/62023-8627/QuickLookThumbnailing.framework/Headers/QLThumbnailErrors.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailErrors.h
--- /tmp/62023-8627/QuickLookThumbnailing.framework/Headers/QLThumbnailErrors.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailErrors.h	2019-06-08 18:15:06.000000000 -0400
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
diff -ruN /tmp/62023-8627/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerator.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerator.h
--- /tmp/62023-8627/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerator.h	2019-06-17 14:07:22.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGenerator.h	2019-06-08 18:15:06.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <QuickLookThumbnailing/QLThumbnailGenerationRequest.h>
-#import <QuickLookThumbnailing/QLThumbnailGeneratorErrors.h>
+#import <QuickLookThumbnailing/QLThumbnailErrors.h>
 #import <QuickLookThumbnailing/QLThumbnailRepresentation.h>
 #import <QuickLookThumbnailing/QLThumbnailingBase.h>
 
@@ -23,7 +23,7 @@
  Always called when the thumbnail generation is over.
  The thumbnail passed to this handler is the most representative version of the thumbnail that was successfully generated (if any).
  If set, the error contains information about the issue that occurred while trying to generate the thumbnail.
- QLThumbnailGenerator error codes can be found in <QuickLookThumbnailing/QLThumbnailGeneratorErrors.h>.
+ QLThumbnail error codes can be found in <QuickLookThumbnailing/QLThumbnailErrors.h>.
  */
 - (void)generateBestRepresentationForRequest:(QLThumbnailGenerationRequest *)request
                            completionHandler:(void (^)(QLThumbnailRepresentation * _Nullable thumbnail, NSError * _Nullable error))completionHandler NS_SWIFT_NAME(generateBestRepresentation(for:completion:));
@@ -35,7 +35,7 @@
  If a requested more representative version was successfully generated before a less representative one, this handler will be called only for the more representative version, skipping the less representative one.
  This handler is guaranteed to be called at least once, for the requested most representative version, whether a representation could be successfully generated or not.
  If set, the error contains information about the issue that occurred while trying to generate the representation of the given type.
- QLThumbnailGenerator error codes can be found in <QuickLookThumbnailing/QLThumbnailGeneratorErrors.h>.
+ QLThumbnail error codes can be found in <QuickLookThumbnailing/QLThumbnailErrors.h>.
  */
 - (void)generateRepresentationsForRequest:(QLThumbnailGenerationRequest *)request
                             updateHandler:(void (^ _Nullable)(QLThumbnailRepresentation * _Nullable thumbnail, QLThumbnailRepresentationType type, NSError * _Nullable error))updateHandler
@@ -59,7 +59,7 @@
 - (void)saveBestRepresentationForRequest:(QLThumbnailGenerationRequest *)request
                              toFileAtURL:(NSURL*)fileURL
                          withContentType:(NSString*)contentType
-                       completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(saveBestRepresentation(for:toFileAt:contentType:completion:));
+                       completionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_SWIFT_NAME(saveBestRepresentation(for:to:contentType:completion:));
 
 @end
 
diff -ruN /tmp/62023-8627/QuickLookThumbnailing.framework/Headers/QLThumbnailGeneratorErrors.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGeneratorErrors.h
--- /tmp/62023-8627/QuickLookThumbnailing.framework/Headers/QLThumbnailGeneratorErrors.h	2019-06-17 14:07:22.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QLThumbnailGeneratorErrors.h	1969-12-31 19:00:00.000000000 -0500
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
diff -ruN /tmp/62023-8627/QuickLookThumbnailing.framework/Headers/QuickLookThumbnailing.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QuickLookThumbnailing.h
--- /tmp/62023-8627/QuickLookThumbnailing.framework/Headers/QuickLookThumbnailing.h	2019-06-17 14:07:22.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookThumbnailing.framework/Headers/QuickLookThumbnailing.h	2019-06-08 18:15:06.000000000 -0400
@@ -12,5 +12,5 @@
 #import <QuickLookThumbnailing/QLThumbnailReply.h>
 #import <QuickLookThumbnailing/QLThumbnailRequest.h>
 #import <QuickLookThumbnailing/QLThumbnailGenerationRequest.h>
-#import <QuickLookThumbnailing/QLThumbnailGeneratorErrors.h>
+#import <QuickLookThumbnailing/QLThumbnailErrors.h>
 #import <QuickLookThumbnailing/QLThumbnailGenerator.h>

```