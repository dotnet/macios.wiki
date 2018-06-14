#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/4253

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h	2018-03-14 01:17:36.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h	2018-05-31 01:41:18.000000000 -0700
@@ -1,8 +1,9 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSAttributedString.h>)
 //
 //  NSAttributedString.h
 //  UIKit
 //
-//  Copyright (c) 2011-2017, Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2018, Apple Inc. All rights reserved.
 //
 
 #import <Foundation/NSAttributedString.h>
@@ -45,20 +46,21 @@
 
 
 /************************ Attribute values ************************/
-// This defines currently supported values for NSUnderlineStyleAttributeName and NSStrikethroughStyleAttributeName. NSUnderlineStyle*, NSUnderlinePattern*, and NSUnderlineByWord are or'ed together to produce an underline style.
-typedef NS_ENUM(NSInteger, NSUnderlineStyle) {
+// This defines currently supported values for NSUnderlineStyleAttributeName and NSStrikethroughStyleAttributeName. These values are or'ed together to produce an underline style.
+// Underlines will be drawn with a solid pattern by default, so NSUnderlineStylePatternSolid does not need to be specified.
+typedef NS_OPTIONS(NSInteger, NSUnderlineStyle) {
     NSUnderlineStyleNone                                    = 0x00,
     NSUnderlineStyleSingle                                  = 0x01,
     NSUnderlineStyleThick NS_ENUM_AVAILABLE(10_0, 7_0)      = 0x02,
     NSUnderlineStyleDouble NS_ENUM_AVAILABLE(10_0, 7_0)     = 0x09,
 
-    NSUnderlinePatternSolid NS_ENUM_AVAILABLE(10_0, 7_0)      = 0x0000,
-    NSUnderlinePatternDot NS_ENUM_AVAILABLE(10_0, 7_0)        = 0x0100,
-    NSUnderlinePatternDash NS_ENUM_AVAILABLE(10_0, 7_0)       = 0x0200,
-    NSUnderlinePatternDashDot NS_ENUM_AVAILABLE(10_0, 7_0)    = 0x0300,
-    NSUnderlinePatternDashDotDot NS_ENUM_AVAILABLE(10_0, 7_0) = 0x0400,
+    NSUnderlineStylePatternSolid NS_ENUM_AVAILABLE(10_0, 7_0)      = 0x0000,
+    NSUnderlineStylePatternDot NS_ENUM_AVAILABLE(10_0, 7_0)        = 0x0100,
+    NSUnderlineStylePatternDash NS_ENUM_AVAILABLE(10_0, 7_0)       = 0x0200,
+    NSUnderlineStylePatternDashDot NS_ENUM_AVAILABLE(10_0, 7_0)    = 0x0300,
+    NSUnderlineStylePatternDashDotDot NS_ENUM_AVAILABLE(10_0, 7_0) = 0x0400,
 
-    NSUnderlineByWord NS_ENUM_AVAILABLE(10_0, 7_0)            = 0x8000
+    NSUnderlineStyleByWord NS_ENUM_AVAILABLE(10_0, 7_0)            = 0x8000
 } NS_ENUM_AVAILABLE(10_0, 6_0);
 
 // NSWritingDirectionFormatType values used by NSWritingDirectionAttributeName. It is or'ed with either NSWritingDirectionLeftToRight or NSWritingDirectionRightToLeft. Can specify the formatting controls defined by Unicode Bidirectional Algorithm.
@@ -68,7 +70,7 @@
 } NS_ENUM_AVAILABLE(10_11, 9_0);
 
 // NSTextEffectAttributeName values
-typedef NSString * NSTextEffectStyle NS_STRING_ENUM;
+typedef NSString * NSTextEffectStyle NS_TYPED_ENUM;
 UIKIT_EXTERN NSTextEffectStyle const NSTextEffectLetterpressStyle NS_AVAILABLE(10_10, 7_0);
 
 
@@ -83,7 +85,7 @@
 
 /************************ Document formats ************************/
 
-typedef NSString * NSAttributedStringDocumentType NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSAttributedStringDocumentType NS_TYPED_EXTENSIBLE_ENUM;
 
 // Supported document types for the NSDocumentTypeDocumentAttribute key in the document attributes dictionary.
 UIKIT_EXTERN NSAttributedStringDocumentType const NSPlainTextDocumentType NS_AVAILABLE(10_0, 7_0);
@@ -91,13 +93,13 @@
 UIKIT_EXTERN NSAttributedStringDocumentType const NSRTFDTextDocumentType NS_AVAILABLE(10_0, 7_0);
 UIKIT_EXTERN NSAttributedStringDocumentType const NSHTMLTextDocumentType  NS_AVAILABLE(10_0, 7_0);
 
-typedef NSString * NSTextLayoutSectionKey NS_STRING_ENUM;
+typedef NSString * NSTextLayoutSectionKey NS_TYPED_ENUM;
 
 // Keys for NSLayoutOrientationSectionsAttribute.
 UIKIT_EXTERN NSTextLayoutSectionKey const NSTextLayoutSectionOrientation NS_AVAILABLE(10_7, 7_0); // NSNumber containing NSTextLayoutOrientation value. default: NSTextLayoutOrientationHorizontal
 UIKIT_EXTERN NSTextLayoutSectionKey const NSTextLayoutSectionRange NS_AVAILABLE(10_7, 7_0); // NSValue containing NSRange representing a character range. default: a range covering the whole document
 
-typedef NSString * NSAttributedStringDocumentAttributeKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSAttributedStringDocumentAttributeKey NS_TYPED_EXTENSIBLE_ENUM;
 
 // Keys for options and document attributes dictionaries.  They are in and out document properties used by both read/write methods.
 
@@ -128,7 +130,7 @@
 UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSTextLayoutSectionsAttribute NS_AVAILABLE(10_7, 7_0);  // NSArray of dictionaries.  Each dictionary describing a layout orientation section.  The dictionary can have two attributes: NSTextLayoutSectionOrientation and NSTextLayoutSectionRange.  When there is a gap between sections, it's assumed to have NSTextLayoutOrientationHorizontal.
 
 
-typedef NSString * NSAttributedStringDocumentReadingOptionKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSAttributedStringDocumentReadingOptionKey NS_TYPED_EXTENSIBLE_ENUM;
 
 UIKIT_EXTERN NSAttributedStringDocumentReadingOptionKey const NSDocumentTypeDocumentOption;  // @"DocumentType", NSString indicating a document type to be forced when loading the document, specified as one of the NSDocumentTypeDocumentAttribute constants listed above
 UIKIT_EXTERN NSAttributedStringDocumentReadingOptionKey const NSDefaultAttributesDocumentOption;  // @"DefaultAttributes", for plain text only; NSDictionary containing attributes to be applied to plain files
@@ -168,6 +170,15 @@
 @end
 
 /************************ Deprecated ************************/
+// NSUnderlineByWord and the NSUnderlinePattern* values are soft deprecated starting with macOS 10.14/iOS 12 and will be officially deprecated in a future release.  Please use the NSUnderlineStyle* equivalents instead.
+// Underlines will be drawn with a solid pattern by default, so NSUnderlinePatternSolid does not need to be specified.
+static const NSUnderlineStyle NSUnderlinePatternSolid = NSUnderlineStylePatternSolid;
+static const NSUnderlineStyle NSUnderlinePatternDot = NSUnderlineStylePatternDot;
+static const NSUnderlineStyle NSUnderlinePatternDash = NSUnderlineStylePatternDash;
+static const NSUnderlineStyle NSUnderlinePatternDashDot = NSUnderlineStylePatternDashDot;
+static const NSUnderlineStyle NSUnderlinePatternDashDotDot = NSUnderlineStylePatternDashDotDot;
+static const NSUnderlineStyle NSUnderlineByWord = NSUnderlineStyleByWord;
+
 
 typedef NS_ENUM(NSInteger, NSTextWritingDirection) {
     NSTextWritingDirectionEmbedding     = (0 << 1),
@@ -182,3 +193,7 @@
 - (BOOL)readFromFileURL:(NSURL *)url options:(NSDictionary *)opts documentAttributes:(NSDictionary* __nullable * __nullable)dict error:(NSError **)error NS_DEPRECATED_IOS(7_0, 9_0, "Use -readFromURL:options:documentAttributes:error: instead") __TVOS_PROHIBITED;
 @end
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSAttributedString.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h	2018-03-14 01:39:13.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h	2018-05-31 01:39:52.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSItemProvider+UIKitAdditions.h>)
 //
 //  NSItemProvider+UIKitAdditions.h
 //  UIKit
@@ -12,6 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+UIKIT_SWIFT_FORWARD_DECLARE(@class NSItemProvider)
+
 typedef NS_ENUM(NSInteger, UIPreferredPresentationStyle) {
     UIPreferredPresentationStyleUnspecified = 0,
     UIPreferredPresentationStyleInline,
@@ -41,3 +44,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSItemProvider+UIKitAdditions.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h	2018-05-31 01:41:18.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSParagraphStyle.h>)
 //
 //  NSParagraphStyle.h
 //  UIKit
@@ -15,7 +16,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // NSTextTab
-typedef NSString * NSTextTabOptionKey NS_STRING_ENUM;
+typedef NSString * NSTextTabOptionKey NS_TYPED_ENUM;
 UIKIT_EXTERN NSTextTabOptionKey const NSTabColumnTerminatorsAttributeName NS_AVAILABLE(10_0, 7_0); // An attribute for NSTextTab options.  The value is NSCharacterSet.  The character set is used to determine the tab column terminating character.  The tab and newline characters are implied even if not included in the character set.
 
 NS_CLASS_AVAILABLE(10_0, 7_0) @interface NSTextTab : NSObject <NSCopying, NSCoding, NSSecureCoding>
@@ -106,3 +107,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSParagraphStyle.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h	2018-05-31 01:39:52.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSStringDrawing.h>)
 //
 //  NSStringDrawing.h
 //  UIKit
@@ -64,8 +65,12 @@
 
 /************************ Deprecated ************************/
 @interface NSStringDrawingContext (NSStringDrawingContextDeprecated)
-@property (nonatomic) CGFloat minimumTrackingAdjustment NS_DEPRECATED_IOS(6_0,7_0) __TVOS_PROHIBITED;
-@property (nonatomic, readonly) CGFloat actualTrackingAdjustment NS_DEPRECATED_IOS(6_0,7_0) __TVOS_PROHIBITED;
+@property (nonatomic) CGFloat minimumTrackingAdjustment NS_DEPRECATED_IOS(6_0,7_0) __TVOS_PROHIBITED API_UNAVAILABLE(macos);
+@property (nonatomic, readonly) CGFloat actualTrackingAdjustment NS_DEPRECATED_IOS(6_0,7_0) __TVOS_PROHIBITED API_UNAVAILABLE(macos);
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSStringDrawing.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h	2018-03-14 01:39:08.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h	2018-05-31 01:39:52.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSText.h>)
 //
 //  NSText.h
 //  UIKit
@@ -16,7 +17,7 @@
 /* Values for NSTextAlignment */
 typedef NS_ENUM(NSInteger, NSTextAlignment) {
     NSTextAlignmentLeft      = 0,    // Visually left aligned
-#if TARGET_OS_IPHONE
+#if TARGET_OS_IPHONE && !0
     NSTextAlignmentCenter    = 1,    // Visually centered
     NSTextAlignmentRight     = 2,    // Visually right aligned
 #else /* !TARGET_OS_IPHONE */
@@ -28,6 +29,7 @@
 } NS_ENUM_AVAILABLE_IOS(6_0);
 
 #if __has_include(<CoreText/CTParagraphStyle.h>)
+UIKIT_SWIFT_FORWARD_DECLARE(typedef CF_ENUM(uint8_t, CTTextAlignment))
 UIKIT_EXTERN CTTextAlignment NSTextAlignmentToCTTextAlignment(NSTextAlignment nsTextAlignment) NS_AVAILABLE_IOS(6_0);
 UIKIT_EXTERN NSTextAlignment NSTextAlignmentFromCTTextAlignment(CTTextAlignment ctTextAlignment) NS_AVAILABLE_IOS(6_0);
 #endif
@@ -40,3 +42,7 @@
 } NS_ENUM_AVAILABLE_IOS(6_0);
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSText.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h	2018-05-30 21:11:06.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibilityConstants.h>)
 //
 //  UIAccessibilityConstants.h
 //  UIKit
@@ -24,7 +25,7 @@
  will cause accessibility clients to incorrectly interpret the element.
  Use common sense when combining traits.
  */
-typedef uint64_t UIAccessibilityTraits;
+typedef uint64_t UIAccessibilityTraits NS_TYPED_ENUM;
 
 // Used when the element has no traits.
 UIKIT_EXTERN UIAccessibilityTraits UIAccessibilityTraitNone;
@@ -71,7 +72,7 @@
 UIKIT_EXTERN UIAccessibilityTraits UIAccessibilityTraitNotEnabled;
 
 /*
- Used when the element frequently updates its label or value, but too often to send notifications. 
+ Used when the element frequently updates its label or value, but too often to send notifications.
  Allows an accessibility client to poll for changes. A stopwatch would be an example.
  */
 UIKIT_EXTERN UIAccessibilityTraits UIAccessibilityTraitUpdatesFrequently;
@@ -111,7 +112,7 @@
  following notifications may be posted to accommodate custom controls
  and events.
  */
-typedef uint32_t UIAccessibilityNotifications;
+typedef uint32_t UIAccessibilityNotifications NS_TYPED_ENUM;
 
 /*
  Should be posted when a new view appears that encompasses a major portion of the screen.
@@ -134,10 +135,33 @@
 UIKIT_EXTERN UIAccessibilityNotifications UIAccessibilityAnnouncementNotification NS_AVAILABLE_IOS(4_0);
 
 /*
+ Should be posted after accessibilityScroll: is called and the scrolling action has completed.
+ A string representing the status of the new scroll position should be used as the argument
+ (e.g. "Page 2 of 5"). If the same status is used repeatedly, the assistive technology will
+ indicate a border has been reached.
+ The argument is a NSString.
+ */
+UIKIT_EXTERN UIAccessibilityNotifications UIAccessibilityPageScrolledNotification NS_AVAILABLE_IOS(4_2);
+
+/*
+ Should be posted to pause an assistive technology's operations temporarily.
+ For example, you may want to pause scanning in Switch Control while your app plays an animation.
+ An identifier representing the assistive technology should be used as the argument.
+ Currently, these notifications only apply to Switch Control.
+ The notifications must be balanced.  That is, every UIAccessibilityPauseAssistiveTechnologyNotification
+ should be followed by a matching UIAccessibilityResumeAssistiveTechnologyNotification with the same argument.
+ If the user performs an action that requires the assistive technology to resume operations,
+ it may do so before it receives the corresponding UIAccessibilityResumeAssistiveTechnologyNotification.
+ The argument is a NSString.
+ */
+UIKIT_EXTERN UIAccessibilityNotifications UIAccessibilityPauseAssistiveTechnologyNotification NS_AVAILABLE_IOS(8_0);
+UIKIT_EXTERN UIAccessibilityNotifications UIAccessibilityResumeAssistiveTechnologyNotification NS_AVAILABLE_IOS(8_0);
+
+/*
  Listen for this notification to know when VoiceOver finishes outputting an announcement. 
  The userInfo dictionary contains UIAccessibilityAnnouncementKeyString and UIAccessibilityAnnouncementKeyWasSuccessful.
  */
-UIKIT_EXTERN NSString *const UIAccessibilityAnnouncementDidFinishNotification NS_AVAILABLE_IOS(6_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityAnnouncementDidFinishNotification NS_AVAILABLE_IOS(6_0);
 
 // The corresponding value is the string that was used for the announcement.
 UIKIT_EXTERN NSString *const UIAccessibilityAnnouncementKeyStringValue NS_AVAILABLE_IOS(6_0);
@@ -148,7 +172,7 @@
 
 // In order to know when an assistive technology has focused on an element listen to this notification
 // The newly focused element will be referenced by UIAccessibilityElementFocusedKeyElement in the userInfo dictionary.
-UIKIT_EXTERN NSString *const UIAccessibilityElementFocusedNotification NS_AVAILABLE_IOS(9_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityElementFocusedNotification NS_AVAILABLE_IOS(9_0);
 
 // The corresponding value is the element that is now focused by the assistive technology.
 UIKIT_EXTERN NSString *const UIAccessibilityFocusedElementKey NS_AVAILABLE_IOS(9_0);
@@ -159,37 +183,16 @@
 // The corresponding value is the identifier of the assistive technology
 UIKIT_EXTERN NSString *const UIAccessibilityAssistiveTechnologyKey NS_AVAILABLE_IOS(9_0);
 
-/*
- Should be posted after accessibilityScroll: is called and the scrolling action has completed. 
- A string representing the status of the new scroll position should be used as the argument 
- (e.g. "Page 2 of 5"). If the same status is used repeatedly, the assistive technology will 
- indicate a border has been reached.
- The argument is a NSString.
- */
-UIKIT_EXTERN UIAccessibilityNotifications UIAccessibilityPageScrolledNotification NS_AVAILABLE_IOS(4_2);
-
-/*
- Should be posted to pause an assistive technology's operations temporarily.
- For example, you may want to pause scanning in Switch Control while your app plays an animation.
- An identifier representing the assistive technology should be used as the argument.
- Currently, these notifications only apply to Switch Control.
- The notifications must be balanced.  That is, every UIAccessibilityPauseAssistiveTechnologyNotification
- should be followed by a matching UIAccessibilityResumeAssistiveTechnologyNotification with the same argument.
- If the user performs an action that requires the assistive technology to resume operations,
- it may do so before it receives the corresponding UIAccessibilityResumeAssistiveTechnologyNotification.
- The argument is a NSString.
- */
-UIKIT_EXTERN UIAccessibilityNotifications UIAccessibilityPauseAssistiveTechnologyNotification NS_AVAILABLE_IOS(8_0);
-UIKIT_EXTERN UIAccessibilityNotifications UIAccessibilityResumeAssistiveTechnologyNotification NS_AVAILABLE_IOS(8_0);
+typedef NSString * UIAccessibilityAssistiveTechnologyIdentifier NS_TYPED_ENUM;
 
 /*
  The following identifier should be used as the argument when posting a UIAccessibilityPauseAssistiveTechnologyNotification
  or a UIAccessibilityResumeAssistiveTechnologyNotification.
  */
-UIKIT_EXTERN NSString *const UIAccessibilityNotificationSwitchControlIdentifier NS_AVAILABLE_IOS(8_0);
+UIKIT_EXTERN UIAccessibilityAssistiveTechnologyIdentifier const UIAccessibilityNotificationSwitchControlIdentifier NS_AVAILABLE_IOS(8_0);
 
 // Used to identify VoiceOver as the assistive technology.
-UIKIT_EXTERN NSString *const UIAccessibilityNotificationVoiceOverIdentifier NS_AVAILABLE_IOS(9_0);
+UIKIT_EXTERN UIAccessibilityAssistiveTechnologyIdentifier const UIAccessibilityNotificationVoiceOverIdentifier NS_AVAILABLE_IOS(9_0);
 
 
 /*
@@ -233,24 +236,24 @@
 // If YES, then all punctuation will be spoken (e.g. when displaying code).
 // If NO, then no punctuation will be spoken.
 // By default, if this attribute is not present, the user's settings will be used.
-UIKIT_EXTERN NSString *const UIAccessibilitySpeechAttributePunctuation NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN NSAttributedStringKey const UIAccessibilitySpeechAttributePunctuation NS_AVAILABLE_IOS(7_0);
 
 // Use an NSString with a BCP-47 language code to identify the language of a segment of a string.
-UIKIT_EXTERN NSString *const UIAccessibilitySpeechAttributeLanguage NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN NSAttributedStringKey const UIAccessibilitySpeechAttributeLanguage NS_AVAILABLE_IOS(7_0);
 
 // Use an NSNumber with a value between [0-2] that specifies the pitch.
 // For example, you may want to lower the pitch when an object is deleted, or raise the pitch if an object is inserted.
 // Default value == 1.0f.
-UIKIT_EXTERN NSString *const UIAccessibilitySpeechAttributePitch NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN NSAttributedStringKey const UIAccessibilitySpeechAttributePitch NS_AVAILABLE_IOS(7_0);
 
 // The corresponding value for this key should be a NSNumber with a YES or NO value.
 // If YES, then this announcement will be queued behind existing speech; if NO, then it will interrupt existing speech.
 // Default behavior is to interrupt existing speech.
-UIKIT_EXTERN NSString *const UIAccessibilitySpeechAttributeQueueAnnouncement NS_AVAILABLE_IOS(11_0);
+UIKIT_EXTERN NSAttributedStringKey const UIAccessibilitySpeechAttributeQueueAnnouncement NS_AVAILABLE_IOS(11_0);
 
 // Use an NSString, containing International Phonetic Alphabet (IPA) symbols.
 // Controls the pronunciation of a word or phrase, e.g. a proper name.
-UIKIT_EXTERN NSString *const UIAccessibilitySpeechAttributeIPANotation NS_AVAILABLE_IOS(11_0);
+UIKIT_EXTERN NSAttributedStringKey const UIAccessibilitySpeechAttributeIPANotation NS_AVAILABLE_IOS(11_0);
 
 /*
  Accessibility Text Attributes
@@ -264,11 +267,20 @@
  */
 
 // Use an NSNumber where the value is [0, 6]. Use 0 to indicate the absence of a specific heading level.
-UIKIT_EXTERN NSString *const UIAccessibilityTextAttributeHeadingLevel NS_AVAILABLE_IOS(11_0);
+UIKIT_EXTERN NSAttributedStringKey const UIAccessibilityTextAttributeHeadingLevel NS_AVAILABLE_IOS(11_0);
 
 // Use an NSArray of localized NSStrings to convey custom text attributes.
 // For example, a range of text may have multiple custom 'annotation styles, which can be described with this key.
-UIKIT_EXTERN NSString *const UIAccessibilityTextAttributeCustom NS_AVAILABLE_IOS(11_0);
+UIKIT_EXTERN NSAttributedStringKey const UIAccessibilityTextAttributeCustom NS_AVAILABLE_IOS(11_0);
+
+#ifdef __swift__
+// This struct is not available in Objective-C. Its only purpose is to create a namespace for accessibility symbols in Swift.
+typedef struct UIAccessibility { void *_reserved; } UIAccessibility;
+#endif
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIAccessibilityConstants.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h	2018-03-14 01:39:08.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h	2018-05-31 01:39:52.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIBezierPath.h>)
 //
 //  UIBezierPath.h
 //  UIKit
@@ -93,3 +94,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIBezierPath.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIColor.h>)
 //
 //  UIColor.h
 //  UIKit
