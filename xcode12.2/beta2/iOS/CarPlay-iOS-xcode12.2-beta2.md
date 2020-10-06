#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/9788

``` diff
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-09-13 14:53:44.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListImageRowItem.h	2020-09-24 04:14:39.000000000 -0400
@@ -83,7 +83,7 @@
 /**
  A block that is called when the user selects one of the images in this image row item.
  
- The user may also select the cell itself - for that event, specify a @c listItemHandler.
+ The user may also select the cell itself - for that event, specify a @c handler.
  */
 @property (nullable, nonatomic, copy) void (^listImageRowHandler) (CPListImageRowItem *item,          // The image row item that the user selected.
                                                                    NSInteger index,                   // The index of the image in the image row item that the user selected.
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2020-09-14 12:41:08.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2020-09-24 04:14:40.000000000 -0400
@@ -31,7 +31,7 @@
 /**
  The list template's delegate is informed of list selection events.
  */
-@property (nullable, nonatomic, weak) id<CPListTemplateDelegate> delegate API_DEPRECATED_WITH_REPLACEMENT("-[CPListItem listItemHandler]", ios(12.0, 14.0));
+@property (nullable, nonatomic, weak) id<CPListTemplateDelegate> delegate API_DEPRECATED_WITH_REPLACEMENT("-[CPListItem handler]", ios(12.0, 14.0));
 
 /**
  The maximum number of items, across all sections, that may appear in a @c CPListTemplate.
@@ -115,8 +115,8 @@
 
 @end
 
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-API_DEPRECATED_WITH_REPLACEMENT("-[CPListItem listItemHandler]", ios(12.0, 14.0))
+API_UNAVAILABLE(macos, watchos, tvos)
+API_DEPRECATED_WITH_REPLACEMENT("-[CPListItem handler]", ios(12.0, 14.0))
 @protocol CPListTemplateDelegate <NSObject>
 
 /**
@@ -131,7 +131,7 @@
  @param item The item selected by the user
  @param completionHandler A completion block you must call after you have updated your UI.
  */
-- (void)listTemplate:(CPListTemplate *)listTemplate didSelectListItem:(CPListItem *)item completionHandler:(void (^)(void))completionHandler;
+- (void)listTemplate:(CPListTemplate *)listTemplate didSelectListItem:(CPListItem *)item completionHandler:(void (^)(void))completionHandler API_DEPRECATED_WITH_REPLACEMENT("-[CPListItem handler]", ios(12.0, 14.0));
 
 @end
 

```