#UIKit.framework

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2019-11-04 22:52:05.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2020-02-03 05:19:10.000000000 -0500
@@ -33,6 +33,7 @@
     UIButtonTypeRoundedRect = UIButtonTypeSystem   // Deprecated, use UIButtonTypeSystem instead
 };
 
+
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) @interface UIButton : UIControl <NSCoding>
 
 + (instancetype)buttonWithType:(UIButtonType)buttonType;
@@ -48,6 +49,7 @@
 @property(null_resettable, nonatomic,strong)   UIColor     *tintColor API_AVAILABLE(ios(5.0)); // The tintColor is inherited through the superview hierarchy. See UIView for more information.
 @property(nonatomic,readonly) UIButtonType buttonType;
 
+
 // you can set the image, title color, title shadow color, and background image to use for each state. you can specify data
 // for a combined state by using the flags added together. in general, you should specify a value for the normal state to be used
 // by other states which don't have a custom value set
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h	2019-11-04 22:52:13.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h	2020-02-03 00:51:28.000000000 -0500
@@ -19,6 +19,15 @@
     UIDatePickerModeCountDownTimer, // Displays hour and minute (e.g. 1 | 53)
 } API_UNAVAILABLE(tvos);
 
+typedef NS_ENUM(NSInteger, UIDatePickerStyle) {
+    /// Automatically pick the best style available for the current platform & mode.
+    UIDatePickerStyleAutomatic,
+    /// Use the wheels (UIPickerView) style.
+    UIDatePickerStyleWheels,
+    /// Use a compact style for the date picker. Editing occurs in an overlay.
+    UIDatePickerStyleCompact,
+} API_AVAILABLE(ios(13.4));
+
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) API_UNAVAILABLE(tvos) @interface UIDatePicker : UIControl <NSCoding>
 @property (nonatomic) UIDatePickerMode datePickerMode; // default is UIDatePickerModeDateAndTime
 
@@ -34,6 +43,13 @@
 @property (nonatomic) NSInteger      minuteInterval;    // display minutes wheel with interval. interval must be evenly divided into 60. default is 1. min is 1, max is 30
 
 - (void)setDate:(NSDate *)date animated:(BOOL)animated; // if animated is YES, animate the wheels of time to display the new date
+
+/// Request a style for the date picker. If the style changed, then the date picker may need to be resized and will generate a layout pass to display correctly.
+@property (nonatomic, readwrite, assign) UIDatePickerStyle preferredDatePickerStyle API_AVAILABLE(ios(13.4));
+
+/// The style that the date picker is using for its layout. This property always returns a concrete style (never automatic).
+@property (nonatomic, readonly, assign) UIDatePickerStyle datePickerStyle API_AVAILABLE(ios(13.4));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h	2019-11-04 22:52:15.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h	2020-02-03 00:51:28.000000000 -0500
@@ -49,6 +49,7 @@
 
 @property(nonatomic,readonly) NSTimeInterval  timestamp;
 
+
 @property(nonatomic, readonly, nullable) NSSet <UITouch *> *allTouches;
 - (nullable NSSet <UITouch *> *)touchesForWindow:(UIWindow *)window;
 - (nullable NSSet <UITouch *> *)touchesForView:(UIView *)view;
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h	2019-11-04 22:24:29.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h	2020-02-01 00:02:07.000000000 -0500
@@ -46,7 +46,7 @@
 + (UIFont *)monospacedDigitSystemFontOfSize:(CGFloat)fontSize weight:(UIFontWeight)weight API_AVAILABLE(ios(9.0));
 
 /* Returns current default monospaced font for system UI. Clients of this API should be aware that the monospaced system font has a similar coverage of default system UI font, which includes Latin and common symbols used for displaying text like source code. For the characters it does not cover, the subtituted fonts are usually not the same width as the monospaced system font, they can be wider, narrower, or variable. To ensure fixed advances in text layout, clients can consider using string attributes like UIFontDescriptorFixedAdvanceAttribute. */
-+ (UIFont *)monospacedSystemFontOfSize:(CGFloat)fontSize weight:(UIFontWeight)weight API_AVAILABLE(ios(12.0));
++ (UIFont *)monospacedSystemFontOfSize:(CGFloat)fontSize weight:(UIFontWeight)weight API_AVAILABLE(ios(13.0));
 
 
 // Font attributes
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2019-11-04 22:52:08.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2020-02-03 01:25:42.000000000 -0500
@@ -57,6 +57,7 @@
     UIRectCornerAllCorners  = ~0UL
 };
 
+
 #ifdef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 
 typedef NSDirectionalRectEdge UIDirectionalRectEdge;
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h	2019-11-04 22:26:35.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h	2020-02-03 05:16:42.000000000 -0500
@@ -76,6 +76,7 @@
 
 @property (nullable, nonatomic, copy) NSString *name API_AVAILABLE(ios(11.0), tvos(11.0)); // name for debugging to appear in logging
 
