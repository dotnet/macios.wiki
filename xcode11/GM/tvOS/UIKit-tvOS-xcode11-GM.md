#UIKit.framework

``` diff
diff -ruN /tmp/9692-22193/UIKit.framework/Headers/UIFontDescriptor.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h
--- /tmp/9692-22193/UIKit.framework/Headers/UIFontDescriptor.h	2019-09-10 16:33:48.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2019-08-30 02:50:18.000000000 -0400
@@ -69,7 +69,7 @@
 // Core attribute access
 @property(nonatomic, readonly) NSString *postscriptName;
 @property(nonatomic, readonly) CGFloat   pointSize;
-@property(nonatomic, readonly) CGAffineTransform matrix;
+@property(nonatomic, readonly) CGAffineTransform matrix API_UNAVAILABLE(macCatalyst);
 @property(nonatomic, readonly) UIFontDescriptorSymbolicTraits symbolicTraits;
 
 - (nullable id)objectForKey:(UIFontDescriptorAttributeName)anAttribute;
@@ -94,7 +94,7 @@
 
 - (UIFontDescriptor *)fontDescriptorByAddingAttributes:(NSDictionary<UIFontDescriptorAttributeName, id> *)attributes; // the new attributes take precedence over the existing ones in the receiver
 - (UIFontDescriptor *)fontDescriptorWithSize:(CGFloat)newPointSize;
-- (UIFontDescriptor *)fontDescriptorWithMatrix:(CGAffineTransform)matrix;
+- (UIFontDescriptor *)fontDescriptorWithMatrix:(CGAffineTransform)matrix API_UNAVAILABLE(macCatalyst);
 - (UIFontDescriptor *)fontDescriptorWithFace:(NSString *)newFace;
 - (UIFontDescriptor *)fontDescriptorWithFamily:(NSString *)newFamily;
 
diff -ruN /tmp/9692-22193/UIKit.framework/Headers/UIImage.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /tmp/9692-22193/UIKit.framework/Headers/UIImage.h	2019-09-10 16:33:46.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2019-08-19 23:50:55.000000000 -0400
@@ -46,8 +46,13 @@
  is visually indistinguishable from UIImageResizingModeStretch.
  */
 typedef NS_ENUM(NSInteger, UIImageResizingMode) {
-    UIImageResizingModeTile,
-    UIImageResizingModeStretch,
+#if TARGET_ABI_USES_IOS_VALUES
+    UIImageResizingModeTile = 0,
+    UIImageResizingModeStretch = 1,
+#else /* TARGET_ABI_USES_IOS_VALUES */
+    UIImageResizingModeStretch = 0,
+    UIImageResizingModeTile = 1,
+#endif /* TARGET_ABI_USES_IOS_VALUES */
 };
 
 /* Images are created with UIImageRenderingModeAutomatic by default. An image with this mode is interpreted as a template image or an original image based on the context in which it is rendered. For example, navigation bars, tab bars, toolbars, and segmented controls automatically treat their foreground images as templates, while image views and web views treat their images as originals. You can use UIImageRenderingModeAlwaysTemplate to force your image to always be rendered as a template or UIImageRenderingModeAlwaysOriginal to force your image to always be rendered as an original.
 /// Replace..., Transliterate Chinese menu

```