@@ -7,10 +8,10 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
+#import <UIKit/UIKitDefines.h>
 #if __has_include(<CoreImage/CoreImage.h>)
 #import <CoreImage/CoreImage.h>
 #endif
-#import <UIKit/UIKitDefines.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -123,3 +124,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIColor.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h	2018-03-14 01:39:09.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h	2018-05-31 01:39:52.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFont.h>)
 //
 //  UIFont.h
 //  UIKit
@@ -78,3 +79,7 @@
 NS_ASSUME_NONNULL_END
 
  
+
+#else
+#import <UIKitCore/UIFont.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFontDescriptor.h>)
 //
 //  UIFontDescriptor.h
 //  UIKit
@@ -47,14 +48,14 @@
 
 typedef NSUInteger UIFontDescriptorClass;
 #if UIKIT_STRING_ENUMS
-typedef NSString * UIFontTextStyle NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * UIFontTextStyle NS_TYPED_ENUM;
 #else
 typedef NSString * UIFontTextStyle;
 #endif
-typedef NSString * UIFontDescriptorAttributeName NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * UIFontDescriptorTraitKey NS_STRING_ENUM;
-typedef NSString * UIFontDescriptorFeatureKey NS_EXTENSIBLE_STRING_ENUM;
-typedef CGFloat UIFontWeight _NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * UIFontDescriptorAttributeName NS_TYPED_ENUM;
+typedef NSString * UIFontDescriptorTraitKey NS_TYPED_ENUM;
+typedef NSString * UIFontDescriptorFeatureKey NS_TYPED_EXTENSIBLE_ENUM;
+typedef CGFloat UIFontWeight NS_TYPED_EXTENSIBLE_ENUM;
 
 @class NSMutableDictionary, NSDictionary, NSArray, NSSet, UITraitCollection;
 
@@ -124,7 +125,7 @@
     
 // Font traits keys
 // This key is used with a trait dictionary to get the symbolic traits value as an NSNumber.
-UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontSymbolicTrait NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorTraitKey const UIFontSymbolicTrait NS_AVAILABLE_IOS(7_0);
 
 // This key is used with a trait dictionary to get the normalized weight value as an NSNumber. The valid value range is from -1.0 to 1.0. The value of 0.0 corresponds to the regular or medium font weight.
 UIKIT_EXTERN UIFontDescriptorTraitKey const UIFontWeightTrait NS_AVAILABLE_IOS(7_0);
@@ -155,7 +156,7 @@
 UIKIT_EXTERN UIFontDescriptorFeatureKey const UIFontFeatureSelectorIdentifierKey NS_AVAILABLE_IOS(7_0);
 
 // Font text styles, semantic descriptions of the intended use for a font returned by +[UIFont preferredFontForTextStyle:]
-UIKIT_EXTERN UIFontTextStyle const UIFontTextStyleLargeTitle API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+UIKIT_EXTERN UIFontTextStyle const UIFontTextStyleLargeTitle API_AVAILABLE(ios(11.0), watchos(5.0)) API_UNAVAILABLE(tvos);
 UIKIT_EXTERN UIFontTextStyle const UIFontTextStyleTitle1 NS_AVAILABLE_IOS(9_0);
 UIKIT_EXTERN UIFontTextStyle const UIFontTextStyleTitle2 NS_AVAILABLE_IOS(9_0);
 UIKIT_EXTERN UIFontTextStyle const UIFontTextStyleTitle3 NS_AVAILABLE_IOS(9_0);
@@ -169,3 +170,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIFontDescriptor.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h	2018-03-14 01:39:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h	2018-05-31 01:39:52.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFontMetrics.h>)
 //
 //  UIFontMetrics.h
 //  UIKit
@@ -33,3 +34,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIFontMetrics.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2018-05-31 01:41:19.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGeometry.h>)
 //
 //  UIGeometry.h
 //  UIKit
@@ -12,6 +13,9 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+UIKIT_SWIFT_FORWARD_DECLARE(@class NSCoder)
+UIKIT_SWIFT_FORWARD_DECLARE(struct CGRect)
+
 typedef struct UIEdgeInsets {
     CGFloat top, left, bottom, right;  // specify amount to inset (positive) for each of the edges. values can be negative to 'outset'
 } UIEdgeInsets;
@@ -73,9 +77,9 @@
 }
 
 #if UIKIT_REMOVE_ZERO_FROM_SWIFT
-UIKIT_EXTERN const UIEdgeInsets UIEdgeInsetsZero NS_SWIFT_UNAVAILABLE("Use UIEdgeInsets.zero instead");
+UIKIT_EXTERN const UIEdgeInsets UIEdgeInsetsZero;
 UIKIT_EXTERN const NSDirectionalEdgeInsets NSDirectionalEdgeInsetsZero API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
-UIKIT_EXTERN const UIOffset UIOffsetZero NS_SWIFT_UNAVAILABLE("Use UIOffset.zero instead");
+UIKIT_EXTERN const UIOffset UIOffsetZero;
 #else
 UIKIT_EXTERN const UIEdgeInsets UIEdgeInsetsZero;
 UIKIT_EXTERN const NSDirectionalEdgeInsets NSDirectionalEdgeInsetsZero;
@@ -156,3 +160,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGeometry.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphics.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphics.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphics.h	2018-03-14 01:39:08.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphics.h	2018-05-31 01:39:52.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGraphics.h>)
 //
 //  UIGraphics.h
 //  UIKit
@@ -50,3 +51,7 @@
 UIKIT_EXTERN void UIGraphicsSetPDFContextDestinationForRect(NSString *name, CGRect rect) NS_AVAILABLE_IOS(3_2);
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGraphics.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2018-03-14 01:17:36.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2018-05-30 21:11:33.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIImage.h>)
 //
 //  UIImage.h
 //  UIKit
@@ -182,3 +183,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIImage.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2018-03-14 01:39:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2018-05-24 23:27:56.000000000 -0700
@@ -42,24 +42,24 @@
 - Name: NSLayoutXAxisAnchor
   Methods:
   - Selector: 'constraintEqualToSystemSpacingAfterAnchor:multiplier:'
-    SwiftName: constraintEqualToSystemSpacingAfter(_:multiplier:)
+    SwiftName: constraint(equalToSystemSpacingAfter:multiplier:)
     MethodKind: Instance
   - Selector: 'constraintGreaterThanOrEqualToSystemSpacingAfterAnchor:multiplier:'
-    SwiftName: constraintGreaterThanOrEqualToSystemSpacingAfter(_:multiplier:)
+    SwiftName: constraint(greaterThanOrEqualToSystemSpacingAfter:multiplier:)
     MethodKind: Instance
   - Selector: 'constraintLessThanOrEqualToSystemSpacingAfterAnchor:multiplier:'
-    SwiftName: constraintLessThanOrEqualToSystemSpacingAfter(_:multiplier:)
+    SwiftName: constraint(lessThanOrEqualToSystemSpacingAfter:multiplier:)
     MethodKind: Instance
 - Name: NSLayoutYAxisAnchor
   Methods:
   - Selector: 'constraintEqualToSystemSpacingBelowAnchor:multiplier:'
-    SwiftName: constraintEqualToSystemSpacingBelow(_:multiplier:)
+    SwiftName: constraint(equalToSystemSpacingBelow:multiplier:)
     MethodKind: Instance
   - Selector: 'constraintGreaterThanOrEqualToSystemSpacingBelowAnchor:multiplier:'
-    SwiftName: constraintGreaterThanOrEqualToSystemSpacingBelow(_:multiplier:)
+    SwiftName: constraint(greaterThanOrEqualToSystemSpacingBelow:multiplier:)
     MethodKind: Instance
   - Selector: 'constraintLessThanOrEqualToSystemSpacingBelowAnchor:multiplier:'
-    SwiftName: constraintLessThanOrEqualToSystemSpacingBelow(_:multiplier:)
+    SwiftName: constraint(lessThanOrEqualToSystemSpacingBelow:multiplier:)
     MethodKind: Instance
 - Name: NSLayoutDimension
   Methods:
@@ -309,6 +309,12 @@
   - Selector: 'willMoveToWindow:'
     SwiftName: willMove(toWindow:)
     MethodKind: Instance
+  - Selector: 'bringSubviewToFront:'
+    SwiftName: bringSubviewToFront(_:)
+    MethodKind: Instance
+  - Selector: 'sendSubviewToBack:'
+    SwiftName: sendSubviewToBack(_:)
+    MethodKind: Instance
   - Selector: 'viewWithTag:'
     SwiftName: viewWithTag(_:)
     MethodKind: Instance
@@ -321,6 +327,48 @@
     SwiftName: presentedViewController
   - Name: presentingViewController
     SwiftName: presentingViewController
+  - Name: childViewControllers
+    SwiftName: children
+  - Name: childViewControllerForStatusBarHidden
+    SwiftName: childForStatusBarHidden
+  - Name: childViewControllerForStatusBarStyle
+    SwiftName: childForStatusBarStyle
+  - Name: childViewControllerForScreenEdgesDeferringSystemGestures
+    SwiftName: childForScreenEdgesDeferringSystemGestures
+  - Name: childViewControllerForHomeIndicatorAutoHidden
+    SwiftName: childForHomeIndicatorAutoHidden
+  - Name: movingToParentViewController
+    SwiftName: isMovingToParent
+  - Name: movingFromParentViewController
+    SwiftName: isMovingFromParent
+  Methods:
+  - Selector: 'addChildViewController:'
+    SwiftName: addChild(_:)
+    MethodKind: Instance
+  - Selector: 'removeFromParentViewController'
+    SwiftName: removeFromParent()
+    MethodKind: Instance
+  - Selector: 'allowedChildViewControllersForUnwindingFromSource:'
+    SwiftName: allowedChildrenForUnwinding(from:)
+    MethodKind: Instance
+  - Selector: 'childViewControllerContainingSegueSource:'
+    SwiftName: childContaining(_:)
+    MethodKind: Instance
+  - Selector: 'unwindForSegue:towardsViewController:'
+    SwiftName: unwind(for:towards:)
+    MethodKind: Instance
+  - Selector: 'setOverrideTraitCollection:forChildViewController:'
+    SwiftName: setOverrideTraitCollection(_:forChild:)
+    MethodKind: Instance
+  - Selector: 'overrideTraitCollectionForChildViewController:'
+    SwiftName: overrideTraitCollection(forChild:)
+    MethodKind: Instance
+  - Selector: 'willMoveToParentViewController:'
+    SwiftName: willMove(toParent:)
+    MethodKind: Instance
+  - Selector: 'didMoveToParentViewController:'
+    SwiftName: didMove(toParent:)
+    MethodKind: Instance
 - Name: UIVibrancyEffect
   Methods:
   - Selector: 'effectForBlurEffect:'
@@ -561,6 +609,257 @@
   SwiftName: NSLayoutManager.ControlCharacterAction
 - Name: NSTypesetterBehavior
   SwiftName: NSLayoutManager.TypesetterBehavior
+- Name: UIGraphicsImageRendererFormatRange
+  SwiftName: UIGraphicsImageRendererFormat.Range
+# Swift 4.2 Renames
+- Name: UIApplicationState
+  SwiftName: UIApplication.State
+- Name: UIDeviceBatteryState
+  SwiftName: UIDevice.BatteryState
+- Name: UIDocumentChangeKind
+  SwiftName: UIDocument.ChangeKind
+- Name: UIDocumentSaveOperation
+  SwiftName: UIDocument.SaveOperation
+- Name: UIDocumentState
+  SwiftName: UIDocument.State
+- Name: UIActivityCategory
+  SwiftName: UIActivity.Category
+- Name: UIViewContentMode
+  SwiftName: UIView.ContentMode
+- Name: UIViewAnimationOptions
+  SwiftName: UIView.AnimationOptions
+- Name: UIViewAnimationCurve
+  SwiftName: UIView.AnimationCurve
+- Name: UIViewAnimationTransition
+  SwiftName: UIView.AnimationTransition
+- Name: UISystemAnimation
+  SwiftName: UIView.SystemAnimation
+- Name: UIViewKeyframeAnimationOptions
+  SwiftName: UIView.KeyframeAnimationOptions
+- Name: UIViewTintAdjustmentMode
+  SwiftName: UIView.TintAdjustmentMode
+- Name: UIViewAutoresizing
+  SwiftName: UIView.AutoresizingMask
+- Name: UICollectionViewReorderingCadence
+  SwiftName: UICollectionView.ReorderingCadence
+- Name: UICollectionViewScrollPosition
+  SwiftName: UICollectionView.ScrollPosition
+- Name: UICollectionViewScrollDirection
+  SwiftName: UICollectionView.ScrollDirection
+- Name: UICollectionElementCategory
+  SwiftName: UICollectionView.ElementCategory
+- Name: UICollectionViewCellDragState
+  SwiftName: UICollectionViewCell.DragState
+- Name: UICollectionViewFlowLayoutSectionInsetReference
+  SwiftName: UICollectionViewFlowLayout.SectionInsetReference
+- Name: UICollectionUpdateAction
+  SwiftName: UICollectionViewUpdateItem.Action
+- Name: UICollectionViewDropIntent
+  SwiftName: UICollectionViewDropProposal.Intent
+- Name: UITableViewSeparatorInsetReference
+  SwiftName: UITableView.SeparatorInsetReference
+- Name: UITableViewStyle
+  SwiftName: UITableView.Style
+- Name: UITableViewScrollPosition
+  SwiftName: UITableView.ScrollPosition
+- Name: UITableViewRowAnimation
+  SwiftName: UITableView.RowAnimation
+- Name: UITableViewCellDragState
+  SwiftName: UITableViewCell.DragState
+- Name: UITableViewCellStyle
+  SwiftName: UITableViewCell.CellStyle
+- Name: UITableViewCellSelectionStyle
+  SwiftName: UITableViewCell.SelectionStyle
+- Name: UITableViewCellEditingStyle
+  SwiftName: UITableViewCell.EditingStyle
+- Name: UITableViewCellAccessoryType
+  SwiftName: UITableViewCell.AccessoryType
+- Name: UITableViewCellSeparatorStyle
+  SwiftName: UITableViewCell.SeparatorStyle
+- Name: UITableViewCellFocusStyle
+  SwiftName: UITableViewCell.FocusStyle
+- Name: UITableViewCellStateMask
+  SwiftName: UITableViewCell.StateMask
+- Name: UITableViewRowActionStyle
+  SwiftName: UITableViewRowAction.Style
+- Name: UITableViewDropIntent
+  SwiftName: UITableViewDropProposal.Intent
+- Name: UIStackViewDistribution
+  SwiftName: UIStackView.Distribution
+- Name: UIStackViewAlignment
+  SwiftName: UIStackView.Alignment
+- Name: UIScrollViewContentInsetAdjustmentBehavior
+  SwiftName: UIScrollView.ContentInsetAdjustmentBehavior
+- Name: UIScrollViewIndicatorStyle
+  SwiftName: UIScrollView.IndicatorStyle
+- Name: UIScrollViewKeyboardDismissMode
+  SwiftName: UIScrollView.KeyboardDismissMode
+- Name: UIScrollViewIndexDisplayMode
+  SwiftName: UIScrollView.IndexDisplayMode
+- Name: UIActivityIndicatorViewStyle
+  SwiftName: UIActivityIndicatorView.Style
+- Name: UIProgressViewStyle
+  SwiftName: UIProgressView.Style
+- Name: UIWebViewNavigationType
+  SwiftName: UIWebView.NavigationType
+- Name: UIWebPaginationBreakingMode
+  SwiftName: UIWebView.PaginationBreakingMode
+- Name: UIWebPaginationMode
+  SwiftName: UIWebView.PaginationMode
+- Name: UIControlContentVerticalAlignment
+  SwiftName: UIControl.ContentVerticalAlignment
+- Name: UIControlContentHorizontalAlignment
+  SwiftName: UIControl.ContentHorizontalAlignment
+- Name: UIControlEvents
+  SwiftName: UIControl.Event
+- Name: UIControlState
+  SwiftName: UIControl.State
+- Name: UIButtonType
+  SwiftName: UIButton.ButtonType
+- Name: UIDatePickerMode
+  SwiftName: UIDatePicker.Mode
+- Name: UISegmentedControlSegment
+  SwiftName: UISegmentedControl.Segment
+- Name: UITextBorderStyle
+  SwiftName: UITextField.BorderStyle
+- Name: UITextFieldViewMode
+  SwiftName: UITextField.ViewMode
+- Name: UITextFieldDidEndEditingReason
+  SwiftName: UITextField.DidEndEditingReason
+- Name: UITextDropAction
+  SwiftName: UITextDropProposal.Action
+- Name: UITextDropPerformer
+  SwiftName: UITextDropProposal.Performer
+- Name: UITextDropProgressMode
+  SwiftName: UITextDropProposal.ProgressMode
+- Name: UIBlurEffectStyle
+  SwiftName: UIBlurEffect.Style
+- Name: UIBarButtonSystemItem
+  SwiftName: UIBarButtonItem.SystemItem
+- Name: UIBarButtonItemStyle
+  SwiftName: UIBarButtonItem.Style
+- Name: UISearchBarIcon
+  SwiftName: UISearchBar.Icon
+- Name: UISearchBarStyle
+  SwiftName: UISearchBar.Style
+- Name: UITabBarItemPositioning
+  SwiftName: UITabBar.ItemPositioning
+- Name: UITabBarSystemItem
+  SwiftName: UITabBarItem.SystemItem
+- Name: UISplitViewControllerPrimaryEdge
+  SwiftName: UISplitViewController.PrimaryEdge
+- Name: UISplitViewControllerDisplayMode
+  SwiftName: UISplitViewController.DisplayMode
+- Name: UINavigationControllerOperation
+  SwiftName: UINavigationController.Operation
+- Name: UIPageViewControllerNavigationOrientation
+  SwiftName: UIPageViewController.NavigationOrientation
+- Name: UIPageViewControllerNavigationDirection
+  SwiftName: UIPageViewController.NavigationDirection
+- Name: UIPageViewControllerTransitionStyle
+  SwiftName: UIPageViewController.TransitionStyle
+- Name: UIPageViewControllerSpineLocation
+  SwiftName: UIPageViewController.SpineLocation
+- Name: UIImagePickerControllerSourceType
+  SwiftName: UIImagePickerController.SourceType
+- Name: UIImagePickerControllerQualityType
+  SwiftName: UIImagePickerController.QualityType
+- Name: UIImagePickerControllerCameraDevice
+  SwiftName: UIImagePickerController.CameraDevice
+- Name: UIImagePickerControllerCameraCaptureMode
+  SwiftName: UIImagePickerController.CameraCaptureMode
+- Name: UIImagePickerControllerCameraFlashMode
+  SwiftName: UIImagePickerController.CameraFlashMode
+- Name: UIImagePickerControllerImageURLExportPreset
+  SwiftName: UIImagePickerController.ImageURLExportPreset
+- Name: UICloudSharingPermissionOptions
+  SwiftName: UICloudSharingController.PermissionOptions
+- Name: UIDocumentBrowserError
+  SwiftName: UIDocumentBrowserViewController.Error
+- Name: NSLayoutRelation
+  SwiftName: NSLayoutConstraint.Relation
+- Name: NSLayoutAttribute
+  SwiftName: NSLayoutConstraint.Attribute
+- Name: NSLayoutFormatOptions
+  SwiftName: NSLayoutConstraint.FormatOptions
+- Name: UILayoutConstraintAxis
+  SwiftName: NSLayoutConstraint.Axis
+- Name: UIAttachmentBehaviorType
+  SwiftName: UIAttachmentBehavior.AttachmentType
+- Name: UICollisionBehaviorMode
+  SwiftName: UICollisionBehavior.Mode
+- Name: UIPushBehaviorMode
+  SwiftName: UIPushBehavior.Mode
+- Name: UIInterpolatingMotionEffectType
+  SwiftName: UIInterpolatingMotionEffect.EffectType
+- Name: UIImpactFeedbackStyle
+  SwiftName: UIImpactFeedbackGenerator.FeedbackStyle
+- Name: UINotificationFeedbackType
+  SwiftName: UINotificationFeedbackGenerator.FeedbackType
+- Name: UIAlertControllerStyle
+  SwiftName: UIAlertController.Style
+- Name: UIAlertActionStyle
+  SwiftName: UIAlertAction.Style
+- Name: UIScreenOverscanCompensation
+  SwiftName: UIScreen.OverscanCompensation
+- Name: UIEventType
+  SwiftName: UIEvent.EventType
+- Name: UIEventSubtype
+  SwiftName: UIEvent.EventSubtype
+- Name: UITouchType
+  SwiftName: UITouch.TouchType
+- Name: UITouchPhase
+  SwiftName: UITouch.Phase
+- Name: UITouchProperties
+  SwiftName: UITouch.Properties
+- Name: UIPressType
+  SwiftName: UIPress.PressType
+- Name: UIPressPhase
+  SwiftName: UIPress.Phase
+- Name: UISwipeGestureRecognizerDirection
+  SwiftName: UISwipeGestureRecognizer.Direction
+- Name: UIGestureRecognizerState
+  SwiftName: UIGestureRecognizer.State
+- Name: UIPreferredPresentationStyle
+  SwiftName: NSItemProvider.PreferredPresentationStyle
+- Name: UIPreviewActionStyle
+  SwiftName: UIPreviewAction.Style
+- Name: UIApplicationShortcutIconType
+  SwiftName: UIApplicationShortcutIcon.IconType
+- Name: UIMenuControllerArrowDirection
+  SwiftName: UIMenuController.ArrowDirection
+- Name: UIInputViewStyle
+  SwiftName: UIInputView.Style
+- Name: UIAccessibilityCustomSystemRotorType
+  SwiftName: UIAccessibilityCustomRotor.SystemRotorType
+- Name: UIAccessibilityCustomRotorDirection
+  SwiftName: UIAccessibilityCustomRotor.Direction
+- Name: UIImageOrientation
+  SwiftName: UIImage.Orientation
+- Name: UIImageResizingMode
+  SwiftName: UIImage.ResizingMode
+- Name: UIImageRenderingMode
+  SwiftName: UIImage.RenderingMode
+- Name: UIPrinterCutterBehavior
+  SwiftName: UIPrinter.CutterBehavior
+- Name: UIPrinterJobTypes
+  SwiftName: UIPrinter.JobTypes
+- Name: UIPrintInfoDuplex
+  SwiftName: UIPrintInfo.Duplex
+- Name: UIPrintInfoOrientation
+  SwiftName: UIPrintInfo.Orientation
+- Name: UIPrintInfoOutputType
+  SwiftName: UIPrintInfo.OutputType
+- Name: UIFontDescriptorSymbolicTraits
+  SwiftName: UIFontDescriptor.SymbolicTraits
+- Name: NSTextStorageEditActions
+  SwiftName: NSTextStorage.EditActions
+- Name: UIAccessibilityZoomType
+  SwiftName: UIAccessibility.ZoomType
+- Name: UIAccessibilityHearingDeviceEar
+  SwiftName: UIAccessibility.HearingDeviceEar
+- Name: UIGuidedAccessRestrictionState
+  SwiftName: UIAccessibility.GuidedAccessRestrictionState
 Typedefs:
 - Name: NSAttributedStringDocumentAttributeKey
   SwiftName: NSAttributedString.DocumentAttributeKey
