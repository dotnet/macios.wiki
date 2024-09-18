#AppKit.framework

``` diff
diff -ruN /Applications/Xcode_16.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextCheckingClient.h /Applications/Xcode_16.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextCheckingClient.h
--- /Applications/Xcode_16.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextCheckingClient.h	2024-09-14 00:58:55
+++ /Applications/Xcode_16.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextCheckingClient.h	2024-09-06 20:38:24
@@ -56,23 +56,6 @@
     NSWritingToolsResultTable = 1 << 3,
 } API_AVAILABLE(macos(15.0));
 
-typedef NS_OPTIONS(NSUInteger, NSWritingToolsAllowedInputOptions) {
-    // System—defined behavior
-    NSWritingToolsAllowedInputOptionsDefault = 0,
-
-    // Writing Tools will provide plain text in proofreading suggestions or rewrites
-    NSWritingToolsAllowedInputOptionsPlainText = 1 << 0,
-
-    // as well as plain text, Writing Tools will provide text attributes in proofreading suggestions or rewrites that are natively supported or known to be easily adopted (such as lists)
-    NSWritingToolsAllowedInputOptionsRichText = 1 << 1,
-
-    // implies `RichText`, and Writing Tools may provide attributes for list layout
-    NSWritingToolsAllowedInputOptionsList = 1 << 2,
-
-    // implies `RichText`, and Writing Tools may provide attributes for tabular layout
-    NSWritingToolsAllowedInputOptionsTable = 1 << 3,
-} API_DEPRECATED_WITH_REPLACEMENT("NSWritingToolsResultOptions", macos(15.0, API_TO_BE_DEPRECATED));
-
 @protocol NSTextInputTraits
 @optional
 @property NSTextInputTraitType autocorrectionType;
@@ -90,7 +73,6 @@
 
 @property NSWritingToolsBehavior writingToolsBehavior API_AVAILABLE(macos(15.0));
 @property NSWritingToolsResultOptions allowedWritingToolsResultOptions API_AVAILABLE(macos(15.0));
-@property NSWritingToolsAllowedInputOptions writingToolsAllowedInputOptions API_DEPRECATED_WITH_REPLACEMENT("allowedWritingToolsResultOptions", macos(15.0, API_TO_BE_DEPRECATED));
 @end
 
 @protocol NSTextCheckingClient <NSTextInputClient, NSTextInputTraits>
diff -ruN /Applications/Xcode_16.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h /Applications/Xcode_16.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h
--- /Applications/Xcode_16.0.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h	2024-09-14 00:58:52
+++ /Applications/Xcode_16.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h	2024-09-06 20:38:20
@@ -433,8 +433,6 @@
 
 @property NSWritingToolsBehavior writingToolsBehavior API_AVAILABLE(macos(15.0));
 @property NSWritingToolsResultOptions allowedWritingToolsResultOptions API_AVAILABLE(macos(15.0));
-@property NSWritingToolsAllowedInputOptions writingToolsAllowedInputOptions API_DEPRECATED_WITH_REPLACEMENT("allowedWritingToolsResultOptions", macos(15.0, API_TO_BE_DEPRECATED));
-
 @end
 
 @interface NSTextView (NSTextChecking)

```