+
 @end
 
 
@@ -103,6 +104,7 @@
 // called before pressesBegan:withEvent: is called on the gesture recognizer for a new press. return NO to prevent the gesture recognizer from seeing this press
 - (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceivePress:(UIPress *)press;
 
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h	2019-11-04 22:52:14.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h	2020-02-03 00:51:28.000000000 -0500
@@ -42,6 +42,7 @@
 - (BOOL)shouldRequireFailureOfGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer API_AVAILABLE(ios(7.0));
 - (BOOL)shouldBeRequiredToFailByGestureRecognizer:(UIGestureRecognizer *)otherGestureRecognizer API_AVAILABLE(ios(7.0));
 
+
 // mirror of the touch-delivery methods on UIResponder
 // UIGestureRecognizers aren't in the responder chain, but observe touches hit-tested to their view and their view's subviews
 // UIGestureRecognizers receive touches before the view to which the touch was hit-tested
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKey.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKey.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKey.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKey.h	2020-02-03 00:51:27.000000000 -0500
@@ -0,0 +1,42 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIKey.h>)
+//
+//  UIKey.h
+//  UIKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UICommand.h>
+#import <UIKit/UIKeyConstants.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(13.4)) @interface UIKey : NSObject <NSCopying, NSCoding>
+
+/// @returns a string representing what would be inserted into a text field when this key is pressed.
+/// @discussion if a modifier key is held, this property will contain the modified characters according
+/// the rules for that particular modifier key (i.e., if shift is held on a Latin keyboard, this will
+/// contain capital letters). 
+@property (nonatomic, readonly) NSString *characters;
+
+/// @returns a string representing which characters would be inserted into a text field when this key is
+/// pressed, not taking any held modifiers into account.
+/// @discussion for Latin based languages, expect this to be always in lowercase (unmodified meaning not
+/// taking shift key into account). If only a modifier key was pressed, this property will contain an empty string.
+@property (nonatomic, readonly) NSString *charactersIgnoringModifiers;
+
+/// @returns a bitfield representing which modifier keys are currently being held in addition to this key.
+@property (nonatomic, readonly) UIKeyModifierFlags modifierFlags;
+
+/// @returns the raw HID usage code for the pressed key. See UIKeyConstants.h.
+@property (nonatomic, readonly) UIKeyboardHIDUsage keyCode;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIKey.h>
+#endif
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyConstants.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyConstants.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyConstants.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyConstants.h	2020-02-03 00:51:30.000000000 -0500
@@ -0,0 +1,260 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIKeyConstants.h>)
+//
+//  UIKeyConstants.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKitDefines.h>
+
+#pragma once
+
+/**
+ * This file defines a table of standardized key codes, called "HID usages" used by USB keyboards to identify individual keys.
+ *
+ * A general note on Usages and languages: Due to the variation of keyboards from language to language, it is not feasible
+ * to specify exact key mappings for every language. Where this list is not specific for a key function in a language, the
+ * closest equivalent key position should be used, so that a keyboard may be modified for a different language by simply printing
+ * different keycaps. One example is the Y key on a North American keyboard. In Germany this is typically Z. Rather than changing
+ * the keyboard firmware to put the Z Usage into that place in the descriptor list, the vendor uses the Y Usage on both the North
+ * American and German keyboards. This continues to be the existing practice in the industry, in order to minimize the number of
+ * changes to the electronics to accommodate other languages.
+ *
+ * The following constants are from the USB 'HID Usage Tables' specification, revision 1.1rc3.
+ */
+
+API_AVAILABLE(ios(13.4)) typedef NS_ENUM(CFIndex, UIKeyboardHIDUsage)
+{
+    UIKeyboardHIDUsageKeyboardErrorRollOver   = 0x01,    /* ErrorRollOver */
+    UIKeyboardHIDUsageKeyboardPOSTFail        = 0x02,    /* POSTFail */
+    UIKeyboardHIDUsageKeyboardErrorUndefined  = 0x03,    /* ErrorUndefined */
+    
+    UIKeyboardHIDUsageKeyboardA    = 0x04,    /* a or A */
+    UIKeyboardHIDUsageKeyboardB    = 0x05,    /* b or B */
+    UIKeyboardHIDUsageKeyboardC    = 0x06,    /* c or C */
+    UIKeyboardHIDUsageKeyboardD    = 0x07,    /* d or D */
+    UIKeyboardHIDUsageKeyboardE    = 0x08,    /* e or E */
+    UIKeyboardHIDUsageKeyboardF    = 0x09,    /* f or F */
+    UIKeyboardHIDUsageKeyboardG    = 0x0A,    /* g or G */
+    UIKeyboardHIDUsageKeyboardH    = 0x0B,    /* h or H */
+    UIKeyboardHIDUsageKeyboardI    = 0x0C,    /* i or I */
+    UIKeyboardHIDUsageKeyboardJ    = 0x0D,    /* j or J */
+    UIKeyboardHIDUsageKeyboardK    = 0x0E,    /* k or K */
+    UIKeyboardHIDUsageKeyboardL    = 0x0F,    /* l or L */
+    UIKeyboardHIDUsageKeyboardM    = 0x10,    /* m or M */
+    UIKeyboardHIDUsageKeyboardN    = 0x11,    /* n or N */
+    UIKeyboardHIDUsageKeyboardO    = 0x12,    /* o or O */
+    UIKeyboardHIDUsageKeyboardP    = 0x13,    /* p or P */
+    UIKeyboardHIDUsageKeyboardQ    = 0x14,    /* q or Q */
+    UIKeyboardHIDUsageKeyboardR    = 0x15,    /* r or R */
+    UIKeyboardHIDUsageKeyboardS    = 0x16,    /* s or S */
+    UIKeyboardHIDUsageKeyboardT    = 0x17,    /* t or T */
+    UIKeyboardHIDUsageKeyboardU    = 0x18,    /* u or U */
+    UIKeyboardHIDUsageKeyboardV    = 0x19,    /* v or V */
+    UIKeyboardHIDUsageKeyboardW    = 0x1A,    /* w or W */
+    UIKeyboardHIDUsageKeyboardX    = 0x1B,    /* x or X */
+    UIKeyboardHIDUsageKeyboardY    = 0x1C,    /* y or Y */
+    UIKeyboardHIDUsageKeyboardZ    = 0x1D,    /* z or Z */
+    UIKeyboardHIDUsageKeyboard1    = 0x1E,    /* 1 or ! */
+    UIKeyboardHIDUsageKeyboard2    = 0x1F,    /* 2 or @ */
+    UIKeyboardHIDUsageKeyboard3    = 0x20,    /* 3 or # */
+    UIKeyboardHIDUsageKeyboard4    = 0x21,    /* 4 or $ */
+    UIKeyboardHIDUsageKeyboard5    = 0x22,    /* 5 or % */
+    UIKeyboardHIDUsageKeyboard6    = 0x23,    /* 6 or ^ */
+    UIKeyboardHIDUsageKeyboard7    = 0x24,    /* 7 or & */
+    UIKeyboardHIDUsageKeyboard8    = 0x25,    /* 8 or * */
+    UIKeyboardHIDUsageKeyboard9    = 0x26,    /* 9 or ( */
+    UIKeyboardHIDUsageKeyboard0    = 0x27,    /* 0 or ) */
+    
+    UIKeyboardHIDUsageKeyboardReturnOrEnter       = 0x28,    /* Return (Enter) */
+    UIKeyboardHIDUsageKeyboardEscape              = 0x29,    /* Escape */
+    UIKeyboardHIDUsageKeyboardDeleteOrBackspace   = 0x2A,    /* Delete (Backspace) */
+    UIKeyboardHIDUsageKeyboardTab                 = 0x2B,    /* Tab */
+    UIKeyboardHIDUsageKeyboardSpacebar            = 0x2C,    /* Spacebar */
+    UIKeyboardHIDUsageKeyboardHyphen              = 0x2D,    /* - or _ */
+    UIKeyboardHIDUsageKeyboardEqualSign           = 0x2E,    /* = or + */
+    UIKeyboardHIDUsageKeyboardOpenBracket         = 0x2F,    /* [ or { */
+    UIKeyboardHIDUsageKeyboardCloseBracket        = 0x30,    /* ] or } */
+    UIKeyboardHIDUsageKeyboardBackslash           = 0x31,    /* \ or | */
+    UIKeyboardHIDUsageKeyboardNonUSPound          = 0x32,    /* Non-US # or _ */
+                                                             /* Typical language mappings: US: \| Belg: μ`£ FrCa: <}> Dan:’* Dutch: <> Fren:*μ
+                                                                                           Ger: #’ Ital: ù§ LatAm: }`] Nor:,* Span: }Ç Swed: ,*
+                                                                                           Swiss: $£ UK: #~. */
+    UIKeyboardHIDUsageKeyboardSemicolon           = 0x33,    /* ; or : */
+    UIKeyboardHIDUsageKeyboardQuote               = 0x34,    /* ' or " */
+    UIKeyboardHIDUsageKeyboardGraveAccentAndTilde = 0x35,    /* Grave Accent and Tilde */
+    UIKeyboardHIDUsageKeyboardComma               = 0x36,    /* , or < */
+    UIKeyboardHIDUsageKeyboardPeriod              = 0x37,    /* . or > */
+    UIKeyboardHIDUsageKeyboardSlash               = 0x38,    /* / or ? */
+    UIKeyboardHIDUsageKeyboardCapsLock            = 0x39,    /* Caps Lock */
+    
+    /* Function keys */
+    UIKeyboardHIDUsageKeyboardF1             = 0x3A,    /* F1 */
+    UIKeyboardHIDUsageKeyboardF2             = 0x3B,    /* F2 */
+    UIKeyboardHIDUsageKeyboardF3             = 0x3C,    /* F3 */
+    UIKeyboardHIDUsageKeyboardF4             = 0x3D,    /* F4 */
+    UIKeyboardHIDUsageKeyboardF5             = 0x3E,    /* F5 */
+    UIKeyboardHIDUsageKeyboardF6             = 0x3F,    /* F6 */
+    UIKeyboardHIDUsageKeyboardF7             = 0x40,    /* F7 */
+    UIKeyboardHIDUsageKeyboardF8             = 0x41,    /* F8 */
+    UIKeyboardHIDUsageKeyboardF9             = 0x42,    /* F9 */
+    UIKeyboardHIDUsageKeyboardF10            = 0x43,    /* F10 */
+    UIKeyboardHIDUsageKeyboardF11            = 0x44,    /* F11 */
+    UIKeyboardHIDUsageKeyboardF12            = 0x45,    /* F12 */
+    UIKeyboardHIDUsageKeyboardPrintScreen    = 0x46,    /* Print Screen */
+    UIKeyboardHIDUsageKeyboardScrollLock     = 0x47,    /* Scroll Lock */
+    UIKeyboardHIDUsageKeyboardPause          = 0x48,    /* Pause */
+    UIKeyboardHIDUsageKeyboardInsert         = 0x49,    /* Insert */
+    UIKeyboardHIDUsageKeyboardHome           = 0x4A,    /* Home */
+    UIKeyboardHIDUsageKeyboardPageUp         = 0x4B,    /* Page Up */
+    UIKeyboardHIDUsageKeyboardDeleteForward  = 0x4C,    /* Delete Forward */
+    UIKeyboardHIDUsageKeyboardEnd            = 0x4D,    /* End */
+    UIKeyboardHIDUsageKeyboardPageDown       = 0x4E,    /* Page Down */
+    UIKeyboardHIDUsageKeyboardRightArrow     = 0x4F,    /* Right Arrow */
+    UIKeyboardHIDUsageKeyboardLeftArrow      = 0x50,    /* Left Arrow */
+    UIKeyboardHIDUsageKeyboardDownArrow      = 0x51,    /* Down Arrow */
+    UIKeyboardHIDUsageKeyboardUpArrow        = 0x52,    /* Up Arrow */
+    
+    /* Keypad (numpad) keys */
+    UIKeyboardHIDUsageKeypadNumLock              = 0x53,    /* Keypad NumLock or Clear */
+    UIKeyboardHIDUsageKeypadSlash                = 0x54,    /* Keypad / */
+    UIKeyboardHIDUsageKeypadAsterisk             = 0x55,    /* Keypad * */
+    UIKeyboardHIDUsageKeypadHyphen               = 0x56,    /* Keypad - */
+    UIKeyboardHIDUsageKeypadPlus                 = 0x57,    /* Keypad + */
+    UIKeyboardHIDUsageKeypadEnter                = 0x58,    /* Keypad Enter */
+    UIKeyboardHIDUsageKeypad1                    = 0x59,    /* Keypad 1 or End */
+    UIKeyboardHIDUsageKeypad2                    = 0x5A,    /* Keypad 2 or Down Arrow */
+    UIKeyboardHIDUsageKeypad3                    = 0x5B,    /* Keypad 3 or Page Down */
+    UIKeyboardHIDUsageKeypad4                    = 0x5C,    /* Keypad 4 or Left Arrow */
+    UIKeyboardHIDUsageKeypad5                    = 0x5D,    /* Keypad 5 */
+    UIKeyboardHIDUsageKeypad6                    = 0x5E,    /* Keypad 6 or Right Arrow */
+    UIKeyboardHIDUsageKeypad7                    = 0x5F,    /* Keypad 7 or Home */
+    UIKeyboardHIDUsageKeypad8                    = 0x60,    /* Keypad 8 or Up Arrow */
+    UIKeyboardHIDUsageKeypad9                    = 0x61,    /* Keypad 9 or Page Up */
+    UIKeyboardHIDUsageKeypad0                    = 0x62,    /* Keypad 0 or Insert */
+    UIKeyboardHIDUsageKeypadPeriod               = 0x63,    /* Keypad . or Delete */
+    UIKeyboardHIDUsageKeyboardNonUSBackslash     = 0x64,    /* Non-US \ or | */
+                                                            /* On Apple ISO keyboards, this is the section symbol (§/±) */
+                                                            /* Typical language mappings: Belg:<\> FrCa:«°» Dan:<\> Dutch:]|[ Fren:<> Ger:<|>
+                                                                                          Ital:<> LatAm:<> Nor:<> Span:<> Swed:<|> Swiss:<\>
+                                                                                          UK:\| Brazil: \|. */
+    UIKeyboardHIDUsageKeyboardApplication        = 0x65,    /* Application */
+    UIKeyboardHIDUsageKeyboardPower              = 0x66,    /* Power */
+    UIKeyboardHIDUsageKeypadEqualSign            = 0x67,    /* Keypad = */
+    
+    /* Additional keys */
+    UIKeyboardHIDUsageKeyboardF13        = 0x68,    /* F13 */
+    UIKeyboardHIDUsageKeyboardF14        = 0x69,    /* F14 */
+    UIKeyboardHIDUsageKeyboardF15        = 0x6A,    /* F15 */
+    UIKeyboardHIDUsageKeyboardF16        = 0x6B,    /* F16 */
+    UIKeyboardHIDUsageKeyboardF17        = 0x6C,    /* F17 */
+    UIKeyboardHIDUsageKeyboardF18        = 0x6D,    /* F18 */
+    UIKeyboardHIDUsageKeyboardF19        = 0x6E,    /* F19 */
+    UIKeyboardHIDUsageKeyboardF20        = 0x6F,    /* F20 */
+    UIKeyboardHIDUsageKeyboardF21        = 0x70,    /* F21 */
+    UIKeyboardHIDUsageKeyboardF22        = 0x71,    /* F22 */
+    UIKeyboardHIDUsageKeyboardF23        = 0x72,    /* F23 */
+    UIKeyboardHIDUsageKeyboardF24        = 0x73,    /* F24 */
+    UIKeyboardHIDUsageKeyboardExecute    = 0x74,    /* Execute */
+    UIKeyboardHIDUsageKeyboardHelp       = 0x75,    /* Help */
+    UIKeyboardHIDUsageKeyboardMenu       = 0x76,    /* Menu */
+    UIKeyboardHIDUsageKeyboardSelect     = 0x77,    /* Select */
+    UIKeyboardHIDUsageKeyboardStop       = 0x78,    /* Stop */
+    UIKeyboardHIDUsageKeyboardAgain      = 0x79,    /* Again */
+    UIKeyboardHIDUsageKeyboardUndo       = 0x7A,    /* Undo */
+    UIKeyboardHIDUsageKeyboardCut        = 0x7B,    /* Cut */
+    UIKeyboardHIDUsageKeyboardCopy       = 0x7C,    /* Copy */
+    UIKeyboardHIDUsageKeyboardPaste      = 0x7D,    /* Paste */
+    UIKeyboardHIDUsageKeyboardFind       = 0x7E,    /* Find */
+    UIKeyboardHIDUsageKeyboardMute       = 0x7F,    /* Mute */
+    UIKeyboardHIDUsageKeyboardVolumeUp   = 0x80,    /* Volume Up */
+    UIKeyboardHIDUsageKeyboardVolumeDown = 0x81,    /* Volume Down */
+    
+    UIKeyboardHIDUsageKeyboardLockingCapsLock   = 0x82,    /* Locking Caps Lock */
+    UIKeyboardHIDUsageKeyboardLockingNumLock    = 0x83,    /* Locking Num Lock */
+                                                           /* Implemented as a locking key; sent as a toggle button. Available for legacy support;
+                                                              however, most systems should use the non-locking version of this key. */
+    UIKeyboardHIDUsageKeyboardLockingScrollLock = 0x84,    /* Locking Scroll Lock */
+    UIKeyboardHIDUsageKeypadComma               = 0x85,    /* Keypad Comma */
+    UIKeyboardHIDUsageKeypadEqualSignAS400      = 0x86,    /* Keypad Equal Sign for AS/400 */
+    
+    /* See the footnotes in the USB specification for what keys these are commonly mapped to.
+     * https://www.usb.org/sites/default/files/documents/hut1_12v2.pdf */
+    UIKeyboardHIDUsageKeyboardInternational1    = 0x87,    /* International1 */
+    UIKeyboardHIDUsageKeyboardInternational2    = 0x88,    /* International2 */
+    UIKeyboardHIDUsageKeyboardInternational3    = 0x89,    /* International3 */
+    UIKeyboardHIDUsageKeyboardInternational4    = 0x8A,    /* International4 */
+    UIKeyboardHIDUsageKeyboardInternational5    = 0x8B,    /* International5 */
+    UIKeyboardHIDUsageKeyboardInternational6    = 0x8C,    /* International6 */
+    UIKeyboardHIDUsageKeyboardInternational7    = 0x8D,    /* International7 */
+    UIKeyboardHIDUsageKeyboardInternational8    = 0x8E,    /* International8 */
+    UIKeyboardHIDUsageKeyboardInternational9    = 0x8F,    /* International9 */
+    
+    /* LANG1: On Apple keyboard for Japanese, this is the kana switch (かな) key */
+    /* On Korean keyboards, this is the Hangul/English toggle key. */
+    UIKeyboardHIDUsageKeyboardLANG1    = 0x90,    /* LANG1 */
+    
+    /* LANG2: On Apple keyboards for Japanese, this is the alphanumeric (英数) key */
+    /* On Korean keyboards, this is the Hanja conversion key. */
+    UIKeyboardHIDUsageKeyboardLANG2    = 0x91,    /* LANG2 */
+    
+    /* LANG3: Defines the Katakana key for Japanese USB word-processing keyboards. */
+    UIKeyboardHIDUsageKeyboardLANG3    = 0x92,    /* LANG3 */
+    
+    /* LANG4: Defines the Hiragana key for Japanese USB word-processing keyboards. */
+    UIKeyboardHIDUsageKeyboardLANG4    = 0x93,    /* LANG4 */
+    
+    /* LANG5: Defines the Zenkaku/Hankaku key for Japanese USB word-processing keyboards. */
+    UIKeyboardHIDUsageKeyboardLANG5    = 0x94,    /* LANG5 */
+    
+    /* LANG6-9: Reserved for language-specific functions, such as Front End Processors and Input Method Editors. */
+    UIKeyboardHIDUsageKeyboardLANG6    = 0x95,    /* LANG6 */
+    UIKeyboardHIDUsageKeyboardLANG7    = 0x96,    /* LANG7 */
+    UIKeyboardHIDUsageKeyboardLANG8    = 0x97,    /* LANG8 */
+    UIKeyboardHIDUsageKeyboardLANG9    = 0x98,    /* LANG9 */
+    
+    UIKeyboardHIDUsageKeyboardAlternateErase       = 0x99,    /* AlternateErase */
+    UIKeyboardHIDUsageKeyboardSysReqOrAttention    = 0x9A,    /* SysReq/Attention */
+    UIKeyboardHIDUsageKeyboardCancel               = 0x9B,    /* Cancel */
+    UIKeyboardHIDUsageKeyboardClear                = 0x9C,    /* Clear */
+    UIKeyboardHIDUsageKeyboardPrior                = 0x9D,    /* Prior */
+    UIKeyboardHIDUsageKeyboardReturn               = 0x9E,    /* Return */
+    UIKeyboardHIDUsageKeyboardSeparator            = 0x9F,    /* Separator */
+    UIKeyboardHIDUsageKeyboardOut                  = 0xA0,    /* Out */
+    UIKeyboardHIDUsageKeyboardOper                 = 0xA1,    /* Oper */
+    UIKeyboardHIDUsageKeyboardClearOrAgain         = 0xA2,    /* Clear/Again */
+    UIKeyboardHIDUsageKeyboardCrSelOrProps         = 0xA3,    /* CrSel/Props */
+    UIKeyboardHIDUsageKeyboardExSel                = 0xA4,    /* ExSel */
+    
+    /* 0xA5-0xDF: Reserved */
+    
+    UIKeyboardHIDUsageKeyboardLeftControl  = 0xE0,    /* Left Control */
+    UIKeyboardHIDUsageKeyboardLeftShift    = 0xE1,    /* Left Shift */
+    UIKeyboardHIDUsageKeyboardLeftAlt      = 0xE2,    /* Left Alt */
+    UIKeyboardHIDUsageKeyboardLeftGUI      = 0xE3,    /* Left GUI */
+    UIKeyboardHIDUsageKeyboardRightControl = 0xE4,    /* Right Control */
+    UIKeyboardHIDUsageKeyboardRightShift   = 0xE5,    /* Right Shift */
+    UIKeyboardHIDUsageKeyboardRightAlt     = 0xE6,    /* Right Alt */
+    UIKeyboardHIDUsageKeyboardRightGUI     = 0xE7,    /* Right GUI */
+    
+    /* 0xE8-0xFFFF: Reserved */
+    UIKeyboardHIDUsageKeyboard_Reserved = 0xFFFF,
+    
+    
+    /* Helpful aliases */
+    UIKeyboardHIDUsageKeyboardHangul = UIKeyboardHIDUsageKeyboardLANG1,
+    UIKeyboardHIDUsageKeyboardHanja  = UIKeyboardHIDUsageKeyboardLANG2,
+    
+    UIKeyboardHIDUsageKeyboardKanaSwitch = UIKeyboardHIDUsageKeyboardLANG1,
+    UIKeyboardHIDUsageKeyboardAlphanumericSwitch = UIKeyboardHIDUsageKeyboardLANG2,
+    UIKeyboardHIDUsageKeyboardKatakana = UIKeyboardHIDUsageKeyboardLANG3,
+    UIKeyboardHIDUsageKeyboardHiragana = UIKeyboardHIDUsageKeyboardLANG4,
+    UIKeyboardHIDUsageKeyboardZenkakuHankakuKanji = UIKeyboardHIDUsageKeyboardLANG5,
+};
+
+
+
+#else
+#import <UIKitCore/UIKeyConstants.h>
+#endif
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-11-02 21:57:38.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-01-31 23:22:05.000000000 -0500
@@ -1648,6 +1648,14 @@
   SwiftName: UIKeyCommand.inputRightArrow
 - Name: UIKeyInputEscape
   SwiftName: UIKeyCommand.inputEscape