@@ -582,9 +881,67 @@
   SwiftName: UIFontDescriptor.FeatureKey
 - Name: UIFontWeight
   SwiftName: UIFont.Weight
+# Swift 4.2 Renames
+- Name: UIActivityType
+  SwiftName: UIActivity.ActivityType
+- Name: UIActivityViewControllerCompletionWithItemsHandler
+  SwiftName: UIActivityViewController.CompletionWithItemsHandler
+- Name: UIActivityViewControllerCompletionHandler
+  SwiftName: UIActivityViewController.CompletionHandler
+- Name: UIApplicationLaunchOptionsKey
+  SwiftName: UIApplication.LaunchOptionsKey
+- Name: UIApplicationOpenURLOptionsKey
+  SwiftName: UIApplication.OpenURLOptionsKey
+- Name: UIApplicationExtensionPointIdentifier
+  SwiftName: UIApplication.ExtensionPointIdentifier
+- Name: UICollectionViewLayoutInteractiveTransitionCompletion
+  SwiftName: UICollectionView.LayoutInteractiveTransitionCompletion
+- Name: UIContextualActionHandler
+  SwiftName: UIContextualAction.Handler
+- Name: UIFontTextStyle
+  SwiftName: UIFont.TextStyle
+- Name: UIFontDescriptorClass
+  SwiftName: UIFontDescriptor.Class
+- Name: UIGraphicsImageDrawingActions
+  SwiftName: UIGraphicsImageRenderer.DrawingActions
+- Name: UIGraphicsPDFDrawingActions
+  SwiftName: UIGraphicsPDFRenderer.DrawingActions
+- Name: UIPasteboardName
+  SwiftName: UIPasteboard.Name
+- Name: UIPasteboardOption
+  SwiftName: UIPasteboard.OptionsKey
+- Name: UIPrintInteractionCompletionHandler
+  SwiftName: UIPrintInteractionController.CompletionHandler
+- Name: UIPrinterPickerCompletionHandler
+  SwiftName: UIPrinterPickerController.CompletionHandler
+- Name: UIWindowLevel
+  SwiftName: UIWindow.Level
+- Name: UIAccessibilityNotifications
+  SwiftName: UIAccessibility.Notification
+- Name: UIAccessibilityCustomRotorSearch
+  SwiftName: UIAccessibilityCustomRotor.Search
+# Swift 4.2 New
+- Name: UIApplicationOpenExternalURLOptionsKey
+  SwiftName: UIApplication.OpenExternalURLOptionsKey
+- Name: UINibOptionsKey
+  SwiftName: UINib.OptionsKey
+- Name: UIPageViewControllerOptionsKey
+  SwiftName: UIPageViewController.OptionsKey
+- Name: UIImagePickerControllerInfoKey
+  SwiftName: UIImagePickerController.InfoKey
+- Name: UIScrollViewDecelerationRate
+  SwiftName: UIScrollView.DecelerationRate
+- Name: UIAccessibilityAssistiveTechnologyIdentifier
+  SwiftName: UIAccessibility.AssistiveTechnologyIdentifier
 Enumerators:
 - Name: NSLayoutFormatDirectionLeadingToTrailing
   SwiftName: directionLeadingToTrailing
+- Name: NSUnderlineStyleSingle
+  SwiftName: single
+- Name: NSUnderlineStyleThick
+  SwiftName: thick
+- Name: NSUnderlineStyleDouble
+  SwiftName: double
 - Name: UIViewAnimationOptionCurveEaseInOut
   SwiftName: curveEaseInOut
 - Name: UIViewKeyframeAnimationOptionCalculationModeLinear
@@ -595,13 +952,29 @@
   SwiftName: normal
 - Name: UIPrinterJobTypeUnknown
   SwiftName: unknown
+- Name: UIPrintingNotAvailableError
+  SwiftName: notAvailable
+- Name: UIPrintNoContentError
+  SwiftName: noContent
+- Name: UIPrintUnknownImageFormatError
+  SwiftName: unknownImageFormat
+- Name: UIPrintJobFailedError
+  SwiftName: jobFailed
 - Name: UIUserInterfaceIdiomTV
   SwiftName: tv
 - Name: UITextDragOptionStripTextColorFromPreviews
   SwiftName: stripTextColorFromPreviews
+- Name: NSAttachmentCharacter
+  SwiftName: NSTextAttachment.character
+- Name: UISegmentedControlNoSegment
+  SwiftName: UISegmentedControl.noSegment
 Globals:
+- Name: UIEdgeInsetsZero
+  SwiftName: UIEdgeInsets.zero
 - Name: NSDirectionalEdgeInsetsZero
   SwiftName: NSDirectionalEdgeInsets.zero
+- Name: UIOffsetZero
+  SwiftName: UIOffset.zero
 - Name: UIStackViewSpacingUseDefault
   SwiftName: UIStackView.spacingUseDefault
 - Name: UIStackViewSpacingUseSystem
@@ -625,15 +998,15 @@
 - Name: NSStrokeColorAttributeName
   SwiftName: strokeColor
 - Name: NSStrokeWidthAttributeName
-  SwiftName: strokeWidth 
+  SwiftName: strokeWidth
 - Name: NSShadowAttributeName
   SwiftName: shadow
 - Name: NSTextEffectAttributeName
-  SwiftName: textEffect 
+  SwiftName: textEffect
 - Name: NSAttachmentAttributeName
-  SwiftName: attachment 
+  SwiftName: attachment
 - Name: NSLinkAttributeName
-  SwiftName: link 
+  SwiftName: link
 - Name: NSBaselineOffsetAttributeName
   SwiftName: baselineOffset
 - Name: NSUnderlineColorAttributeName
@@ -684,7 +1057,7 @@
   SwiftName: columnTerminators
 - Name: NSTextEffectLetterpressStyle
   SwiftName: letterpressStyle
-- Name: NSPaperMarginDocumentAttribute 
+- Name: NSPaperMarginDocumentAttribute
   SwiftName: paperMargin
 - Name: NSDocumentTypeDocumentOption
   SwiftName: documentType
@@ -692,6 +1065,18 @@
   SwiftName: defaultAttributes
 - Name: NSCharacterEncodingDocumentOption
   SwiftName: characterEncoding
+- Name: NSUnderlinePatternSolid
+  Availability: nonswift
+- Name: NSUnderlinePatternDot
+  Availability: nonswift
+- Name: NSUnderlinePatternDash
+  Availability: nonswift
+- Name: NSUnderlinePatternDashDot
+  Availability: nonswift
+- Name: NSUnderlinePatternDashDotDot
+  Availability: nonswift
+- Name: NSUnderlineByWord
+  Availability: nonswift
 - Name: UIFontDescriptorFamilyAttribute
   SwiftName: family
 - Name: UIFontDescriptorNameAttribute
@@ -746,15 +1131,1480 @@
   SwiftName: heavy
 - Name: UIFontWeightBlack
   SwiftName: black
+# Swift 4.2 Renames
+- Name: UIApplicationBackgroundRefreshStatusDidChangeNotification
+  SwiftName: UIApplication.backgroundRefreshStatusDidChangeNotification
+- Name: UIApplicationDidBecomeActiveNotification
+  SwiftName: UIApplication.didBecomeActiveNotification
+- Name: UIApplicationDidChangeStatusBarFrameNotification
+  SwiftName: UIApplication.didChangeStatusBarFrameNotification
+- Name: UIApplicationDidChangeStatusBarOrientationNotification
+  SwiftName: UIApplication.didChangeStatusBarOrientationNotification
+- Name: UIApplicationDidEnterBackgroundNotification
+  SwiftName: UIApplication.didEnterBackgroundNotification
+- Name: UIApplicationDidFinishLaunchingNotification
+  SwiftName: UIApplication.didFinishLaunchingNotification
+- Name: UIApplicationDidReceiveMemoryWarningNotification
+  SwiftName: UIApplication.didReceiveMemoryWarningNotification
+- Name: UIApplicationProtectedDataDidBecomeAvailable
+  SwiftName: UIApplication.protectedDataDidBecomeAvailableNotification
+- Name: UIApplicationProtectedDataWillBecomeUnavailable
+  SwiftName: UIApplication.protectedDataWillBecomeUnavailableNotification
+- Name: UIApplicationSignificantTimeChangeNotification
+  SwiftName: UIApplication.significantTimeChangeNotification
+- Name: UIApplicationUserDidTakeScreenshotNotification
+  SwiftName: UIApplication.userDidTakeScreenshotNotification
+- Name: UIApplicationWillChangeStatusBarOrientationNotification
+  SwiftName: UIApplication.willChangeStatusBarOrientationNotification
+- Name: UIApplicationWillChangeStatusBarFrameNotification
+  SwiftName: UIApplication.willChangeStatusBarFrameNotification
+- Name: UIApplicationWillEnterForegroundNotification
+  SwiftName: UIApplication.willEnterForegroundNotification
+- Name: UIApplicationWillResignActiveNotification
+  SwiftName: UIApplication.willResignActiveNotification
+- Name: UIApplicationWillTerminateNotification
+  SwiftName: UIApplication.willTerminateNotification
+- Name: UIContentSizeCategoryDidChangeNotification
+  SwiftName: UIContentSizeCategory.didChangeNotification
+- Name: UIDeviceBatteryLevelDidChangeNotification
+  SwiftName: UIDevice.batteryLevelDidChangeNotification
+- Name: UIDeviceBatteryStateDidChangeNotification
+  SwiftName: UIDevice.batteryStateDidChangeNotification
+- Name: UIDeviceOrientationDidChangeNotification
+  SwiftName: UIDevice.orientationDidChangeNotification
+- Name: UIDeviceProximityStateDidChangeNotification
+  SwiftName: UIDevice.proximityStateDidChangeNotification
+- Name: UIScreenBrightnessDidChangeNotification
+  SwiftName: UIScreen.brightnessDidChangeNotification
+- Name: UIScreenDidConnectNotification
+  SwiftName: UIScreen.didConnectNotification
+- Name: UIScreenDidDisconnectNotification
+  SwiftName: UIScreen.didDisconnectNotification
+- Name: UIScreenModeDidChangeNotification
+  SwiftName: UIScreen.modeDidChangeNotification
+- Name: UIScreenCapturedDidChangeNotification
+  SwiftName: UIScreen.capturedDidChangeNotification
+- Name: UITableViewSelectionDidChangeNotification
+  SwiftName: UITableView.selectionDidChangeNotification
+- Name: UITextFieldTextDidBeginEditingNotification
+  SwiftName: UITextField.textDidBeginEditingNotification
+- Name: UITextFieldTextDidChangeNotification
+  SwiftName: UITextField.textDidChangeNotification
+- Name: UITextFieldTextDidEndEditingNotification
+  SwiftName: UITextField.textDidEndEditingNotification
+- Name: UITextInputCurrentInputModeDidChangeNotification
+  SwiftName: UITextInputMode.currentInputModeDidChangeNotification
+- Name: UITextViewTextDidBeginEditingNotification
+  SwiftName: UITextView.textDidBeginEditingNotification
+- Name: UITextViewTextDidChangeNotification
+  SwiftName: UITextView.textDidChangeNotification
+- Name: UITextViewTextDidEndEditingNotification
+  SwiftName: UITextView.textDidEndEditingNotification
+- Name: UIViewControllerShowDetailTargetDidChangeNotification
+  SwiftName: UIViewController.showDetailTargetDidChangeNotification
+- Name: UIWindowDidBecomeHiddenNotification
+  SwiftName: UIWindow.didBecomeHiddenNotification
+- Name: UIWindowDidBecomeKeyNotification
+  SwiftName: UIWindow.didBecomeKeyNotification
+- Name: UIWindowDidBecomeVisibleNotification
+  SwiftName: UIWindow.didBecomeVisibleNotification
+- Name: UIWindowDidResignKeyNotification
+  SwiftName: UIWindow.didResignKeyNotification
+- Name: UIDocumentStateChangedNotification
+  SwiftName: UIDocument.stateChangedNotification
+- Name: UIKeyboardDidChangeFrameNotification
+  SwiftName: UIResponder.keyboardDidChangeFrameNotification
+- Name: UIKeyboardDidHideNotification
+  SwiftName: UIResponder.keyboardDidHideNotification
+- Name: UIKeyboardDidShowNotification
+  SwiftName: UIResponder.keyboardDidShowNotification
+- Name: UIKeyboardWillChangeFrameNotification
+  SwiftName: UIResponder.keyboardWillChangeFrameNotification
+- Name: UIKeyboardWillHideNotification
+  SwiftName: UIResponder.keyboardWillHideNotification
+- Name: UIKeyboardWillShowNotification
+  SwiftName: UIResponder.keyboardWillShowNotification
+- Name: UIMenuControllerDidHideMenuNotification
+  SwiftName: UIMenuController.didHideMenuNotification
+- Name: UIMenuControllerDidShowMenuNotification
+  SwiftName: UIMenuController.didShowMenuNotification
+- Name: UIMenuControllerMenuFrameDidChangeNotification
+  SwiftName: UIMenuController.menuFrameDidChangeNotification
+- Name: UIMenuControllerWillHideMenuNotification
+  SwiftName: UIMenuController.willHideMenuNotification
+- Name: UIMenuControllerWillShowMenuNotification
+  SwiftName: UIMenuController.willShowMenuNotification
+- Name: UIPasteboardChangedNotification
+  SwiftName: UIPasteboard.changedNotification
+- Name: UIPasteboardRemovedNotification
+  SwiftName: UIPasteboard.removedNotification
+- Name: UIFocusDidUpdateNotification
+  SwiftName: UIFocusSystem.didUpdateNotification
+- Name: UIFocusMovementDidFailNotification
+  SwiftName: UIFocusSystem.movementDidFailNotification
+- Name: NSTextStorageDidProcessEditingNotification
+  SwiftName: NSTextStorage.didProcessEditingNotification
+- Name: NSTextStorageWillProcessEditingNotification
+  SwiftName: NSTextStorage.willProcessEditingNotification
+- Name: UIAccessibilityAnnouncementDidFinishNotification
+  SwiftName: UIAccessibility.announcementDidFinishNotification
+- Name: UIAccessibilityElementFocusedNotification
+  SwiftName: UIAccessibility.elementFocusedNotification
+- Name: UIAccessibilityAssistiveTouchStatusDidChangeNotification
+  SwiftName: UIAccessibility.assistiveTouchStatusDidChangeNotification
+- Name: UIAccessibilityBoldTextStatusDidChangeNotification
+  SwiftName: UIAccessibility.boldTextStatusDidChangeNotification
+- Name: UIAccessibilityClosedCaptioningStatusDidChangeNotification
+  SwiftName: UIAccessibility.closedCaptioningStatusDidChangeNotification
+- Name: UIAccessibilityDarkerSystemColorsStatusDidChangeNotification
+  SwiftName: UIAccessibility.darkerSystemColorsStatusDidChangeNotification
+- Name: UIAccessibilityGrayscaleStatusDidChangeNotification
+  SwiftName: UIAccessibility.grayscaleStatusDidChangeNotification
+- Name: UIAccessibilityGuidedAccessStatusDidChangeNotification
+  SwiftName: UIAccessibility.guidedAccessStatusDidChangeNotification
+- Name: UIAccessibilityHearingDevicePairedEarDidChangeNotification
+  SwiftName: UIAccessibility.hearingDevicePairedEarDidChangeNotification
+- Name: UIAccessibilityInvertColorsStatusDidChangeNotification
+  SwiftName: UIAccessibility.invertColorsStatusDidChangeNotification
+- Name: UIAccessibilityMonoAudioStatusDidChangeNotification
+  SwiftName: UIAccessibility.monoAudioStatusDidChangeNotification
+- Name: UIAccessibilityReduceMotionStatusDidChangeNotification
+  SwiftName: UIAccessibility.reduceMotionStatusDidChangeNotification
+- Name: UIAccessibilityReduceTransparencyStatusDidChangeNotification
+  SwiftName: UIAccessibility.reduceTransparencyStatusDidChangeNotification
+- Name: UIAccessibilityShakeToUndoDidChangeNotification
+  SwiftName: UIAccessibility.shakeToUndoDidChangeNotification
+- Name: UIAccessibilitySpeakScreenStatusDidChangeNotification
+  SwiftName: UIAccessibility.speakScreenStatusDidChangeNotification
+- Name: UIAccessibilitySpeakSelectionStatusDidChangeNotification
+  SwiftName: UIAccessibility.speakSelectionStatusDidChangeNotification
+- Name: UIAccessibilitySwitchControlStatusDidChangeNotification
+  SwiftName: UIAccessibility.switchControlStatusDidChangeNotification
+- Name: UIAccessibilityVoiceOverStatusDidChangeNotification
+  SwiftName: UIAccessibility.voiceOverStatusDidChangeNotification
+- Name: UIApplicationStatusBarOrientationUserInfoKey
+  SwiftName: UIApplication.statusBarOrientationUserInfoKey
+- Name: UIApplicationStatusBarFrameUserInfoKey
+  SwiftName: UIApplication.statusBarFrameUserInfoKey
+- Name: UIKeyboardAnimationCurveUserInfoKey
+  SwiftName: UIResponder.keyboardAnimationCurveUserInfoKey
+- Name: UIKeyboardAnimationDurationUserInfoKey
+  SwiftName: UIResponder.keyboardAnimationDurationUserInfoKey
+- Name: UIKeyboardIsLocalUserInfoKey
+  SwiftName: UIResponder.keyboardIsLocalUserInfoKey
+- Name: UIKeyboardFrameBeginUserInfoKey
+  SwiftName: UIResponder.keyboardFrameBeginUserInfoKey
+- Name: UIKeyboardFrameEndUserInfoKey
+  SwiftName: UIResponder.keyboardFrameEndUserInfoKey
+- Name: UIContentSizeCategoryNewValueKey
+  SwiftName: UIContentSizeCategory.newValueUserInfoKey
+- Name: UIPasteboardChangedTypesAddedKey
+  SwiftName: UIPasteboard.changedTypesAddedUserInfoKey
+- Name: UIPasteboardChangedTypesRemovedKey
+  SwiftName: UIPasteboard.changedTypesRemovedUserInfoKey
+- Name: UITextFieldDidEndEditingReasonKey
+  SwiftName: UITextField.didEndEditingReasonUserInfoKey
+- Name: UIFocusUpdateAnimationCoordinatorKey
+  SwiftName: UIFocusSystem.animationCoordinatorUserInfoKey
+- Name: UIFocusUpdateContextKey
+  SwiftName: UIFocusSystem.focusUpdateContextUserInfoKey
+- Name: UIAccessibilityAnnouncementKeyStringValue
+  SwiftName: UIAccessibility.announcementStringValueUserInfoKey
+- Name: UIAccessibilityAnnouncementKeyWasSuccessful
+  SwiftName: UIAccessibility.announcementWasSuccessfulUserInfoKey
+- Name: UIAccessibilityFocusedElementKey
+  SwiftName: UIAccessibility.focusedElementUserInfoKey
+- Name: UIAccessibilityUnfocusedElementKey
+  SwiftName: UIAccessibility.unfocusedElementUserInfoKey
+- Name: UIAccessibilityAssistiveTechnologyKey
+  SwiftName: UIAccessibility.assistiveTechnologyUserInfoKey
+- Name: UIApplicationBackgroundFetchIntervalMinimum
+  SwiftName: UIApplication.backgroundFetchIntervalMinimum
+- Name: UIApplicationBackgroundFetchIntervalNever
+  SwiftName: UIApplication.backgroundFetchIntervalNever
+- Name: UILayoutFittingCompressedSize
+  SwiftName: UIView.layoutFittingCompressedSize
+- Name: UILayoutFittingExpandedSize
+  SwiftName: UIView.layoutFittingExpandedSize
+- Name: UICollectionViewFlowLayoutAutomaticSize
+  SwiftName: UICollectionViewFlowLayout.automaticSize
+- Name: UITableViewAutomaticDimension
+  SwiftName: UITableView.automaticDimension
+- Name: UISplitViewControllerAutomaticDimension
+  SwiftName: UISplitViewController.automaticDimension
+- Name: UIFloatRangeZero
+  SwiftName: UIFloatRange.zero
+- Name: UIFloatRangeInfinite
+  SwiftName: UIFloatRange.infinite
+- Name: UIApplicationOpenSettingsURLString
+  SwiftName: UIApplication.openSettingsURLString
+- Name: UIStateRestorationViewControllerStoryboardKey
+  SwiftName: UIApplication.stateRestorationViewControllerStoryboardKey
+- Name: UIApplicationStateRestorationBundleVersionKey
+  SwiftName: UIApplication.stateRestorationBundleVersionKey
+- Name: UIApplicationStateRestorationUserInterfaceIdiomKey
+  SwiftName: UIApplication.stateRestorationUserInterfaceIdiomKey
+- Name: UIApplicationStateRestorationTimestampKey
+  SwiftName: UIApplication.stateRestorationTimestampKey
+- Name: UIApplicationStateRestorationSystemVersionKey
+  SwiftName: UIApplication.stateRestorationSystemVersionKey
+- Name: UIPasteboardTypeListString
+  SwiftName: UIPasteboard.typeListString
+- Name: UIPasteboardTypeListURL
+  SwiftName: UIPasteboard.typeListURL
+- Name: UIPasteboardTypeListImage
+  SwiftName: UIPasteboard.typeListImage
+- Name: UIPasteboardTypeListColor
+  SwiftName: UIPasteboard.typeListColor
+- Name: UIPasteboardTypeAutomatic
+  SwiftName: UIPasteboard.typeAutomatic
+- Name: UIViewNoIntrinsicMetric
+  SwiftName: UIView.noIntrinsicMetric
+- Name: UITableViewIndexSearch
+  SwiftName: UITableView.indexSearch
+- Name: UINavigationControllerHideShowBarDuration
+  SwiftName: UINavigationController.hideShowBarDuration
+- Name: UIKeyInputUpArrow
+  SwiftName: UIKeyCommand.inputUpArrow
+- Name: UIKeyInputDownArrow
+  SwiftName: UIKeyCommand.inputDownArrow
+- Name: UIKeyInputLeftArrow
+  SwiftName: UIKeyCommand.inputLeftArrow
+- Name: UIKeyInputRightArrow
+  SwiftName: UIKeyCommand.inputRightArrow
+- Name: UIKeyInputEscape
+  SwiftName: UIKeyCommand.inputEscape
+- Name: NSUserActivityDocumentURLKey
+  SwiftName: UIDocument.userActivityURLKey
+- Name: UIViewControllerHierarchyInconsistencyException
+  SwiftName: UIViewController.hierarchyInconsistencyException
+- Name: UIApplicationInvalidInterfaceOrientationException
+  SwiftName: UIApplication.invalidInterfaceOrientationException
+- Name: UICollectionElementKindSectionHeader
+  SwiftName: UICollectionView.elementKindSectionHeader
+- Name: UICollectionElementKindSectionFooter
+  SwiftName: UICollectionView.elementKindSectionFooter
+- Name: UIApplicationOpenURLOptionUniversalLinksOnly
+  SwiftName: UIApplicationOpenExternalURLOptionsKey.universalLinksOnly
+- Name: UIPageViewControllerOptionSpineLocationKey
+  SwiftName: UIPageViewControllerOptionsKey.spineLocation
+- Name: UIPageViewControllerOptionInterPageSpacingKey
+  SwiftName: UIPageViewControllerOptionsKey.interPageSpacing
+- Name: UIAccessibilityNotificationSwitchControlIdentifier
+  SwiftName: notificationSwitchControl
+- Name: UIAccessibilityNotificationVoiceOverIdentifier
+  SwiftName: notificationVoiceOver
+- Name: UIAccessibilitySpeechAttributePunctuation
+  SwiftName: accessibilitySpeechPunctuation
+- Name: UIAccessibilitySpeechAttributeLanguage
+  SwiftName: accessibilitySpeechLanguage
+- Name: UIAccessibilitySpeechAttributePitch
+  SwiftName: accessibilitySpeechPitch
+- Name: UIAccessibilitySpeechAttributeQueueAnnouncement
+  SwiftName: accessibilitySpeechQueueAnnouncement
+- Name: UIAccessibilitySpeechAttributeIPANotation
+  SwiftName: accessibilitySpeechIPANotation
+- Name: UIAccessibilityTextAttributeHeadingLevel
+  SwiftName: accessibilityTextHeadingLevel
+- Name: UIAccessibilityTextAttributeCustom
+  SwiftName: accessibilityTextCustom
+- Name: UIAccessibilityScreenChangedNotification
+  SwiftName: screenChanged
+- Name: UIAccessibilityLayoutChangedNotification
+  SwiftName: layoutChanged
+- Name: UIAccessibilityAnnouncementNotification
+  SwiftName: announcement
+- Name: UIAccessibilityPageScrolledNotification
+  SwiftName: pageScrolled
+- Name: UIAccessibilityPauseAssistiveTechnologyNotification
+  SwiftName: pauseAssistiveTechnology
+- Name: UIAccessibilityResumeAssistiveTechnologyNotification
+  SwiftName: resumeAssistiveTechnology
+- Name: UIAccessibilityTraitNone
+  SwiftName: none
+- Name: UIAccessibilityTraitButton
+  SwiftName: button
+- Name: UIAccessibilityTraitLink
+  SwiftName: link
+- Name: UIAccessibilityTraitHeader
+  SwiftName: header
+- Name: UIAccessibilityTraitSearchField
+  SwiftName: searchField
+- Name: UIAccessibilityTraitImage
+  SwiftName: image
+- Name: UIAccessibilityTraitSelected
+  SwiftName: selected
+- Name: UIAccessibilityTraitPlaysSound
+  SwiftName: playsSound
+- Name: UIAccessibilityTraitKeyboardKey
+  SwiftName: keyboardKey
+- Name: UIAccessibilityTraitStaticText
+  SwiftName: staticText
+- Name: UIAccessibilityTraitSummaryElement
+  SwiftName: summaryElement
+- Name: UIAccessibilityTraitNotEnabled
+  SwiftName: notEnabled
+- Name: UIAccessibilityTraitUpdatesFrequently
+  SwiftName: updatesFrequently
+- Name: UIAccessibilityTraitStartsMediaSession
+  SwiftName: startsMediaSession
+- Name: UIAccessibilityTraitAdjustable
+  SwiftName: adjustable
+- Name: UIAccessibilityTraitAllowsDirectInteraction
+  SwiftName: allowsDirectInteraction
+- Name: UIAccessibilityTraitCausesPageTurn
+  SwiftName: causesPageTurn
+- Name: UIAccessibilityTraitTabBar
+  SwiftName: tabBar
+- Name: UITrackingRunLoopMode
+  SwiftName: tracking
 Functions:
