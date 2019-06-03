#QuickLook.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnail.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnail.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnail.h	2018-08-20 23:07:10.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnail.h	2019-05-22 05:17:02.000000000 -0400
@@ -24,7 +24,7 @@
 
 typedef struct CF_BRIDGED_TYPE(id) __QLThumbnail *QLThumbnailRef;
 
-QL_EXPORT CFTypeID QLThumbnailGetTypeID();
+QL_EXPORT CFTypeID QLThumbnailGetTypeID() API_DEPRECATED("Use QuickLookThumbnailing for thumbnails.", macos(10.6, API_TO_BE_DEPRECATED));
 
 /*
  @function QLThumbnailCreate
@@ -35,28 +35,28 @@
  @param options Optional hints for the thumbnail. (Only kQLThumbnailOptionScaleFactorKey is available for now)
  @result The thumbnail instance.
  */
-QL_EXPORT QLThumbnailRef QLThumbnailCreate(CFAllocatorRef allocator, CFURLRef url, CGSize maxThumbnailSize, CFDictionaryRef options) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+QL_EXPORT QLThumbnailRef QLThumbnailCreate(CFAllocatorRef allocator, CFURLRef url, CGSize maxThumbnailSize, CFDictionaryRef options) API_DEPRECATED("Use QLThumbnailGenerationRequest in QuickLookThumbnailing to generate thumbnails.", macos(10.6, API_TO_BE_DEPRECATED));
 
 /*
  @function QLThumbnailCopyDocumentURL
  @abstract Returns the URL of the document to thumbnail.
  @param thumbnail The thumbnail to compute.
  */
-QL_EXPORT CFURLRef QLThumbnailCopyDocumentURL(QLThumbnailRef thumbnail) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+QL_EXPORT CFURLRef QLThumbnailCopyDocumentURL(QLThumbnailRef thumbnail) API_DEPRECATED("Use QuickLookThumbnailing for thumbnails.", macos(10.6, API_TO_BE_DEPRECATED));
 
 /*
  @function QLThumbnailGetMaximumSize
  @abstract Returns the maximum size (in points) allowed for the thumbnail image.
  @param thumbnail The thumbnail to compute.
  */
-QL_EXPORT CGSize QLThumbnailGetMaximumSize(QLThumbnailRef thumbnail) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+QL_EXPORT CGSize QLThumbnailGetMaximumSize(QLThumbnailRef thumbnail) API_DEPRECATED("Use QLThumbnailGenerationRequest in QuickLookThumbnailing.", macos(10.6, API_TO_BE_DEPRECATED));
 
 /*
  @function QLThumbnailCopyOptions
  @abstract Returns the options for the thumbnail.
  @param thumbnail The thumbnail to compute.
  */
-QL_EXPORT CFDictionaryRef QLThumbnailCopyOptions(QLThumbnailRef thumbnail) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+QL_EXPORT CFDictionaryRef QLThumbnailCopyOptions(QLThumbnailRef thumbnail) API_DEPRECATED("Use QuickLookThumbnailing for thumbnails.", macos(10.6, API_TO_BE_DEPRECATED));
 
 #if __BLOCKS__ && MAC_OS_X_VERSION_10_6 <= MAC_OS_X_VERSION_MAX_ALLOWED
 /*
@@ -67,7 +67,7 @@
  @param completion The completion block called upon thumbnail completion.
  @discussion The completion block will always be called, even if the thumbnail computation has been cancelled.
  */
-QL_EXPORT void QLThumbnailDispatchAsync(QLThumbnailRef thumbnail, dispatch_queue_t queue, dispatch_block_t completion) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+QL_EXPORT void QLThumbnailDispatchAsync(QLThumbnailRef thumbnail, dispatch_queue_t queue, dispatch_block_t completion) API_DEPRECATED("Use QLThumbnailGenerator in QuickLookThumbnailing to generate thumbnails.", macos(10.6, API_TO_BE_DEPRECATED));
 #endif
 
 /*
@@ -78,7 +78,7 @@
  @discussion If called without a previous of QLThumbnailDispatchAsync(), the call will block until the thumbnail is computed.
              QLThumbnailCopyImage() should not be called during async dispatch (before the completion block has been called)
  */
-QL_EXPORT CGImageRef QLThumbnailCopyImage(QLThumbnailRef thumbnail) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+QL_EXPORT CGImageRef QLThumbnailCopyImage(QLThumbnailRef thumbnail) API_DEPRECATED("Use QuickLookThumbnailing for thumbnails.", macos(10.6, API_TO_BE_DEPRECATED));
 
 /*
  @function QLThumbnailGetContentRect
@@ -88,7 +88,7 @@
  @param thumbnail The thumbnail to compute.
  @result The content rect of the thumbnail expressed in pixel coordinates.
  */
-QL_EXPORT CGRect QLThumbnailGetContentRect(QLThumbnailRef thumbnail) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+QL_EXPORT CGRect QLThumbnailGetContentRect(QLThumbnailRef thumbnail) API_DEPRECATED("Use QuickLookThumbnailing for thumbnails.", macos(10.6, API_TO_BE_DEPRECATED));
 
 
 /*
@@ -98,14 +98,14 @@
  @discussion If used with QLThumbnailDispatchAsync() the completion callback will be called.
              If used in synchronous mode, QLThumbnailCopyImage() will return immediately NULL.
  */
-QL_EXPORT void QLThumbnailCancel(QLThumbnailRef thumbnail) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+QL_EXPORT void QLThumbnailCancel(QLThumbnailRef thumbnail) API_DEPRECATED("Use [QLThumbnailGenerator cancelRequest:] in QuickLookThumbnailing.", macos(10.6, API_TO_BE_DEPRECATED));
 
 /*
  @function QLThumbnailIsCancelled
  @abstract Returns wether the thumbnail computation has been cancelled.
  @param thumbnail The thumbnail to compute.
  */
-QL_EXPORT Boolean QLThumbnailIsCancelled(QLThumbnailRef thumbnail) AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER;
+QL_EXPORT Boolean QLThumbnailIsCancelled(QLThumbnailRef thumbnail) API_DEPRECATED("Use QuickLookThumbnailing for thumbnails.", macos(10.6, API_TO_BE_DEPRECATED));
 
 
 QL_EXTERN_C_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailImage.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailImage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailImage.h	2018-08-20 23:07:10.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailImage.h	2019-05-22 05:17:02.000000000 -0400
@@ -37,13 +37,13 @@
  *      @constant kQLThumbnailOptionIconModeKey
  *      @abstract If kCFBooleanTrue, QL will produce an icon (ie a thumbnail and all the icon decor, like shadows, curled corner, etc.).
  */
-QL_EXPORT const CFStringRef kQLThumbnailOptionIconModeKey;
+__attribute__((weak_import)) QL_EXPORT const CFStringRef kQLThumbnailOptionIconModeKey;
 
 /*!
  *      @constant kQLThumbnailOptionScaleFactorKey
  *      @abstract This is the user scale factor (as a CFNumber). If absent, default value is 1.0
  */
-QL_EXPORT const CFStringRef kQLThumbnailOptionScaleFactorKey;
+__attribute__((weak_import)) QL_EXPORT const CFStringRef kQLThumbnailOptionScaleFactorKey;
 
 QL_EXTERN_C_END
 

```