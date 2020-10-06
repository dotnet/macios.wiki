#AppKit.framework
https://github.com/xamarin/xamarin-macios/pull/9789

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2020-08-13 13:17:33.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2020-09-14 12:39:44.000000000 -0400
@@ -65,6 +65,9 @@
 /* Returns current default monospaced font for system UI. Clients of this API should be aware that the monospaced system font has a similar coverage of default system UI font, which includes Latin and common symbols used for displaying text like source code. For the characters it does not cover, the subtituted fonts are usually not the same width as the monospaced system font, they can be wider, narrower, or variable. To ensure fixed advances in text layout, clients can consider using string attributes like NSFontFixedAdvanceAttribute. */
 + (NSFont *)monospacedSystemFontOfSize:(CGFloat)fontSize weight:(NSFontWeight)weight API_AVAILABLE(macos(10.15));
 
+// Use instead of -[NSFontManager convertFont:toSize:].
+- (NSFont *)fontWithSize:(CGFloat)fontSize API_AVAILABLE(macos(10.15));
+
 /* UI font size settings
 */
 @property (class, readonly) CGFloat systemFontSize; // size of the standard System font.
@@ -174,9 +177,6 @@
 @property (readonly, copy) NSFont *screenFont;
 - (NSFont *)screenFontWithRenderingMode:(NSFontRenderingMode)renderingMode;
 @property (readonly) NSFontRenderingMode renderingMode;
-
-// Use instead of -[NSFontManager convertFont:toSize:].
-- (NSFont *)fontWithSize:(CGFloat)fontSize;
 @end
 
 @interface NSFont (NSFont_TextStyles)
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h	2020-08-13 13:17:36.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableView.h	2020-09-14 12:39:48.000000000 -0400
@@ -77,12 +77,18 @@
 typedef NS_ENUM(NSInteger, NSTableViewStyle) {
     // Automatically infers the effectiveStyle from the table view hierarchy.
     NSTableViewStyleAutomatic,
-    // The classic edge-to-edge style, i.e., how NSTableViewSelectionHighlightStyleRegular used to look like until 10.15
+    // Edge-to-edge style with standard content padding at the ends of each row. This content padding is constant and independent of intercellSpacing.
     NSTableViewStyleFullWidth,
     // Inset style with rounded corners selection
     NSTableViewStyleInset,
-    // The same style as NSTableViewSelectionHighlightStyleSourceList. Prefer this one as NSTableViewSelectionHighlightStyleSourceList is to be deprecated.
-    NSTableViewStyleSourceList
+    /* The source list style of NSTableView. Setting this style will have the side effect of setting the background color to "source list".
+     Additionally in NSOutlineView, the following properties may change to get the standard "source list" look: indentationPerLevel, rowHeight and intercellSpacing. After setting the style it is possible to change any of the other properties as required.
+     In 10.11, if the background color has been changed from the "source list" background color to something else, the table will no longer draw the selection as a source list blur style, and instead will draw a normal selection highlight.
+     This replaces NSTableViewSelectionHighlightStyleSourceList which is to be deprecated.
+     */
+    NSTableViewStyleSourceList,
+    // A plain style. No insets, padding or any other kind of decoration applied to the row or its background. The cells are equally spaced in the row using intercellSpacing.width.
+    NSTableViewStylePlain
 } API_AVAILABLE(macos(11.0));
 
 typedef NS_ENUM(NSInteger, NSTableViewSelectionHighlightStyle) {
@@ -94,8 +100,7 @@
      */
     NSTableViewSelectionHighlightStyleRegular = 0,
     
-    /* The source list style of NSTableView. On 10.10 and higher, a blur selection is used to highlight rows. Prior to that, a light blue gradient was used. Note: Cells that have a drawsBackground property should have it set to NO. Otherwise, they will draw over the highlighting that NSTableView does. Setting this style will have the side effect of setting the background color to the "source list" background color. Additionally in NSOutlineView, the following properties are changed to get the standard "source list" look: indentationPerLevel, rowHeight and intercellSpacing. After calling setSelectionHighlightStyle: one can change any of the other properties as required. In 10.11, if the background color has been changed from the "source list" background color to something else, the table will no longer draw the selection as a source list blur style, and instead will do a normal blue highlight.
-     */
+    // To be deprecated. See NSTableViewStyleSourceList.
     NSTableViewSelectionHighlightStyleSourceList API_DEPRECATED("Set the NSTableView.style property to NSTableViewStyleSourceList instead.", macos(10.5, API_TO_BE_DEPRECATED)) = 1,
 };
 

```