+- Name: UIInterfaceOrientationIsPortrait
+  SwiftName: "getter:UIInterfaceOrientation.isPortrait(self:)"
+- Name: UIInterfaceOrientationIsLandscape
+  SwiftName: "getter:UIInterfaceOrientation.isLandscape(self:)"
+- Name: UIDeviceOrientationIsPortrait
+  SwiftName: "getter:UIDeviceOrientation.isPortrait(self:)"
+- Name: UIDeviceOrientationIsLandscape
+  SwiftName: "getter:UIDeviceOrientation.isLandscape(self:)"
+- Name: UIDeviceOrientationIsFlat
+  SwiftName: "getter:UIDeviceOrientation.isFlat(self:)"
+- Name: UIDeviceOrientationIsValidInterfaceOrientation
+  SwiftName: "getter:UIDeviceOrientation.isValidInterfaceOrientation(self:)"
+- Name: UIEdgeInsetsMake
+  SwiftName: "UIEdgeInsets.init(top:left:bottom:right:)"
 - Name: NSDirectionalEdgeInsetsMake
-  Availability: nonswift
+  SwiftName: "NSDirectionalEdgeInsets.init(top:leading:bottom:trailing:)"
+- Name: UIOffsetMake
+  SwiftName: "UIOffset.init(horizontal:vertical:)"
+- Name: UIFloatRangeMake
+  SwiftName: "UIFloatRange.init(minimum:maximum:)"
+- Name: UIFloatRangeIsEqualToRange
+  SwiftPrivate: true
+- Name: UIEdgeInsetsEqualToEdgeInsets
+  SwiftPrivate: true
 - Name: NSDirectionalEdgeInsetsEqualToDirectionalEdgeInsets
