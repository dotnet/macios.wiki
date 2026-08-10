#PDFKit.framework

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h
--- /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2026-07-11 04:24:06
+++ /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2026-08-04 05:43:41
@@ -52,7 +52,6 @@
 #define PDFKitPlatformImage                                     NSImage
 #define PDFKitPlatformImageView                                 NSImageView
 #define PDFKitPlatformEvent                                     NSEvent
-#define PDFKitPlatformTouch                                     NSTouch
 #define PDFKitPlatformFont                                      NSFont
 #define PDFKitPlatformColor                                     NSColor
 #define PDFKitPlatformControl                                   NSControl
@@ -61,17 +60,11 @@
 #define PDFKitPlatformTextViewDelegate                          NSTextViewDelegate
 #define PDFKitPlatformChoiceWidgetComboBoxView                  NSPopUpButton
 #define PDFKitPlatformChoiceWidgetListView                      NSTableView
-#define PDFKitPlatformTableView                                 NSTableView
-#define PDFKitPlatformComboBox                                  NSComboBox
 #define PDFKitPlatformButton                                    NSButton
 #define PDFKitPlatformButtonCell                                NSButtonCell
 #define PDFKitPlatformAccessibilityElement                      NSAccessibilityElement
 #define PDFKitResponder                                         NSResponder
 #define PDFKitPlatformTextContentType                           NSTextContentType
-#define PDFKitPlatformGestureRecognizer                         NSGestureRecognizer
-#define PDFKitPlatformTapGestureRecognizer                      NSClickGestureRecognizer
-#define PDFKitPlatformLongPressGestureRecognizer                NSPressGestureRecognizer
-#define PDFKitPlatformPanGestureRecognizer                      NSPanGestureRecognizer
 
 // Geometry types
 #define PDFPoint                                                NSPoint
@@ -89,11 +82,6 @@
 // Font Weights
 #define PDFKitPlatformFontWeightRegular                         NSFontWeightRegular
 
-// UserInterfaceLayoutDirection
-#define PDFKitPlatformUserInterfaceLayoutDirection              NSUserInterfaceLayoutDirection
-#define PDFKitPlatformUserInterfaceLayoutDirectionLeftToRight   NSUserInterfaceLayoutDirectionLeftToRight
-#define PDFKitPlatformUserInterfaceLayoutDirectionRightToLeft   NSUserInterfaceLayoutDirectionRightToLeft
-
 #elif (TARGET_OS_SIMULATOR || TARGET_OS_IPHONE || TARGET_OS_MACCATALYST)
 
 // iOS Headers
@@ -116,7 +104,6 @@
 #define PDFKitPlatformImage                                     UIImage
 #define PDFKitPlatformImageView                                 UIImageView
 #define PDFKitPlatformEvent                                     UIEvent
-#define PDFKitPlatformTouch                                     UITouch
 #define PDFKitPlatformFont                                      UIFont
 #define PDFKitPlatformColor                                     UIColor
 #define PDFKitPlatformControl                                   UIControl
@@ -125,17 +112,11 @@
 #define PDFKitPlatformTextViewDelegate                          UITextViewDelegate
 #define PDFKitPlatformChoiceWidgetComboBoxView                  UIPickerView
 #define PDFKitPlatformChoiceWidgetListView                      UITableView
-#define PDFKitPlatformTableView                                 UITableView
-#define PDFKitPlatformComboBox                                  UIPickerView
 #define PDFKitPlatformButton                                    UIButton
 #define PDFKitPlatformButtonCell                                UICollectionViewCell
 #define PDFKitPlatformAccessibilityElement                      UIAccessibilityElement
 #define PDFKitResponder                                         UIResponder
 #define PDFKitPlatformTextContentType                           UITextContentType
-#define PDFKitPlatformGestureRecognizer                         UIGestureRecognizer
-#define PDFKitPlatformTapGestureRecognizer                      UITapGestureRecognizer
-#define PDFKitPlatformLongPressGestureRecognizer                UILongPressGestureRecognizer
-#define PDFKitPlatformPanGestureRecognizer                      UIPanGestureRecognizer
 
 // Geometry types
 #define PDFPoint                                                CGPoint
@@ -152,11 +133,6 @@
 
 // Font Weights
 #define PDFKitPlatformFontWeightRegular                         UIFontWeightRegular
-
-// UserInterfaceLayoutDirection
-#define PDFKitPlatformUserInterfaceLayoutDirection              UIUserInterfaceLayoutDirection
-#define PDFKitPlatformUserInterfaceLayoutDirectionLeftToRight   UIUserInterfaceLayoutDirectionLeftToRight
-#define PDFKitPlatformUserInterfaceLayoutDirectionRightToLeft   UIUserInterfaceLayoutDirectionRightToLeft
 
 #else
 

```