+- Name: UIKeyInputPageUp
+  SwiftName: UIKeyCommand.inputPageUp
+- Name: UIKeyInputPageDown
+  SwiftName: UIKeyCommand.inputPageDown
+- Name: UIKeyInputHome
+  SwiftName: UIKeyCommand.inputHome
+- Name: UIKeyInputEnd
+  SwiftName: UIKeyCommand.inputEnd
 - Name: NSUserActivityDocumentURLKey
   SwiftName: UIDocument.userActivityURLKey
 - Name: UIViewControllerHierarchyInconsistencyException
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-11-07 12:17:25.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-02-03 05:19:15.000000000 -0500
@@ -19,7 +19,7 @@
 #import <UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>
 #endif
 
-#if TARGET_OS_MACCATALYST
+#if __has_include(<UIKit/NSToolbar+UIKitAdditions.h>)
 #import <UIKit/NSToolbar+UIKitAdditions.h>
 #import <UIKit/NSTouchBar+UIKitAdditions.h>
 #endif
@@ -58,6 +58,11 @@
 #import <UIKit/UIKeyCommand.h>
 #endif
 
+#if __has_include(<UIKit/UIKey.h>)
+#import <UIKit/UIKey.h>
+#import <UIKit/UIKeyConstants.h>
+#endif
+
 #if __has_include(<UIKit/UIContentSizeCategoryAdjusting.h>)
 #import <UIKit/UIContentSizeCategoryAdjusting.h>
 #import <UIKit/UIContentSizeCategory.h>
