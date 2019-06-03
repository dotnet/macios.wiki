#IntentsUI.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h	2019-03-14 11:40:21.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutButton.h	2019-06-01 16:44:16.000000000 -0400
@@ -2,7 +2,7 @@
 //  INUIAddVoiceShortcutButton
 //  IntentsUI
 //
-//  Copyright © 2018 Apple. All rights reserved.
+//  Copyright © 2018 Apple Inc. All rights reserved.
 //
 
 #import <UIKit/UIKit.h>
@@ -13,7 +13,9 @@
     INUIAddVoiceShortcutButtonStyleWhite = 0,
     INUIAddVoiceShortcutButtonStyleWhiteOutline,
     INUIAddVoiceShortcutButtonStyleBlack,
-    INUIAddVoiceShortcutButtonStyleBlackOutline
+    INUIAddVoiceShortcutButtonStyleBlackOutline,
+    INUIAddVoiceShortcutButtonStyleAutomatic API_AVAILABLE(ios(13.0)),
+    INUIAddVoiceShortcutButtonStyleAutomaticOutline API_AVAILABLE(ios(13.0)),
 } API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(watchos, macosx, tvos);
 
 @class INShortcut, INUIAddVoiceShortcutButton, INUIAddVoiceShortcutViewController, INUIEditVoiceShortcutViewController;
@@ -29,12 +31,14 @@
 
 API_AVAILABLE(ios(12.0))
 API_UNAVAILABLE(watchos, macosx, tvos)
-@interface INUIAddVoiceShortcutButton : UIButton
+IB_DESIGNABLE @interface INUIAddVoiceShortcutButton : UIButton
 
-- (instancetype)initWithStyle:(INUIAddVoiceShortcutButtonStyle)style;
+- (instancetype)initWithStyle:(INUIAddVoiceShortcutButtonStyle)style API_UNAVAILABLE(uikitformac);
 
 @property (nonatomic, readonly) INUIAddVoiceShortcutButtonStyle style;
 
+- (void)setStyle:(INUIAddVoiceShortcutButtonStyle)style API_AVAILABLE(ios(13.0));
+
 @property (nonatomic, weak) id<INUIAddVoiceShortcutButtonDelegate> delegate;
 @property (nonatomic, strong, nullable) INShortcut *shortcut;
 
@@ -42,7 +46,7 @@
  @abstract A custom corner radius for the @c INUIAddVoiceShortcutButton.
  @discussion If the provided corner radius is greater than half of the button’s height, it will be capped at half of the button’s height.
  */
-@property (nonatomic, assign) CGFloat cornerRadius API_AVAILABLE(ios(13.0));
+@property (nonatomic, assign) IBInspectable CGFloat cornerRadius API_AVAILABLE(ios(13.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h	2018-10-19 17:06:01.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIAddVoiceShortcutViewController.h	2019-06-01 16:44:16.000000000 -0400
@@ -2,7 +2,7 @@
 //  INUIAddVoiceShortcutViewController.h
 //  IntentsUI
 //
-//  Copyright © 2018 Apple. All rights reserved.
+//  Copyright © 2018 Apple Inc. All rights reserved.
 //
 
 #import <UIKit/UIKit.h>
@@ -18,7 +18,7 @@
  @discussion First create the @c INShortcut object that represents the shortcut the user wants to perform. Then create an @c INUIAddVoiceShortcutViewController object and set its delegate. Then, present the view controller modally from another view controller in your app. The delegate must dismiss the view controller when the user completes the set up.
  */
 API_AVAILABLE(ios(12.0))
-API_UNAVAILABLE(watchos, tvos)
+API_UNAVAILABLE(watchos, macosx, tvos)
 @interface INUIAddVoiceShortcutViewController : UIViewController
 
 @property (nonatomic, nullable, weak) id<INUIAddVoiceShortcutViewControllerDelegate> delegate;
@@ -26,12 +26,12 @@
 /*!
  @param shortcut The shortcut is what will be run when the resulting voice shortcut is invoked. It also provides the suggested invocation phrase, via the @c suggestedInvocationPhrase property on the intent or user activity.
  */
-- (instancetype)initWithShortcut:(INShortcut *)shortcut;
+- (instancetype)initWithShortcut:(INShortcut *)shortcut API_UNAVAILABLE(uikitformac);
 
 @end
 
 API_AVAILABLE(ios(12.0))
-API_UNAVAILABLE(watchos, tvos)
+API_UNAVAILABLE(watchos, macosx, tvos)
 @protocol INUIAddVoiceShortcutViewControllerDelegate <NSObject>
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h	2018-10-19 17:06:01.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/IntentsUI.framework/Headers/INUIEditVoiceShortcutViewController.h	2019-06-01 16:44:16.000000000 -0400
@@ -2,7 +2,7 @@
 //  INUIEditVoiceShortcutViewController.h
 //  IntentsUI
 //
-//  Copyright © 2018 Apple. All rights reserved.
+//  Copyright © 2018 Apple Inc. All rights reserved.
 //
 
 #import <UIKit/UIKit.h>
@@ -17,7 +17,7 @@
  @discussion To have the user edit a voice shortcut, create an @c INUIEditVoiceShortcutViewController object with the @c INVoiceShortcut that they wish to edit, and set its delegate. Then, present the view controller modally from another view controller in your app. Your delegate must dismiss the view controller when the user finishes editing.
  */
 API_AVAILABLE(ios(12.0))
-API_UNAVAILABLE(watchos, tvos)
+API_UNAVAILABLE(watchos, macosx, tvos)
 @interface INUIEditVoiceShortcutViewController : UIViewController
 
 @property (nonatomic, nullable, weak) id<INUIEditVoiceShortcutViewControllerDelegate> delegate;
@@ -25,12 +25,12 @@
 /*!
  @param voiceShortcut The voice shortcut to be edited.
  */
-- (instancetype)initWithVoiceShortcut:(INVoiceShortcut *)voiceShortcut;
+- (instancetype)initWithVoiceShortcut:(INVoiceShortcut *)voiceShortcut API_UNAVAILABLE(uikitformac);
 
 @end
 
 API_AVAILABLE(ios(12.0))
-API_UNAVAILABLE(watchos, tvos)
+API_UNAVAILABLE(watchos, macosx, tvos)
 @protocol INUIEditVoiceShortcutViewControllerDelegate <NSObject>
 
 /*!

```