-  Availability: nonswift
+  SwiftPrivate: true
+- Name: UIOffsetEqualToOffset
+  SwiftPrivate: true
+- Name: UIEdgeInsetsInsetRect
+  SwiftName: "CGRect.inset(self:by:)"
+- Name: UIFloatRangeIsInfinite
+  SwiftName: "getter:UIFloatRange.isInfinite(self:)"
+- Name: NSStringFromCGPoint
+  SwiftName: "NSCoder.string(for:)"
+- Name: NSStringFromCGVector
+  SwiftName: "NSCoder.string(for:)"
+- Name: NSStringFromCGSize
+  SwiftName: "NSCoder.string(for:)"
+- Name: NSStringFromCGRect
+  SwiftName: "NSCoder.string(for:)"
+- Name: NSStringFromCGAffineTransform
+  SwiftName: "NSCoder.string(for:)"
+- Name: NSStringFromUIEdgeInsets
+  SwiftName: "NSCoder.string(for:)"
+- Name: NSStringFromDirectionalEdgeInsets
+  SwiftName: "NSCoder.string(for:)"
+- Name: NSStringFromUIOffset
+  SwiftName: "NSCoder.string(for:)"
+- Name: CGPointFromString
+  SwiftName: "NSCoder.cgPoint(for:)"
+- Name: CGVectorFromString
+  SwiftName: "NSCoder.cgVector(for:)"
+- Name: CGSizeFromString
+  SwiftName: "NSCoder.cgSize(for:)"
+- Name: CGRectFromString
+  SwiftName: "NSCoder.cgRect(for:)"
+- Name: CGAffineTransformFromString
+  SwiftName: "NSCoder.cgAffineTransform(for:)"
+- Name: UIEdgeInsetsFromString
+  SwiftName: "NSCoder.uiEdgeInsets(for:)"
+- Name: NSDirectionalEdgeInsetsFromString
+  SwiftName: "NSCoder.nsDirectionalEdgeInsets(for:)"
+- Name: UIOffsetFromString
+  SwiftName: "NSCoder.uiOffset(for:)"
+- Name: NSTextAlignmentToCTTextAlignment
+  SwiftName: "CTTextAlignment.init(_:)"
+- Name: NSTextAlignmentFromCTTextAlignment
+  SwiftName: "NSTextAlignment.init(_:)"
+- Name: UIImagePNGRepresentation
+  SwiftName: "UIImage.pngData(self:)"
+- Name: UIImageJPEGRepresentation
+  SwiftName: "UIImage.jpegData(self:compressionQuality:)"
+- Name: UIAccessibilityPostNotification
+  SwiftName: "UIAccessibility.post(notification:argument:)"
+- Name: UIAccessibilityConvertFrameToScreenCoordinates
+  SwiftName: "UIAccessibility.convertToScreenCoordinates(_:in:)"
+- Name: UIAccessibilityConvertPathToScreenCoordinates
+  SwiftName: "UIAccessibility.convertToScreenCoordinates(_:in:)"
+- Name: UIAccessibilityFocusedElement
+  SwiftName: "UIAccessibility.focusedElement(using:)"
+- Name: UIAccessibilityHearingDevicePairedEar
+  SwiftName: "getter:UIAccessibility.hearingDevicePairedEar()"
+- Name: UIAccessibilityRegisterGestureConflictWithZoom
+  SwiftName: "UIAccessibility.registerGestureConflictWithZoom()"
+- Name: UIAccessibilityRequestGuidedAccessSession
+  SwiftName: "UIAccessibility.requestGuidedAccessSession(enabled:completionHandler:)"
+- Name: UIAccessibilityZoomFocusChanged
+  SwiftName: "UIAccessibility.zoomFocusChanged(zoomType:toFrame:in:)"
+- Name: UIAccessibilityIsAssistiveTouchRunning
+  SwiftName: "getter:UIAccessibility.isAssistiveTouchRunning()"
+- Name: UIAccessibilityIsVoiceOverRunning
+  SwiftName: "getter:UIAccessibility.isVoiceOverRunning()"
+- Name: UIAccessibilityIsSwitchControlRunning
+  SwiftName: "getter:UIAccessibility.isSwitchControlRunning()"
+- Name: UIAccessibilityIsShakeToUndoEnabled
+  SwiftName: "getter:UIAccessibility.isShakeToUndoEnabled()"
+- Name: UIAccessibilityIsClosedCaptioningEnabled
+  SwiftName: "getter:UIAccessibility.isClosedCaptioningEnabled()"
+- Name: UIAccessibilityIsBoldTextEnabled
+  SwiftName: "getter:UIAccessibility.isBoldTextEnabled()"
+- Name: UIAccessibilityDarkerSystemColorsEnabled
+  SwiftName: "getter:UIAccessibility.isDarkerSystemColorsEnabled()"
+- Name: UIAccessibilityIsGrayscaleEnabled
+  SwiftName: "getter:UIAccessibility.isGrayscaleEnabled()"
+- Name: UIAccessibilityIsGuidedAccessEnabled
+  SwiftName: "getter:UIAccessibility.isGuidedAccessEnabled()"
+- Name: UIAccessibilityIsInvertColorsEnabled
+  SwiftName: "getter:UIAccessibility.isInvertColorsEnabled()"
+- Name: UIAccessibilityIsMonoAudioEnabled
+  SwiftName: "getter:UIAccessibility.isMonoAudioEnabled()"
+- Name: UIAccessibilityIsReduceMotionEnabled
+  SwiftName: "getter:UIAccessibility.isReduceMotionEnabled()"
+- Name: UIAccessibilityIsReduceTransparencyEnabled
+  SwiftName: "getter:UIAccessibility.isReduceTransparencyEnabled()"
+- Name: UIAccessibilityIsSpeakScreenEnabled
+  SwiftName: "getter:UIAccessibility.isSpeakScreenEnabled()"
+- Name: UIAccessibilityIsSpeakSelectionEnabled
+  SwiftName: "getter:UIAccessibility.isSpeakSelectionEnabled()"
+- Name: UIGuidedAccessRestrictionStateForIdentifier
+  SwiftName: "UIAccessibility.guidedAccessRestrictionState(forIdentifier:)"
+SwiftVersions:
+#
+# Swift 4 and below specific conversions
+#
+- Version: 4
+  Classes:
+  - Name: NSLayoutXAxisAnchor
+    Methods:
+    - Selector: 'constraintEqualToSystemSpacingAfterAnchor:multiplier:'
+      SwiftName: constraintEqualToSystemSpacingAfter(_:multiplier:)
+      MethodKind: Instance
+    - Selector: 'constraintGreaterThanOrEqualToSystemSpacingAfterAnchor:multiplier:'
+      SwiftName: constraintGreaterThanOrEqualToSystemSpacingAfter(_:multiplier:)
+      MethodKind: Instance
+    - Selector: 'constraintLessThanOrEqualToSystemSpacingAfterAnchor:multiplier:'
+      SwiftName: constraintLessThanOrEqualToSystemSpacingAfter(_:multiplier:)
+      MethodKind: Instance
+  - Name: NSLayoutYAxisAnchor
+    Methods:
+    - Selector: 'constraintEqualToSystemSpacingBelowAnchor:multiplier:'
+      SwiftName: constraintEqualToSystemSpacingBelow(_:multiplier:)
+      MethodKind: Instance
+    - Selector: 'constraintGreaterThanOrEqualToSystemSpacingBelowAnchor:multiplier:'
+      SwiftName: constraintGreaterThanOrEqualToSystemSpacingBelow(_:multiplier:)
+      MethodKind: Instance
+    - Selector: 'constraintLessThanOrEqualToSystemSpacingBelowAnchor:multiplier:'
+      SwiftName: constraintLessThanOrEqualToSystemSpacingBelow(_:multiplier:)
+      MethodKind: Instance
+  - Name: UIContextualAction
+    Properties:
+    - Name: backgroundColor
+      Nullability: O
+  - Name: UISearchBar
+    Methods:
+    - Selector: "setScopeBarButtonTitleTextAttributes:forState:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Type: "NSDictionary<NSString *, id> * _Nullable"
+    - Selector: "scopeBarButtonTitleTextAttributesForState:"
+      MethodKind: Instance
+      ResultType: "NSDictionary<NSString *, id> * _Nullable"
+  - Name: UITextView
+    Properties:
+    - Name: typingAttributes
+      PropertyKind: Instance
+      Type: "NSDictionary<NSString *, id> * _Nonnull"
+    - Name: linkTextAttributes
+      PropertyKind: Instance
+      Type: "NSDictionary<NSString *, id> * _Null_unspecified"
+  - Name: UITextField
+    Properties:
+    - Name: typingAttributes
+      PropertyKind: Instance
+      Type: "NSDictionary<NSString *, id> * _Nullable"
+    - Name: defaultTextAttributes
+      PropertyKind: Instance
+      Type: "NSDictionary<NSString *, id> * _Nonnull"
+  - Name: UINavigationBar
+    Properties:
+    - Name: defaultTextAttributes
+      PropertyKind: Instance
+      Type: "NSDictionary<NSString *, id> * _Nonnull"
+  - Name: UIBarItem
+    Methods:
+    - Selector: "titleTextAttributesForState:"
+      MethodKind: Instance
+      ResultType: "NSDictionary<NSString *, id> * _Nullable"
+  - Name: UITabBarItem
+    Methods:
+    - Selector: "setBadgeTextAttributes:forState:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Type: "NSDictionary<NSString *, id> * _Nullable"
+    - Selector: "badgeTextAttributesForState:"
+      MethodKind: Instance
+      ResultType: "NSDictionary<NSString *, id> * _Nullable"
+  - Name: UISegmentedControl
+    Methods:
+    - Selector: "setTitleTextAttributes:forState:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Type: "NSDictionary * _Nullable"
+    - Selector: "titleTextAttributesForState:"
+      MethodKind: Instance
+      ResultType: "NSDictionary * _Nullable"
+  - Name: UINib
+    Methods:
+    - Selector: "instantiateWithOwner:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary * _Nullable"
+  - Name: NSBundle
+    Methods:
+    - Selector: "loadNibNamed:owner:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 2
+        Type: "NSDictionary * _Nullable"
+  - Name: Bundle
+    Methods:
+    - Selector: "loadNibNamed:owner:options:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 2
+        Type: "NSDictionary * _Nullable"
+  - Name: UICollectionViewController
+    Properties:
+    - Name: collectionView
+      Nullability: O
+  - Name: UIApplicationShortcutItem
+    Methods:
+    - Selector: "initWithType:localizedTitle:localizedSubtitle:icon:userInfo:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 4
+        Type: "NSDictionary * _Nullable"
+  - Name: UIDocument
+    Methods:
+    - Selector: "writeContents:andAttributes:safelyToURL:forSaveOperation:error:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSDictionary * _Nullable"
+    - Selector: "fileAttributesToWriteToURL:forSaveOperation:error:"
+      MethodKind: Instance
+      ResultType: "NSDictionary * _Nullable"
+  - Name: UIPasteboard
+    Methods:
+    - Selector: "dataForPasteboardType:inItemSet:"
+      MethodKind: Instance
+      ResultType: "NSArray * _Nullable"
+  - Name: UIView
+    Methods:
+    - Selector: 'bringSubviewToFront:'
+      SwiftName: bringSubview(toFront:)
+      MethodKind: Instance
+    - Selector: 'sendSubviewToBack:'
+      SwiftName: sendSubview(toBack:)
+      MethodKind: Instance
+  - Name: UIViewController
+    Properties:
+    - Name: childViewControllers
+      SwiftName: childViewControllers
+    - Name: childViewControllerForStatusBarHidden
+      SwiftName: childViewControllerForStatusBarHidden
+    - Name: childViewControllerForStatusBarStyle
+      SwiftName: childViewControllerForStatusBarStyle
+    - Name: childViewControllerForScreenEdgesDeferringSystemGestures
+      SwiftName: childViewControllerForScreenEdgesDeferringSystemGestures
+      SwiftImportAsAccessors: true
+    - Name: preferredScreenEdgesDeferringSystemGestures
+      SwiftImportAsAccessors: true
+    - Name: childViewControllerForHomeIndicatorAutoHidden
+      SwiftName: childViewControllerForHomeIndicatorAutoHidden
+      SwiftImportAsAccessors: true
+    - Name: prefersHomeIndicatorAutoHidden
+      SwiftImportAsAccessors: true
+    - Name: movingToParentViewController
+      SwiftName: isMovingToParentViewController
+    - Name: movingFromParentViewController
+      SwiftName: isMovingFromParentViewController
+    Methods:
+    - Selector: 'addChildViewController:'
+      SwiftName: addChildViewController(_:)
+      MethodKind: Instance
+    - Selector: 'removeFromParentViewController'
+      SwiftName: removeFromParentViewController()
+      MethodKind: Instance
+    - Selector: 'allowedChildViewControllersForUnwindingFromSource:'
+      SwiftName: allowedChildViewControllersForUnwinding(from:)
+      MethodKind: Instance
+    - Selector: 'childViewControllerContainingSegueSource:'
+      SwiftName: childViewControllerContaining(_:)
+      MethodKind: Instance
+    - Selector: 'unwindForSegue:towardsViewController:'
+      SwiftName: unwind(for:towardsViewController:)
+      MethodKind: Instance
+    - Selector: 'setOverrideTraitCollection:forChildViewController:'
+      SwiftName: setOverrideTraitCollection(_:forChildViewController:)
+      MethodKind: Instance
+    - Selector: 'overrideTraitCollectionForChildViewController:'
+      SwiftName: overrideTraitCollection(forChildViewController:)
+      MethodKind: Instance
+    - Selector: 'willMoveToParentViewController:'
+      SwiftName: willMove(toParentViewController:)
+      MethodKind: Instance
+    - Selector: 'didMoveToParentViewController:'
+      SwiftName: didMove(toParentViewController:)
+      MethodKind: Instance
+  Protocols:
+  - Name: UITextPasteItem
+    Properties:
+    - Name: defaultAttributes
+      PropertyKind: Instance
+      Type: "NSDictionary<NSString *, id> * _Nonnull"
+  - Name: UITextInput
+    Properties:
+    - Name: markedTextStyle
+      PropertyKind: Instance
+      Type: "NSDictionary * _Nullable"
+    Methods:
+    - Selector: "selectionRectsForRange:"
+      MethodKind: Instance
+      ResultType: "NSArray * _Nonnull"
+    - Selector: "textStylingAtPosition:inDirection:"
+      MethodKind: Instance
+      ResultType: "NSDictionary<NSString *, id> * _Nullable"
+  - Name: UIApplicationDelegate
+    Methods:
+    - Selector: "application:viewControllerWithRestorationIdentifierPath:coder:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Type: "NSArray * _Nonnull"
+    - Selector: "application:continueUserActivity:restorationHandler:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 2
+        Type: "void (^ _Nonnull)(NSArray * _Nullable)"
+  - Name: UIViewControllerRestoration
+    Methods:
+    - Selector: "viewControllerWithRestorationIdentifierPath:coder:"
+      MethodKind: Class
+      Parameters:
+      - Position: 0
+        Type: "NSArray * _Nonnull"
+  Tags:
+  - Name: NSGlyphProperty
+    EnumKind: NSEnum
+  - Name: NSControlCharacterAction
+    EnumKind: NSEnum
+  - Name: NSUnderlineStyle
+    EnumKind: NSEnum
+  # Swift 4.2 Renames
+  - Name: UIApplicationState
+    SwiftName: UIApplicationState
+  - Name: UIDeviceBatteryState
+    SwiftName: UIDeviceBatteryState
+  - Name: UIDocumentChangeKind
+    SwiftName: UIDocumentChangeKind
+  - Name: UIDocumentSaveOperation
+    SwiftName: UIDocumentSaveOperation
+  - Name: UIDocumentState
+    SwiftName: UIDocumentState
+  - Name: UIActivityCategory
+    SwiftName: UIActivityCategory
+  - Name: UIViewContentMode
+    SwiftName: UIViewContentMode
+  - Name: UIViewAnimationOptions
+    SwiftName: UIViewAnimationOptions
+  - Name: UIViewAnimationCurve
+    SwiftName: UIViewAnimationCurve
+  - Name: UIViewAnimationTransition
+    SwiftName: UIViewAnimationTransition
+  - Name: UISystemAnimation
+    SwiftName: UISystemAnimation
+  - Name: UIViewKeyframeAnimationOptions
+    SwiftName: UIViewKeyframeAnimationOptions
+  - Name: UIViewTintAdjustmentMode
+    SwiftName: UIViewTintAdjustmentMode
+  - Name: UIViewAutoresizing
+    SwiftName: UIViewAutoresizing
+  - Name: UICollectionViewReorderingCadence
+    SwiftName: UICollectionViewReorderingCadence
+  - Name: UICollectionViewScrollPosition
+    SwiftName: UICollectionViewScrollPosition
+  - Name: UICollectionViewScrollDirection
+    SwiftName: UICollectionViewScrollDirection
+  - Name: UICollectionElementCategory
+    SwiftName: UICollectionElementCategory
+  - Name: UICollectionViewCellDragState
+    SwiftName: UICollectionViewCellDragState
+  - Name: UICollectionViewFlowLayoutSectionInsetReference
+    SwiftName: UICollectionViewFlowLayoutSectionInsetReference
+  - Name: UICollectionUpdateAction
+    SwiftName: UICollectionUpdateAction
+  - Name: UICollectionViewDropIntent
+    SwiftName: UICollectionViewDropIntent
+  - Name: UITableViewSeparatorInsetReference
+    SwiftName: UITableViewSeparatorInsetReference
+  - Name: UITableViewStyle
+    SwiftName: UITableViewStyle
+  - Name: UITableViewScrollPosition
+    SwiftName: UITableViewScrollPosition
+  - Name: UITableViewRowAnimation
+    SwiftName: UITableViewRowAnimation
+  - Name: UITableViewCellDragState
+    SwiftName: UITableViewCellDragState
+  - Name: UITableViewCellStyle
+    SwiftName: UITableViewCellStyle
+  - Name: UITableViewCellSelectionStyle
+    SwiftName: UITableViewCellSelectionStyle
+  - Name: UITableViewCellEditingStyle
+    SwiftName: UITableViewCellEditingStyle
+  - Name: UITableViewCellAccessoryType
+    SwiftName: UITableViewCellAccessoryType
+  - Name: UITableViewCellSeparatorStyle
+    SwiftName: UITableViewCellSeparatorStyle
+  - Name: UITableViewCellFocusStyle
+    SwiftName: UITableViewCellFocusStyle
+  - Name: UITableViewCellStateMask
+    SwiftName: UITableViewCellStateMask
+  - Name: UITableViewRowActionStyle
+    SwiftName: UITableViewRowActionStyle
+  - Name: UITableViewDropIntent
+    SwiftName: UITableViewDropIntent
+  - Name: UIStackViewDistribution
+    SwiftName: UIStackViewDistribution
+  - Name: UIStackViewAlignment
+    SwiftName: UIStackViewAlignment
+  - Name: UIScrollViewContentInsetAdjustmentBehavior
+    SwiftName: UIScrollViewContentInsetAdjustmentBehavior
+  - Name: UIScrollViewIndicatorStyle
+    SwiftName: UIScrollViewIndicatorStyle
+  - Name: UIScrollViewKeyboardDismissMode
+    SwiftName: UIScrollViewKeyboardDismissMode
+  - Name: UIScrollViewIndexDisplayMode
+    SwiftName: UIScrollViewIndexDisplayMode
+  - Name: UIActivityIndicatorViewStyle
+    SwiftName: UIActivityIndicatorViewStyle
+  - Name: UIProgressViewStyle
+    SwiftName: UIProgressViewStyle
+  - Name: UIWebViewNavigationType
+    SwiftName: UIWebViewNavigationType
+  - Name: UIWebPaginationBreakingMode
+    SwiftName: UIWebPaginationBreakingMode
+  - Name: UIWebPaginationMode
+    SwiftName: UIWebPaginationMode
+  - Name: UIControlContentVerticalAlignment
+    SwiftName: UIControlContentVerticalAlignment
+  - Name: UIControlContentHorizontalAlignment
+    SwiftName: UIControlContentHorizontalAlignment
+  - Name: UIControlEvents
+    SwiftName: UIControlEvents
+  - Name: UIControlState
+    SwiftName: UIControlState
+  - Name: UIButtonType
+    SwiftName: UIButtonType
+  - Name: UIDatePickerMode
+    SwiftName: UIDatePickerMode
+  - Name: UISegmentedControlSegment
+    SwiftName: UISegmentedControlSegment
+  - Name: UITextBorderStyle
+    SwiftName: UITextBorderStyle
+  - Name: UITextFieldViewMode
+    SwiftName: UITextFieldViewMode
+  - Name: UITextFieldDidEndEditingReason
+    SwiftName: UITextFieldDidEndEditingReason
+  - Name: UITextDropAction
+    SwiftName: UITextDropAction
+  - Name: UITextDropPerformer
+    SwiftName: UITextDropPerformer
+  - Name: UITextDropProgressMode
+    SwiftName: UITextDropProgressMode
+  - Name: UIBlurEffectStyle
+    SwiftName: UIBlurEffectStyle
+  - Name: UIBarButtonSystemItem
+    SwiftName: UIBarButtonSystemItem
+  - Name: UIBarButtonItemStyle
+    SwiftName: UIBarButtonItemStyle
+  - Name: UISearchBarIcon
+    SwiftName: UISearchBarIcon
+  - Name: UISearchBarStyle
+    SwiftName: UISearchBarStyle
+  - Name: UITabBarItemPositioning
+    SwiftName: UITabBarItemPositioning
+  - Name: UITabBarSystemItem
+    SwiftName: UITabBarSystemItem
+  - Name: UISplitViewControllerPrimaryEdge
+    SwiftName: UISplitViewControllerPrimaryEdge
+  - Name: UISplitViewControllerDisplayMode
+    SwiftName: UISplitViewControllerDisplayMode
+  - Name: UINavigationControllerOperation
+    SwiftName: UINavigationControllerOperation
+  - Name: UIPageViewControllerNavigationOrientation
+    SwiftName: UIPageViewControllerNavigationOrientation
+  - Name: UIPageViewControllerNavigationDirection
+    SwiftName: UIPageViewControllerNavigationDirection
+  - Name: UIPageViewControllerTransitionStyle
+    SwiftName: UIPageViewControllerTransitionStyle
+  - Name: UIPageViewControllerSpineLocation
+    SwiftName: UIPageViewControllerSpineLocation
+  - Name: UIImagePickerControllerSourceType
+    SwiftName: UIImagePickerControllerSourceType
+  - Name: UIImagePickerControllerQualityType
+    SwiftName: UIImagePickerControllerQualityType
+  - Name: UIImagePickerControllerCameraDevice
+    SwiftName: UIImagePickerControllerCameraDevice
+  - Name: UIImagePickerControllerCameraCaptureMode
+    SwiftName: UIImagePickerControllerCameraCaptureMode
+  - Name: UIImagePickerControllerCameraFlashMode
+    SwiftName: UIImagePickerControllerCameraFlashMode
+  - Name: UIImagePickerControllerImageURLExportPreset
+    SwiftName: UIImagePickerControllerImageURLExportPreset
+  - Name: UICloudSharingPermissionOptions
+    SwiftName: UICloudSharingPermissionOptions
+  - Name: UIDocumentBrowserError
+    SwiftName: UIDocumentBrowserError
+  - Name: NSLayoutRelation
+    SwiftName: NSLayoutRelation
+  - Name: NSLayoutAttribute
+    SwiftName: NSLayoutAttribute
+  - Name: NSLayoutFormatOptions
+    SwiftName: NSLayoutFormatOptions
+  - Name: UILayoutConstraintAxis
+    SwiftName: UILayoutConstraintAxis
+  - Name: UIAttachmentBehaviorType
+    SwiftName: UIAttachmentBehaviorType
+  - Name: UICollisionBehaviorMode
+    SwiftName: UICollisionBehaviorMode
+  - Name: UIPushBehaviorMode
+    SwiftName: UIPushBehaviorMode
+  - Name: UIInterpolatingMotionEffectType
+    SwiftName: UIInterpolatingMotionEffectType
+  - Name: UIImpactFeedbackStyle
+    SwiftName: UIImpactFeedbackStyle
+  - Name: UINotificationFeedbackType
+    SwiftName: UINotificationFeedbackType
+  - Name: UIAlertControllerStyle
+    SwiftName: UIAlertControllerStyle
+  - Name: UIAlertActionStyle
+    SwiftName: UIAlertActionStyle
+  - Name: UIScreenOverscanCompensation
+    SwiftName: UIScreenOverscanCompensation
+  - Name: UIEventType
+    SwiftName: UIEventType
+  - Name: UIEventSubtype
+    SwiftName: UIEventSubtype
+  - Name: UITouchType
+    SwiftName: UITouchType
+  - Name: UITouchPhase
+    SwiftName: UITouchPhase
+  - Name: UITouchProperties
+    SwiftName: UITouchProperties
+  - Name: UIPressType
+    SwiftName: UIPressType
+  - Name: UIPressPhase
+    SwiftName: UIPressPhase
+  - Name: UISwipeGestureRecognizerDirection
+    SwiftName: UISwipeGestureRecognizerDirection
+  - Name: UIGestureRecognizerState
+    SwiftName: UIGestureRecognizerState
+  - Name: UIPreferredPresentationStyle
+    SwiftName: UIPreferredPresentationStyle
+  - Name: UIPreviewActionStyle
+    SwiftName: UIPreviewActionStyle
+  - Name: UIApplicationShortcutIconType
+    SwiftName: UIApplicationShortcutIconType
+  - Name: UIMenuControllerArrowDirection
+    SwiftName: UIMenuControllerArrowDirection
+  - Name: UIInputViewStyle
+    SwiftName: UIInputViewStyle
+  - Name: UIAccessibilityCustomSystemRotorType
+    SwiftName: UIAccessibilityCustomSystemRotorType
+  - Name: UIAccessibilityCustomRotorDirection
+    SwiftName: UIAccessibilityCustomRotorDirection
+  - Name: UIImageOrientation
+    SwiftName: UIImageOrientation
+  - Name: UIImageResizingMode
+    SwiftName: UIImageResizingMode
+  - Name: UIImageRenderingMode
+    SwiftName: UIImageRenderingMode
+  - Name: UIPrinterCutterBehavior
+    SwiftName: UIPrinterCutterBehavior
+  - Name: UIPrinterJobTypes
+    SwiftName: UIPrinterJobTypes
+  - Name: UIPrintInfoDuplex
+    SwiftName: UIPrintInfoDuplex
+  - Name: UIPrintInfoOrientation
+    SwiftName: UIPrintInfoOrientation
+  - Name: UIPrintInfoOutputType
+    SwiftName: UIPrintInfoOutputType
+  - Name: UIFontDescriptorSymbolicTraits
+    SwiftName: UIFontDescriptorSymbolicTraits
+  - Name: NSTextStorageEditActions
+    SwiftName: NSTextStorageEditActions
+  - Name: UIAccessibilityZoomType
+    SwiftName: UIAccessibilityZoomType
+  - Name: UIAccessibilityHearingDeviceEar
+    SwiftName: UIAccessibilityHearingDeviceEar
+  - Name: UIGuidedAccessRestrictionState
+    SwiftName: UIGuidedAccessRestrictionState
+  Typedefs:
+  # Swift 4.2 Renames
+  - Name: UIActivityType
+    SwiftName: UIActivityType
+  - Name: UIActivityViewControllerCompletionWithItemsHandler
+    SwiftName: UIActivityViewControllerCompletionWithItemsHandler
+  - Name: UIActivityViewControllerCompletionHandler
+    SwiftName: UIActivityViewControllerCompletionHandler
+  - Name: UIApplicationLaunchOptionsKey
+    SwiftName: UIApplicationLaunchOptionsKey
+    SwiftWrapper: struct
+  - Name: UIApplicationOpenURLOptionsKey
+    SwiftName: UIApplicationOpenURLOptionsKey
+    SwiftWrapper: struct
+  - Name: UIApplicationExtensionPointIdentifier
+    SwiftName: UIApplicationExtensionPointIdentifier
+    SwiftWrapper: struct
+  - Name: UICollectionViewLayoutInteractiveTransitionCompletion
+    SwiftName: UICollectionViewLayoutInteractiveTransitionCompletion
+  - Name: UIContextualActionHandler
+    SwiftName: UIContextualActionHandler
+  - Name: UIFontTextStyle
+    SwiftName: UIFontTextStyle
+    SwiftWrapper: struct
+  - Name: UIFontDescriptorClass
+    SwiftName: UIFontDescriptorClass
+  - Name: UIGraphicsImageDrawingActions
+    SwiftName: UIGraphicsImageDrawingActions
+  - Name: UIGraphicsPDFDrawingActions
+    SwiftName: UIGraphicsPDFDrawingActions
+  - Name: UIPasteboardName
+    SwiftName: UIPasteboardName
+  - Name: UIPasteboardOption
+    SwiftName: UIPasteboardOption
+    SwiftWrapper: struct
+  - Name: UIPrintInteractionCompletionHandler
+    SwiftName: UIPrintInteractionCompletionHandler
+  - Name: UIPrinterPickerCompletionHandler
+    SwiftName: UIPrinterPickerCompletionHandler
+  - Name: UIWindowLevel
+    SwiftName: UIWindowLevel
+    SwiftWrapper: none
+  - Name: UIApplicationOpenExternalURLOptionsKey
+    SwiftWrapper: none
+  - Name: UINibOptionsKey
+    SwiftWrapper: none
+  - Name: UIPageViewControllerOptionsKey
+    SwiftWrapper: none
+  - Name: UIImagePickerControllerInfoKey
+    SwiftWrapper: none
+  - Name: UIAccessibilityAssistiveTechnologyIdentifier
+    SwiftWrapper: none
+  - Name: UIBackgroundTaskIdentifier
+    SwiftWrapper: none
+  - Name: UIScrollViewDecelerationRate
+    SwiftWrapper: none
+  - Name: UITextDirection
+    SwiftWrapper: none
+  - Name: UITransitionContextViewControllerKey
+    SwiftWrapper: struct
+  - Name: UITransitionContextViewKey
+    SwiftWrapper: struct
+  - Name: UITextContentType
+    SwiftWrapper: struct
+  - Name: UIFontDescriptorAttributeName
+    SwiftName: UIFontDescriptor.AttributeName
+    SwiftWrapper: struct
+  - Name: UIAccessibilityTraits
+    SwiftWrapper: none
+  - Name: UIAccessibilityNotifications
+    SwiftName: UIAccessibilityNotifications
+    SwiftWrapper: none
+  - Name: UIAccessibilityCustomRotorSearch
+    SwiftName: UIAccessibilityCustomRotorSearch
+  Enumerators:
+  - Name: NSUnderlineStyleNone
+    SwiftName: styleNone
+  - Name: NSUnderlineStyleSingle
+    SwiftName: styleSingle
+  - Name: NSUnderlineStyleThick
+    SwiftName: styleThick
+  - Name: NSUnderlineStyleDouble
+    SwiftName: styleDouble
+  - Name: NSAttachmentCharacter
+    SwiftName: NSAttachmentCharacter
+  - Name: UISegmentedControlNoSegment
+    SwiftName: UISegmentedControlNoSegment
+  Globals:
+  # Swift 4.2 Renames
+  - Name: UIApplicationBackgroundRefreshStatusDidChangeNotification
+    SwiftName: UIApplicationBackgroundRefreshStatusDidChange
+  - Name: UIApplicationDidBecomeActiveNotification
+    SwiftName: UIApplicationDidBecomeActive
+  - Name: UIApplicationDidChangeStatusBarFrameNotification
+    SwiftName: UIApplicationDidChangeStatusBarFrame
+  - Name: UIApplicationDidChangeStatusBarOrientationNotification
+    SwiftName: UIApplicationDidChangeStatusBarOrientation
+  - Name: UIApplicationDidEnterBackgroundNotification
+    SwiftName: UIApplicationDidEnterBackground
+  - Name: UIApplicationDidFinishLaunchingNotification
+    SwiftName: UIApplicationDidFinishLaunching
+  - Name: UIApplicationDidReceiveMemoryWarningNotification
+    SwiftName: UIApplicationDidReceiveMemoryWarning
+  - Name: UIApplicationProtectedDataDidBecomeAvailable
+    SwiftName: UIApplicationProtectedDataDidBecomeAvailable
+  - Name: UIApplicationProtectedDataWillBecomeUnavailable
+    SwiftName: UIApplicationProtectedDataWillBecomeUnavailable
+  - Name: UIApplicationSignificantTimeChangeNotification
+    SwiftName: UIApplicationSignificantTimeChange
+  - Name: UIApplicationUserDidTakeScreenshotNotification
+    SwiftName: UIApplicationUserDidTakeScreenshot
+  - Name: UIApplicationWillChangeStatusBarOrientationNotification
+    SwiftName: UIApplicationWillChangeStatusBarOrientation
+  - Name: UIApplicationWillChangeStatusBarFrameNotification
+    SwiftName: UIApplicationWillChangeStatusBarFrame
+  - Name: UIApplicationWillEnterForegroundNotification
+    SwiftName: UIApplicationWillEnterForeground
+  - Name: UIApplicationWillResignActiveNotification
+    SwiftName: UIApplicationWillResignActive
+  - Name: UIApplicationWillTerminateNotification
+    SwiftName: UIApplicationWillTerminate
+  - Name: UIContentSizeCategoryDidChangeNotification
+    SwiftName: UIContentSizeCategoryDidChange
+  - Name: UIDeviceBatteryLevelDidChangeNotification
+    SwiftName: UIDeviceBatteryLevelDidChange
+  - Name: UIDeviceBatteryStateDidChangeNotification
+    SwiftName: UIDeviceBatteryStateDidChange
+  - Name: UIDeviceOrientationDidChangeNotification
+    SwiftName: UIDeviceOrientationDidChange
+  - Name: UIDeviceProximityStateDidChangeNotification
+    SwiftName: UIDeviceProximityStateDidChange
+  - Name: UIScreenBrightnessDidChangeNotification
+    SwiftName: UIScreenBrightnessDidChange
+  - Name: UIScreenDidConnectNotification
+    SwiftName: UIScreenDidConnect
+  - Name: UIScreenDidDisconnectNotification
+    SwiftName: UIScreenDidDisconnect
+  - Name: UIScreenModeDidChangeNotification
+    SwiftName: UIScreenModeDidChange
+  - Name: UIScreenCapturedDidChangeNotification
+    SwiftName: UIScreenCapturedDidChange
+  - Name: UITableViewSelectionDidChangeNotification
+    SwiftName: UITableViewSelectionDidChange
+  - Name: UITextFieldTextDidBeginEditingNotification
+    SwiftName: UITextFieldTextDidBeginEditing
+  - Name: UITextFieldTextDidChangeNotification
+    SwiftName: UITextFieldTextDidChange
+  - Name: UITextFieldTextDidEndEditingNotification
+    SwiftName: UITextFieldTextDidEndEditing
+  - Name: UITextInputCurrentInputModeDidChangeNotification
+    SwiftName: UITextInputCurrentInputModeDidChange
+  - Name: UITextViewTextDidBeginEditingNotification
+    SwiftName: UITextViewTextDidBeginEditing
+  - Name: UITextViewTextDidChangeNotification
+    SwiftName: UITextViewTextDidChange
+  - Name: UITextViewTextDidEndEditingNotification
+    SwiftName: UITextViewTextDidEndEditing
+  - Name: UIViewControllerShowDetailTargetDidChangeNotification
+    SwiftName: UIViewControllerShowDetailTargetDidChange
+  - Name: UIWindowDidBecomeHiddenNotification
+    SwiftName: UIWindowDidBecomeHidden
+  - Name: UIWindowDidBecomeKeyNotification
+    SwiftName: UIWindowDidBecomeKey
+  - Name: UIWindowDidBecomeVisibleNotification
+    SwiftName: UIWindowDidBecomeVisible
+  - Name: UIWindowDidResignKeyNotification
+    SwiftName: UIWindowDidResignKey
+  - Name: UIDocumentStateChangedNotification
+    SwiftName: UIDocumentStateChanged
+  - Name: UIKeyboardDidChangeFrameNotification
+    SwiftName: UIKeyboardDidChangeFrame
+  - Name: UIKeyboardDidHideNotification
+    SwiftName: UIKeyboardDidHide
+  - Name: UIKeyboardDidShowNotification
+    SwiftName: UIKeyboardDidShow
+  - Name: UIKeyboardWillChangeFrameNotification
+    SwiftName: UIKeyboardWillChangeFrame
+  - Name: UIKeyboardWillHideNotification
+    SwiftName: UIKeyboardWillHide
+  - Name: UIKeyboardWillShowNotification
+    SwiftName: UIKeyboardWillShow
+  - Name: UIMenuControllerDidHideMenuNotification
+    SwiftName: UIMenuControllerDidHideMenu
+  - Name: UIMenuControllerDidShowMenuNotification
+    SwiftName: UIMenuControllerDidShowMenu
+  - Name: UIMenuControllerMenuFrameDidChangeNotification
+    SwiftName: UIMenuControllerMenuFrameDidChange
+  - Name: UIMenuControllerWillHideMenuNotification
+    SwiftName: UIMenuControllerWillHideMenu
+  - Name: UIMenuControllerWillShowMenuNotification
+    SwiftName: UIMenuControllerWillShowMenu
+  - Name: UIPasteboardChangedNotification
+    SwiftName: UIPasteboardChanged
+  - Name: UIPasteboardRemovedNotification
+    SwiftName: UIPasteboardRemoved
+  - Name: UIFocusDidUpdateNotification
+    SwiftName: UIFocusDidUpdate
+  - Name: UIFocusMovementDidFailNotification
+    SwiftName: UIFocusMovementDidFail
+  - Name: NSTextStorageDidProcessEditingNotification
+    SwiftName: NSTextStorageDidProcessEditing
+  - Name: NSTextStorageWillProcessEditingNotification
+    SwiftName: NSTextStorageWillProcessEditing
+  - Name: UIAccessibilityAnnouncementDidFinishNotification
+    SwiftName: UIAccessibilityAnnouncementDidFinish
+  - Name: UIAccessibilityElementFocusedNotification
+    SwiftName: UIAccessibilityElementFocused
+  - Name: UIAccessibilityAssistiveTouchStatusDidChangeNotification
+    SwiftName: UIAccessibilityAssistiveTouchStatusDidChange
+  - Name: UIAccessibilityBoldTextStatusDidChangeNotification
+    SwiftName: UIAccessibilityBoldTextStatusDidChange
+  - Name: UIAccessibilityClosedCaptioningStatusDidChangeNotification
+    SwiftName: UIAccessibilityClosedCaptioningStatusDidChange
+  - Name: UIAccessibilityDarkerSystemColorsStatusDidChangeNotification
+    SwiftName: UIAccessibilityDarkerSystemColorsStatusDidChange
+  - Name: UIAccessibilityGrayscaleStatusDidChangeNotification
+    SwiftName: UIAccessibilityGrayscaleStatusDidChange
+  - Name: UIAccessibilityGuidedAccessStatusDidChangeNotification
+    SwiftName: UIAccessibilityGuidedAccessStatusDidChange
+  - Name: UIAccessibilityHearingDevicePairedEarDidChangeNotification
+    SwiftName: UIAccessibilityHearingDevicePairedEarDidChange
+  - Name: UIAccessibilityInvertColorsStatusDidChangeNotification
+    SwiftName: UIAccessibilityInvertColorsStatusDidChange
+  - Name: UIAccessibilityMonoAudioStatusDidChangeNotification
+    SwiftName: UIAccessibilityMonoAudioStatusDidChange
+  - Name: UIAccessibilityReduceMotionStatusDidChangeNotification
+    SwiftName: UIAccessibilityReduceMotionStatusDidChange
+  - Name: UIAccessibilityReduceTransparencyStatusDidChangeNotification
+    SwiftName: UIAccessibilityReduceTransparencyStatusDidChange
+  - Name: UIAccessibilityShakeToUndoDidChangeNotification
+    SwiftName: UIAccessibilityShakeToUndoDidChange
+  - Name: UIAccessibilitySpeakScreenStatusDidChangeNotification
+    SwiftName: UIAccessibilitySpeakScreenStatusDidChange
+  - Name: UIAccessibilitySpeakSelectionStatusDidChangeNotification
+    SwiftName: UIAccessibilitySpeakSelectionStatusDidChange
+  - Name: UIAccessibilitySwitchControlStatusDidChangeNotification
+    SwiftName: UIAccessibilitySwitchControlStatusDidChange
+  - Name: UIAccessibilityVoiceOverStatusDidChangeNotification
+    SwiftName: UIAccessibilityVoiceOverStatusDidChange
+  - Name: UIApplicationStatusBarOrientationUserInfoKey
+    SwiftName: UIApplicationStatusBarOrientationUserInfoKey
+  - Name: UIApplicationStatusBarFrameUserInfoKey
+    SwiftName: UIApplicationStatusBarFrameUserInfoKey
+  - Name: UIKeyboardAnimationCurveUserInfoKey
+    SwiftName: UIKeyboardAnimationCurveUserInfoKey
+  - Name: UIKeyboardAnimationDurationUserInfoKey
+    SwiftName: UIKeyboardAnimationDurationUserInfoKey
+  - Name: UIKeyboardIsLocalUserInfoKey
+    SwiftName: UIKeyboardIsLocalUserInfoKey
+  - Name: UIKeyboardFrameBeginUserInfoKey
+    SwiftName: UIKeyboardFrameBeginUserInfoKey
+  - Name: UIKeyboardFrameEndUserInfoKey
+    SwiftName: UIKeyboardFrameEndUserInfoKey
+  - Name: UIContentSizeCategoryNewValueKey
+    SwiftName: UIContentSizeCategoryNewValueKey
+  - Name: UIPasteboardChangedTypesAddedKey
+    SwiftName: UIPasteboardChangedTypesAddedKey
+  - Name: UIPasteboardChangedTypesRemovedKey
+    SwiftName: UIPasteboardChangedTypesRemovedKey
+  - Name: UITextFieldDidEndEditingReasonKey
+    SwiftName: UITextFieldDidEndEditingReasonKey
+  - Name: UIFocusUpdateAnimationCoordinatorKey
+    SwiftName: UIFocusUpdateAnimationCoordinatorKey
+  - Name: UIFocusUpdateContextKey
+    SwiftName: UIFocusUpdateContextKey
+  - Name: UIAccessibilityAnnouncementKeyStringValue
+    SwiftName: UIAccessibilityAnnouncementKeyStringValue
+  - Name: UIAccessibilityAnnouncementKeyWasSuccessful
+    SwiftName: UIAccessibilityAnnouncementKeyWasSuccessful
+  - Name: UIAccessibilityFocusedElementKey
+    SwiftName: UIAccessibilityFocusedElementKey
+  - Name: UIAccessibilityUnfocusedElementKey
+    SwiftName: UIAccessibilityUnfocusedElementKey
+  - Name: UIAccessibilityAssistiveTechnologyKey
+    SwiftName: UIAccessibilityAssistiveTechnologyKey
+  - Name: UIApplicationBackgroundFetchIntervalMinimum
+    SwiftName: UIApplicationBackgroundFetchIntervalMinimum
+  - Name: UIApplicationBackgroundFetchIntervalNever
+    SwiftName: UIApplicationBackgroundFetchIntervalNever
+  - Name: UILayoutFittingCompressedSize
+    SwiftName: UILayoutFittingCompressedSize
+  - Name: UILayoutFittingExpandedSize
+    SwiftName: UILayoutFittingExpandedSize
+  - Name: UICollectionViewFlowLayoutAutomaticSize
+    SwiftName: UICollectionViewFlowLayoutAutomaticSize
+  - Name: UITableViewAutomaticDimension
+    SwiftName: UITableViewAutomaticDimension
+  - Name: UISplitViewControllerAutomaticDimension
+    SwiftName: UISplitViewControllerAutomaticDimension
+  - Name: UIFloatRangeZero
+    SwiftName: UIFloatRangeZero
+  - Name: UIFloatRangeInfinite
+    SwiftName: UIFloatRangeInfinite
+  - Name: UIApplicationOpenSettingsURLString
+    SwiftName: UIApplicationOpenSettingsURLString
+  - Name: UIStateRestorationViewControllerStoryboardKey
+    SwiftName: UIStateRestorationViewControllerStoryboardKey
+  - Name: UIApplicationStateRestorationBundleVersionKey
+    SwiftName: UIApplicationStateRestorationBundleVersionKey
+  - Name: UIApplicationStateRestorationUserInterfaceIdiomKey
+    SwiftName: UIApplicationStateRestorationUserInterfaceIdiomKey
+  - Name: UIApplicationStateRestorationTimestampKey
+    SwiftName: UIApplicationStateRestorationTimestampKey
+  - Name: UIApplicationStateRestorationSystemVersionKey
+    SwiftName: UIApplicationStateRestorationSystemVersionKey
+  - Name: UIPasteboardTypeListString
+    SwiftName: UIPasteboardTypeListString
+  - Name: UIPasteboardTypeListURL
+    SwiftName: UIPasteboardTypeListURL
+  - Name: UIPasteboardTypeListImage
+    SwiftName: UIPasteboardTypeListImage
+  - Name: UIPasteboardTypeListColor
+    SwiftName: UIPasteboardTypeListColor
+  - Name: UIPasteboardTypeAutomatic
+    SwiftName: UIPasteboardTypeAutomatic
+  - Name: UIViewNoIntrinsicMetric
+    SwiftName: UIViewNoIntrinsicMetric
+  - Name: UITableViewIndexSearch
+    SwiftName: UITableViewIndexSearch
+  - Name: UINavigationControllerHideShowBarDuration
+    SwiftName: UINavigationControllerHideShowBarDuration
+  - Name: UIKeyInputUpArrow
+    SwiftName: UIKeyInputUpArrow
+  - Name: UIKeyInputDownArrow
+    SwiftName: UIKeyInputDownArrow
+  - Name: UIKeyInputLeftArrow
+    SwiftName: UIKeyInputLeftArrow
+  - Name: UIKeyInputRightArrow
+    SwiftName: UIKeyInputRightArrow
+  - Name: UIKeyInputEscape
+    SwiftName: UIKeyInputEscape
+  - Name: NSUserActivityDocumentURLKey
+    SwiftName: NSUserActivityDocumentURLKey
+  - Name: UIViewControllerHierarchyInconsistencyException
+    SwiftName: UIViewControllerHierarchyInconsistencyException
+  - Name: UIApplicationInvalidInterfaceOrientationException
+    SwiftName: UIApplicationInvalidInterfaceOrientationException
+  - Name: UICollectionElementKindSectionHeader
+    SwiftName: UICollectionElementKindSectionHeader
+  - Name: UICollectionElementKindSectionFooter
+    SwiftName: UICollectionElementKindSectionFooter
+  - Name: UIApplicationOpenURLOptionUniversalLinksOnly
+    SwiftName: UIApplicationOpenURLOptionUniversalLinksOnly
+  - Name: UIPageViewControllerOptionSpineLocationKey
+    SwiftName: UIPageViewControllerOptionSpineLocationKey
+  - Name: UIPageViewControllerOptionInterPageSpacingKey
+    SwiftName: UIPageViewControllerOptionInterPageSpacingKey
+  - Name: UIAccessibilityNotificationSwitchControlIdentifier
+    SwiftName: UIAccessibilityNotificationSwitchControlIdentifier
+  - Name: UIAccessibilityNotificationVoiceOverIdentifier
+    SwiftName: UIAccessibilityNotificationVoiceOverIdentifier
+  - Name: UIAccessibilitySpeechAttributePunctuation
+    Type: NSString *
+  - Name: UIAccessibilitySpeechAttributeLanguage
+    Type: NSString *
+  - Name: UIAccessibilitySpeechAttributePitch
+    Type: NSString *
+  - Name: UIAccessibilitySpeechAttributeQueueAnnouncement
+    Type: NSString *
+  - Name: UIAccessibilitySpeechAttributeIPANotation
+    Type: NSString *
+  - Name: UIAccessibilityTextAttributeHeadingLevel
+    Type: NSString *
+  - Name: UIAccessibilityTextAttributeCustom
+    Type: NSString *
+  - Name: UIAccessibilityScreenChangedNotification
+    SwiftName: UIAccessibilityScreenChangedNotification
+  - Name: UIAccessibilityLayoutChangedNotification
+    SwiftName: UIAccessibilityLayoutChangedNotification
+  - Name: UIAccessibilityAnnouncementNotification
+    SwiftName: UIAccessibilityAnnouncementNotification
+  - Name: UIAccessibilityPageScrolledNotification
+    SwiftName: UIAccessibilityPageScrolledNotification
+  - Name: UIAccessibilityPauseAssistiveTechnologyNotification
+    SwiftName: UIAccessibilityPauseAssistiveTechnologyNotification
+  - Name: UIAccessibilityResumeAssistiveTechnologyNotification
+    SwiftName: UIAccessibilityResumeAssistiveTechnologyNotification
+  - Name: UIAccessibilityTraitNone
+    SwiftName: UIAccessibilityTraitNone
+  - Name: UIAccessibilityTraitButton
+    SwiftName: UIAccessibilityTraitButton
+  - Name: UIAccessibilityTraitLink
+    SwiftName: UIAccessibilityTraitLink
+  - Name: UIAccessibilityTraitHeader
+    SwiftName: UIAccessibilityTraitHeader
+  - Name: UIAccessibilityTraitSearchField
+    SwiftName: UIAccessibilityTraitSearchField
+  - Name: UIAccessibilityTraitImage
+    SwiftName: UIAccessibilityTraitImage
+  - Name: UIAccessibilityTraitSelected
+    SwiftName: UIAccessibilityTraitSelected
+  - Name: UIAccessibilityTraitPlaysSound
+    SwiftName: UIAccessibilityTraitPlaysSound
+  - Name: UIAccessibilityTraitKeyboardKey
+    SwiftName: UIAccessibilityTraitKeyboardKey
+  - Name: UIAccessibilityTraitStaticText
+    SwiftName: UIAccessibilityTraitStaticText
+  - Name: UIAccessibilityTraitSummaryElement
+    SwiftName: UIAccessibilityTraitSummaryElement
+  - Name: UIAccessibilityTraitNotEnabled
+    SwiftName: UIAccessibilityTraitNotEnabled
+  - Name: UIAccessibilityTraitUpdatesFrequently
+    SwiftName: UIAccessibilityTraitUpdatesFrequently
+  - Name: UIAccessibilityTraitStartsMediaSession
+    SwiftName: UIAccessibilityTraitStartsMediaSession
+  - Name: UIAccessibilityTraitAdjustable
+    SwiftName: UIAccessibilityTraitAdjustable
+  - Name: UIAccessibilityTraitAllowsDirectInteraction
+    SwiftName: UIAccessibilityTraitAllowsDirectInteraction
+  - Name: UIAccessibilityTraitCausesPageTurn
+    SwiftName: UIAccessibilityTraitCausesPageTurn
+  - Name: UIAccessibilityTraitTabBar
+    SwiftName: UIAccessibilityTraitTabBar
+  - Name: UIEdgeInsetsZero
+    Availability: nonswift
+    AvailabilityMsg: "Use UIEdgeInsets.zero"
+  - Name: UIOffsetZero
+    Availability: nonswift
+    AvailabilityMsg: "Use UIOffset.zero"
+  - Name: UITrackingRunLoopMode
+    SwiftName: UITrackingRunLoopMode
+  - Name: UIFontSymbolicTrait
+    SwiftName: symbolic
+    Type: "UIFontDescriptorAttributeName"
+  Functions:
+  - Name: UIEdgeInsetsMake
+    SwiftName: UIEdgeInsetsMake
+  - Name: NSDirectionalEdgeInsetsMake
+    SwiftName: NSDirectionalEdgeInsetsMake
+  - Name: UIOffsetMake
+    SwiftName: UIOffsetMake
+  - Name: UIFloatRangeMake
+    SwiftName: UIFloatRangeMake
+  - Name: UIFloatRangeIsEqualToRange
+    SwiftPrivate: false
+  - Name: UIEdgeInsetsEqualToEdgeInsets
+    SwiftPrivate: false
+  - Name: NSDirectionalEdgeInsetsEqualToDirectionalEdgeInsets
+    SwiftPrivate: false
+  - Name: UIOffsetEqualToOffset
+    SwiftPrivate: false
+  - Name: UIEdgeInsetsInsetRect
+    SwiftName: UIEdgeInsetsInsetRect
+  - Name: UIFloatRangeIsInfinite
+    SwiftName: UIFloatRangeIsInfinite
+  - Name: NSStringFromCGPoint
+    SwiftName: NSStringFromCGPoint
+  - Name: NSStringFromCGVector
+    SwiftName: NSStringFromCGVector
+  - Name: NSStringFromCGSize
+    SwiftName: NSStringFromCGSize
+  - Name: NSStringFromCGRect
+    SwiftName: NSStringFromCGRect
+  - Name: NSStringFromCGAffineTransform
+    SwiftName: NSStringFromCGAffineTransform
+  - Name: NSStringFromUIEdgeInsets
+    SwiftName: NSStringFromUIEdgeInsets
+  - Name: NSStringFromDirectionalEdgeInsets
+    SwiftName: NSStringFromDirectionalEdgeInsets
+  - Name: NSStringFromUIOffset
+    SwiftName: NSStringFromUIOffset
+  - Name: CGPointFromString
+    SwiftName: CGPointFromString
+  - Name: CGVectorFromString
+    SwiftName: CGVectorFromString
+  - Name: CGSizeFromString
+    SwiftName: CGSizeFromString
+  - Name: CGRectFromString
+    SwiftName: CGRectFromString
+  - Name: CGAffineTransformFromString
+    SwiftName: CGAffineTransformFromString
+  - Name: UIEdgeInsetsFromString
+    SwiftName: UIEdgeInsetsFromString
+  - Name: NSDirectionalEdgeInsetsFromString
+    SwiftName: NSDirectionalEdgeInsetsFromString
+  - Name: UIOffsetFromString
+    SwiftName: UIOffsetFromString
+  - Name: NSTextAlignmentToCTTextAlignment
+    SwiftName: NSTextAlignmentToCTTextAlignment
+  - Name: NSTextAlignmentFromCTTextAlignment
+    SwiftName: NSTextAlignmentFromCTTextAlignment
+  - Name: UIImagePNGRepresentation
+    SwiftName: UIImagePNGRepresentation
+  - Name: UIImageJPEGRepresentation
+    SwiftName: UIImageJPEGRepresentation
+  - Name: UIApplicationMain
+    Parameters:
+    - Position: 1
+      Type: "char * _Nonnull * _Null_unspecified"
+  - Name: UIAccessibilityPostNotification
+    SwiftName: UIAccessibilityPostNotification
+  - Name: UIAccessibilityConvertFrameToScreenCoordinates
+    SwiftName: UIAccessibilityConvertFrameToScreenCoordinates
+  - Name: UIAccessibilityConvertPathToScreenCoordinates
+    SwiftName: UIAccessibilityConvertPathToScreenCoordinates
+  - Name: UIAccessibilityFocusedElement
+    SwiftName: UIAccessibilityFocusedElement
+  - Name: UIAccessibilityHearingDevicePairedEar
+    SwiftName: UIAccessibilityHearingDevicePairedEar
+  - Name: UIAccessibilityRegisterGestureConflictWithZoom
+    SwiftName: UIAccessibilityRegisterGestureConflictWithZoom
+  - Name: UIAccessibilityRequestGuidedAccessSession
+    SwiftName: UIAccessibilityRequestGuidedAccessSession
+  - Name: UIAccessibilityZoomFocusChanged
+    SwiftName: UIAccessibilityZoomFocusChanged
+  - Name: UIAccessibilityIsAssistiveTouchRunning
+    SwiftName: UIAccessibilityIsAssistiveTouchRunning
+  - Name: UIAccessibilityIsVoiceOverRunning
+    SwiftName: UIAccessibilityIsVoiceOverRunning
+  - Name: UIAccessibilityIsSwitchControlRunning
+    SwiftName: UIAccessibilityIsSwitchControlRunning
+  - Name: UIAccessibilityIsShakeToUndoEnabled
+    SwiftName: UIAccessibilityIsShakeToUndoEnabled
+  - Name: UIAccessibilityIsClosedCaptioningEnabled
+    SwiftName: UIAccessibilityIsClosedCaptioningEnabled
+  - Name: UIAccessibilityIsBoldTextEnabled
+    SwiftName: UIAccessibilityIsBoldTextEnabled
+  - Name: UIAccessibilityDarkerSystemColorsEnabled
+    SwiftName: UIAccessibilityDarkerSystemColorsEnabled
+  - Name: UIAccessibilityIsGrayscaleEnabled
+    SwiftName: UIAccessibilityIsGrayscaleEnabled
+  - Name: UIAccessibilityIsGuidedAccessEnabled
+    SwiftName: UIAccessibilityIsGuidedAccessEnabled
+  - Name: UIAccessibilityIsInvertColorsEnabled
+    SwiftName: UIAccessibilityIsInvertColorsEnabled
+  - Name: UIAccessibilityIsMonoAudioEnabled
+    SwiftName: UIAccessibilityIsMonoAudioEnabled
+  - Name: UIAccessibilityIsReduceMotionEnabled
+    SwiftName: UIAccessibilityIsReduceMotionEnabled
+  - Name: UIAccessibilityIsReduceTransparencyEnabled
+    SwiftName: UIAccessibilityIsReduceTransparencyEnabled
+  - Name: UIAccessibilityIsSpeakScreenEnabled
+    SwiftName: UIAccessibilityIsSpeakScreenEnabled
+  - Name: UIAccessibilityIsSpeakSelectionEnabled
+    SwiftName: UIAccessibilityIsSpeakSelectionEnabled
+  - Name: UIGuidedAccessRestrictionStateForIdentifier
+    SwiftName: UIGuidedAccessRestrictionStateForIdentifier
 #
 # Swift 3 specific conversions
 #
