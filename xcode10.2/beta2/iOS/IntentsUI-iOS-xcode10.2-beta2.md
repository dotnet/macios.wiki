#IntentsUI.framework
##Alex
``` diff
diff -ruN /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h
--- /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h	2019-01-22 12:26:33.000000000 -0500
+++ /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h	2019-02-01 08:33:04.000000000 -0500
@@ -38,6 +38,12 @@
 @property (nonatomic, weak) id<INUIAddVoiceShortcutButtonDelegate> delegate;
 @property (nonatomic, strong, nullable) INShortcut *shortcut;
 
+/*!
+ @abstract A custom corner radius for the @c INUIAddVoiceShortcutButton.
+ @discussion If the provided corner radius is greater than half of the button’s height, it will be capped at half of the button’s height.
+ */
+@property (nonatomic, assign) CGFloat cornerRadius API_AVAILABLE(ios(13.0));
+
 @end
 
 NS_ASSUME_NONNULL_END

```