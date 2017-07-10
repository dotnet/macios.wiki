#QuickLook.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLPreviewingController.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLPreviewingController.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLPreviewingController.h	2017-06-12 18:54:40.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLPreviewingController.h	2017-06-29 04:02:17.000000000 -0400
@@ -11,8 +11,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef void(^QLPreviewItemLoadingBlock)(NSError * _Nullable error);
-
 /**
  The controller that implements the QLPreviewingController protocol must at least implement one of the two following methods:
  -[QLPreviewingController preparePreviewOfSearchableItemWithIdentifier:queryString:completionHandler:], to generate previews for Spotlight searchable items.
@@ -45,7 +43,7 @@
  This method will be called only once. It will be called in the main thread before presenting the view controller.
  Heavy work potentially blocking the main thread should be avoided in this method.
  
- @param URL The URL of the file the user is about to preview.
+ @param url The URL of the file the user is about to preview.
  @param handler The completion handler should be called whenever the view is ready to be displayed. A loading spinner will be shown until the handler is called.
  It can be called asynchronously after the method has returned.
  */

```