-SwiftVersions:
 - Version: 3
   Classes:
   - Name: NSLayoutConstraint
@@ -785,8 +2635,10 @@
     SwiftName: NSTextLayoutOrientation
   - Name: NSGlyphProperty
     SwiftName: NSGlyphProperty
+    EnumKind: NSEnum
   - Name: NSControlCharacterAction
     SwiftName: NSControlCharacterAction
+    EnumKind: NSEnum
   - Name: NSTypesetterBehavior
     SwiftName: NSTypesetterBehavior
   Typedefs:
@@ -828,19 +2680,19 @@
     SwiftName: NSKernAttributeName
   - Name: NSStrikethroughStyleAttributeName
     SwiftName: NSStrikethroughStyleAttributeName
-  - Name: NSUnderlineStyleAttributeName 
+  - Name: NSUnderlineStyleAttributeName
     SwiftName: NSUnderlineStyleAttributeName
-  - Name: NSStrokeColorAttributeName 
+  - Name: NSStrokeColorAttributeName
     SwiftName: NSStrokeColorAttributeName
   - Name: NSStrokeWidthAttributeName
     SwiftName: NSStrokeWidthAttributeName
-  - Name: NSShadowAttributeName 
-    SwiftName: NSShadowAttributeName 
+  - Name: NSShadowAttributeName
+    SwiftName: NSShadowAttributeName
   - Name: NSTextEffectAttributeName
