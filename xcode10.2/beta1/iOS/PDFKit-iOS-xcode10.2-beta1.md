#PDFKit.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2018-10-19 17:06:05.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2019-01-22 12:26:37.000000000 -0500
@@ -56,11 +56,8 @@
 #define PDFKitPlatformColor                                     UIColor
 #define PDFKitPlatformControl                                   UIControl
 #define PDFKitPlatformTextField                                 UITextField
-#define PDFKitPlatformTextFieldDidBeginEditing                  UITextFieldTextDidBeginEditingNotification
-#define PDFKitPlatformTextFieldDidChangeText                    UITextFieldTextDidChangeNotification
-#define PDFKitPlatformTextFieldDidEndEditing                    UITextFieldTextDidEndEditingNotification
 #define PDFKitPlatformTextView                                  UITextView
-#define PDFKitPlatformTextViewDidChangeSelection                UITextViewTextDidChangeNotification
+#define PDFKitPlatformTextViewDelegate                          UITextViewDelegate
 #define PDFKitPlatformChoiceWidgetComboBoxView                  UIPickerView
 #define PDFKitPlatformChoiceWidgetListView                      UITableView
 #define PDFKitPlatformButton                                    UIButton

```