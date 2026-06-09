#PDFKit.framework

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationText.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationText.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationText.h	2026-04-19 01:22:31
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationText.h	2026-05-21 13:16:07
@@ -12,14 +12,9 @@
 
 #import <PDFKit/PDFAnnotationUtilities.h>
 
-@class PDFAnnotationTextPrivateVars;
 
 PDFKIT_CLASS_DEPRECATED(10_4, 10_12, NA, NA)
 @interface PDFAnnotationText : PDFAnnotation <NSCopying, NSCoding>
-{
-@private
-    PDFAnnotationTextPrivateVars *_private2;
-}
 
 // The type of icon displayed in the PDF. Supported icons: "Comment", "Key", "Note", "Help", "NewParagraph", "Paragraph" and "Insert".
 - (PDFTextAnnotationIconType) iconType;
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2026-04-19 01:22:31
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2026-05-21 11:34:55
@@ -52,6 +52,7 @@
 #define PDFKitPlatformImage                                     NSImage
 #define PDFKitPlatformImageView                                 NSImageView
 #define PDFKitPlatformEvent                                     NSEvent
+#define PDFKitPlatformTouch                                     NSTouch
 #define PDFKitPlatformFont                                      NSFont
 #define PDFKitPlatformColor                                     NSColor
 #define PDFKitPlatformControl                                   NSControl
@@ -60,11 +61,17 @@
 #define PDFKitPlatformTextViewDelegate                          NSTextViewDelegate
 #define PDFKitPlatformChoiceWidgetComboBoxView                  NSPopUpButton
 #define PDFKitPlatformChoiceWidgetListView                      NSTableView
+#define PDFKitPlatformTableView                                 NSTableView
+#define PDFKitPlatformComboBox                                  NSComboBox
 #define PDFKitPlatformButton                                    NSButton
 #define PDFKitPlatformButtonCell                                NSButtonCell
 #define PDFKitPlatformAccessibilityElement                      NSAccessibilityElement
 #define PDFKitResponder                                         NSResponder
 #define PDFKitPlatformTextContentType                           NSTextContentType
+#define PDFKitPlatformGestureRecognizer                         NSGestureRecognizer
+#define PDFKitPlatformTapGestureRecognizer                      NSClickGestureRecognizer
+#define PDFKitPlatformLongPressGestureRecognizer                NSPressGestureRecognizer
+#define PDFKitPlatformPanGestureRecognizer                      NSPanGestureRecognizer
 
 // Geometry types
 #define PDFPoint                                                NSPoint
@@ -82,6 +89,11 @@
 // Font Weights
 #define PDFKitPlatformFontWeightRegular                         NSFontWeightRegular
 
+// UserInterfaceLayoutDirection
+#define PDFKitPlatformUserInterfaceLayoutDirection              NSUserInterfaceLayoutDirection
+#define PDFKitPlatformUserInterfaceLayoutDirectionLeftToRight   NSUserInterfaceLayoutDirectionLeftToRight
+#define PDFKitPlatformUserInterfaceLayoutDirectionRightToLeft   NSUserInterfaceLayoutDirectionRightToLeft
+
 #elif (TARGET_OS_SIMULATOR || TARGET_OS_IPHONE || TARGET_OS_MACCATALYST)
 
 // iOS Headers
@@ -104,6 +116,7 @@
 #define PDFKitPlatformImage                                     UIImage
 #define PDFKitPlatformImageView                                 UIImageView
 #define PDFKitPlatformEvent                                     UIEvent
+#define PDFKitPlatformTouch                                     UITouch
 #define PDFKitPlatformFont                                      UIFont
 #define PDFKitPlatformColor                                     UIColor
 #define PDFKitPlatformControl                                   UIControl
@@ -112,11 +125,17 @@
 #define PDFKitPlatformTextViewDelegate                          UITextViewDelegate
 #define PDFKitPlatformChoiceWidgetComboBoxView                  UIPickerView
 #define PDFKitPlatformChoiceWidgetListView                      UITableView
+#define PDFKitPlatformTableView                                 UITableView
+#define PDFKitPlatformComboBox                                  UIPickerView
 #define PDFKitPlatformButton                                    UIButton
 #define PDFKitPlatformButtonCell                                UICollectionViewCell
 #define PDFKitPlatformAccessibilityElement                      UIAccessibilityElement
 #define PDFKitResponder                                         UIResponder
 #define PDFKitPlatformTextContentType                           UITextContentType
+#define PDFKitPlatformGestureRecognizer                         UIGestureRecognizer
+#define PDFKitPlatformTapGestureRecognizer                      UITapGestureRecognizer
+#define PDFKitPlatformLongPressGestureRecognizer                UILongPressGestureRecognizer
+#define PDFKitPlatformPanGestureRecognizer                      UIPanGestureRecognizer
 
 // Geometry types
 #define PDFPoint                                                CGPoint
@@ -133,6 +152,11 @@
 
 // Font Weights
 #define PDFKitPlatformFontWeightRegular                         UIFontWeightRegular
+
+// UserInterfaceLayoutDirection
+#define PDFKitPlatformUserInterfaceLayoutDirection              UIUserInterfaceLayoutDirection
+#define PDFKitPlatformUserInterfaceLayoutDirectionLeftToRight   UIUserInterfaceLayoutDirectionLeftToRight
+#define PDFKitPlatformUserInterfaceLayoutDirectionRightToLeft   UIUserInterfaceLayoutDirectionRightToLeft
 
 #else
 

```