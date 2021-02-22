#CarPlay.framework
## https://github.com/xamarin/xamarin-macios/pull/10688

``` diff
diff -ruN /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h
--- /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2021-01-28 15:13:47.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2021-02-15 03:57:27.000000000 -0500
@@ -130,7 +130,7 @@
 /**
  Update the detail text in this list item, reloading this item in the table if needed.
  */
-- (void)setDetailText:(NSString *)detailText API_AVAILABLE(ios(14.0));
+- (void)setDetailText:(nullable NSString *)detailText API_AVAILABLE(ios(14.0));
 
 /**
  Update the image in this list item, reloading this item in the table if needed.
@@ -142,7 +142,7 @@
 
  UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  */
-- (void)setImage:(UIImage *)image API_AVAILABLE(ios(14.0));
+- (void)setImage:(nullable UIImage *)image API_AVAILABLE(ios(14.0));
 
 /**
  Update the accessory image in this list item, reloading this item in the table if needed.
@@ -154,7 +154,7 @@
 
  UIImageAsset is used to combine multiple UIImages with different trait collections into a single UIImage.
  */
-- (void)setAccessoryImage:(UIImage *)accessoryImage API_AVAILABLE(ios(14.0));
+- (void)setAccessoryImage:(nullable UIImage *)accessoryImage API_AVAILABLE(ios(14.0));
 
 /**
  Assign a new text label to this list item, automatically reloading this item in its list template.

```