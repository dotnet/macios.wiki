#IntentsUI.framework
https://github.com/xamarin/xamarin-macios/pull/4640

``` diff
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h	2018-07-28 01:15:48.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h	2018-08-10 15:06:46.000000000 -0400
@@ -16,12 +16,28 @@
     INUIAddVoiceShortcutButtonStyleBlackOutline
 } API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos, macosx, tvos);
 
+@class INShortcut, INUIAddVoiceShortcutButton, INUIAddVoiceShortcutViewController, INUIEditVoiceShortcutViewController;
+
+API_AVAILABLE(ios(12.0))
+API_UNAVAILABLE(watchos, macosx, tvos)
+@protocol INUIAddVoiceShortcutButtonDelegate <NSObject>
+
+- (void)presentAddVoiceShortcutViewController:(INUIAddVoiceShortcutViewController *)addVoiceShortcutViewController forAddVoiceShortcutButton:(INUIAddVoiceShortcutButton *)addVoiceShortcutButton;
+- (void)presentEditVoiceShortcutViewController:(INUIEditVoiceShortcutViewController *)editVoiceShortcutViewController forAddVoiceShortcutButton:(INUIAddVoiceShortcutButton *)addVoiceShortcutButton;
+
+@end
+
 API_AVAILABLE(ios(12.0))
 API_UNAVAILABLE(watchos, macosx, tvos)
 @interface INUIAddVoiceShortcutButton : UIButton
 
 - (instancetype)initWithStyle:(INUIAddVoiceShortcutButtonStyle)style;
 
+@property (nonatomic, readonly) INUIAddVoiceShortcutButtonStyle style;
+
+@property (nonatomic, weak) id<INUIAddVoiceShortcutButtonDelegate> delegate;
+@property (nonatomic, strong, nullable) INShortcut *shortcut;
+
 @end
 
 NS_ASSUME_NONNULL_END

```