@@ -452,3 +457,4 @@
 #if __has_include(<UIKit/UITextFormattingCoordinator.h>)
 #import <UIKit/UITextFormattingCoordinator.h>
 #endif
+
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h	2019-11-04 22:52:14.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h	2020-02-03 00:51:28.000000000 -0500
@@ -16,6 +16,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+
 UIKIT_EXTERN API_AVAILABLE(ios(3.2)) @interface UIPanGestureRecognizer : UIGestureRecognizer 
 
 @property (nonatomic)          NSUInteger minimumNumberOfTouches API_UNAVAILABLE(tvos);   // default is 1. the minimum number of touches required to match
@@ -26,6 +27,7 @@
 
 - (CGPoint)velocityInView:(nullable UIView *)view;                           // velocity of the pan in points/second in the coordinate system of the specified view
 
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h	2019-11-04 22:52:14.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h	2020-02-03 00:51:28.000000000 -0500
@@ -9,6 +9,7 @@
 #import <Foundation/Foundation.h>
 #import <UIKit/UITouch.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UIKey.h>
 
 @class UIGestureRecognizer;
 @class UIResponder;
@@ -35,16 +36,21 @@
 
 UIKIT_EXTERN API_AVAILABLE(ios(9.0)) @interface UIPress : NSObject
 
