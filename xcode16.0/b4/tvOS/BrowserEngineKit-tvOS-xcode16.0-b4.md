#BrowserEngineKit.framework

``` diff
diff -ruN /Applications/Xcode_16.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineKit.framework/Headers/BEAccessibility.h /Applications/Xcode_16.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineKit.framework/Headers/BEAccessibility.h
--- /Applications/Xcode_16.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineKit.framework/Headers/BEAccessibility.h	2024-06-29 00:16:22
+++ /Applications/Xcode_16.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/BrowserEngineKit.framework/Headers/BEAccessibility.h	2024-07-12 13:21:06
@@ -106,13 +106,13 @@
  @abstract Insert text at the current cursor position.
  @param text The text to insert.
  */
-- (void)browserAccessibilityInsertTextAtCursor:(NSString *)text BROWSERENGINE_ACCESSIBILITY_AVAILABILITY;
+- (void)browserAccessibilityInsertTextAtCursor:(NSString *)text NS_SWIFT_NAME(browserAccessibilityInsertTextAtCursor(text:)) BROWSERENGINE_ACCESSIBILITY_AVAILABILITY;
 
 /**
  @abstract Delete text at the current cursor position.
  @param numberOfCharacters Number of characters to delete.
  */
-- (void)browserAccessibilityDeleteTextAtCursor:(NSUInteger)numberOfCharacters BROWSERENGINE_ACCESSIBILITY_AVAILABILITY;
+- (void)browserAccessibilityDeleteTextAtCursor:(NSInteger)numberOfCharacters NS_SWIFT_NAME(browserAccessibilityDeleteTextAtCursor(numberOfCharacters:)) BROWSERENGINE_ACCESSIBILITY_AVAILABILITY;
 
 @end
 

```