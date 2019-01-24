#PDFKit.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2018-08-17 20:13:07.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2019-01-14 00:57:00.000000000 -0500
@@ -59,12 +59,8 @@
 #define PDFKitPlatformColor                                     NSColor
 #define PDFKitPlatformControl                                   NSControl
 #define PDFKitPlatformTextField                                 NSTextField
-#define PDFKitPlatformTextFieldCell                             NSTextFieldCell
-#define PDFKitPlatformTextFieldDidBeginEditing                  NSControlTextDidBeginEditingNotification
-#define PDFKitPlatformTextFieldDidChangeText                    NSControlTextDidChangeNotification
-#define PDFKitPlatformTextFieldDidEndEditing                    NSControlTextDidEndEditingNotification
 #define PDFKitPlatformTextView                                  NSTextView
-#define PDFKitPlatformTextViewDidChangeSelection                NSTextViewDidChangeSelectionNotification
+#define PDFKitPlatformTextViewDelegate                          NSTextViewDelegate
 #define PDFKitPlatformChoiceWidgetComboBoxView                  NSPopUpButton
 #define PDFKitPlatformChoiceWidgetListView                      NSTableView
 #define PDFKitPlatformButton                                    NSButton

```