-@property(nonatomic,readonly) NSTimeInterval   timestamp;
-@property(nonatomic,readonly) UIPressPhase     phase;
-@property(nonatomic,readonly) UIPressType      type;
-
-@property(nullable,nonatomic,readonly,strong) UIWindow                        *window;
-@property(nullable,nonatomic,readonly,strong) UIResponder                     *responder;
-@property(nullable,nonatomic,readonly,copy)   NSArray <UIGestureRecognizer *> *gestureRecognizers;
+@property (nonatomic, readonly) NSTimeInterval   timestamp;
+@property (nonatomic, readonly) UIPressPhase     phase;
+@property (nonatomic, readonly) UIPressType      type;
+
+@property (nullable, nonatomic, readonly, strong) UIWindow                        *window;
+@property (nullable, nonatomic, readonly, strong) UIResponder                     *responder;
+@property (nullable, nonatomic, readonly, copy)   NSArray <UIGestureRecognizer *> *gestureRecognizers;
 
 // For analog buttons, returns a value between 0 and 1.  Digital buttons return 0 or 1.
-@property(nonatomic, readonly) CGFloat force;
+@property (nonatomic, readonly) CGFloat force;
+
+/// For presses that originate from a hardware keyboard, contains a UIKey object describing the key being acted upon.
+/// This property is nil if the press did not originate from a hardware keyboard.
+@property (nonatomic, nullable, readonly) UIKey *key;
+
 @end
 
 #else
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2019-11-04 22:53:40.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2020-02-03 00:51:23.000000000 -0500
@@ -151,6 +151,10 @@
 UIKIT_EXTERN NSString *const UIKeyInputLeftArrow       API_AVAILABLE(ios(7.0));
 UIKIT_EXTERN NSString *const UIKeyInputRightArrow      API_AVAILABLE(ios(7.0));
 UIKIT_EXTERN NSString *const UIKeyInputEscape          API_AVAILABLE(ios(7.0));
