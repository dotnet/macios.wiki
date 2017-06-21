#QuickLook.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLPreviewingController.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLPreviewingController.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLPreviewingController.h	2017-05-25 00:26:34.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLPreviewingController.h	2017-06-12 18:54:40.000000000 -0400
@@ -35,7 +35,7 @@
  @param handler The completion handler should be called whenever the view is ready to be displayed. A loading spinner will be shown until the handler is called.
  It can be called asynchronously after the method has returned.
  */
-- (void)preparePreviewOfSearchableItemWithIdentifier:(NSString *)identifier queryString:(NSString * _Nullable)queryString completionHandler:(QLPreviewItemLoadingBlock)handler NS_SWIFT_NAME(preparePreviewOfSearchableItem(identifier:queryString:completionHandler:));
+- (void)preparePreviewOfSearchableItemWithIdentifier:(NSString *)identifier queryString:(NSString * _Nullable)queryString completionHandler:(void (^)(NSError * _Nullable))handler NS_SWIFT_NAME(preparePreviewOfSearchableItem(identifier:queryString:completionHandler:));
 
 /**
  @abstract
@@ -49,7 +49,7 @@
  @param handler The completion handler should be called whenever the view is ready to be displayed. A loading spinner will be shown until the handler is called.
  It can be called asynchronously after the method has returned.
  */
-- (void)preparePreviewOfFileAtURL:(NSURL *)URL completionHandler:(QLPreviewItemLoadingBlock)handler NS_SWIFT_NAME(preparePreviewOfFile(at:completionHandler:));
+- (void)preparePreviewOfFileAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable))handler NS_SWIFT_NAME(preparePreviewOfFile(at:completionHandler:));
 
 @end
 

```