#IntentsUI.framework
https://github.com/xamarin/xamarin-macios/pull/4402

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h	2018-06-29 10:30:47.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  INUIAddVoiceShortcutButton
+//  IntentsUI
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSUInteger, INUIAddVoiceShortcutButtonStyle) {
+    INUIAddVoiceShortcutButtonStyleWhite = 0,
+    INUIAddVoiceShortcutButtonStyleWhiteOutline,
+    INUIAddVoiceShortcutButtonStyleBlack,
+    INUIAddVoiceShortcutButtonStyleBlackOutline
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos, macosx, tvos);
+
+API_AVAILABLE(ios(12.0))
+API_UNAVAILABLE(watchos, macosx, tvos)
+@interface INUIAddVoiceShortcutButton : UIButton
+
+- (instancetype)initWithStyle:(INUIAddVoiceShortcutButtonStyle)style;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.h	2018-06-14 08:49:36.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/IntentsUI.h	2018-06-29 10:30:47.000000000 -0400
@@ -14,6 +14,7 @@
 FOUNDATION_EXPORT const unsigned char IntentsUIVersionString[];
 
 #import <IntentsUI/INImage+IntentsUI.h>
+#import <IntentsUI/INUIAddVoiceShortcutButton.h>
 #import <IntentsUI/INUIAddVoiceShortcutViewController.h>
 #import <IntentsUI/INUIEditVoiceShortcutViewController.h>
 #import <IntentsUI/INUIHostedViewControlling.h>

```