-    SwiftName: NSTextEffectAttributeName 
+    SwiftName: NSTextEffectAttributeName
   - Name: NSAttachmentAttributeName
     SwiftName: NSAttachmentAttributeName
-  - Name: NSLinkAttributeName 
+  - Name: NSLinkAttributeName
     SwiftName: NSLinkAttributeName
   - Name: NSBaselineOffsetAttributeName
     SwiftName: NSBaselineOffsetAttributeName
@@ -854,21 +2706,21 @@
     SwiftName: NSExpansionAttributeName
   - Name: NSWritingDirectionAttributeName
     SwiftName: NSWritingDirectionAttributeName
-  - Name: NSVerticalGlyphFormAttributeName 
+  - Name: NSVerticalGlyphFormAttributeName
     SwiftName: NSVerticalGlyphFormAttributeName
-  - Name: NSPlainTextDocumentType 
+  - Name: NSPlainTextDocumentType
     SwiftName: NSPlainTextDocumentType
-  - Name: NSRTFTextDocumentType 
+  - Name: NSRTFTextDocumentType
     SwiftName: NSRTFTextDocumentType
-  - Name: NSRTFDTextDocumentType 
+  - Name: NSRTFDTextDocumentType
     SwiftName: NSRTFDTextDocumentType
-  - Name: NSHTMLTextDocumentType 
+  - Name: NSHTMLTextDocumentType
     SwiftName: NSHTMLTextDocumentType
-  - Name: NSDocumentTypeDocumentAttribute 
+  - Name: NSDocumentTypeDocumentAttribute
     SwiftName: NSDocumentTypeDocumentAttribute
-  - Name: NSCharacterEncodingDocumentAttribute 
+  - Name: NSCharacterEncodingDocumentAttribute
     SwiftName: NSCharacterEncodingDocumentAttribute
-  - Name: NSDefaultAttributesDocumentAttribute 
+  - Name: NSDefaultAttributesDocumentAttribute
     SwiftName: NSDefaultAttributesDocumentAttribute
   - Name: NSPaperSizeDocumentAttribute
     SwiftName: NSPaperSizeDocumentAttribute
@@ -892,7 +2744,7 @@
     SwiftName: NSTabColumnTerminatorsAttributeName
   - Name: NSTextEffectLetterpressStyle
     SwiftName: NSTextEffectLetterpressStyle
-  - Name: NSPaperMarginDocumentAttribute 
+  - Name: NSPaperMarginDocumentAttribute
     SwiftName: NSPaperMarginDocumentAttribute
   - Name: NSDocumentTypeDocumentOption
     Availability: nonswift
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h	2018-05-31 01:39:52.000000000 -0700
@@ -2,267 +2,16 @@
 //  UIKit.h
 //  UIKit
 //
-//  Copyright (c) 2005-2017 Apple Inc. All rights reserved.
+//  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
-#import <UIKit/UIKitDefines.h>
+#import <Foundation/Foundation.h>
 
-#if __has_include(<UIKit/UIAccelerometer.h>)
-#import <UIKit/UIAccelerometer.h>
-#import <UIKit/UIAccessibility.h>
-#endif
-
-#import <UIKit/UIAccessibilityConstants.h>
-
-#if __has_include(<UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>)
-#import <UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>
-#endif
-
-#if __has_include(<UIKit/UIActivityIndicatorView.h>)
-#import <UIKit/UIActivityIndicatorView.h>
-#import <UIKit/UIActivity.h>
-#import <UIKit/UIActivityItemProvider.h>
-#import <UIKit/UIActivityViewController.h>
-#import <UIKit/UIActionSheet.h>
-#import <UIKit/UIAlertController.h>
-#import <UIKit/UIAlertView.h>
-#import <UIKit/UIAppearance.h>
-#import <UIKit/UIApplication.h>
-#import <UIKit/UIBarButtonItem.h>
-#import <UIKit/UIBarButtonItemGroup.h>
-#import <UIKit/UIBarItem.h>
-#endif
-
-
-#import <UIKit/UIBezierPath.h>
-
-#if __has_include(<UIKit/UIButton.h>)
-#import <UIKit/UIButton.h>
-#import <UIKit/UICollectionView.h>
-#import <UIKit/UICollectionViewCell.h>
-#import <UIKit/UICollectionViewController.h>
-#import <UIKit/UICollectionViewFlowLayout.h>
-#import <UIKit/UICollectionViewLayout.h>
-#import <UIKit/UICollectionViewTransitionLayout.h>
-#endif
-
-#import <UIKit/UIColor.h>
-
-#if __has_include(<UIKit/UIContentSizeCategoryAdjusting.h>)
-#import <UIKit/UIContentSizeCategoryAdjusting.h>
-#import <UIKit/UIContentSizeCategory.h>
-#import <UIKit/UIControl.h>
-#import <UIKit/UIDataDetectors.h>
-#import <UIKit/UIDatePicker.h>
-#import <UIKit/UIDevice.h>
-#import <UIKit/UIDocument.h>
-#import <UIKit/UIDocumentInteractionController.h>
-#import <UIKit/UIDocumentPickerViewController.h>
-#import <UIKit/UIDocumentMenuViewController.h>
-#import <UIKit/UIDocumentPickerExtensionViewController.h>
-#import <UIKit/UICloudSharingController.h>
-#import <UIKit/NSFileProviderExtension.h>
-#import <UIKit/UIVisualEffect.h>
-#import <UIKit/UIBlurEffect.h>
-#import <UIKit/UIVibrancyEffect.h>
-#import <UIKit/UIVisualEffectView.h>
-#import <UIKit/UIEvent.h>
-#endif
-
-#import <UIKit/UIFont.h>
-#import <UIKit/UIFontDescriptor.h>
-#import <UIKit/UIFontMetrics.h>
-#import <UIKit/UIGeometry.h>
-
-#if __has_include(<UIKit/UIGestureRecognizer.h>)
-#import <UIKit/UIGestureRecognizer.h>
-#endif
-
-#import <UIKit/UIGraphics.h>
-#import <UIKit/UIImage.h>
-
-#if __has_include(<UIKit/UIGraphicsRenderer.h>)
-#import <UIKit/UIGraphicsRenderer.h>
-#import <UIKit/UIGraphicsImageRenderer.h>
-#import <UIKit/UIGraphicsPDFRenderer.h>
-#endif
-
-#if __has_include(<UIKit/UIImageAsset.h>)
-#import <UIKit/UIImageAsset.h>
-#import <UIKit/NSDataAsset.h>
-#import <UIKit/UIImagePickerController.h>
-#import <UIKit/UIImageView.h>
-#import <UIKit/UIInputView.h>
-#import <UIKit/UIInputViewController.h>
-#import <UIKit/UIInterface.h>
-#import <UIKit/UILabel.h>
-#import <UIKit/UILexicon.h>
-#endif
-
-#import <UIKit/UILocalNotification.h>
+FOUNDATION_EXPORT double UIKitVersionNumber;
+FOUNDATION_EXPORT const unsigned char UIKitVersionString[];
 
-#if __has_include(<UIKit/UIUserNotificationSettings.h>)
-
-#import <UIKit/UIApplicationShortcutItem.h>
-#import <UIKit/UIUserNotificationSettings.h>
-#import <UIKit/UIFocus.h>
-#import <UIKit/UIFocusSystem.h>
-#import <UIKit/UIFocusGuide.h>
-#import <UIKit/UIFocusAnimationCoordinator.h>
-#import <UIKit/UIFocusDebugger.h>
-#import <UIKit/UILocalizedIndexedCollation.h>
-#import <UIKit/UILongPressGestureRecognizer.h>
-#import <UIKit/UIManagedDocument.h>
-#import <UIKit/UIMenuController.h>
-#import <UIKit/UIMotionEffect.h>
-#import <UIKit/UINavigationBar.h>
-#import <UIKit/UINavigationController.h>
-#import <UIKit/UINib.h>
-#import <UIKit/UINibDeclarations.h>
-#import <UIKit/UINibLoading.h>
-#import <UIKit/UIPageControl.h>
-#import <UIKit/UIPageViewController.h>
-#import <UIKit/UIPanGestureRecognizer.h>
-#import <UIKit/UIPasteboard.h>
-#import <UIKit/UIPasteConfiguration.h>
-#import <UIKit/UIPasteConfigurationSupporting.h>
-#import <UIKit/UIPickerView.h>
-#import <UIKit/UIPinchGestureRecognizer.h>
-#import <UIKit/UIPopoverController.h>
-#import <UIKit/UIPopoverBackgroundView.h>
-#import <UIKit/UIPress.h>
-#import <UIKit/UIPressesEvent.h>
-#import <UIKit/UIPrinter.h>
-#import <UIKit/UIPrinterPickerController.h>
-#import <UIKit/UIPrintError.h>
-#import <UIKit/UIPrintFormatter.h>
-#import <UIKit/UIPrintInfo.h>
-#import <UIKit/UIPrintInteractionController.h>
-#import <UIKit/UIPrintPageRenderer.h>
-#import <UIKit/UIPrintPaper.h>
-#import <UIKit/UIProgressView.h>
-#import <UIKit/UIReferenceLibraryViewController.h>
-#import <UIKit/UIRefreshControl.h>
-#import <UIKit/UIResponder.h>
-#import <UIKit/UIRotationGestureRecognizer.h>
-#import <UIKit/UIScreen.h>
-#import <UIKit/UIScreenEdgePanGestureRecognizer.h>
-#import <UIKit/UIScreenMode.h>
-#import <UIKit/UIScrollView.h>
-#import <UIKit/UISearchBar.h>
-#import <UIKit/UISearchContainerViewController.h>
-#import <UIKit/UISearchController.h>
-#import <UIKit/UISearchDisplayController.h>
-#import <UIKit/UISegmentedControl.h>
-#import <UIKit/UISlider.h>
-#import <UIKit/UISplitViewController.h>
-#import <UIKit/UIStepper.h>
-#import <UIKit/UIStoryboard.h>
-#import <UIKit/UIStoryboardPopoverSegue.h>
-#import <UIKit/UIStoryboardSegue.h>
-#import <UIKit/UIStringDrawing.h>
-#import <UIKit/UISwipeGestureRecognizer.h>
-#import <UIKit/UISwitch.h>
-#import <UIKit/UITabBar.h>
-#import <UIKit/UITabBarController.h>
-#import <UIKit/UITabBarItem.h>
-#import <UIKit/UITableView.h>
-#import <UIKit/UITableViewHeaderFooterView.h>
-#import <UIKit/UITableViewCell.h>
-#import <UIKit/UITableViewController.h>
-#import <UIKit/UITapGestureRecognizer.h>
-#import <UIKit/UITextChecker.h>
-#import <UIKit/UITextField.h>
-#import <UIKit/UITextInput.h>
-#import <UIKit/UITextInputTraits.h>
-#import <UIKit/UITextView.h>
-#import <UIKit/UIToolbar.h>
-#import <UIKit/UITouch.h>
-#import <UIKit/UITraitCollection.h>
-#import <UIKit/UIVideoEditorController.h>
-#import <UIKit/UIView.h>
-#import <UIKit/UIViewController.h>
-#import <UIKit/UIWebView.h>
-#import <UIKit/UIWindow.h>
-
-#import <UIKit/UIDragInteraction.h>
-#import <UIKit/UIDragItem.h>
-#import <UIKit/UIDragPreview.h>
-#import <UIKit/UIDragPreviewParameters.h>
-#import <UIKit/UIDragSession.h>
-#import <UIKit/UIDropInteraction.h>
-#import <UIKit/UIInteraction.h>
-#import <UIKit/UITargetedDragPreview.h>
-#import <UIKit/UISpringLoadedInteraction.h>
-#import <UIKit/UISpringLoadedInteractionSupporting.h>
-
-#endif
-
-#import <UIKit/NSAttributedString.h>
-
-#if __has_include(<UIKit/NSItemProvider+UIKitAdditions.h>)
-#import <UIKit/NSItemProvider+UIKitAdditions.h>
-#endif
-
-#if __has_include(<UIKit/NSLayoutConstraint.h>)
-#import <UIKit/NSLayoutConstraint.h>
-#import <UIKit/NSLayoutAnchor.h>
-#import <UIKit/UILayoutGuide.h>
-#import <UIKit/UIStackView.h>
-#import <UIKit/NSLayoutManager.h>
-#endif
-
-#import <UIKit/NSParagraphStyle.h>
-
-
-#if __has_include(<UIKit/NSShadow.h>)
-#import <UIKit/NSShadow.h>
-#endif
-
-#import <UIKit/NSStringDrawing.h>
-#import <UIKit/NSText.h>
-
-#if __has_include(<UIKit/NSTextAttachment.h>)
-#import <UIKit/NSTextAttachment.h>
-#import <UIKit/NSTextContainer.h>
-#import <UIKit/NSTextStorage.h>
-#import <UIKit/UIStateRestoration.h>
-#import <UIKit/UIViewControllerTransitioning.h>
-#import <UIKit/UIViewControllerTransitionCoordinator.h>
-#import <UIKit/UIPresentationController.h>
-#import <UIKit/UIPreviewInteraction.h>
-#import <UIKit/UIPopoverPresentationController.h>
-#import <UIKit/UIDynamicAnimator.h>
-#import <UIKit/UIDynamicBehavior.h>
-#import <UIKit/UIPushBehavior.h>
-#import <UIKit/UISnapBehavior.h>
-#import <UIKit/UIDynamicItemBehavior.h>
-#import <UIKit/UIFieldBehavior.h>
-#import <UIKit/UIGravityBehavior.h>
-#import <UIKit/UIAttachmentBehavior.h>
-#import <UIKit/UICollisionBehavior.h>
-#import <UIKit/UIRegion.h>
-#endif
-
-#if __has_include(<UIKit/UITextDragging.h>)
-#import <UIKit/UITextDragging.h>
-#import <UIKit/UITextDropping.h>
-#import <UIKit/UITextDropProposal.h>
-#import <UIKit/UITextDragPreviewRenderer.h>
-#import <UIKit/UITextDragURLPreviews.h>
-#endif
-
-#if __has_include(<UIKit/UIViewPropertyAnimator.h>)
-#import <UIKit/UIViewPropertyAnimator.h>
-#endif
-
-#if __has_include(<UIKit/UIFeedbackGenerator.h>)
-#import <UIKit/UIFeedbackGenerator.h>
-#import <UIKit/UISelectionFeedbackGenerator.h>
-#import <UIKit/UIImpactFeedbackGenerator.h>
-#import <UIKit/UINotificationFeedbackGenerator.h>
-#endif
+#import <UIKit/UIKitCore.h>
 
