#QuickLookUI.framework
https://github.com/xamarin/xamarin-macios/pull/4264

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuickLookUI.framework/Headers/QLPreviewingController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuickLookUI.framework/Headers/QLPreviewingController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuickLookUI.framework/Headers/QLPreviewingController.h	2018-03-05 21:19:16.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuickLookUI.framework/Headers/QLPreviewingController.h	2018-05-25 21:05:34.000000000 -0700
@@ -11,11 +11,17 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef void(^QLPreviewItemLoadingBlock)(NSError * _Nullable error);
-
+typedef void(^QLPreviewItemLoadingBlock)(NSError * _Nullable error) API_DEPRECATED("Use void (^)(NSError * _Nullable) instead", macos(10.13,10.14)) API_UNAVAILABLE(ios, watchos, tvos);
 
+/**
+ The controller that implements the QLPreviewingController protocol must at least implement one of the two following methods:
+ -[QLPreviewingController preparePreviewOfSearchableItemWithIdentifier:queryString:completionHandler:], to generate previews for Spotlight searchable items.
+ -[QLPreviewingController preparePreviewOfFileAtURL:completionHandler:], to generate previews for file URLs.
+ */
 QL_EXPORT @protocol QLPreviewingController <NSObject>
 
+@optional
+
 /**
  @abstract
  Use this method to prepare the content of the view controller with the data that the searchable item represents.
@@ -25,10 +31,12 @@
  Heavy work potentially blocking the main thread should be avoided in this method.
  
  @param identifier The identifier of the CSSearchableItem the user interacted with in Spotlight.
+ @param queryString The query string the user entered in Spotlight before interacting with the CSSearchableItem.
  @param handler The completion handler should be called whenever the view is ready to be displayed. A loading spinner will be shown until the handler is called.
  It can be called asynchronously after the method has returned.
  */
-- (void)preparePreviewOfSearchableItemWithIdentifier:(NSString*)identifier queryString:(NSString *)queryString completionHandler:(QLPreviewItemLoadingBlock)handler;
+- (void)preparePreviewOfSearchableItemWithIdentifier:(NSString *)identifier queryString:(NSString * _Nullable)queryString completionHandler:(void (^)(NSError * _Nullable))handler NS_SWIFT_NAME(preparePreviewOfSearchableItem(identifier:queryString:completionHandler:));
+
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuickLookUI.framework/Headers/QuickLookUI.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuickLookUI.framework/Headers/QuickLookUI.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuickLookUI.framework/Headers/QuickLookUI.apinotes	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/QuickLookUI.framework/Headers/QuickLookUI.apinotes	2018-05-25 21:01:06.000000000 -0700
@@ -0,0 +1,13 @@
+---
+Name: QuickLookUI
+SwiftVersions:
+- Version: 4
+  Protocols:
+  - Name: QLPreviewingController
+    Methods:
+    - Selector: 'preparePreviewOfSearchableItemWithIdentifier:queryString:completionHandler:'
+      MethodKind: Instance
+      SwiftName: 'preparePreviewOfSearchableItem(withIdentifier:queryString:completionHandler:)'
+      Parameters:
+      - Position: 1
+        Nullability: N

```