+UIKIT_EXTERN NSString *const UIKeyInputPageUp          API_AVAILABLE(ios(8.0));
+UIKIT_EXTERN NSString *const UIKeyInputPageDown        API_AVAILABLE(ios(8.0));
+UIKIT_EXTERN NSString *const UIKeyInputHome            API_AVAILABLE(ios(13.0));
+UIKIT_EXTERN NSString *const UIKeyInputEnd             API_AVAILABLE(ios(13.0));
 
 @interface UIResponder (ActivityContinuation) <UIUserActivityRestoring>
 @property (nullable, nonatomic, strong) NSUserActivity *userActivity API_AVAILABLE(ios(8.0));
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchBar.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchBar.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchBar.h	2019-11-04 22:24:23.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchBar.h	2020-02-01 00:02:00.000000000 -0500
@@ -32,7 +32,7 @@
 
 
 @protocol UISearchBarDelegate;
-@class UITextField, UILabel, UIButton, UIColor;
+@class UITextField, UILabel, UIButton, UIColor, UISearchTextField;
 
 /*
  UISearchBar officially conformed to UITextInputTraits in iOS 8.0 and privately conformed in iOS 7.0. Prior to 7.0, UISearchBar only implemented these four traits: autocapitalizationType, autocorrectionType, spellCheckingType and keyboardType. If your deployment target is <7.0 and you are using any trait other than one of the four mentioned, you must check its availability with respondsToSelector:
@@ -50,6 +50,7 @@
 @property(nullable,nonatomic,copy)   NSString               *prompt;                // default is nil
 @property(nullable,nonatomic,copy)   NSString               *placeholder;           // default is nil
 @property(nonatomic)        BOOL                    showsBookmarkButton API_UNAVAILABLE(tvos);   // default is NO
+@property(nonatomic,readonly) UISearchTextField *searchTextField API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos,watchos);
 
 /* New behavior on iOS 13.
  If the search bar is owned by a UISearchController, then using the setter
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchTextField.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchTextField.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchTextField.h	2019-11-04 22:26:39.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchTextField.h	2020-02-03 00:51:28.000000000 -0500
@@ -111,12 +111,6 @@
 
 @end
 
-@interface UISearchBar (UITokenSearch)
-
-@property (nonatomic, readonly) UISearchTextField *searchTextField;
-
-@end
-
 NS_ASSUME_NONNULL_END
 
 #endif // TARGET_OS_IOS
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h	2019-11-02 22:09:29.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h	2020-02-03 00:51:28.000000000 -0500
@@ -47,6 +47,7 @@
 @property(nonatomic,getter=isMomentary) BOOL momentary;             // if set, then we don't keep showing selected state after tracking ends. default is NO
 @property(nonatomic,readonly) NSUInteger numberOfSegments;
 
+
 // For segments whose width value is 0, setting this property to YES attempts to adjust segment widths based on their content widths. Default is NO.
 @property(nonatomic) BOOL apportionsSegmentWidthsByContent API_AVAILABLE(ios(5.0));
 
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISlider.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISlider.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISlider.h	2019-11-04 22:52:08.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISlider.h	2020-02-03 00:51:24.000000000 -0500
@@ -32,6 +32,7 @@
 
 - (void)setValue:(float)value animated:(BOOL)animated; // move slider at fixed velocity (i.e. duration depends on distance). does not send action
 
+
 // set the images for the slider. there are 3, the thumb which is centered by default and the track. You can specify different left and right track
 // e.g blue on the left as you increase and white to the right of the thumb. The track images should be 3 part resizable (via UIImage's resizableImage methods) along the direction that is longer
 
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStepper.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStepper.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStepper.h	2019-11-04 22:52:08.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStepper.h	2020-02-03 00:51:25.000000000 -0500
@@ -25,6 +25,7 @@
 @property(nonatomic) double maximumValue;                 // default 100. must be greater than minimumValue
 @property(nonatomic) double stepValue;                    // default 1. must be greater than 0
 
+
 // a background image which will be 3-way stretched over the whole of the control. Each half of the stepper will paint the image appropriate for its state
 - (void)setBackgroundImage:(nullable UIImage*)image forState:(UIControlState)state API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
 - (nullable UIImage*)backgroundImageForState:(UIControlState)state API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h	2019-11-04 22:52:11.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h	2020-02-03 00:51:26.000000000 -0500
@@ -28,6 +28,7 @@
 
 - (void)setOn:(BOOL)on animated:(BOOL)animated; // does not send action
 
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h	2019-11-04 22:52:07.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h	2020-02-03 00:51:24.000000000 -0500
@@ -24,6 +24,7 @@
 @property (nonatomic) NSUInteger  numberOfTapsRequired;       // Default is 1. The number of taps required to match
 @property (nonatomic) NSUInteger  numberOfTouchesRequired API_UNAVAILABLE(tvos);    // Default is 1. The number of fingers required to match
 
+
 @end
 
 NS_ASSUME_NONNULL_END

```