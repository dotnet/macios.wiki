#PencilKit.framework

``` diff
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h	2019-09-03 21:27:47.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h	2019-09-19 11:07:01.000000000 -0400
@@ -63,6 +63,15 @@
 #if TARGET_OS_IPHONE
 @property (nonatomic, readonly) UIColor *color;
 
+/// Converts a color from one user interface style to another.
+///
+/// A dark color in a light user interface style is converted to a lighter color in a
+/// dark user interface style. This conversion is not guaranteed to roundtrip losslessly, or to
+/// be consistent between different OS versions.
+///
+/// @param color The color to convert
+/// @param fromUserInterfaceStyle The user interface style to convert the color from.
+/// @param toUserInterfaceStyle The user interface style to convert the color to.
 + (UIColor *)convertColor:(UIColor *)color fromUserInterfaceStyle:(UIUserInterfaceStyle)fromUserInterfaceStyle to:(UIUserInterfaceStyle)toUserInterfaceStyle;
 #else
 @property (nonatomic, readonly) NSColor *color;

```