-#if __has_include(<DocumentManager/DocumentManager.h>)
-#import <DocumentManager/DocumentManager.h>
+#if __has_include(<UIKit/DocumentManager.h>)
+#import <UIKit/DocumentManager.h>
 #endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2018-05-30 21:11:33.000000000 -0700
@@ -0,0 +1,370 @@
+//
+//  UIKit.h
+//  UIKit
+//
+//  Copyright (c) 2005-2017 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKitDefines.h>
+
+#if __has_include(<UIKit/UIAccelerometer.h>)
+#import <UIKit/UIAccelerometer.h>
+#import <UIKit/UIAccessibility.h>
+#endif
+
+#import <UIKit/UIAccessibilityConstants.h>
+
+#if __has_include(<UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>)
+#import <UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>
+#endif
+
+#if __has_include(<UIKit/UIActivityIndicatorView.h>)
+#import <UIKit/UIActivityIndicatorView.h>
+#import <UIKit/UIActivity.h>
+#import <UIKit/UIActivityItemProvider.h>
+#import <UIKit/UIActivityViewController.h>
+#import <UIKit/UIActionSheet.h>
+#import <UIKit/UIAlertController.h>
+#import <UIKit/UIAlertView.h>
+#import <UIKit/UIAppearance.h>
+#import <UIKit/UIApplication.h>
+#import <UIKit/UIBarButtonItem.h>
+#import <UIKit/UIBarButtonItemGroup.h>
+#import <UIKit/UIBarItem.h>
+#endif
+
+
+#import <UIKit/UIBezierPath.h>
+
+#if __has_include(<UIKit/UIButton.h>)
+#import <UIKit/UIButton.h>
+#import <UIKit/UICollectionView.h>
+#import <UIKit/UICollectionViewCell.h>
+#import <UIKit/UICollectionViewController.h>
+#import <UIKit/UICollectionViewFlowLayout.h>
+#import <UIKit/UICollectionViewLayout.h>
+#import <UIKit/UICollectionViewTransitionLayout.h>
+#endif
+
+#import <UIKit/UIColor.h>
+
+#if __has_include(<UIKit/UIContentSizeCategoryAdjusting.h>)
+#import <UIKit/UIContentSizeCategoryAdjusting.h>
+#import <UIKit/UIContentSizeCategory.h>
+#import <UIKit/UIControl.h>
+#import <UIKit/UIDataDetectors.h>
+#import <UIKit/UIDatePicker.h>
+#import <UIKit/UIDevice.h>
+#import <UIKit/UIDocument.h>
+#import <UIKit/UIDocumentInteractionController.h>
+#import <UIKit/UIDocumentPickerViewController.h>
+#import <UIKit/UIDocumentMenuViewController.h>
+#import <UIKit/UIDocumentPickerExtensionViewController.h>
+#import <UIKit/UICloudSharingController.h>
+#import <UIKit/NSFileProviderExtension.h>
+#import <UIKit/UIVisualEffect.h>
+#import <UIKit/UIBlurEffect.h>
+#import <UIKit/UIVibrancyEffect.h>
+#import <UIKit/UIVisualEffectView.h>
+#import <UIKit/UIEvent.h>
+#endif
+
+#import <UIKit/UIFont.h>
+#import <UIKit/UIFontDescriptor.h>
+#import <UIKit/UIFontMetrics.h>
+#import <UIKit/UIGeometry.h>
+
+#if __has_include(<UIKit/UIGestureRecognizer.h>)
+#import <UIKit/UIGestureRecognizer.h>
+#endif
+
+#import <UIKit/UIGraphics.h>
+#import <UIKit/UIImage.h>
+
+#if __has_include(<UIKit/UIGraphicsRenderer.h>)
+#import <UIKit/UIGraphicsRenderer.h>
+#import <UIKit/UIGraphicsImageRenderer.h>
+#import <UIKit/UIGraphicsPDFRenderer.h>
+#endif
+
+#if __has_include(<UIKit/UIImageAsset.h>)
+#import <UIKit/UIImageAsset.h>
+#import <UIKit/NSDataAsset.h>
+#import <UIKit/UIImagePickerController.h>
+#import <UIKit/UIImageView.h>
+#import <UIKit/UIInputView.h>
+#import <UIKit/UIInputViewController.h>
+#import <UIKit/UIInterface.h>
+#import <UIKit/UILabel.h>
+#import <UIKit/UILexicon.h>
+#endif
+
+#import <UIKit/UILocalNotification.h>
+
+#if __has_include(<UIKit/UIUserNotificationSettings.h>)
+
+#import <UIKit/UIApplicationShortcutItem.h>
+#import <UIKit/UIUserNotificationSettings.h>
+#import <UIKit/UIFocus.h>
+#import <UIKit/UIFocusSystem.h>
+#import <UIKit/UIFocusGuide.h>
+#import <UIKit/UIFocusAnimationCoordinator.h>
+#import <UIKit/UIFocusDebugger.h>
+#import <UIKit/UIFocusMovementHint.h>
+#import <UIKit/UILocalizedIndexedCollation.h>
+#import <UIKit/UILongPressGestureRecognizer.h>
+#import <UIKit/UIManagedDocument.h>
+#import <UIKit/UIMenuController.h>
+#import <UIKit/UIMotionEffect.h>
+#import <UIKit/UINavigationBar.h>
+#import <UIKit/UINavigationController.h>
+#import <UIKit/UINib.h>
+#import <UIKit/UINibDeclarations.h>
+#import <UIKit/UINibLoading.h>
+#import <UIKit/UIPageControl.h>
+#import <UIKit/UIPageViewController.h>
+#import <UIKit/UIPanGestureRecognizer.h>
+#import <UIKit/UIPasteboard.h>
+#import <UIKit/UIPasteConfiguration.h>
+#import <UIKit/UIPasteConfigurationSupporting.h>
+#import <UIKit/UIPickerView.h>
+#import <UIKit/UIPinchGestureRecognizer.h>
+#import <UIKit/UIPopoverController.h>
+#import <UIKit/UIPopoverBackgroundView.h>
+#import <UIKit/UIPress.h>
+#import <UIKit/UIPressesEvent.h>
+#import <UIKit/UIPrinter.h>
+#import <UIKit/UIPrinterPickerController.h>
+#import <UIKit/UIPrintError.h>
+#import <UIKit/UIPrintFormatter.h>
+#import <UIKit/UIPrintInfo.h>
+#import <UIKit/UIPrintInteractionController.h>
+#import <UIKit/UIPrintPageRenderer.h>
+#import <UIKit/UIPrintPaper.h>
+#import <UIKit/UIProgressView.h>
+#import <UIKit/UIReferenceLibraryViewController.h>
+#import <UIKit/UIRefreshControl.h>
+#import <UIKit/UIResponder.h>
+#import <UIKit/UIRotationGestureRecognizer.h>
+#import <UIKit/UIScreen.h>
+#import <UIKit/UIScreenEdgePanGestureRecognizer.h>
+#import <UIKit/UIScreenMode.h>
+#import <UIKit/UIScrollView.h>
+#import <UIKit/UISearchBar.h>
+#import <UIKit/UISearchContainerViewController.h>
+#import <UIKit/UISearchController.h>
+#import <UIKit/UISearchDisplayController.h>
+#import <UIKit/UISegmentedControl.h>
+#import <UIKit/UISlider.h>
+#import <UIKit/UISplitViewController.h>
+#import <UIKit/UIStepper.h>
+#import <UIKit/UIStoryboard.h>
+#import <UIKit/UIStoryboardPopoverSegue.h>
+#import <UIKit/UIStoryboardSegue.h>
+#import <UIKit/UIStringDrawing.h>
+#import <UIKit/UISwipeGestureRecognizer.h>
+#import <UIKit/UISwitch.h>
+#import <UIKit/UITabBar.h>
+#import <UIKit/UITabBarController.h>
+#import <UIKit/UITabBarItem.h>
+#import <UIKit/UITableView.h>
+#import <UIKit/UITableViewHeaderFooterView.h>
+#import <UIKit/UITableViewCell.h>
+#import <UIKit/UITableViewController.h>
+#import <UIKit/UITapGestureRecognizer.h>
+#import <UIKit/UITextChecker.h>
+#import <UIKit/UITextField.h>
+#import <UIKit/UITextInput.h>
+#import <UIKit/UITextInputTraits.h>
+#import <UIKit/UITextView.h>
+#import <UIKit/UIToolbar.h>
+#import <UIKit/UITouch.h>
+#import <UIKit/UITraitCollection.h>
+#import <UIKit/UIUserActivity.h>
+#import <UIKit/UIVideoEditorController.h>
+#import <UIKit/UIView.h>
+#import <UIKit/UIViewController.h>
+#import <UIKit/UIWebView.h>
+#import <UIKit/UIWindow.h>
+
+#import <UIKit/UIDragInteraction.h>
+#import <UIKit/UIDragItem.h>
+#import <UIKit/UIDragPreview.h>
+#import <UIKit/UIDragPreviewParameters.h>
+#import <UIKit/UIDragSession.h>
+#import <UIKit/UIDropInteraction.h>
+#import <UIKit/UIInteraction.h>
+#import <UIKit/UITargetedDragPreview.h>
+#import <UIKit/UISpringLoadedInteraction.h>
+#import <UIKit/UISpringLoadedInteractionSupporting.h>
+
+#endif
+
+#import <UIKit/NSAttributedString.h>
+
+#if __has_include(<UIKit/NSItemProvider+UIKitAdditions.h>)
+#import <UIKit/NSItemProvider+UIKitAdditions.h>
+#endif
+
+#if __has_include(<UIKit/NSLayoutConstraint.h>)
+#import <UIKit/NSLayoutConstraint.h>
+#import <UIKit/NSLayoutAnchor.h>
+#import <UIKit/UILayoutGuide.h>
+#import <UIKit/UIStackView.h>
+#import <UIKit/NSLayoutManager.h>
+#endif
+
+#import <UIKit/NSParagraphStyle.h>
+
+
+#if __has_include(<UIKit/NSShadow.h>)
+#import <UIKit/NSShadow.h>
+#endif
+
+#import <UIKit/NSStringDrawing.h>
+#import <UIKit/NSText.h>
+
+#if __has_include(<UIKit/NSTextAttachment.h>)
+#import <UIKit/NSTextAttachment.h>
+#import <UIKit/NSTextContainer.h>
+#import <UIKit/NSTextStorage.h>
+#import <UIKit/UIStateRestoration.h>
+#import <UIKit/UIViewControllerTransitioning.h>
+#import <UIKit/UIViewControllerTransitionCoordinator.h>
+#import <UIKit/UIPresentationController.h>
+#import <UIKit/UIPreviewInteraction.h>
+#import <UIKit/UIPopoverPresentationController.h>
+#import <UIKit/UIDynamicAnimator.h>
+#import <UIKit/UIDynamicBehavior.h>
+#import <UIKit/UIPushBehavior.h>
+#import <UIKit/UISnapBehavior.h>
+#import <UIKit/UIDynamicItemBehavior.h>
+#import <UIKit/UIFieldBehavior.h>
+#import <UIKit/UIGravityBehavior.h>
+#import <UIKit/UIAttachmentBehavior.h>
+#import <UIKit/UICollisionBehavior.h>
+#import <UIKit/UIRegion.h>
+#endif
+
+#if __has_include(<UIKit/UITextDragging.h>)
+#import <UIKit/UITextDragging.h>
+#import <UIKit/UITextDropping.h>
+#import <UIKit/UITextDropProposal.h>
+#import <UIKit/UITextDragPreviewRenderer.h>
+#import <UIKit/UITextDragURLPreviews.h>
+#endif
+
+#if __has_include(<UIKit/UIViewPropertyAnimator.h>)
+#import <UIKit/UIViewPropertyAnimator.h>
+#endif
+
+#if __has_include(<UIKit/UIFeedbackGenerator.h>)
+#import <UIKit/UIFeedbackGenerator.h>
+#import <UIKit/UISelectionFeedbackGenerator.h>
+#import <UIKit/UIImpactFeedbackGenerator.h>
+#import <UIKit/UINotificationFeedbackGenerator.h>
+#endif
+
+#if __has_include(<UIKit/UITimingCurveProvider.h>)
+#import <UIKit/UITimingCurveProvider.h>
+#endif
+
+#if __has_include(<UIKit/NSIndexPath+UIKitAdditions.h>)
+#import <UIKit/NSIndexPath+UIKitAdditions.h>
+#endif
+
+#if __has_include(<UIKit/UIPopoverSupport.h>)
+#import <UIKit/UIPopoverSupport.h>
+#endif
+
+#if __has_include(<UIKit/UITextItemInteraction.h>)
+#import <UIKit/UITextItemInteraction.h>
+#endif
+
+#if __has_include(<UIKit/UIViewAnimating.h>)
+#import <UIKit/UIViewAnimating.h>
+#endif
+
+#if __has_include(<UIKit/UISwipeActionsConfiguration.h>)
+#import <UIKit/UISwipeActionsConfiguration.h>
+#endif
+
+#if __has_include(<UIKit/UIAccessibilityZoom.h>)
+#import <UIKit/UIAccessibilityZoom.h>
+#endif
+
+#if __has_include(<UIKit/UIAccessibilityCustomAction.h>)
+#import <UIKit/UIAccessibilityCustomAction.h>
+#endif
+
+#if __has_include(<UIKit/UIDataSourceTranslating.h>)
+#import <UIKit/UIDataSourceTranslating.h>
+#endif
+
+#if __has_include(<UIKit/UIAccessibilityElement.h>)
+#import <UIKit/UIAccessibilityElement.h>
+#endif
+
+#if __has_include(<UIKit/UITextPasteDelegate.h>)
+#import <UIKit/UITextPasteDelegate.h>
+#endif
+
+#if __has_include(<UIKit/UITextPasteConfigurationSupporting.h>)
+#import <UIKit/UITextPasteConfigurationSupporting.h>
+#endif
+
+#if __has_include(<UIKit/UIAlert.h>)
+#import <UIKit/UIAlert.h>
+#endif
+
+#if __has_include(<UIKit/UIAccessibilityLocationDescriptor.h>)
+#import <UIKit/UIAccessibilityLocationDescriptor.h>
+#endif
+
+#if __has_include(<UIKit/UINavigationItem.h>)
+#import <UIKit/UINavigationItem.h>
+#endif
+
+#if __has_include(<UIKit/UIAccessibilityAdditions.h>)
+#import <UIKit/UIAccessibilityAdditions.h>
+#endif
+
+#if __has_include(<UIKit/UITimingParameters.h>)
+#import <UIKit/UITimingParameters.h>
+#endif
+
+#if __has_include(<UIKit/UIBarCommon.h>)
+#import <UIKit/UIBarCommon.h>
+#endif
+
+#if __has_include(<UIKit/UIGuidedAccessRestrictions.h>)
+#import <UIKit/UIGuidedAccessRestrictions.h>
+#endif
+
+#if __has_include(<UIKit/UIAccessibilityCustomRotor.h>)
+#import <UIKit/UIAccessibilityCustomRotor.h>
+#endif
+
+#if __has_include(<UIKit/UIContextualAction.h>)
+#import <UIKit/UIContextualAction.h>
+#endif
+
+#if __has_include(<UIKit/UIAccessibilityContainer.h>)
+#import <UIKit/UIAccessibilityContainer.h>
+#endif
+
+#if __has_include(<UIKit/UIAccessibilityIdentification.h>)
+#import <UIKit/UIAccessibilityIdentification.h>
+#endif
+
+#if __has_include(<UIKit/UIGestureRecognizerSubclass.h>)
+#import <UIKit/UIGestureRecognizerSubclass.h>
+#endif
+
+#if __has_include(<UIKit/UIGraphicsRendererSubclass.h>)
+#import <UIKit/UIGraphicsRendererSubclass.h>
+#endif
+
+#if __has_include(<UIKit/UIFocusMovementHint.h>)
+#import <UIKit/UIFocusMovementHint.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitDefines.h	2018-03-14 01:39:08.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitDefines.h	2018-05-31 01:39:52.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIKitDefines.h>)
 //
 //  UIKitDefines.h
 //  UIKit
@@ -27,6 +28,30 @@
 #define UIKIT_CLASS_AVAILABLE_IOS_TVOS(_ios, _tvos) UIKIT_EXTERN __IOS_AVAILABLE(_ios) __WATCHOS_UNAVAILABLE __TVOS_AVAILABLE(_tvos)
 #define UIKIT_CLASS_AVAILABLE_IOS_WATCHOS_TVOS(_ios, _watchos, _tvos) UIKIT_EXTERN __IOS_AVAILABLE(_ios) __WATCHOS_AVAILABLE(_watchos) __TVOS_AVAILABLE(_tvos)
 
-#define UIKIT_DEFINE_AS_PROPERTIES (!defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_UIKIT_EPOCH) && SWIFT_SDK_OVERLAY_UIKIT_EPOCH >= 1))
-#define UIKIT_REMOVE_ZERO_FROM_SWIFT (!defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_UIKIT_EPOCH) && SWIFT_SDK_OVERLAY_UIKIT_EPOCH >= 1))
-#define UIKIT_STRING_ENUMS ((defined(SWIFT_SDK_OVERLAY_UIKIT_EPOCH) && SWIFT_SDK_OVERLAY_UIKIT_EPOCH >= 2))
+#if (!defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_UIKIT_EPOCH) && SWIFT_SDK_OVERLAY_UIKIT_EPOCH >= 1))
+    #define UIKIT_DEFINE_AS_PROPERTIES 1
+#else
+    #define UIKIT_DEFINE_AS_PROPERTIES 0
+#endif
+
+#if (!defined(SWIFT_CLASS_EXTRA) || (defined(SWIFT_SDK_OVERLAY_UIKIT_EPOCH) && SWIFT_SDK_OVERLAY_UIKIT_EPOCH >= 1))
+    #define UIKIT_REMOVE_ZERO_FROM_SWIFT 1
+#else
+    #define UIKIT_REMOVE_ZERO_FROM_SWIFT 0
+#endif
+
+#if ((defined(SWIFT_SDK_OVERLAY_UIKIT_EPOCH) && SWIFT_SDK_OVERLAY_UIKIT_EPOCH >= 2))
+    #define UIKIT_STRING_ENUMS 1
+#else
+    #define UIKIT_STRING_ENUMS 0
+#endif
+
+#if __swift__
+#define UIKIT_SWIFT_FORWARD_DECLARE(DECLARATION) DECLARATION;
+#else
+#define UIKIT_SWIFT_FORWARD_DECLARE(DECLARATION)
+#endif
+
+#else
+#import <UIKitCore/UIKitDefines.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalNotification.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalNotification.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalNotification.h	2018-03-14 01:39:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalNotification.h	2018-05-31 01:39:52.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UILocalNotification.h>)
 //
 //  UILocalNotification.h
 //  UIKit
@@ -61,3 +62,7 @@
 UIKIT_EXTERN NSString *const UILocalNotificationDefaultSoundName NS_DEPRECATED_IOS(4_0, 10_0, "Use UserNotifications Framework's +[UNNotificationSound defaultSound]") __TVOS_PROHIBITED;
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UILocalNotification.h>
+#endif

```