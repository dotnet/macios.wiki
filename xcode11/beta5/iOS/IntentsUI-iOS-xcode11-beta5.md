#IntentsUI.framework

``` diff
diff -ruN /tmp/13627-3954/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h
--- /tmp/13627-3954/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h	2019-07-29 14:46:22.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h	2019-07-25 17:47:33.000000000 -0400
@@ -33,7 +33,7 @@
 API_UNAVAILABLE(watchos, macosx, tvos)
 IB_DESIGNABLE @interface INUIAddVoiceShortcutButton : UIButton
 
-- (instancetype)initWithStyle:(INUIAddVoiceShortcutButtonStyle)style API_UNAVAILABLE(uikitformac);
+- (instancetype)initWithStyle:(INUIAddVoiceShortcutButtonStyle)style API_UNAVAILABLE(macCatalyst);
 
 @property (nonatomic, readonly) INUIAddVoiceShortcutButtonStyle style;
 
diff -ruN /tmp/13627-3954/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h
--- /tmp/13627-3954/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h	2019-07-29 14:46:22.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h	2019-07-25 17:47:33.000000000 -0400
@@ -26,7 +26,7 @@
 /*!
  @param shortcut The shortcut is what will be run when the resulting voice shortcut is invoked. It also provides the suggested invocation phrase, via the @c suggestedInvocationPhrase property on the intent or user activity.
  */
-- (instancetype)initWithShortcut:(INShortcut *)shortcut API_UNAVAILABLE(uikitformac);
+- (instancetype)initWithShortcut:(INShortcut *)shortcut API_UNAVAILABLE(macCatalyst);
 
 @end
 
diff -ruN /tmp/13627-3954/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h
--- /tmp/13627-3954/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h	2019-07-29 14:46:22.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h	2019-07-25 17:47:33.000000000 -0400
@@ -25,7 +25,7 @@
 /*!
  @param voiceShortcut The voice shortcut to be edited.
  */
-- (instancetype)initWithVoiceShortcut:(INVoiceShortcut *)voiceShortcut API_UNAVAILABLE(uikitformac);
+- (instancetype)initWithVoiceShortcut:(INVoiceShortcut *)voiceShortcut API_UNAVAILABLE(macCatalyst);
 
 @end
 

```