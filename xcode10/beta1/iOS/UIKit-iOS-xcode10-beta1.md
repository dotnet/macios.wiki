#UIKit.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/DocumentManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/DocumentManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/DocumentManager.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/DocumentManager.h	2018-05-31 01:40:42.000000000 -0700
@@ -0,0 +1,11 @@
+//
+//  DocumentManager.h
+//  DocumentManager
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <UIKit/UIDocumentBrowserViewController.h>
+#import <UIKit/UIDocumentBrowserAction.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h	2018-03-14 01:17:36.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h	2018-05-31 01:41:18.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDataAsset.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDataAsset.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDataAsset.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDataAsset.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSDataAsset.h>)
 //
 //  NSDataAsset.h
 //  UIKit
@@ -30,3 +31,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSDataAsset.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSFileProviderExtension.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSFileProviderExtension.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSFileProviderExtension.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSFileProviderExtension.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSFileProviderExtension.h>)
 //
 //  NSFileProviderExtension.h
 //  UIKit
@@ -14,3 +15,7 @@
 #import <FileProvider/NSFileProviderExtension.h>
 
 #endif
+
+#else
+#import <UIKitCore/NSFileProviderExtension.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSIndexPath+UIKitAdditions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSIndexPath+UIKitAdditions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSIndexPath+UIKitAdditions.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSIndexPath+UIKitAdditions.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSIndexPath+UIKitAdditions.h>)
 //
 //  NSIndexPath+UIKitAdditions.h
 //  UIKit
@@ -26,3 +27,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSIndexPath+UIKitAdditions.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h	2018-05-11 18:44:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h	2018-05-31 01:40:42.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSLayoutAnchor.h>)
 /*	NSLayoutAnchor.h
 	Copyright (c) 2015-2017, Apple Inc. All rights reserved.
 */
@@ -108,3 +109,7 @@
 - (NSLayoutConstraint *)constraintLessThanOrEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m constant:(CGFloat)c;
 @end
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSLayoutAnchor.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h	2018-05-30 21:11:06.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSLayoutConstraint.h>)
 //
 //  NSLayoutConstraint.h
 //  UIKit
@@ -180,3 +181,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/NSLayoutConstraint.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutManager.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutManager.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,8 +1,9 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSLayoutManager.h>)
 //
 //  NSLayoutManager.h
 //  UIKit
 //
-//  Copyright (c) 2011-2017, Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2018, Apple Inc. All rights reserved.
 //
 
 #import <Foundation/NSObject.h>
@@ -22,14 +23,14 @@
     NSTextLayoutOrientationVertical = 1, // Lines rendered vertically, grow right to left
 } NS_ENUM_AVAILABLE(10_7, 7_0);
 
-typedef NS_ENUM(NSInteger, NSGlyphProperty) {
+typedef NS_OPTIONS(NSInteger, NSGlyphProperty) {
     NSGlyphPropertyNull = (1 << 0), // null glyph ignored for layout and display
     NSGlyphPropertyControlCharacter = (1 << 1), // control character such as tab, attachment, etc that has special behavior associated with
     NSGlyphPropertyElastic = (1 << 2), // glyphs with elastic glyph width behavior such as white spaces
     NSGlyphPropertyNonBaseCharacter = (1 << 3) // glyphs with combining properties. typically characters in Unicode Mn class.
 } NS_ENUM_AVAILABLE(10_11, 7_0);
 
-typedef NS_ENUM(NSInteger, NSControlCharacterAction) {
+typedef NS_OPTIONS(NSInteger, NSControlCharacterAction) {
     NSControlCharacterActionZeroAdvancement = (1 << 0), // glyphs with this action are filtered out from layout (notShownAttribute == YES)
     NSControlCharacterActionWhitespace = (1 << 1), // the width for glyphs with this action are determined by -layoutManager:boundingBoxForControlGlyphAtIndex:forTextContainer:proposedLineFragment:glyphPosition:characterIndex: if the method is implemented; otherwise, same as NSControlCharacterZeroAdvancementAction
     NSControlCharacterActionHorizontalTab = (1 << 2), // Treated as tab character
@@ -362,3 +363,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSLayoutManager.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h	2018-05-31 01:41:18.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSShadow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSShadow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSShadow.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSShadow.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSShadow.h>)
 //
 //  NSShadow.h
 //  UIKit
@@ -27,3 +28,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSShadow.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h	2018-05-31 01:39:52.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h	2018-05-31 01:40:42.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextAttachment.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextAttachment.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextAttachment.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextAttachment.h	2018-05-30 21:11:06.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSTextAttachment.h>)
 //
 //  NSTextAttachment.h
 //  UIKit
@@ -74,3 +75,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSTextAttachment.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextContainer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextContainer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextContainer.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextContainer.h	2018-05-30 21:11:32.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSTextContainer.h>)
 //
 //  NSTextContainer.h
 //  UIKit
@@ -69,3 +70,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSTextContainer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextStorage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextStorage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextStorage.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextStorage.h	2018-05-30 21:11:06.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/NSTextStorage.h>)
 //
 //  NSTextStorage.h
 //  UIKit
@@ -108,3 +109,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSTextStorage.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccelerometer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccelerometer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccelerometer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccelerometer.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccelerometer.h>)
 //
 //  UIAccelerometer.h
 //  UIKit
@@ -46,3 +47,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccelerometer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibility.h>)
 
 //
 //  UIAccessibility.h
@@ -211,13 +212,13 @@
 - (BOOL)accessibilityElementIsFocused NS_AVAILABLE_IOS(4_0);
 
 // Returns a set of identifier keys indicating which technology is focused on this object
-- (nullable NSSet<NSString *> *)accessibilityAssistiveTechnologyFocusedIdentifiers NS_AVAILABLE_IOS(9_0);
+- (nullable NSSet<UIAccessibilityAssistiveTechnologyIdentifier> *)accessibilityAssistiveTechnologyFocusedIdentifiers NS_AVAILABLE_IOS(9_0);
 
 // Returns the element that is currently focused by an assistive technology.
 // default = nil.
 // Pass in a specific identifier (e.g. UIAccessibilityNotificationVoiceOverIdentifier) in order to choose the focused element for a specific product.
 // If no argument is used, the function will returned the element that was most recently focused.
-UIKIT_EXTERN __nullable id UIAccessibilityFocusedElement(NSString * __nullable assistiveTechnologyIdentifier) NS_AVAILABLE_IOS(9_0);
+UIKIT_EXTERN __nullable id UIAccessibilityFocusedElement(UIAccessibilityAssistiveTechnologyIdentifier __nullable assistiveTechnologyIdentifier) NS_AVAILABLE_IOS(9_0);
 
 @end
 
@@ -385,63 +386,63 @@
 
 // Returns whether system audio is mixed down from stereo to mono.
 UIKIT_EXTERN BOOL UIAccessibilityIsMonoAudioEnabled(void) NS_AVAILABLE_IOS(5_0);
-UIKIT_EXTERN NSString *const UIAccessibilityMonoAudioStatusDidChangeNotification NS_AVAILABLE_IOS(5_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityMonoAudioStatusDidChangeNotification NS_AVAILABLE_IOS(5_0);
 
 // Returns whether the system preference for closed captioning is enabled.
 UIKIT_EXTERN BOOL UIAccessibilityIsClosedCaptioningEnabled(void) NS_AVAILABLE_IOS(5_0);
-UIKIT_EXTERN NSString *const UIAccessibilityClosedCaptioningStatusDidChangeNotification NS_AVAILABLE_IOS(5_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityClosedCaptioningStatusDidChangeNotification NS_AVAILABLE_IOS(5_0);
 
 // Returns whether the system preference for invert colors is enabled.
 UIKIT_EXTERN BOOL UIAccessibilityIsInvertColorsEnabled(void) NS_AVAILABLE_IOS(6_0);
-UIKIT_EXTERN NSString *const UIAccessibilityInvertColorsStatusDidChangeNotification NS_AVAILABLE_IOS(6_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityInvertColorsStatusDidChangeNotification NS_AVAILABLE_IOS(6_0);
 
 // Returns whether the app is running under Guided Access mode.
 UIKIT_EXTERN BOOL UIAccessibilityIsGuidedAccessEnabled(void) NS_AVAILABLE_IOS(6_0);
-UIKIT_EXTERN NSString *const UIAccessibilityGuidedAccessStatusDidChangeNotification NS_AVAILABLE_IOS(6_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityGuidedAccessStatusDidChangeNotification NS_AVAILABLE_IOS(6_0);
 
 // Returns whether the system preference for bold text is enabled
 UIKIT_EXTERN BOOL UIAccessibilityIsBoldTextEnabled(void) NS_AVAILABLE_IOS(8_0);
-UIKIT_EXTERN NSString *const UIAccessibilityBoldTextStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityBoldTextStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
 
 // Returns whether the system preference for grayscale is enabled
 UIKIT_EXTERN BOOL UIAccessibilityIsGrayscaleEnabled(void) NS_AVAILABLE_IOS(8_0);
-UIKIT_EXTERN NSString *const UIAccessibilityGrayscaleStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityGrayscaleStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
 
 // Returns whether the system preference for reduce transparency is enabled
 UIKIT_EXTERN BOOL UIAccessibilityIsReduceTransparencyEnabled(void) NS_AVAILABLE_IOS(8_0);
-UIKIT_EXTERN NSString *const UIAccessibilityReduceTransparencyStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityReduceTransparencyStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
 
 // Returns whether the system preference for reduce motion is enabled
 UIKIT_EXTERN BOOL UIAccessibilityIsReduceMotionEnabled(void) NS_AVAILABLE_IOS(8_0);
-UIKIT_EXTERN NSString *const UIAccessibilityReduceMotionStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityReduceMotionStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
 
 // Returns whether the system preference for darker colors is enabled
 UIKIT_EXTERN BOOL UIAccessibilityDarkerSystemColorsEnabled(void) NS_AVAILABLE_IOS(8_0);
-UIKIT_EXTERN NSString *const UIAccessibilityDarkerSystemColorsStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityDarkerSystemColorsStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
 
 /*
  Use UIAccessibilityIsSwitchControlRunning() to determine if Switch Control is running.
  Listen for UIAccessibilitySwitchControlStatusDidChangeNotification to know when Switch Control starts or stops.
 */
 UIKIT_EXTERN BOOL UIAccessibilityIsSwitchControlRunning(void) NS_AVAILABLE_IOS(8_0);
-UIKIT_EXTERN NSString *const UIAccessibilitySwitchControlStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilitySwitchControlStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
 
 // Returns whether the system preference for Speak Selection is enabled
 UIKIT_EXTERN BOOL UIAccessibilityIsSpeakSelectionEnabled(void) NS_AVAILABLE_IOS(8_0);
-UIKIT_EXTERN NSString *const UIAccessibilitySpeakSelectionStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilitySpeakSelectionStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
 
 // Returns whether the system preference for Speak Screen is enabled
 UIKIT_EXTERN BOOL UIAccessibilityIsSpeakScreenEnabled(void) NS_AVAILABLE_IOS(8_0);
-UIKIT_EXTERN NSString *const UIAccessibilitySpeakScreenStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilitySpeakScreenStatusDidChangeNotification NS_AVAILABLE_IOS(8_0);
 
 // Returns whether the system preference for Shake to Undo is enabled
 UIKIT_EXTERN BOOL UIAccessibilityIsShakeToUndoEnabled(void) NS_AVAILABLE_IOS(9_0);
-UIKIT_EXTERN NSString *const UIAccessibilityShakeToUndoDidChangeNotification NS_AVAILABLE_IOS(9_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityShakeToUndoDidChangeNotification NS_AVAILABLE_IOS(9_0);
 
 // Returns whether the system preference for AssistiveTouch is enabled.
 // This always returns false if Guided Access is not enabled.
 UIKIT_EXTERN BOOL UIAccessibilityIsAssistiveTouchRunning(void) NS_AVAILABLE_IOS(10_0);
-UIKIT_EXTERN NSString *const UIAccessibilityAssistiveTouchStatusDidChangeNotification NS_AVAILABLE_IOS(10_0);
+UIKIT_EXTERN NSNotificationName const UIAccessibilityAssistiveTouchStatusDidChangeNotification NS_AVAILABLE_IOS(10_0);
 
 /*
  Use UIAccessibilityRequestGuidedAccessSession() to request this app be locked into or released
@@ -460,6 +461,10 @@
 
 // Returns the current pairing status of MFi hearing aids
 UIKIT_EXTERN UIAccessibilityHearingDeviceEar UIAccessibilityHearingDevicePairedEar(void) NS_AVAILABLE_IOS(10_0) __TVOS_PROHIBITED;
-UIKIT_EXTERN NSString *const UIAccessibilityHearingDevicePairedEarDidChangeNotification NS_AVAILABLE_IOS(10_0) __TVOS_PROHIBITED;
+UIKIT_EXTERN NSNotificationName const UIAccessibilityHearingDevicePairedEarDidChangeNotification NS_AVAILABLE_IOS(10_0) __TVOS_PROHIBITED;
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccessibility.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibilityAdditions.h>)
 //
 //  UIAccessibilityAdditions.h
 //  UIKit
@@ -62,3 +63,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccessibilityAdditions.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h	2018-05-30 21:11:06.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContainer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContainer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContainer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContainer.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibilityContainer.h>)
 //
 //  UIAccessibilityContainer.h
 //  UIKit
@@ -91,3 +92,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccessibilityContainer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContentSizeCategoryImageAdjusting.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContentSizeCategoryImageAdjusting.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContentSizeCategoryImageAdjusting.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContentSizeCategoryImageAdjusting.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibilityContentSizeCategoryImageAdjusting.h>)
 //
 //  UIAccessibilityContentSizeCategoryImageAdjusting.h
 //  UIKit
@@ -40,3 +41,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccessibilityContentSizeCategoryImageAdjusting.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibilityCustomAction.h>)
 //
 //  UIAccessibilityCustomAction.h
 //  UIKit
@@ -41,3 +42,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccessibilityCustomAction.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomRotor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomRotor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomRotor.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomRotor.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibilityCustomRotor.h>)
 //
 //  UIAccessibilityCustomRotor.h
 //  UIKit
@@ -109,3 +110,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccessibilityCustomRotor.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityElement.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityElement.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityElement.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityElement.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibilityElement.h>)
 //
 //  UIAccessibilityElement.h
 //  UIAccessibility
@@ -40,3 +41,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccessibilityElement.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityIdentification.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityIdentification.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityIdentification.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityIdentification.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibilityIdentification.h>)
 //
 //  UIAccessibilityIdentification.h
 //  UIKit
@@ -37,3 +38,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccessibilityIdentification.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityLocationDescriptor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityLocationDescriptor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityLocationDescriptor.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityLocationDescriptor.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibilityLocationDescriptor.h>)
 //
 //  UIAccessibilityLocationDescriptor.h
 //  UIKit
@@ -61,3 +62,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccessibilityLocationDescriptor.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityZoom.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityZoom.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityZoom.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityZoom.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAccessibilityZoom.h>)
 //
 //  UIAccessibilityZoom.h
 //  UIKit
@@ -27,3 +28,7 @@
 UIKIT_EXTERN void UIAccessibilityRegisterGestureConflictWithZoom(void) NS_AVAILABLE_IOS(5_0);
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAccessibilityZoom.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActionSheet.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActionSheet.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActionSheet.h	2018-04-25 17:12:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActionSheet.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIActionSheet.h>)
 //
 //  UIActionSheet.h
 //  UIKit
@@ -79,3 +80,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIActionSheet.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivity.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivity.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivity.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivity.h	2018-05-31 01:41:18.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIActivity.h>)
 //
 //  UIActivity.h
 //  UIKit
@@ -13,7 +14,7 @@
 @class UIImage, UIViewController;
 
 #if UIKIT_STRING_ENUMS
-typedef NSString * UIActivityType NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * UIActivityType NS_TYPED_EXTENSIBLE_ENUM;
 #else
 typedef NSString * UIActivityType;
 #endif
@@ -75,3 +76,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIActivity.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityIndicatorView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityIndicatorView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityIndicatorView.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityIndicatorView.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIActivityIndicatorView.h>)
 //
 //  UIActivityIndicatorView.h
 //  UIKit
@@ -38,3 +39,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIActivityIndicatorView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemProvider.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemProvider.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIActivityItemProvider.h>)
 //
 //  UIActivityItemProvider.h
 //  UIKit
@@ -45,3 +46,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIActivityItemProvider.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIActivityViewController.h>)
 //
 //  UIActivityViewController.h
 //  UIKit
@@ -30,3 +31,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIActivityViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlert.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlert.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlert.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlert.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAlert.h>)
 //
 //  UIAlert.h
 //  UIKit
@@ -7,3 +8,7 @@
 
 #import <UIKit/UIActionSheet.h>
 #import <UIKit/UIAlertView.h>
+
+#else
+#import <UIKitCore/UIAlert.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertController.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAlertController.h>)
 //
 //  UIAlertController.h
 //  UIKit
@@ -56,3 +57,7 @@
 #endif
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAlertController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertView.h	2018-04-25 17:12:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertView.h	2018-05-31 01:41:18.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAlertView.h>)
 //
 //  UIAlertView.h
 //  UIKit
@@ -85,3 +86,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAlertView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAppearance.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAppearance.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAppearance.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAppearance.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAppearance.h>)
 //
 //  UIAppearance.h
 //  UIKit
@@ -49,3 +50,7 @@
 
 @end
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAppearance.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2018-05-30 21:11:32.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIApplication.h>)
 //
 //  UIApplication.h
 //  UIKit
@@ -55,8 +56,6 @@
     UIInterfaceOrientationMaskAllButUpsideDown = (UIInterfaceOrientationMaskPortrait | UIInterfaceOrientationMaskLandscapeLeft | UIInterfaceOrientationMaskLandscapeRight),
 } __TVOS_PROHIBITED;
 
-#define UIDeviceOrientationIsValidInterfaceOrientation(orientation) ((UIDeviceOrientation)(orientation) == UIDeviceOrientationPortrait || (UIDeviceOrientation)(orientation) == UIDeviceOrientationPortraitUpsideDown || (UIDeviceOrientation)(orientation) == UIDeviceOrientationLandscapeLeft || (UIDeviceOrientation)(orientation) == UIDeviceOrientationLandscapeRight)
-
 static inline BOOL UIInterfaceOrientationIsPortrait(UIInterfaceOrientation orientation) __TVOS_PROHIBITED {
     return ((orientation) == UIInterfaceOrientationPortrait || (orientation) == UIInterfaceOrientationPortraitUpsideDown);
 }
@@ -91,12 +90,14 @@
     UIApplicationStateBackground
 } NS_ENUM_AVAILABLE_IOS(4_0);
 
-typedef NSUInteger UIBackgroundTaskIdentifier;
+typedef NSUInteger UIBackgroundTaskIdentifier NS_TYPED_ENUM;
 UIKIT_EXTERN const UIBackgroundTaskIdentifier UIBackgroundTaskInvalid  NS_AVAILABLE_IOS(4_0);
 UIKIT_EXTERN const NSTimeInterval UIMinimumKeepAliveTimeout  NS_AVAILABLE_IOS(4_0);
 UIKIT_EXTERN const NSTimeInterval UIApplicationBackgroundFetchIntervalMinimum API_AVAILABLE(ios(7.0), tvos(11.0));
 UIKIT_EXTERN const NSTimeInterval UIApplicationBackgroundFetchIntervalNever API_AVAILABLE(ios(7.0), tvos(11.0));
 
+typedef NSString * UIApplicationOpenExternalURLOptionsKey NS_TYPED_ENUM;
+
 @class CKShareMetadata;
 @class UIView, UIWindow;
 @class UIStatusBar, UIStatusBarWindow, UILocalNotification;
@@ -131,7 +132,7 @@
 // behavior as the older openURL call, aside from the fact that this is asynchronous and calls the completion handler rather
 // than returning a result.
 // The completion handler is called on the main queue.
-- (void)openURL:(NSURL*)url options:(NSDictionary<NSString *, id> *)options completionHandler:(void (^ __nullable)(BOOL success))completion NS_AVAILABLE_IOS(10_0) NS_EXTENSION_UNAVAILABLE_IOS("");
+- (void)openURL:(NSURL*)url options:(NSDictionary<UIApplicationOpenExternalURLOptionsKey, id> *)options completionHandler:(void (^ __nullable)(BOOL success))completion NS_AVAILABLE_IOS(10_0) NS_EXTENSION_UNAVAILABLE_IOS("");
 
 - (void)sendEvent:(UIEvent *)event;
 
@@ -258,7 +259,7 @@
 @class UIApplicationShortcutItem;
 @interface UIApplication (UIShortcutItems)
 // Register shortcuts to display on the home screen, or retrieve currently registered shortcuts.
-@property (nullable, nonatomic, copy) NSArray<UIApplicationShortcutItem *> *shortcutItems NS_AVAILABLE_IOS(9_0) __TVOS_PROHIBITED;
+@property (nullable, nonatomic, copy) NSArray<UIApplicationShortcutItem *> *shortcutItems API_AVAILABLE(ios(9.0)) __TVOS_PROHIBITED API_UNAVAILABLE(macos);
 @end
 
 @interface UIApplication (UIAlternateApplicationIcons)
@@ -293,7 +294,7 @@
 
 
 #if UIKIT_STRING_ENUMS
-typedef NSString * UIApplicationLaunchOptionsKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * UIApplicationLaunchOptionsKey NS_TYPED_ENUM;
 #else
 typedef NSString * UIApplicationLaunchOptionsKey;
 #endif
@@ -318,7 +319,7 @@
 
 
 #if UIKIT_STRING_ENUMS
-typedef NSString * UIApplicationOpenURLOptionsKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * UIApplicationOpenURLOptionsKey NS_TYPED_ENUM;
 #else
 typedef NSString * UIApplicationOpenURLOptionsKey;
 #endif
@@ -346,6 +347,8 @@
 
 - (void)application:(UIApplication *)application didReceiveLocalNotification:(UILocalNotification *)notification NS_DEPRECATED_IOS(4_0, 10_0, "Use UserNotifications Framework's -[UNUserNotificationCenterDelegate willPresentNotification:withCompletionHandler:] or -[UNUserNotificationCenterDelegate didReceiveNotificationResponse:withCompletionHandler:]") __TVOS_PROHIBITED;
 
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wstrict-prototypes"
 // Called when your app has been activated by the user selecting an action from a local notification.
 // A nil action identifier indicates the default action.
 // You should call the completion handler as soon as you've finished handling the action.
@@ -359,6 +362,7 @@
 - (void)application:(UIApplication *)application handleActionWithIdentifier:(nullable NSString *)identifier forRemoteNotification:(NSDictionary *)userInfo completionHandler:(void(^)())completionHandler NS_DEPRECATED_IOS(8_0, 10_0, "Use UserNotifications Framework's -[UNUserNotificationCenterDelegate didReceiveNotificationResponse:withCompletionHandler:]") __TVOS_PROHIBITED;
 
 - (void)application:(UIApplication *)application handleActionWithIdentifier:(nullable NSString *)identifier forLocalNotification:(UILocalNotification *)notification withResponseInfo:(NSDictionary *)responseInfo completionHandler:(void(^)())completionHandler NS_DEPRECATED_IOS(9_0, 10_0, "Use UserNotifications Framework's -[UNUserNotificationCenterDelegate didReceiveNotificationResponse:withCompletionHandler:]") __TVOS_PROHIBITED;
+#pragma clang diagnostic pop
 
 /*! This delegate method offers an opportunity for applications with the "remote-notification" background mode to fetch appropriate new data in response to an incoming remote notification. You should call the fetchCompletionHandler as soon as you're finished performing that operation, so the system can accurately estimate its power and data cost.
  
@@ -396,7 +400,7 @@
 - (UIInterfaceOrientationMask)application:(UIApplication *)application supportedInterfaceOrientationsForWindow:(nullable UIWindow *)window  NS_AVAILABLE_IOS(6_0) __TVOS_PROHIBITED;
 
 #if UIKIT_STRING_ENUMS
-typedef NSString * UIApplicationExtensionPointIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * UIApplicationExtensionPointIdentifier NS_TYPED_ENUM;
 #else
 typedef NSString * UIApplicationExtensionPointIdentifier;
 #endif
@@ -408,7 +412,7 @@
 
 #pragma mark -- State Restoration protocol adopted by UIApplication delegate --
 
-- (nullable UIViewController *) application:(UIApplication *)application viewControllerWithRestorationIdentifierPath:(NSArray *)identifierComponents coder:(NSCoder *)coder NS_AVAILABLE_IOS(6_0);
+- (nullable UIViewController *) application:(UIApplication *)application viewControllerWithRestorationIdentifierPath:(NSArray<NSString *> *)identifierComponents coder:(NSCoder *)coder NS_AVAILABLE_IOS(6_0);
 - (BOOL) application:(UIApplication *)application shouldSaveApplicationState:(NSCoder *)coder NS_AVAILABLE_IOS(6_0);
 - (BOOL) application:(UIApplication *)application shouldRestoreApplicationState:(NSCoder *)coder NS_AVAILABLE_IOS(6_0);
 - (void) application:(UIApplication *)application willEncodeRestorableStateWithCoder:(NSCoder *)coder NS_AVAILABLE_IOS(6_0);
@@ -426,7 +430,7 @@
 // You can create/fetch any restorable objects associated with the user activity, and pass them to the restorationHandler. They will then have the UIResponder restoreUserActivityState: method
 // invoked with the user activity. Invoking the restorationHandler is optional. It may be copied and invoked later, and it will bounce to the main thread to complete its work and call
 // restoreUserActivityState on all objects.
-- (BOOL)application:(UIApplication *)application continueUserActivity:(NSUserActivity *)userActivity restorationHandler:(void(^)(NSArray * __nullable restorableObjects))restorationHandler NS_AVAILABLE_IOS(8_0);
+- (BOOL)application:(UIApplication *)application continueUserActivity:(NSUserActivity *)userActivity restorationHandler:(void(^)(NSArray<id<UIUserActivityRestoring>> * __nullable restorableObjects))restorationHandler NS_AVAILABLE_IOS(8_0);
 
 // If the user activity cannot be fetched after willContinueUserActivityWithType is called, this will be called on the main thread when implemented.
 - (void)application:(UIApplication *)application didFailToContinueUserActivityWithType:(NSString *)userActivityType error:(NSError *)error NS_AVAILABLE_IOS(8_0);
@@ -466,7 +470,7 @@
 
 // If nil is specified for principalClassName, the value for NSPrincipalClass from the Info.plist is used. If there is no
 // NSPrincipalClass key specified, the UIApplication class is used. The delegate class will be instantiated using init.
-UIKIT_EXTERN int UIApplicationMain(int argc, char * _Nonnull * _Null_unspecified argv, NSString * _Nullable principalClassName, NSString * _Nullable delegateClassName);
+UIKIT_EXTERN int UIApplicationMain(int argc, char * _Nullable argv[_Nonnull], NSString * _Nullable principalClassName, NSString * _Nullable delegateClassName);
 
 UIKIT_EXTERN NSRunLoopMode const UITrackingRunLoopMode;
 
@@ -550,6 +554,10 @@
 
 // Option for openURL:options:CompletionHandler: only open URL if it is a valid universal link with an application configured to open it
 // If there is no application configured, or the user disabled using it to open the link, completion handler called with NO
-UIKIT_EXTERN NSString *const UIApplicationOpenURLOptionUniversalLinksOnly NS_AVAILABLE_IOS(10_0);
+UIKIT_EXTERN UIApplicationOpenExternalURLOptionsKey const UIApplicationOpenURLOptionUniversalLinksOnly NS_AVAILABLE_IOS(10_0);
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIApplication.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplicationShortcutItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplicationShortcutItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplicationShortcutItem.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplicationShortcutItem.h	2018-05-30 21:11:07.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIApplicationShortcutItem.h>)
 //
 //  UIApplicationShortcutItem.h
 //  UIKit
@@ -6,6 +7,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -41,9 +43,9 @@
     UIApplicationShortcutIconTypeShuffle        NS_ENUM_AVAILABLE_IOS(9_1),
     UIApplicationShortcutIconTypeAudio          NS_ENUM_AVAILABLE_IOS(9_1),
     UIApplicationShortcutIconTypeUpdate         NS_ENUM_AVAILABLE_IOS(9_1)
-} NS_ENUM_AVAILABLE_IOS(9_0) __TVOS_PROHIBITED;
+} API_AVAILABLE(ios(9.0)) API_PROHIBITED(tvos) API_UNAVAILABLE(macos);
 
-NS_CLASS_AVAILABLE_IOS(9_0) __TVOS_PROHIBITED
+UIKIT_EXTERN API_AVAILABLE(ios(9.0)) API_PROHIBITED(tvos) API_UNAVAILABLE(macos)
 @interface UIApplicationShortcutIcon : NSObject <NSCopying>
 
 // Create an icon using a system-defined image.
@@ -56,11 +58,11 @@
 
 @end
 
-NS_CLASS_AVAILABLE_IOS(9_0) __TVOS_PROHIBITED
+UIKIT_EXTERN API_AVAILABLE(ios(9.0)) API_PROHIBITED(tvos) API_UNAVAILABLE(macos)
 @interface UIApplicationShortcutItem : NSObject <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
-- (instancetype)initWithType:(NSString *)type localizedTitle:(NSString *)localizedTitle localizedSubtitle:(nullable NSString *)localizedSubtitle icon:(nullable UIApplicationShortcutIcon *)icon userInfo:(nullable NSDictionary *)userInfo NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithType:(NSString *)type localizedTitle:(NSString *)localizedTitle localizedSubtitle:(nullable NSString *)localizedSubtitle icon:(nullable UIApplicationShortcutIcon *)icon userInfo:(nullable NSDictionary<NSString *, id <NSSecureCoding>> *)userInfo NS_DESIGNATED_INITIALIZER;
 - (instancetype)initWithType:(NSString *)type localizedTitle:(NSString *)localizedTitle;
 
 // An application-specific string that identifies the type of action to perform.
@@ -77,7 +79,7 @@
 
 @end
 
-NS_CLASS_AVAILABLE_IOS(9_0) __TVOS_PROHIBITED
+UIKIT_EXTERN API_AVAILABLE(ios(9.0)) API_PROHIBITED(tvos) API_UNAVAILABLE(macos)
 @interface UIMutableApplicationShortcutItem : UIApplicationShortcutItem
 
 // An application-specific string that identifies the type of action to perform.
@@ -95,3 +97,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIApplicationShortcutItem.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAttachmentBehavior.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAttachmentBehavior.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAttachmentBehavior.h	2018-05-11 18:43:03.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAttachmentBehavior.h	2018-05-31 01:41:18.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIAttachmentBehavior.h>)
 //
 //  UIAttachmentBehavior.h
 //  UIKit
@@ -102,3 +103,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIAttachmentBehavior.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h	2018-05-30 21:11:32.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIBarButtonItem.h>)
 //
 //  UIBarButtonItem.h
 //  UIKit
@@ -126,3 +127,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIBarButtonItem.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItemGroup.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItemGroup.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItemGroup.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItemGroup.h	2018-05-31 01:40:42.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIBarButtonItemGroup.h>)
 //
 //  UIBarButtonItemGroup.h
 //  UIKit
@@ -39,3 +40,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIBarButtonItemGroup.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarCommon.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarCommon.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarCommon.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarCommon.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIBarCommon.h>)
 //
 //  UIBarCommon.h
 //  UIKit
@@ -46,3 +47,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIBarCommon.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarItem.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarItem.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIBarItem.h>)
 //
 //  UIBarItem.h
 //  UIKit
@@ -36,8 +37,12 @@
 /* You may specify the font, text color, and shadow properties for the title in the text attributes dictionary, using the keys found in NSAttributedString.h.
  */
 - (void)setTitleTextAttributes:(nullable NSDictionary<NSAttributedStringKey,id> *)attributes forState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
-- (nullable NSDictionary<NSString *,id> *)titleTextAttributesForState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
+- (nullable NSDictionary<NSAttributedStringKey,id> *)titleTextAttributesForState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
 
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIBarItem.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h	2018-05-31 01:40:43.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBlurEffect.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBlurEffect.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBlurEffect.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBlurEffect.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIBlurEffect.h>)
 //
 //  UIBlurEffect.h
 //  UIKit
@@ -26,3 +27,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIBlurEffect.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2018-05-30 21:11:07.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIButton.h>)
 //
 //  UIButton.h
 //  UIKit
@@ -101,3 +102,7 @@
 #endif
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIButton.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICloudSharingController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICloudSharingController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICloudSharingController.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICloudSharingController.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UICloudSharingController.h>)
 //
 //  UICloudSharingController.h
 //  UIKit
@@ -75,3 +76,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICloudSharingController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2018-04-25 17:24:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UICollectionView.h>)
 //
 //  UICollectionView.h
 //  UIKit
@@ -549,3 +550,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICollectionView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UICollectionViewCell.h>)
 //
 //  UICollectionViewCell.h
 //  UIKit
@@ -78,3 +79,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICollectionViewCell.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewController.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UICollectionViewController.h>)
 //
 //  UICollectionViewController.h
 //  UIKit
@@ -20,7 +21,7 @@
 - (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
 
-@property (nullable, nonatomic, strong) __kindof UICollectionView *collectionView;
+@property (null_resettable, nonatomic, strong) __kindof UICollectionView *collectionView;
 
 // Defaults to YES, and if YES, any selection is cleared in viewWillAppear:
 // This property has no effect if the useLayoutToLayoutNavigationTransitions property is set to YES
@@ -42,3 +43,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICollectionViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewFlowLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewFlowLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewFlowLayout.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewFlowLayout.h	2018-05-30 21:11:32.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UICollectionViewFlowLayout.h>)
 //
 //  UICollectionViewFlowLayout.h
 //  UIKit
@@ -68,3 +69,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICollectionViewFlowLayout.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h	2018-04-25 17:12:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h	2018-05-31 01:41:19.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UICollectionViewLayout.h>)
 //
 //  UICollectionViewLayout.h
 //  UIKit
@@ -198,3 +199,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICollectionViewLayout.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewTransitionLayout.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewTransitionLayout.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewTransitionLayout.h	2018-05-11 18:44:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewTransitionLayout.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UICollectionViewTransitionLayout.h>)
 //
 //  UICollectionView.h
 //  UIKit
@@ -30,3 +31,7 @@
 
 
 
+
+#else
+#import <UIKitCore/UICollectionViewTransitionLayout.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollisionBehavior.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollisionBehavior.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollisionBehavior.h	2018-05-11 18:44:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollisionBehavior.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UICollisionBehavior.h>)
 //
 //  UICollisionBehavior.h
 //  UIKit
@@ -59,3 +60,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICollisionBehavior.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h	2018-05-31 01:40:43.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategory.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategory.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategory.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategory.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIContentSizeCategory.h>)
 //
 //  UIContentSizeCategory.h
 //  UIKit
@@ -10,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * UIContentSizeCategory NS_STRING_ENUM NS_AVAILABLE_IOS(7_0);
+typedef NSString * UIContentSizeCategory NS_TYPED_ENUM NS_AVAILABLE_IOS(7_0);
 
 // Content size category constants
 
@@ -38,3 +39,7 @@
 UIKIT_EXTERN NSComparisonResult UIContentSizeCategoryCompareToCategory(UIContentSizeCategory lhs, UIContentSizeCategory rhs) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0)) NS_REFINED_FOR_SWIFT;
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIContentSizeCategory.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategoryAdjusting.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategoryAdjusting.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategoryAdjusting.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategoryAdjusting.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIContentSizeCategoryAdjusting.h>)
 //
 //  UIContentSizeCategoryAdjusting.h
 //  UIKit
@@ -23,3 +24,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIContentSizeCategoryAdjusting.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextualAction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextualAction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextualAction.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextualAction.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIContextualAction.h>)
 //
 //  UIContextualAction.h
 //  UIKit
@@ -31,9 +32,13 @@
 @property (nonatomic, copy, readonly) UIContextualActionHandler handler;
 
 @property (nonatomic, copy, nullable) NSString *title;
-@property (nonatomic, copy, nullable) UIColor *backgroundColor; // a default background color is set from the action style
+@property (nonatomic, copy, null_resettable) UIColor *backgroundColor; // a default background color is set from the action style
 @property (nonatomic, copy, nullable) UIImage *image;
 
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIContextualAction.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h	2018-05-30 21:11:07.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIControl.h>)
 //
 //  UIControl.h
 //  UIKit
@@ -113,3 +114,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIControl.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataDetectors.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataDetectors.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataDetectors.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataDetectors.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDataDetectors.h>)
 //
 //  UIDataDetectors.h
 //  UIKit
@@ -19,3 +20,7 @@
     UIDataDetectorTypeNone          = 0,               // Disable detection
     UIDataDetectorTypeAll           = NSUIntegerMax    // Enable all types, including types that may be added later
 } __TVOS_PROHIBITED;
+
+#else
+#import <UIKitCore/UIDataDetectors.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataSourceTranslating.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataSourceTranslating.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataSourceTranslating.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataSourceTranslating.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDataSourceTranslating.h>)
 //
 //  UIDataSourceTranslating.h
 //  UIKit
@@ -48,3 +49,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDataSourceTranslating.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDatePicker.h>)
 //
 //  UIDatePicker.h
 //  UIKit
@@ -37,3 +38,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIDatePicker.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h	2018-05-30 21:11:07.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDevice.h>)
 //
 //  UIDevice.h
 //  UIKit
@@ -43,6 +44,14 @@
     return ((orientation) == UIDeviceOrientationLandscapeLeft || (orientation) == UIDeviceOrientationLandscapeRight);
 }
 
+static inline __attribute__((always_inline)) BOOL UIDeviceOrientationIsFlat(UIDeviceOrientation orientation)  __TVOS_PROHIBITED {
+    return ((orientation) == UIDeviceOrientationFaceUp || (orientation) == UIDeviceOrientationFaceDown);
+}
+
+static inline __attribute__((always_inline)) BOOL UIDeviceOrientationIsValidInterfaceOrientation(UIDeviceOrientation orientation)  __TVOS_PROHIBITED {
+    return ((orientation) == UIDeviceOrientationPortrait || (orientation) == UIDeviceOrientationPortraitUpsideDown || (orientation) == UIDeviceOrientationLandscapeLeft || (orientation) == UIDeviceOrientationLandscapeRight);
+}
+
 NS_CLASS_AVAILABLE_IOS(2_0) @interface UIDevice : NSObject 
 
 #if UIKIT_DEFINE_AS_PROPERTIES
@@ -100,3 +109,7 @@
 UIKIT_EXTERN NSNotificationName const UIDeviceProximityStateDidChangeNotification NS_AVAILABLE_IOS(3_0);
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDevice.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocument.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocument.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocument.h	2018-04-25 17:12:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocument.h	2018-05-30 21:11:07.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDocument.h>)
 //
 //  UIDocument.h
 //  UIKit
@@ -7,6 +8,7 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UIUserActivity.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -128,14 +130,14 @@
 
 // This method is responsible for doing document writing in a way that minimizes the danger of leaving the disk to which writing is being done in an inconsistent state in the event of an application crash, system crash, hardware failure, power outage, etc.
 // Because it does several different things, and because the things are likely to change in future releases of iOS, it's probably not a good idea to override this method without invoking super.
-- (BOOL)writeContents:(id)contents andAttributes:(nullable NSDictionary *)additionalFileAttributes safelyToURL:(NSURL *)url forSaveOperation:(UIDocumentSaveOperation)saveOperation error:(NSError **)outError __TVOS_PROHIBITED;
+- (BOOL)writeContents:(id)contents andAttributes:(nullable NSDictionary<NSFileAttributeKey, id> *)additionalFileAttributes safelyToURL:(NSURL *)url forSaveOperation:(UIDocumentSaveOperation)saveOperation error:(NSError **)outError __TVOS_PROHIBITED;
 
 // Called by -writeContents:andAttributes:safelyToURL:forSaveOperation:error: to write the data to disk. Override point for subclasses that need access to the on-disk representation of the document while saving.
 - (BOOL)writeContents:(id)contents toURL:(NSURL *)url forSaveOperation:(UIDocumentSaveOperation)saveOperation originalContentsURL:(nullable NSURL *)originalContentsURL error:(NSError **)outError __TVOS_PROHIBITED;
 
 // Called by -saveToURL: before executing asynchronous writing to get a dictionary of attributes understood by NSFileManager for writing to the file.
 // The attributes are passed to -writeContents:andAttributes:safelyToURL:forSaveOperation:error: for writing to the file
-- (nullable NSDictionary *)fileAttributesToWriteToURL:(NSURL *)url forSaveOperation:(UIDocumentSaveOperation)saveOperation error:(NSError **)outError __TVOS_PROHIBITED;
+- (nullable NSDictionary<NSFileAttributeKey, id> *)fileAttributesToWriteToURL:(NSURL *)url forSaveOperation:(UIDocumentSaveOperation)saveOperation error:(NSError **)outError __TVOS_PROHIBITED;
 
 // Direct calls to this method should not be necessary for typical subclasses where the entire file is read during opening.
 // If direct calls are used, the client must use NSFileCoordinator API to ensure coordinated reads and performAsynchronousFileAccessUsingBlock: to serialize with any active writes.
@@ -184,10 +186,14 @@
 
 UIKIT_EXTERN NSString* const NSUserActivityDocumentURLKey NS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
 
-@interface UIDocument (ActivityContinuation)
+@interface UIDocument (ActivityContinuation) <UIUserActivityRestoring>
 @property (nonatomic, strong, nullable) NSUserActivity *userActivity NS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
 - (void)updateUserActivityState:(NSUserActivity *)userActivity NS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
 - (void)restoreUserActivityState:(NSUserActivity *)userActivity NS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDocument.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserAction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserAction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserAction.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserAction.h	2018-05-31 01:40:43.000000000 -0700
@@ -0,0 +1,44 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<DocumentManager/UIDocumentBrowserAction.h>)
+//
+//  UIDocumentBrowserAction.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+@class UIImage;
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_OPTIONS(NSInteger, UIDocumentBrowserActionAvailability) {
+    UIDocumentBrowserActionAvailabilityMenu = 1,                        // The action can be shown in the menu
+    UIDocumentBrowserActionAvailabilityNavigationBar = 1 << 1,          // The action can be shown in navigation bar
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos,watchos,tvos)  NS_SWIFT_NAME(UIDocumentBrowserAction.Availability);
+
+/// UIDocumentBrowserAction instances are custom, contextual actions that are presented to the user by a UIDocumentBrowserViewController.
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos,watchos,tvos)  @interface UIDocumentBrowserAction : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithIdentifier:(NSString *)identifier localizedTitle:(NSString *)localizedTitle availability:(UIDocumentBrowserActionAvailability)availability handler:(void(^)(NSArray <NSURL *> *))handler NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, readonly) NSString *identifier;
+@property (nonatomic, readonly) NSString *localizedTitle;
+@property (nonatomic, readonly) UIDocumentBrowserActionAvailability availability;
+
+@property (nonatomic, strong, nullable) UIImage *image;
+
+/// Allows clients to restrict the action to only a specific set of content types. Default: [kUTTypeItem]
+@property (nonatomic, copy) NSArray<NSString*> *supportedContentTypes;
+
+/// If NO, the action is only available, if there is only one item selected. Default: YES.
+@property (nonatomic, assign) BOOL supportsMultipleItems;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <DocumentManager/UIDocumentBrowserAction.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserViewController.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserViewController.h	2018-05-31 01:40:43.000000000 -0700
@@ -0,0 +1,168 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<DocumentManager/UIDocumentBrowserViewController.h>)
+//
+//  UIDocumentBrowserViewController.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIViewController.h>
+#import <UIKit/UIViewControllerTransitioning.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol UIDocumentBrowserViewControllerDelegate;
+@class UIImage, UIColor, UIActivity, UIActivityViewController, UIDocumentBrowserAction, UIDocumentBrowserTransitionController;
+
+extern NSString * const UIDocumentBrowserErrorDomain API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos,watchos,tvos) ;
+typedef NS_ERROR_ENUM(UIDocumentBrowserErrorDomain, UIDocumentBrowserErrorCode) {
+    UIDocumentBrowserErrorGeneric = 1,
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos,watchos,tvos) ;
+
+typedef NS_ENUM(NSUInteger, UIDocumentBrowserImportMode) {
+    UIDocumentBrowserImportModeNone,
+    UIDocumentBrowserImportModeCopy,
+    UIDocumentBrowserImportModeMove,
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos,watchos,tvos)  NS_SWIFT_NAME(UIDocumentBrowserViewController.ImportMode);
+
+typedef NS_ENUM(NSUInteger, UIDocumentBrowserUserInterfaceStyle) {
+    UIDocumentBrowserUserInterfaceStyleWhite = 0,
+    UIDocumentBrowserUserInterfaceStyleLight,
+    UIDocumentBrowserUserInterfaceStyleDark,
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos,watchos,tvos)  NS_SWIFT_NAME(UIDocumentBrowserViewController.BrowserUserInterfaceStyle);
+
+
+#pragma mark -
+
+/// UIDocumentBrowserViewController is a view controller to browse the files on the user's device or cloud services and open them directly in your application
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos,watchos,tvos) 
+@interface UIDocumentBrowserViewController : UIViewController <NSCoding>
+
+/// @param allowedContentTypes  The document types that the user should be able to open. If nil, the types specified via the CFBundleDocumentTypes key in the application plist will be used instead.
+- (instancetype)initForOpeningFilesWithContentTypes:(nullable NSArray <NSString *> *)allowedContentTypes NS_DESIGNATED_INITIALIZER;
+
+/// Please use the designated initializers above instead.
+- (instancetype)initWithNibName:(nullable NSString *)nibName bundle:(nullable NSBundle *)bundle NS_UNAVAILABLE;
+
+@property (nullable, nonatomic, weak) id <UIDocumentBrowserViewControllerDelegate> delegate;
+
+
+#pragma mark Behaviors
+
+/// Defaults to YES
+@property (assign, nonatomic) BOOL allowsDocumentCreation;
+
+/// Defaults to NO
+@property (assign, nonatomic) BOOL allowsPickingMultipleItems;
+
+@property (readonly, copy, nonatomic) NSArray<NSString *> *allowedContentTypes;
+
+
+#pragma mark Additional Navigation Bar Buttons
+
+/// An array of buttons that will be added to the existing buttons in the UIDocumentBrowserViewController navigation bar
+@property (strong, nonatomic) NSArray <UIBarButtonItem *> *additionalLeadingNavigationBarButtonItems;
+
+/// An array of buttons that will be added to the existing buttons in the UIDocumentBrowserViewController navigation bar
+@property (strong, nonatomic) NSArray <UIBarButtonItem *> *additionalTrailingNavigationBarButtonItems;
+
+
+#pragma mark Reveal Items
+
+/// Called to reveal a document at the URL.
+/// Typically called from the application delegate method application:openURL:options:; to let the application present the document.
+- (void)revealDocumentAtURL:(NSURL *)url importIfNeeded:(BOOL)importIfNeeded completion:(nullable void(^)(NSURL * _Nullable revealedDocumentURL,  NSError * _Nullable error))completion;
+
+
+#pragma mark Document Import
+
+/// Allow a document to be imported next to another document.
+- (void)importDocumentAtURL:(NSURL *)documentURL nextToDocumentAtURL:(NSURL *)neighbourURL mode:(UIDocumentBrowserImportMode)importMode completionHandler:(void (^)(NSURL * _Nullable, NSError * _Nullable))completion;
+
+
+#pragma mark Item Presentation
+
+/// A UIDocumentBrowserTransitionController object is used to display a loading indicator, while the application is spending time on time-consuming operations (e.g., loading, parsing, …) after having finished the file download, and before presenting it. To be used together with the UIViewControllerTransitioningDelegate protocol for custom view controller transitions.
+- (UIDocumentBrowserTransitionController *)transitionControllerForDocumentURL:(NSURL *)documentURL;
+
+
+#pragma mark Custom actions
+
+/// Allows clients to add custom actions in the menu and the navigation bar. These actions are contextual to the document items.
+@property (strong, nonatomic) NSArray <UIDocumentBrowserAction *> *customActions;
+
+#pragma mark UI Customization
+
+/// Allows clients to customize the look of the browser. Default: UIDocumentBrowserUserInterfaceStyleWhite
+@property (assign, nonatomic) UIDocumentBrowserUserInterfaceStyle browserUserInterfaceStyle;
+
+
+@end
+
+
+#pragma mark -
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos,watchos,tvos) 
+@protocol UIDocumentBrowserViewControllerDelegate <NSObject>
+
+@optional
+
+/// Called when the user validates a selection of items to open or pick.
+/// If you have created this document manager to open files, you should then open the document, potentially using a @c UIDocumentBrowserTransitionController for the transition.
+- (void)documentBrowser:(UIDocumentBrowserViewController *)controller didPickDocumentURLs:(NSArray <NSURL *> *)documentURLs;
+
+
+#pragma mark Document Creation Support
+
+/// When the user requests the creation of a new document, this method will be called. The application can then, optionally, present UI
+/// it deems appropriate to let the user configure the new document (for example, it could show a list of templates).
+/// When done, create an empty document or a copy of your template to a temporary location.
+/// Then use the importHandler to pass the document URL to be imported.
+/// If the user cancels the document creation, it's still expetected to call importHandler(nil, UIDocumentBrowserImportModeNone).
+/// The Document Browser will asynchronously move the document to its final destination and call back one of the following delegate methods:
+/// -documentBrowser:didImportDocumentURL:toDestinationURL:
+/// -documentBrowser:failedToImportDocumentAtURL:error:
+/// The app should wait for the delegate callbacks before presenting the imported document at the destination URL. Usage of UIDocument is recommended.
+/// If you do not implement this method, document creation will not be available.
+- (void)documentBrowser:(UIDocumentBrowserViewController *)controller didRequestDocumentCreationWithHandler:(void(^)(NSURL *_Nullable urlToImport, UIDocumentBrowserImportMode importMode))importHandler;
+- (void)documentBrowser:(UIDocumentBrowserViewController *)controller didImportDocumentAtURL:(NSURL *)sourceURL toDestinationURL:(NSURL *)destinationURL;
+- (void)documentBrowser:(UIDocumentBrowserViewController *)controller failedToImportDocumentAtURL:(NSURL *)documentURL error:(NSError * _Nullable)error;
+
+#pragma mark Activities
+
+/// Allows clients to add application specific UIActivity instances
+- (NSArray<__kindof UIActivity *> *)documentBrowser:(UIDocumentBrowserViewController *)controller applicationActivitiesForDocumentURLs:(NSArray <NSURL *> *)documentURLs;
+
+/// Implement this to customize the UIActivityViewController before it's presented.
+- (void)documentBrowser:(UIDocumentBrowserViewController *)controller willPresentActivityViewController:(UIActivityViewController *)activityViewController;
+
+@end
+
+
+#pragma mark -
+
+/// Class to handle the loading and animation transition when opening or closing a document.
+/// @discussion You can use this object to display a loading indicator if you need time to perform time-consuming operations (loading, parsing, …) after the document download and before presenting it. You can also get a transition controller to pass to UIKit when pushing or presenting your document view
+/// in response to @c documentBrowser:didPickItem:, or when popping or dismissing it.
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos,watchos,tvos) 
+@interface UIDocumentBrowserTransitionController : NSObject <UIViewControllerAnimatedTransitioning>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/// An optional progress can be displayed on the document thumbnail while the document is loading (during opening).
+@property (strong, nonatomic, nullable) NSProgress *loadingProgress;
+
+
+/// This view will be used for the zoom transition from/to the document collection view.
+/// If UIDocumentBrowserViewController is being dismissed, this view should be a subview of the presented view controller's view
+/// If UIDocumentBrowserViewController is being presented, this view should be a subview of the presenting view controller's view
+@property (weak, nullable, nonatomic) UIView *targetView;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <DocumentManager/UIDocumentBrowserViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h	2018-04-25 17:12:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h	2018-05-31 01:41:19.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDocumentInteractionController.h>)
 //
 //  UIDocumentInteractionController.h
 //  UIKit
@@ -97,3 +98,7 @@
 @end 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDocumentInteractionController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentMenuViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentMenuViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentMenuViewController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentMenuViewController.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDocumentMenuViewController.h>)
 //
 //  UIDocumentMenuViewController.h
 //  UIKit
@@ -38,3 +39,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDocumentMenuViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerExtensionViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerExtensionViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerExtensionViewController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerExtensionViewController.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDocumentPickerExtensionViewController.h>)
 //
 //  UIDocumentPickerExtensionViewController.h
 //  UIKit
@@ -38,3 +39,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDocumentPickerExtensionViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDocumentPickerViewController.h>)
 //
 //  UIDocumentPickerViewController.h
 //  UIKit
@@ -51,3 +52,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDocumentPickerViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragInteraction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragInteraction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragInteraction.h	2018-04-25 17:12:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragInteraction.h	2018-05-30 21:11:32.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDragInteraction.h>)
 //
 //  UIDragInteraction.h
 //  UIKit
@@ -221,3 +222,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDragInteraction.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragItem.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragItem.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDragItem.h>)
 //
 //  UIDragItem.h
 //  UIKit
@@ -43,3 +44,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDragItem.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreview.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreview.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreview.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreview.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDragPreview.h>)
 //
 //  UIDragPreview.h
 //  UIKit
@@ -44,3 +45,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDragPreview.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreviewParameters.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreviewParameters.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreviewParameters.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreviewParameters.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDragPreviewParameters.h>)
 //
 //  UIDragPreviewParameters.h
 //  UIKit
@@ -44,3 +45,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDragPreviewParameters.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragSession.h	2018-04-25 17:24:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragSession.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDragSession.h>)
 //
 //  UIDragSession.h
 //  UIKit
@@ -110,3 +111,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDragSession.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDropInteraction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDropInteraction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDropInteraction.h	2018-05-11 18:43:03.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDropInteraction.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDropInteraction.h>)
 //
 //  UIDropInteraction.h
 //  UIKit
@@ -196,3 +197,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDropInteraction.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicAnimator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicAnimator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicAnimator.h	2018-05-11 18:44:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicAnimator.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDynamicAnimator.h>)
 //
 //  UIDynamicAnimator.h
 //  UIKit
@@ -65,3 +66,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDynamicAnimator.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicBehavior.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicBehavior.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicBehavior.h	2018-05-11 18:44:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicBehavior.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDynamicBehavior.h>)
 //
 //  UIDynamicBehavior.h
 //  UIKit
@@ -67,3 +68,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIDynamicBehavior.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicItemBehavior.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicItemBehavior.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicItemBehavior.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDynamicItemBehavior.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIDynamicItemBehavior.h>)
 //
 //  UIDynamicItemBehavior.h
 //  UIKit
@@ -53,3 +54,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDynamicItemBehavior.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEvent.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIEvent.h>)
 //
 //  UIEvent.h
 //  UIKit
@@ -66,3 +67,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIEvent.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFeedbackGenerator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFeedbackGenerator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFeedbackGenerator.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFeedbackGenerator.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFeedbackGenerator.h>)
 //
 //  UIFeedbackGenerator.h
 //  UIKit
@@ -19,3 +20,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIFeedbackGenerator.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFieldBehavior.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFieldBehavior.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFieldBehavior.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFieldBehavior.h	2018-05-31 01:41:19.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFieldBehavior.h>)
 //
 //  UIFieldBehavior.h
 //  UIKit
@@ -160,3 +161,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIFieldBehavior.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h	2018-04-25 17:24:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h	2018-05-30 21:11:33.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFocus.h>)
 //
 //  UIFocus.h
 //  UIKit
@@ -10,7 +11,8 @@
 #import <UIKit/UIFocusAnimationCoordinator.h>
 #import <UIKit/UIKitDefines.h>
 
-@class UIView, UIFocusUpdateContext;
+@class UIView, UIFocusUpdateContext, UIFocusMovementHint;
+@protocol UICoordinateSpace, UIFocusItemContainer;
 
 typedef NS_OPTIONS(NSUInteger, UIFocusHeading) {
     UIFocusHeadingNone          = 0,
@@ -23,7 +25,7 @@
 } NS_ENUM_AVAILABLE_IOS(9_0);
 
 #if UIKIT_STRING_ENUMS
-typedef NSString * UIFocusSoundIdentifier NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * UIFocusSoundIdentifier NS_TYPED_EXTENSIBLE_ENUM;
 #else
 typedef NSString * UIFocusSoundIdentifier;
 #endif
@@ -39,10 +41,19 @@
 /// Preferred focus environments can include focusable and non-focusable items, in addition to non-item environments. Returning an empty array is equivalent to returning an array containing only 'self'.
 @property (nonatomic, copy, readonly) NSArray<id<UIFocusEnvironment>> *preferredFocusEnvironments;
 
+/// The parent focus environment of this environment, or nil if no parent exists.
+/// NOTE: If you implement this method, you must return a non-nil value for parent focus environment, otherwise your focus environment will not participate in focus interactions.
+@property (nonatomic, weak, readonly, nullable) id<UIFocusEnvironment> parentFocusEnvironment NS_SWIFT_NAME(parentFocusEnvironment) API_AVAILABLE(tvos(12.0), ios(12.0));
+
+/// The container of any child focus items in this focus environment, or nil if no container exists.
+@property (nonatomic, readonly, nullable) id<UIFocusItemContainer> focusItemContainer API_AVAILABLE(tvos(12.0), ios(12.0));
+
 /// Marks this environment as needing a focus update, which if accepted will attempt to reset focus to this environment, or one of its preferred focus environments, on the next update cycle. If this environment does not currently contain the focused item, then calling this method has no effect. If a parent of this environment is also requesting focus, then this environment's request is rejected in favor of the parent's.
+/// NOTE: If you provide your own implementation, it must call `[[UIFocusSystem focusSystemForEnvironment:self] requestFocusUpdateToEnvironment:self]`;
 - (void)setNeedsFocusUpdate;
 
 /// Forces focus to be updated immediately. If there is an environment that has requested a focus update via -setNeedsFocusUpdate, and the request was accepted, then focus will be updated to that environment or one of its preferred focus environments.
+/// NOTE: If you provide your own implementation, it must call `[[UIFocusSystem focusSystemForEnvironment:self] updateFocusIfNeeded];`.
 - (void)updateFocusIfNeeded;
 
 /// Asks whether the system should allow a focus update to occur.
@@ -65,7 +76,6 @@
 
 
 /// Objects conforming to UIFocusItem are considered capable of participating in focus. Only UIFocusItems can ever be focused.
-/// NOTE: This protocol is not currently meant to be conformed to by third-party classes.
 NS_CLASS_AVAILABLE_IOS(10_0) @protocol UIFocusItem <UIFocusEnvironment>
 
 /// Indicates whether or not this item is currently allowed to become focused.
@@ -76,6 +86,48 @@
 - (BOOL)canBecomeFocused;
 #endif
 
+/// The geometric frame of this item, represented in the `coordinateSpace` of the UIFocusItemContainer in which it is contained.
+@property (nonatomic, readonly) CGRect frame API_AVAILABLE(tvos(12.0), ios(12.0));
+
+@optional
+
+/// Called whenever this focus item is hinting to the user a focus movement might occur.
+/// The provided object is mutated by the focus engine whenever the user's finger moves.
+- (void)didHintFocusMovement:(UIFocusMovementHint *)hint;
+
+@end
+
+
+/// Objects conforming to UIFocusItemContainer are responsible for providing which focus items they
+/// contain and where they are.
+NS_CLASS_AVAILABLE_IOS(12_0) @protocol UIFocusItemContainer <NSObject>
+
+/// The coordinate space of the focus items contained in this container. The focus items returned by focusItemsInRect: should report their frames in this coordinate space.
+/// If you are implementing this protocol, you may find it convenient to return the UIScreen as your coordinate space, and ensure that your contained items report their frames in screen space.
+/// Similarly, you might find that your focus items' containing UIView or UIWindow is the most convenient coordinate space to use.
+/// You may also choose to implement your own object that conforms to UICoordinateSpace, if that is the most natural solution for your architecture.
+@property (nonatomic, readonly) id<UICoordinateSpace> coordinateSpace;
+
+/// Returns an array of all focus items within this container that intersect with the provided rect. `rect` is expressed in `coordinateSpace`.
+- (NSArray<id<UIFocusItem>> *)focusItemsInRect:(CGRect)rect;
+
+@end
+
+
+/// Objects conforming to UIFocusItemScrollableContainer are updated accordingly to ensure the
+/// focused item remains visible on the screen.
+NS_CLASS_AVAILABLE_IOS(12_0) @protocol UIFocusItemScrollableContainer <UIFocusItemContainer>
+
+/// The current content offset of this scrollable container. If the scrollable container has a `bounds` property, `bounds.origin` must be equal to `contentOffset`.
+@property (nonatomic, readwrite) CGPoint contentOffset;
+
+/// The total size of the content contained by this container. If this size exceeds the size of
+/// this container's visible size, then scrolling is possible.
+@property (nonatomic, readonly) CGSize contentSize;
+
+/// The visible size of this scrollable container.
+@property (nonatomic, readonly) CGSize visibleSize;
+
 @end
 
 
@@ -117,3 +169,7 @@
 UIKIT_EXTERN UIFocusSoundIdentifier const UIFocusSoundIdentifierDefault API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios, watchos);
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIFocus.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusAnimationCoordinator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusAnimationCoordinator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusAnimationCoordinator.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusAnimationCoordinator.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFocusAnimationCoordinator.h>)
 //
 //  UIFocusAnimationCoordinator.h
 //  UIKit
@@ -56,3 +57,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIFocusAnimationCoordinator.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusDebugger.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusDebugger.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusDebugger.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusDebugger.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFocusDebugger.h>)
 //
 //  UIFocusDebugger.h
 //  UIKit Framework
@@ -41,3 +42,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIFocusDebugger.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusGuide.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusGuide.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusGuide.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusGuide.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFocusGuide.h>)
 //
 //  UIFocusGuide.h
 //  UIKit
@@ -27,3 +28,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIFocusGuide.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusMovementHint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusMovementHint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusMovementHint.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusMovementHint.h	2018-05-31 01:40:43.000000000 -0700
@@ -0,0 +1,37 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFocusMovementHint.h>)
+//
+//  UIFocusMovementHint.h
+//  UIKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIFocus.h>
+#import <QuartzCore/CATransform3D.h>
+
+/// Provides information about the current state of hinting for the focused item.
+NS_CLASS_AVAILABLE_IOS(12_0) @interface UIFocusMovementHint: NSObject <NSCopying>
+
+/// Value between {-1.0, -1.0} and {1.0, 1.0} representing how close focus is to moving in a particular direction.
+@property (nonatomic, readonly) CGVector movementDirection;
+
+/// A 3D transform representing the perspective matrix that should be applied to match the system interaction hinting. Assumes a 0..1 near/far plane.
+@property (nonatomic, readonly) CATransform3D perspectiveTransform;
+
+/// A vector representing the X and Y axis rotation expressed in radians that should be applied to match the system interaction hinting.
+@property (nonatomic, readonly) CGVector rotation;
+
+/// A vector representing the X and Y axis translation expressed in points that should be applied to match the system interaction hinting.
+@property (nonatomic, readonly) CGVector translation;
+
+/// A 3D transform that contains the combined transformations of perspective, rotation and translation.
+@property (nonatomic, readonly) CATransform3D interactionTransform;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+#else
+#import <UIKitCore/UIFocusMovementHint.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusSystem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusSystem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusSystem.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusSystem.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIFocusSystem.h>)
 //
 //  UIFocusSystem.h
 //  UIKit
@@ -12,9 +13,23 @@
 /// UIFocusSystem instances manage focus state within a part of the user interface. They are in charge of tracking the current focused item, as well as processing focus updates.
 NS_CLASS_AVAILABLE_IOS(11_0) @interface UIFocusSystem : NSObject
 
+/// The currently focused item in this focus system.
+@property (nonatomic, weak, readonly, nullable) id<UIFocusItem> focusedItem API_AVAILABLE(tvos(12.0), ios(12.0));
+
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
 
+/// Return the focus system that the provided environment is contained in. Returns nil if focus
+/// interaction is not supported, or if the environment is not associated with any focus system.
++ (nullable UIFocusSystem *)focusSystemForEnvironment:(id<UIFocusEnvironment>)environment API_AVAILABLE(tvos(12.0), ios(12.0));
+
+/// Requests a focus update to the specified environment. If accepted, the focus update will happen
+/// in the next run loop cycle.
+- (void)requestFocusUpdateToEnvironment:(id<UIFocusEnvironment>)environment API_AVAILABLE(tvos(12.0), ios(12.0));
+
+/// Forces any pending focus update to be committed immediately.
+- (void)updateFocusIfNeeded API_AVAILABLE(tvos(12.0), ios(12.0));
+
 /// Returns true if `environment` is an ancestor of `otherEnvironment`, or false if otherwise.
 + (BOOL)environment:(id<UIFocusEnvironment>)environment containsEnvironment:(id<UIFocusEnvironment>)otherEnvironment;
 
@@ -24,3 +39,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIFocusSystem.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h	2018-05-31 01:40:43.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2018-05-31 01:40:43.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h	2018-05-31 01:40:43.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2018-05-31 01:41:19.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h	2018-04-25 17:12:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h	2018-05-30 21:11:07.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGestureRecognizer.h>)
 //
 //  UIGestureRecognizer.h
 //  UIKit
@@ -106,3 +107,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGestureRecognizer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizerSubclass.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGestureRecognizerSubclass.h>)
 //
 //  UIGestureRecognizerSubclass.h
 //  UIKit
@@ -58,3 +59,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGestureRecognizerSubclass.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphics.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphics.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphics.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphics.h	2018-05-31 01:40:43.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGraphicsImageRenderer.h>)
 //
 //  UIGraphicsImageRenderer.h
 //  UIKit
@@ -14,17 +15,24 @@
 
 typedef void (^UIGraphicsImageDrawingActions)(UIGraphicsImageRendererContext *rendererContext) NS_AVAILABLE_IOS(10_0);
 
+typedef NS_ENUM(NSInteger, UIGraphicsImageRendererFormatRange) {
+    UIGraphicsImageRendererFormatRangeUnspecified = -1,
+    UIGraphicsImageRendererFormatRangeAutomatic = 0,
+    UIGraphicsImageRendererFormatRangeExtended,
+    UIGraphicsImageRendererFormatRangeStandard
+} NS_ENUM_AVAILABLE_IOS(12_0);
 
 NS_CLASS_AVAILABLE_IOS(10_0) @interface UIGraphicsImageRendererFormat : UIGraphicsRendererFormat
 
 @property (nonatomic) CGFloat scale; // display scale of the context. The preferredFormat uses the scale most appropriate for the main screen's current configuration.
 @property (nonatomic) BOOL opaque; // indicates the bitmap context will draw fully opaque. The preferredFormat sets this to NO.
-@property (nonatomic) BOOL prefersExtendedRange; // indicates the bitmap context should draw into a context capable of rendering extended color images. The preferredFormat sets this according to the main screen's current configuration.
+@property (nonatomic) BOOL prefersExtendedRange NS_DEPRECATED_IOS(10_0, 12_0, "Use the preferredRange property instead"); // indicates the bitmap context should draw into a context capable of rendering extended color images. The preferredFormat sets this according to the main screen's current configuration.
+
+@property (nonatomic) UIGraphicsImageRendererFormatRange preferredRange NS_AVAILABLE_IOS(12_0);
 
 // Returns a format optimized for the specified trait collection, taking into account properties such as displayScale and displayGamut.
 // Traits that are not specified will be ignored, with their corresponding format properties defaulting to the values in preferredFormat.
 + (instancetype)formatForTraitCollection:(UITraitCollection *)traitCollection NS_AVAILABLE_IOS(11_0);
-
 @end
 
 NS_CLASS_AVAILABLE_IOS(10_0) @interface UIGraphicsImageRendererContext : UIGraphicsRendererContext
@@ -46,3 +54,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGraphicsImageRenderer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsPDFRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsPDFRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsPDFRenderer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsPDFRenderer.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGraphicsPDFRenderer.h>)
 //
 //  UIGraphicsPDFRenderer.h
 //  UIKit
@@ -36,3 +37,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGraphicsPDFRenderer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRenderer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRenderer.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGraphicsRenderer.h>)
 //
 //  UIGraphicsRenderer.h
 //  UIKit
@@ -61,3 +62,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGraphicsRenderer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRendererSubclass.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRendererSubclass.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRendererSubclass.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRendererSubclass.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGraphicsRendererSubclass.h>)
 //
 //  UIGraphicsRendererSubclass.h
 //  UIKit
@@ -32,3 +33,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGraphicsRendererSubclass.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGravityBehavior.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGravityBehavior.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGravityBehavior.h	2018-05-11 18:44:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGravityBehavior.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGravityBehavior.h>)
 //
 //  UIGravityBehavior.h
 //  UIKit
@@ -30,3 +31,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGravityBehavior.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccessRestrictions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccessRestrictions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccessRestrictions.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccessRestrictions.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIGuidedAccessRestrictions.h>)
 //
 //  UIGuidedAccessRestrictions.h
 //  UIKit
@@ -68,3 +69,7 @@
 UIKIT_EXTERN UIGuidedAccessRestrictionState UIGuidedAccessRestrictionStateForIdentifier(NSString *restrictionIdentifier) NS_AVAILABLE_IOS(7_0);
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIGuidedAccessRestrictions.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2018-03-14 01:17:36.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2018-05-30 21:11:33.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageAsset.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageAsset.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageAsset.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageAsset.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIImageAsset.h>)
 //
 //  UIImageAsset.h
 //  UIKit
@@ -23,3 +24,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIImageAsset.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIImagePickerController.h>)
 //
 //  UIImagePickerController.h
 //  UIKit
@@ -50,17 +51,19 @@
     UIImagePickerControllerImageURLExportPresetCurrent
 } NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;
 
+typedef NSString * UIImagePickerControllerInfoKey NS_TYPED_ENUM;
+
 // info dictionary keys
-UIKIT_EXTERN NSString *const UIImagePickerControllerMediaType __TVOS_PROHIBITED;      // an NSString (UTI, i.e. kUTTypeImage)
-UIKIT_EXTERN NSString *const UIImagePickerControllerOriginalImage __TVOS_PROHIBITED;  // a UIImage
-UIKIT_EXTERN NSString *const UIImagePickerControllerEditedImage __TVOS_PROHIBITED;    // a UIImage
-UIKIT_EXTERN NSString *const UIImagePickerControllerCropRect __TVOS_PROHIBITED;       // an NSValue (CGRect)
-UIKIT_EXTERN NSString *const UIImagePickerControllerMediaURL __TVOS_PROHIBITED;       // an NSURL
-UIKIT_EXTERN NSString *const UIImagePickerControllerReferenceURL        NS_DEPRECATED_IOS(4_1, 11_0, "Replace with public API: UIImagePickerControllerPHAsset") __TVOS_PROHIBITED;  // an NSURL that references an asset in the AssetsLibrary framework
-UIKIT_EXTERN NSString *const UIImagePickerControllerMediaMetadata       NS_AVAILABLE_IOS(4_1) __TVOS_PROHIBITED;  // an NSDictionary containing metadata from a captured photo
-UIKIT_EXTERN NSString *const UIImagePickerControllerLivePhoto NS_AVAILABLE_IOS(9_1) __TVOS_PROHIBITED;  // a PHLivePhoto
-UIKIT_EXTERN NSString *const UIImagePickerControllerPHAsset NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;  // a PHAsset
-UIKIT_EXTERN NSString *const UIImagePickerControllerImageURL NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;  // an NSURL
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerMediaType __TVOS_PROHIBITED;      // an NSString (UTI, i.e. kUTTypeImage)
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerOriginalImage __TVOS_PROHIBITED;  // a UIImage
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerEditedImage __TVOS_PROHIBITED;    // a UIImage
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerCropRect __TVOS_PROHIBITED;       // an NSValue (CGRect)
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerMediaURL __TVOS_PROHIBITED;       // an NSURL
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerReferenceURL        NS_DEPRECATED_IOS(4_1, 11_0, "Replace with public API: UIImagePickerControllerPHAsset") __TVOS_PROHIBITED;  // an NSURL that references an asset in the AssetsLibrary framework
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerMediaMetadata       NS_AVAILABLE_IOS(4_1) __TVOS_PROHIBITED;  // an NSDictionary containing metadata from a captured photo
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerLivePhoto NS_AVAILABLE_IOS(9_1) __TVOS_PROHIBITED;  // a PHLivePhoto
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerPHAsset NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;  // a PHAsset
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerImageURL NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;  // an NSURL
 
 NS_CLASS_AVAILABLE_IOS(2_0) __TVOS_PROHIBITED @interface UIImagePickerController : UINavigationController <NSCoding>
 
@@ -110,8 +113,8 @@
 // The picker does not dismiss itself; the client dismisses it in these callbacks.
 // The delegate will receive one or the other, but not both, depending whether the user
 // confirms or cancels.
-- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingImage:(UIImage *)image editingInfo:(nullable NSDictionary<NSString *,id> *)editingInfo NS_DEPRECATED_IOS(2_0, 3_0);
-- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<NSString *,id> *)info;
+- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingImage:(UIImage *)image editingInfo:(nullable NSDictionary<UIImagePickerControllerInfoKey, id> *)editingInfo NS_DEPRECATED_IOS(2_0, 3_0);
+- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey, id> *)info;
 - (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker;
 
 @end
@@ -129,3 +132,7 @@
 UIKIT_EXTERN void UISaveVideoAtPathToSavedPhotosAlbum(NSString *videoPath, __nullable id completionTarget, __nullable SEL completionSelector, void * __nullable contextInfo) NS_AVAILABLE_IOS(3_1) __TVOS_PROHIBITED;
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIImagePickerController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageView.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageView.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIImageView.h>)
 //
 //  UIImageView.h
 //  UIKit
@@ -67,3 +68,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIImageView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImpactFeedbackGenerator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImpactFeedbackGenerator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImpactFeedbackGenerator.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImpactFeedbackGenerator.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIImpactFeedbackGenerator.h>)
 //
 //  UIImpactFeedbackGenerator.h
 //  UIKit
@@ -26,3 +27,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIImpactFeedbackGenerator.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputView.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputView.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIInputView.h>)
 //
 //  UIInputView.h
 //  UIKit
@@ -26,3 +27,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIInputView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputViewController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputViewController.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIInputViewController.h>)
 //
 //  UIInputViewController.h
 //  UIKit
@@ -61,3 +62,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIInputViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInteraction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInteraction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInteraction.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInteraction.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIInteraction.h>)
 //
 //  UIInteraction.h
 //  UIKit
@@ -9,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIInteraction <NSObject>
+API_AVAILABLE(ios(11.0), watchos(5.0)) API_UNAVAILABLE(tvos) @protocol UIInteraction <NSObject>
 
 @property (nonatomic, nullable, weak, readonly) __kindof UIView *view;
 
@@ -21,11 +22,15 @@
 
 @interface UIView (Interactions)
 
-- (void)addInteraction:(id<UIInteraction>)interaction API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
-- (void)removeInteraction:(id<UIInteraction>)interaction API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)addInteraction:(id<UIInteraction>)interaction API_AVAILABLE(ios(11.0), watchos(5.0)) API_UNAVAILABLE(tvos);
+- (void)removeInteraction:(id<UIInteraction>)interaction API_AVAILABLE(ios(11.0), watchos(5.0)) API_UNAVAILABLE(tvos);
 
-@property (nonatomic, copy) NSArray<id<UIInteraction>> *interactions API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+@property (nonatomic, copy) NSArray<id<UIInteraction>> *interactions API_AVAILABLE(ios(11.0), watchos(5.0)) API_UNAVAILABLE(tvos);
 
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIInteraction.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInterface.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInterface.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInterface.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInterface.h	2018-05-31 01:41:19.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIInterface.h>)
 //
 //  UIInterface.h
 //  UIKit
@@ -28,11 +29,12 @@
     UIUserInterfaceSizeClassRegular     = 2,
 } NS_ENUM_AVAILABLE_IOS(8_0);
 
+// On iOS, these values are only available on trait environments with UIUserInterfaceIdiomCarPlay. 
 typedef NS_ENUM(NSInteger, UIUserInterfaceStyle) {
     UIUserInterfaceStyleUnspecified,
     UIUserInterfaceStyleLight,
     UIUserInterfaceStyleDark,
-} __TVOS_AVAILABLE(10_0) __IOS_PROHIBITED __WATCHOS_PROHIBITED;
+} __TVOS_AVAILABLE(10_0) __IOS_AVAILABLE(12_0) __WATCHOS_PROHIBITED;
 
 typedef NS_ENUM(NSInteger, UIUserInterfaceLayoutDirection) {
     UIUserInterfaceLayoutDirectionLeftToRight,
@@ -94,3 +96,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIInterface.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2018-03-14 01:39:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2018-05-24 23:27:56.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h	2018-05-31 01:40:43.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2018-05-30 21:11:33.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitDefines.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitDefines.h	2018-05-31 01:40:43.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UILabel.h>)
 //
 //  UILabel.h
 //  UIKit
@@ -67,6 +68,10 @@
 @property(nonatomic) CGFloat preferredMaxLayoutWidth NS_AVAILABLE_IOS(6_0);
 
 
+// If YES, the UILabel will scroll its text while any of its immediate or distant superviews become focused. Also, lineBreakMode, adjustsFontSizeToFitWidth, and allowsDefaultTighteningForTruncation are ignored.
+@property (nonatomic) BOOL enablesMarqueeWhenAncestorFocused API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios, watchos);
+
+
 // deprecated:
 
 @property(nonatomic) CGFloat minimumFontSize NS_DEPRECATED_IOS(2_0, 6_0) __TVOS_PROHIBITED; // deprecated - use minimumScaleFactor. default is 0.0
@@ -77,3 +82,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UILabel.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILayoutGuide.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILayoutGuide.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILayoutGuide.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILayoutGuide.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UILayoutGuide.h>)
 //
 //  UILayoutGuide.h
 //  UIKit
@@ -54,3 +55,7 @@
 
 @end
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UILayoutGuide.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILexicon.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILexicon.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILexicon.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILexicon.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UILexicon.h>)
 //
 //  UILexicon.h
 //  UIKit
@@ -24,3 +25,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UILexicon.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalNotification.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalNotification.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalNotification.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalNotification.h	2018-05-31 01:40:43.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalizedIndexedCollation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalizedIndexedCollation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalizedIndexedCollation.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILocalizedIndexedCollation.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UILocalizedIndexedCollation.h>)
 //
 //  UILocalizedIndexedCollation.h
 //  UIKit
@@ -38,3 +39,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UILocalizedIndexedCollation.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILongPressGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILongPressGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILongPressGestureRecognizer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILongPressGestureRecognizer.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UILongPressGestureRecognizer.h>)
 //
 //  UILongPressGestureRecognizer.h
 //  UIKit
@@ -21,9 +22,13 @@
 @property (nonatomic) NSUInteger numberOfTapsRequired;      // Default is 0. The number of full taps required before the press for gesture to be recognized
 @property (nonatomic) NSUInteger numberOfTouchesRequired __TVOS_PROHIBITED;   // Default is 1. Number of fingers that must be held down for the gesture to be recognized
 
-@property (nonatomic) CFTimeInterval minimumPressDuration; // Default is 0.5. Time in seconds the fingers must be held down for the gesture to be recognized
+@property (nonatomic) NSTimeInterval minimumPressDuration; // Default is 0.5. Time in seconds the fingers must be held down for the gesture to be recognized
 @property (nonatomic) CGFloat allowableMovement;           // Default is 10. Maximum movement in pixels allowed before the gesture fails. Once recognized (after minimumPressDuration) there is no limit on finger movement for the remainder of the touch tracking
 
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UILongPressGestureRecognizer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIManagedDocument.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIManagedDocument.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIManagedDocument.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIManagedDocument.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIManagedDocument.h>)
 //
 //  UIManagedDocument.h
 //  UIKit
@@ -63,3 +64,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIManagedDocument.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuController.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIMenuController.h>)
 //
 //  UIMenuController.h
 //  UIKit
@@ -59,3 +60,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIMenuController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMotionEffect.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMotionEffect.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMotionEffect.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMotionEffect.h	2018-05-31 01:40:43.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIMotionEffect.h>)
 //
 //  UIMotionEffect.h
 //  Copyright (c) 2013-2017 Apple Inc. All rights reserved.
@@ -78,3 +79,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIMotionEffect.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationBar.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationBar.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationBar.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationBar.h	2018-05-31 01:41:19.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UINavigationBar.h>)
 //
 //  UINavigationBar.h
 //  UIKit
@@ -112,3 +113,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UINavigationBar.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationController.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationController.h	2018-05-30 21:11:07.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UINavigationController.h>)
 //
 //  UINavigationController.h
 //  UIKit
@@ -133,3 +134,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UINavigationController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h	2018-05-30 21:11:07.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UINavigationItem.h>)
 //
 //  UINavigationItem.h
 //  UIKit
@@ -80,3 +81,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UINavigationItem.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINib.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINib.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINib.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINib.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UINib.h>)
 //
 //  UINib.h
 //  UIKit
@@ -7,6 +8,7 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UINibLoading.h>
 
 NS_ASSUME_NONNULL_BEGIN
     
@@ -23,7 +25,11 @@
 // The owner and options parameters may both be nil.
 // If the owner parameter is nil, connections to File's Owner are not permitted.
 // Options are identical to the options specified with -[NSBundle loadNibNamed:owner:options:]
-- (NSArray *)instantiateWithOwner:(nullable id)ownerOrNil options:(nullable NSDictionary *)optionsOrNil;
+- (NSArray *)instantiateWithOwner:(nullable id)ownerOrNil options:(nullable NSDictionary<UINibOptionsKey, id> *)optionsOrNil;
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UINib.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINibDeclarations.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINibDeclarations.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINibDeclarations.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINibDeclarations.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UINibDeclarations.h>)
 //
 //  UINibDeclarations.h
 //  UIKit
@@ -25,3 +26,7 @@
 #define IB_DESIGNABLE
 #endif
 
+
+#else
+#import <UIKitCore/UINibDeclarations.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINibLoading.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINibLoading.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINibLoading.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINibLoading.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UINibLoading.h>)
 //
 //  UINibLoading.h
 //  UIKit
@@ -10,10 +11,12 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-UIKIT_EXTERN NSString * const UINibExternalObjects NS_AVAILABLE_IOS(3_0);
+typedef NSString * UINibOptionsKey NS_TYPED_ENUM;
+
+UIKIT_EXTERN UINibOptionsKey const UINibExternalObjects NS_AVAILABLE_IOS(3_0);
 
 @interface NSBundle(UINibLoadingAdditions)
-- (nullable NSArray *)loadNibNamed:(NSString *)name owner:(nullable id)owner options:(nullable NSDictionary *)options;
+- (nullable NSArray *)loadNibNamed:(NSString *)name owner:(nullable id)owner options:(nullable NSDictionary<UINibOptionsKey, id> *)options;
 @end
 
 @interface NSObject(UINibLoadingAdditions)
@@ -24,3 +27,7 @@
 UIKIT_EXTERN NSString * const UINibProxiedObjectsKey NS_DEPRECATED_IOS(2_0, 3_0) __TVOS_PROHIBITED;
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UINibLoading.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINotificationFeedbackGenerator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINotificationFeedbackGenerator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINotificationFeedbackGenerator.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINotificationFeedbackGenerator.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UINotificationFeedbackGenerator.h>)
 //
 //  UINotificationFeedbackGenerator.h
 //  UIKit
@@ -24,3 +25,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UINotificationFeedbackGenerator.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageControl.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageControl.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPageControl.h>)
 //
 //  UIPageControl.h
 //  UIKit
@@ -29,3 +30,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPageControl.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageViewController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageViewController.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPageViewController.h>)
 //
 //  UIPageViewController.h
 //  UIKit
@@ -31,22 +32,24 @@
     UIPageViewControllerTransitionStyleScroll = 1 // Navigate between views by scrolling.
 };
 
+typedef NSString * UIPageViewControllerOptionsKey NS_TYPED_ENUM;
+
 // Key for specifying spine location in options dictionary argument to initWithTransitionStyle:navigationOrientation:options:.
 // Value should be a 'UIPageViewControllerSpineLocation' wrapped in an NSNumber.
 // Only valid for use with page view controllers with transition style 'UIPageViewControllerTransitionStylePageCurl'.
-UIKIT_EXTERN NSString * const UIPageViewControllerOptionSpineLocationKey;
+UIKIT_EXTERN UIPageViewControllerOptionsKey const UIPageViewControllerOptionSpineLocationKey;
 
 // Key for specifying spacing between pages in options dictionary argument to initWithTransitionStyle:navigationOrientation:options:.
 // Value should be a CGFloat wrapped in an NSNumber. Default is '0'.
 // Only valid for use with page view controllers with transition style 'UIPageViewControllerTransitionStyleScroll'.
-UIKIT_EXTERN NSString * const UIPageViewControllerOptionInterPageSpacingKey NS_AVAILABLE_IOS(6_0);
+UIKIT_EXTERN UIPageViewControllerOptionsKey const UIPageViewControllerOptionInterPageSpacingKey NS_AVAILABLE_IOS(6_0);
 
 @protocol UIPageViewControllerDelegate, UIPageViewControllerDataSource;
 
 NS_CLASS_AVAILABLE_IOS(5_0) @interface UIPageViewController : UIViewController {
 }
 
-- (instancetype)initWithTransitionStyle:(UIPageViewControllerTransitionStyle)style navigationOrientation:(UIPageViewControllerNavigationOrientation)navigationOrientation options:(nullable NSDictionary<NSString *, id> *)options NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithTransitionStyle:(UIPageViewControllerTransitionStyle)style navigationOrientation:(UIPageViewControllerNavigationOrientation)navigationOrientation options:(nullable NSDictionary<UIPageViewControllerOptionsKey, id> *)options NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
 @property (nullable, nonatomic, weak) id <UIPageViewControllerDelegate> delegate;
@@ -110,3 +113,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPageViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPanGestureRecognizer.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPanGestureRecognizer.h>)
 //
 //  UIPanGestureRecognizer.h
 //  UIKit
@@ -27,3 +28,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPanGestureRecognizer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfiguration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfiguration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfiguration.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfiguration.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPasteConfiguration.h>)
 //
 //  UIPasteConfiguration.h
 //  UIKit
@@ -28,3 +29,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPasteConfiguration.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfigurationSupporting.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfigurationSupporting.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfigurationSupporting.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfigurationSupporting.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPasteConfigurationSupporting.h>)
 //
 //  UIPasteConfigurationSupporting.h
 //  UIKit
@@ -24,3 +25,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPasteConfigurationSupporting.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h	2018-05-30 21:11:33.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPasteboard.h>)
 //
 //  UIPasteboard.h
 //  UIKit
@@ -11,7 +12,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 #if UIKIT_STRING_ENUMS
-typedef NSString * UIPasteboardName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * UIPasteboardName NS_TYPED_EXTENSIBLE_ENUM;
 #else
 typedef NSString * UIPasteboardName;
 #endif
@@ -73,14 +74,14 @@
 - (BOOL)containsPasteboardTypes:(NSArray<NSString *> *)pasteboardTypes inItemSet:(nullable NSIndexSet *)itemSet;
 - (nullable NSIndexSet *)itemSetWithPasteboardTypes:(NSArray<NSString *> *)pasteboardTypes;
 - (nullable NSArray *)valuesForPasteboardType:(NSString *)pasteboardType inItemSet:(nullable NSIndexSet *)itemSet;
-- (nullable NSArray *)dataForPasteboardType:(NSString *)pasteboardType inItemSet:(nullable NSIndexSet *)itemSet;
+- (nullable NSArray<NSData *> *)dataForPasteboardType:(NSString *)pasteboardType inItemSet:(nullable NSIndexSet *)itemSet;
 
 // Direct access
 
 @property(nonatomic,copy) NSArray<NSDictionary<NSString *, id> *> *items;
 - (void)addItems:(NSArray<NSDictionary<NSString *, id> *> *)items;
 
-typedef NSString * UIPasteboardOption NS_EXTENSIBLE_STRING_ENUM NS_AVAILABLE_IOS(10_0);
+typedef NSString * UIPasteboardOption NS_TYPED_ENUM NS_AVAILABLE_IOS(10_0);
 
 UIKIT_EXTERN UIPasteboardOption const UIPasteboardOptionExpirationDate __TVOS_PROHIBITED __WATCHOS_PROHIBITED NS_AVAILABLE_IOS(10_0) NS_SWIFT_NAME(UIPasteboardOption.expirationDate); // Value: NSDate.
 UIKIT_EXTERN UIPasteboardOption const UIPasteboardOptionLocalOnly __TVOS_PROHIBITED __WATCHOS_PROHIBITED NS_AVAILABLE_IOS(10_0) NS_SWIFT_NAME(UIPasteboardOption.localOnly); // Value: NSNumber, boolean.
@@ -129,3 +130,7 @@
 
 NS_ASSUME_NONNULL_END
     
+
+#else
+#import <UIKitCore/UIPasteboard.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPickerView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPickerView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPickerView.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPickerView.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPickerView.h>)
 //
 //  UIPickerView.h
 //  UIKit
@@ -73,3 +74,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPickerView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPinchGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPinchGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPinchGestureRecognizer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPinchGestureRecognizer.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPinchGestureRecognizer.h>)
 //
 //  UIPinchGestureRecognizer.h
 //  UIKit
@@ -22,3 +23,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPinchGestureRecognizer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverBackgroundView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverBackgroundView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverBackgroundView.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverBackgroundView.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPopoverBackgroundView.h>)
 //
 //  UIPopoverBackgroundView.h
 //  UIKit
@@ -47,3 +48,7 @@
 #endif
 
 @end
+
+#else
+#import <UIKitCore/UIPopoverBackgroundView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverController.h	2018-04-25 17:24:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverController.h	2018-05-30 21:11:08.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPopoverController.h>)
 //
 //  UIPopoverController.h
 //  UIKit
@@ -96,3 +97,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPopoverController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverPresentationController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverPresentationController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverPresentationController.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverPresentationController.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPopoverPresentationController.h>)
 //
 //  UIPopoverPresentationController.h
 //  UIKit
@@ -71,3 +72,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPopoverPresentationController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverSupport.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverSupport.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverSupport.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverSupport.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPopoverSupport.h>)
 //
 //  UIPopoverSupport.h
 //  UIKit
@@ -28,3 +29,7 @@
 
 @end
 
+
+#else
+#import <UIKitCore/UIPopoverSupport.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPresentationController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPresentationController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPresentationController.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPresentationController.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPresentationController.h>)
 //
 //  UIPresentationController.h
 //  UIKit
@@ -116,3 +117,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIPresentationController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h	2018-05-11 18:44:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPress.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPress.h>)
 //
 //  UIPress.h
 //  UIKit
@@ -44,3 +45,7 @@
 // For analog buttons, returns a value between 0 and 1.  Digital buttons return 0 or 1.
 @property(nonatomic, readonly) CGFloat force;
 @end
+
+#else
+#import <UIKitCore/UIPress.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPressesEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPressesEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPressesEvent.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPressesEvent.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPressesEvent.h>)
 //
 //  UIPressesEvent.h
 //  UIKit
@@ -23,3 +24,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPressesEvent.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPreviewInteraction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPreviewInteraction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPreviewInteraction.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPreviewInteraction.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPreviewInteraction.h>)
 //
 //  UIPreviewInteraction.h
 //  UIKit
@@ -42,3 +43,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPreviewInteraction.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintError.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintError.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPrintError.h>)
 //
 //  UIPrintError.h
 //  UIKit
@@ -12,7 +13,7 @@
 
 UIKIT_EXTERN NSErrorDomain const UIPrintErrorDomain __TVOS_PROHIBITED;
 
-enum {
+typedef NS_ERROR_ENUM(UIPrintErrorDomain, UIPrintErrorCode) {
     UIPrintingNotAvailableError = 1,  // cannot print at this time
     UIPrintNoContentError,            // empty list of files or images
     UIPrintUnknownImageFormatError,   // unrecognized image format
@@ -20,3 +21,7 @@
 } __TVOS_PROHIBITED;
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPrintError.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintFormatter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintFormatter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintFormatter.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintFormatter.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPrintFormatter.h>)
 //
 //  UIPrintFormatter.h
 //  UIKit
@@ -81,3 +82,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPrintFormatter.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInfo.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInfo.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInfo.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInfo.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPrintInfo.h>)
 //
 //  UIPrintInfo.h
 //  UIKit
@@ -46,3 +47,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPrintInfo.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInteractionController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInteractionController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInteractionController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInteractionController.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPrintInteractionController.h>)
 //
 //  UIPrintInteractionController.h
 //  UIKit
@@ -99,3 +100,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPrintInteractionController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPageRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPageRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPageRenderer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPageRenderer.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPrintPageRenderer.h>)
 //
 //  UIPrintPageRenderer.h
 //  UIKit
@@ -38,3 +39,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPrintPageRenderer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPaper.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPaper.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPaper.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPaper.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPrintPaper.h>)
 //
 //  UIPrintPaper.h
 //  UIKit
@@ -27,3 +28,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPrintPaper.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrinter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrinter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrinter.h	2018-05-11 18:43:03.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrinter.h	2018-05-30 21:11:08.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPrinter.h>)
 //
 //  UIPrinter.h
 //  UIKit
@@ -122,3 +123,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPrinter.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrinterPickerController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrinterPickerController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrinterPickerController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrinterPickerController.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPrinterPickerController.h>)
 //
 //  UIPrinterPickerController.h
 //  UIKit
@@ -69,3 +70,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPrinterPickerController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIProgressView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIProgressView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIProgressView.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIProgressView.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIProgressView.h>)
 //
 //  UIProgressView.h
 //  UIKit
@@ -38,3 +39,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIProgressView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPushBehavior.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPushBehavior.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPushBehavior.h	2018-05-11 18:44:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPushBehavior.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIPushBehavior.h>)
 //
 //  UIPushBehavior.h
 //  UIKit
@@ -40,3 +41,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPushBehavior.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIReferenceLibraryViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIReferenceLibraryViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIReferenceLibraryViewController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIReferenceLibraryViewController.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIReferenceLibraryViewController.h>)
 //
 //  UIReferenceLibraryViewController.h
 //  UIKit
@@ -27,3 +28,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIReferenceLibraryViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRefreshControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRefreshControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRefreshControl.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRefreshControl.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIRefreshControl.h>)
 //
 //  UIRefreshControl.h
 //  UIKit
@@ -34,3 +35,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIRefreshControl.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRegion.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRegion.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRegion.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRegion.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIRegion.h>)
 //
 //  UIRegion.h
 //  UIKit
@@ -54,3 +55,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIRegion.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIResponder.h>)
 //
 //  UIResponder.h
 //  UIKit
@@ -9,6 +10,7 @@
 #import <UIKit/UIKitDefines.h>
 #import <UIKit/UIEvent.h>
 #import <UIKit/UIPasteConfigurationSupporting.h>
+#import <UIKit/UIUserActivity.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -175,7 +177,7 @@
 UIKIT_EXTERN NSString *const UIKeyInputRightArrow      NS_AVAILABLE_IOS(7_0);
 UIKIT_EXTERN NSString *const UIKeyInputEscape          NS_AVAILABLE_IOS(7_0);
 
-@interface UIResponder (ActivityContinuation)
+@interface UIResponder (ActivityContinuation) <UIUserActivityRestoring>
 @property (nullable, nonatomic, strong) NSUserActivity *userActivity NS_AVAILABLE_IOS(8_0);
 - (void)updateUserActivityState:(NSUserActivity *)activity NS_AVAILABLE_IOS(8_0);
 - (void)restoreUserActivityState:(NSUserActivity *)activity NS_AVAILABLE_IOS(8_0);
@@ -188,3 +190,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIResponder.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRotationGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRotationGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRotationGestureRecognizer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIRotationGestureRecognizer.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIRotationGestureRecognizer.h>)
 //
 //  UIRotationGestureRecognizer.h
 //  UIKit
@@ -22,3 +23,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIRotationGestureRecognizer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreen.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreen.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreen.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreen.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIScreen.h>)
 //
 //  UIScreen.h
 //  UIKit
@@ -88,3 +89,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIScreen.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenEdgePanGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenEdgePanGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenEdgePanGestureRecognizer.h	2018-05-11 18:44:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenEdgePanGestureRecognizer.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIScreenEdgePanGestureRecognizer.h>)
 //
 //  UIScreenEdgePanGestureRecognizer.h
 //  Copyright (c) 2012-2017 Apple Inc. All rights reserved.
@@ -15,3 +16,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIScreenEdgePanGestureRecognizer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenMode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenMode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenMode.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenMode.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIScreenMode.h>)
 //
 //  UIScreenMode.h
 //  UIKit
@@ -15,3 +16,7 @@
 @property(readonly,nonatomic) CGFloat pixelAspectRatio; // The aspect ratio of a single pixel. The ratio is defined as X/Y.
 
 @end
+
+#else
+#import <UIKitCore/UIScreenMode.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScrollView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScrollView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScrollView.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScrollView.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIScrollView.h>)
 //
 //  UIScrollView.h
 //  UIKit
@@ -38,13 +39,15 @@
     UIScrollViewContentInsetAdjustmentAlways, // contentInset is always adjusted by the scroll view's safeAreaInsets
 } API_AVAILABLE(ios(11.0),tvos(11.0));
 
-UIKIT_EXTERN const CGFloat UIScrollViewDecelerationRateNormal NS_AVAILABLE_IOS(3_0);
-UIKIT_EXTERN const CGFloat UIScrollViewDecelerationRateFast NS_AVAILABLE_IOS(3_0);
+typedef CGFloat UIScrollViewDecelerationRate NS_TYPED_ENUM;
+
+UIKIT_EXTERN const UIScrollViewDecelerationRate UIScrollViewDecelerationRateNormal NS_AVAILABLE_IOS(3_0);
+UIKIT_EXTERN const UIScrollViewDecelerationRate UIScrollViewDecelerationRateFast NS_AVAILABLE_IOS(3_0);
 
 @class UIEvent, UIImageView, UIPanGestureRecognizer, UIPinchGestureRecognizer;
 @protocol UIScrollViewDelegate;
 
-NS_CLASS_AVAILABLE_IOS(2_0) @interface UIScrollView : UIView <NSCoding>
+NS_CLASS_AVAILABLE_IOS(2_0) @interface UIScrollView : UIView <NSCoding, UIFocusItemScrollableContainer>
 
 @property(nonatomic)         CGPoint                      contentOffset;                  // default CGPointZero
 @property(nonatomic)         CGSize                       contentSize;                    // default CGSizeZero
@@ -85,7 +88,7 @@
 @property(nonatomic)         BOOL                         showsVerticalScrollIndicator;   // default YES. show indicator while we are tracking. fades out after tracking
 @property(nonatomic)         UIEdgeInsets                 scrollIndicatorInsets;          // default is UIEdgeInsetsZero. adjust indicators inside of insets
 @property(nonatomic)         UIScrollViewIndicatorStyle   indicatorStyle;                 // default is UIScrollViewIndicatorStyleDefault
-@property(nonatomic)         CGFloat                      decelerationRate NS_AVAILABLE_IOS(3_0);
+@property(nonatomic)         UIScrollViewDecelerationRate decelerationRate NS_AVAILABLE_IOS(3_0);
 @property(nonatomic)         UIScrollViewIndexDisplayMode indexDisplayMode API_AVAILABLE(tvos(10.2));
 
 - (void)setContentOffset:(CGPoint)contentOffset animated:(BOOL)animated;  // animate at constant velocity to new offset
@@ -190,3 +193,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIScrollView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchBar.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchBar.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchBar.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchBar.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISearchBar.h>)
 //
 //  UISearchBar.h
 //  UIKit
@@ -126,8 +127,8 @@
 
 /* You may specify the font, text color, and shadow properties for the title in the text attributes dictionary, using the keys found in NSAttributedString.h.
  */
-- (void)setScopeBarButtonTitleTextAttributes:(nullable NSDictionary<NSString *, id> *)attributes forState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
-- (nullable NSDictionary<NSString *, id> *)scopeBarButtonTitleTextAttributesForState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
+- (void)setScopeBarButtonTitleTextAttributes:(nullable NSDictionary<NSAttributedStringKey,id> *)attributes forState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
+- (nullable NSDictionary<NSAttributedStringKey, id> *)scopeBarButtonTitleTextAttributesForState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
 
 /* To nudge the position of the search text field background in the search bar
  */
@@ -164,3 +165,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISearchBar.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchContainerViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchContainerViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchContainerViewController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchContainerViewController.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISearchContainerViewController.h>)
 //
 //  UISearchContainerViewController.h
 //  UIKit
@@ -19,3 +20,7 @@
 
 @end
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISearchContainerViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchController.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchController.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISearchController.h>)
 //
 //  UISearchController.h
 //  UIKit
@@ -54,3 +55,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISearchController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchDisplayController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchDisplayController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchDisplayController.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchDisplayController.h	2018-05-30 21:11:33.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISearchDisplayController.h>)
 //
 //  UISearchDisplayController.h
 //  UIKit
@@ -68,3 +69,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISearchDisplayController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h	2018-05-30 21:11:33.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISegmentedControl.h>)
 //
 //  UISegmentedControl.h
 //  UIKit
@@ -93,8 +94,8 @@
 
 /* You may specify the font, text color, and shadow properties for the title in the text attributes dictionary, using the keys found in NSAttributedString.h.
  */
-- (void)setTitleTextAttributes:(nullable NSDictionary *)attributes forState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
-- (nullable NSDictionary *)titleTextAttributesForState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
+- (void)setTitleTextAttributes:(nullable NSDictionary<NSAttributedStringKey,id> *)attributes forState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
+- (nullable NSDictionary<NSAttributedStringKey,id> *)titleTextAttributesForState:(UIControlState)state NS_AVAILABLE_IOS(5_0) UI_APPEARANCE_SELECTOR;
 
 /* For adjusting the position of a title or image within the given segment of a segmented control.
  */
@@ -110,3 +111,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UISegmentedControl.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISelectionFeedbackGenerator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISelectionFeedbackGenerator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISelectionFeedbackGenerator.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISelectionFeedbackGenerator.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISelectionFeedbackGenerator.h>)
 //
 //  UISelectionFeedbackGenerator.h
 //  UIKit
@@ -18,3 +19,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISelectionFeedbackGenerator.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISlider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISlider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISlider.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISlider.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISlider.h>)
 //
 //  UISlider.h
 //  UIKit
@@ -55,3 +56,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISlider.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISnapBehavior.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISnapBehavior.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISnapBehavior.h	2018-05-11 18:44:47.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISnapBehavior.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISnapBehavior.h>)
 //
 //  UISnapBehavior.h
 //  UIKit
@@ -22,3 +23,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISnapBehavior.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2018-04-25 17:24:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISplitViewController.h>)
 //
 //  UISplitViewController.h
 //  UIKit
@@ -149,3 +150,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISplitViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteraction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteraction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteraction.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteraction.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISpringLoadedInteraction.h>)
 //
 //  UISpringLoadedInteraction.h
 //  UIKit
@@ -140,3 +141,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UISpringLoadedInteraction.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteractionSupporting.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteractionSupporting.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteractionSupporting.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteractionSupporting.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISpringLoadedInteractionSupporting.h>)
 //
 //  UISpringLoadedInteractionSupporting.h
 //  UIKit
@@ -18,3 +19,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISpringLoadedInteractionSupporting.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStackView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStackView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStackView.h	2018-04-25 17:24:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStackView.h	2018-05-30 21:11:08.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIStackView.h>)
 //
 //  UIStackView.h
 //  UIKit
@@ -228,3 +229,7 @@
 
 @end
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIStackView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStateRestoration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStateRestoration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStateRestoration.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStateRestoration.h	2018-05-30 21:11:08.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIStateRestoration.h>)
 /*
  *  UIStateRestoration.h
  *  UIKit
@@ -36,7 +37,7 @@
 
 // A class must implement this protocol if it is specified as the restoration class of a UIViewController.
 @protocol UIViewControllerRestoration
-+ (nullable UIViewController *) viewControllerWithRestorationIdentifierPath:(NSArray *)identifierComponents coder:(NSCoder *)coder;
++ (nullable UIViewController *) viewControllerWithRestorationIdentifierPath:(NSArray<NSString *> *)identifierComponents coder:(NSCoder *)coder;
 @end
 
 @protocol UIDataSourceModelAssociation
@@ -84,3 +85,7 @@
 NS_ASSUME_NONNULL_END
 
 
+
+#else
+#import <UIKitCore/UIStateRestoration.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStepper.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStepper.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStepper.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStepper.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIStepper.h>)
 //
 //  UIStepper.h
 //  UIKit
@@ -46,3 +47,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIStepper.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboard.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboard.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboard.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboard.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIStoryboard.h>)
 //
 //  UIStoryboard.h
 //  UIKit
@@ -23,3 +24,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIStoryboard.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboardPopoverSegue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboardPopoverSegue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboardPopoverSegue.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboardPopoverSegue.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIStoryboardPopoverSegue.h>)
 //
 //  UIStoryboardPopoverSegue.h
 //  UIKit
@@ -19,3 +20,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIStoryboardPopoverSegue.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboardSegue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboardSegue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboardSegue.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStoryboardSegue.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIStoryboardSegue.h>)
 //
 //  UIStoryboardSegue.h
 //  UIKit
@@ -43,3 +44,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIStoryboardSegue.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStringDrawing.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStringDrawing.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStringDrawing.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStringDrawing.h	2018-05-30 21:11:34.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIStringDrawing.h>)
 //
 //  UIStringDrawing.h
 //  UIKit
@@ -86,3 +87,7 @@
 - (CGSize)drawAtPoint:(CGPoint)point forWidth:(CGFloat)width withFont:(UIFont *)font minFontSize:(CGFloat)minFontSize actualFontSize:(CGFloat *)actualFontSize lineBreakMode:(NSLineBreakMode)lineBreakMode baselineAdjustment:(UIBaselineAdjustment)baselineAdjustment NS_DEPRECATED_IOS(2_0, 7_0, "Use -drawInRect:withAttributes:") __TVOS_PROHIBITED;
 
 @end
+
+#else
+#import <UIKitCore/UIStringDrawing.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeActionsConfiguration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeActionsConfiguration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeActionsConfiguration.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeActionsConfiguration.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISwipeActionsConfiguration.h>)
 //
 //  UISwipeActionsConfiguration.h
 //  UIKit
@@ -22,3 +23,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISwipeActionsConfiguration.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeGestureRecognizer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeGestureRecognizer.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISwipeGestureRecognizer.h>)
 //
 //  UISwipeGestureRecognizer.h
 //  UIKit
@@ -33,3 +34,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISwipeGestureRecognizer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UISwitch.h>)
 //
 //  UISwitch.h
 //  UIKit
@@ -31,3 +32,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISwitch.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBar.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBar.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBar.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBar.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITabBar.h>)
 //
 //  UITabBar.h
 //  UIKit
@@ -142,3 +143,7 @@
 #endif
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITabBar.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarController.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarController.h	2018-05-30 21:11:34.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITabBarController.h>)
 //
 //  UITabBarController.h
 //  UIKit
@@ -77,3 +78,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITabBarController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarItem.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarItem.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITabBarItem.h>)
 //
 //  UITabBarItem.h
 //  UIKit
@@ -62,10 +63,10 @@
 @property (nonatomic, readwrite, copy, nullable) UIColor *badgeColor NS_AVAILABLE_IOS(10_0) UI_APPEARANCE_SELECTOR;
 
 /// Provide text attributes to use to draw the badge text for the given singular control state (Normal, Disabled, Focused, Selected, or Highlighted). Default values will be supplied for keys that are not provided by this dictionary. See NSAttributedString.h for details on what keys are available.
-- (void)setBadgeTextAttributes:(nullable NSDictionary<NSString *,id> *)textAttributes forState:(UIControlState)state NS_AVAILABLE_IOS(10_0) UI_APPEARANCE_SELECTOR;
+- (void)setBadgeTextAttributes:(nullable NSDictionary<NSAttributedStringKey,id> *)textAttributes forState:(UIControlState)state NS_AVAILABLE_IOS(10_0) UI_APPEARANCE_SELECTOR;
 
 /// Returns attributes previously set via -setBadgeTextAttributes:forState:.
-- (nullable NSDictionary<NSString *,id> *)badgeTextAttributesForState:(UIControlState)state NS_AVAILABLE_IOS(10_0) UI_APPEARANCE_SELECTOR;
+- (nullable NSDictionary<NSAttributedStringKey,id> *)badgeTextAttributesForState:(UIControlState)state NS_AVAILABLE_IOS(10_0) UI_APPEARANCE_SELECTOR;
 
 @end
 
@@ -75,3 +76,7 @@
 #endif
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITabBarItem.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITableView.h>)
 //
 //  UITableView.h
 //  UIKit
@@ -309,7 +310,7 @@
 @property (nonatomic, strong, nullable) UIColor *separatorColor UI_APPEARANCE_SELECTOR __TVOS_PROHIBITED; // default is the standard separator gray
 @property (nonatomic, copy, nullable) UIVisualEffect *separatorEffect NS_AVAILABLE_IOS(8_0) UI_APPEARANCE_SELECTOR __TVOS_PROHIBITED; // effect to apply to table separators
 
-@property (nonatomic) BOOL cellLayoutMarginsFollowReadableWidth NS_AVAILABLE_IOS(9_0); // if cell margins are derived from the width of the readableContentGuide.
+@property (nonatomic) BOOL cellLayoutMarginsFollowReadableWidth NS_AVAILABLE_IOS(9_0); // if cell layout margins are derived from the width of the readableContentGuide. default is NO.
 @property (nonatomic) BOOL insetsContentViewsToSafeArea API_AVAILABLE(ios(11.0), tvos(11.0)); // default value is YES
 
 @property (nonatomic, strong, nullable) UIView *tableHeaderView;                           // accessory view for above row content. default is nil. not to be confused with section header
@@ -641,3 +642,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITableView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITableViewCell.h>)
 //
 //  UITableViewCell.h
 //  UIKit
@@ -168,3 +169,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITableViewCell.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewController.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITableViewController.h>)
 //
 //  UITableViewController.h
 //  UIKit
@@ -30,3 +31,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITableViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITableViewHeaderFooterView.h>)
 //
 //  UITableViewHeaderFooterView.h
 //  UIKit
@@ -30,3 +31,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITableViewHeaderFooterView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITapGestureRecognizer.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITapGestureRecognizer.h>)
 //
 //  UITapGestureRecognizer.h
 //  UIKit
@@ -25,3 +26,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITapGestureRecognizer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITargetedDragPreview.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITargetedDragPreview.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITargetedDragPreview.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITargetedDragPreview.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITargetedDragPreview.h>)
 //
 //  UITargetedDragPreview.h
 //  UIKit
@@ -89,3 +90,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITargetedDragPreview.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextChecker.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextChecker.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextChecker.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextChecker.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextChecker.h>)
 //
 //  UITextChecker.h
 //  UIKit
@@ -48,3 +49,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITextChecker.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragPreviewRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragPreviewRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragPreviewRenderer.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragPreviewRenderer.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextDragPreviewRenderer.h>)
 //
 //  UITextDragPreviewRenderer.h
 //  UIKit
@@ -34,3 +35,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITextDragPreviewRenderer.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragURLPreviews.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragURLPreviews.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragURLPreviews.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragURLPreviews.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextDragURLPreviews.h>)
 //
 //  UITextDragURLPreviews.h
 //  UIKit
@@ -39,3 +40,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITextDragURLPreviews.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragging.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragging.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragging.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragging.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextDragging.h>)
 //
 //  UITextDragging.h
 //  UIKit
@@ -132,3 +133,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITextDragging.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropProposal.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropProposal.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropProposal.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropProposal.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextDropProposal.h>)
 //
 //  UITextDropProposal.h
 //  UIKit
@@ -95,3 +96,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITextDropProposal.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropping.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropping.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropping.h	2018-04-25 17:24:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropping.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextDropping.h>)
 //
 //  UITextDropping.h
 //  UIKit
@@ -150,3 +151,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITextDropping.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextField.h>)
 //
 //  UITextField.h
 //  UIKit
@@ -58,7 +59,7 @@
 @property(nullable, nonatomic,strong) UIFont                 *font;                 // default is nil. use system font 12 pt
 @property(nonatomic)        NSTextAlignment         textAlignment;        // default is NSLeftTextAlignment
 @property(nonatomic)        UITextBorderStyle       borderStyle;          // default is UITextBorderStyleNone. If set to UITextBorderStyleRoundedRect, custom background images are ignored.
-@property(nonatomic,copy)   NSDictionary<NSString *, id>           *defaultTextAttributes NS_AVAILABLE_IOS(7_0); // applies attributes to the full range of text. Unset attributes act like default values.
+@property(nonatomic,copy)   NSDictionary<NSAttributedStringKey,id> *defaultTextAttributes NS_AVAILABLE_IOS(7_0); // applies attributes to the full range of text. Unset attributes act like default values.
 
 @property(nullable, nonatomic,copy)   NSString               *placeholder;          // default is nil. string is drawn 70% gray
 @property(nullable, nonatomic,copy)   NSAttributedString     *attributedPlaceholder NS_AVAILABLE_IOS(6_0); // default is nil
@@ -71,7 +72,7 @@
 
 @property(nonatomic,readonly,getter=isEditing) BOOL editing;
 @property(nonatomic) BOOL allowsEditingTextAttributes NS_AVAILABLE_IOS(6_0); // default is NO. allows editing text attributes with style operations and pasting rich text
-@property(nullable, nonatomic,copy) NSDictionary<NSString *, id> *typingAttributes NS_AVAILABLE_IOS(6_0); // automatically resets when the selection changes
+@property(nullable, nonatomic,copy) NSDictionary<NSAttributedStringKey,id> *typingAttributes NS_AVAILABLE_IOS(6_0); // automatically resets when the selection changes
 
 
 // You can supply custom views which are displayed at the left or right
@@ -148,3 +149,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UITextField.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInput.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInput.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInput.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInput.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextInput.h>)
 //
 //  UITextInput.h
 //  UIKit
@@ -53,7 +54,7 @@
     UITextLayoutDirectionDown
 };
 
-typedef NSInteger UITextDirection;
+typedef NSInteger UITextDirection NS_TYPED_ENUM;
 
 typedef NS_ENUM(NSInteger, UITextWritingDirection) {
     UITextWritingDirectionNatural = -1,
@@ -116,7 +117,7 @@
  * inserts it from the current selection. */ 
 
 @property (nullable, nonatomic, readonly) UITextRange *markedTextRange; // Nil if no marked text.
-@property (nullable, nonatomic, copy) NSDictionary *markedTextStyle; // Describes how the marked text should be drawn.
+@property (nullable, nonatomic, copy) NSDictionary<NSAttributedStringKey, id> *markedTextStyle; // Describes how the marked text should be drawn.
 - (void)setMarkedText:(nullable NSString *)markedText selectedRange:(NSRange)selectedRange; // selectedRange is a range within the markedText
 - (void)unmarkText;
 
@@ -150,7 +151,7 @@
 /* Geometry used to provide, for example, a correction rect. */
 - (CGRect)firstRectForRange:(UITextRange *)range;
 - (CGRect)caretRectForPosition:(UITextPosition *)position;
-- (NSArray *)selectionRectsForRange:(UITextRange *)range NS_AVAILABLE_IOS(6_0);       // Returns an array of UITextSelectionRects
+- (NSArray<UITextSelectionRect *> *)selectionRectsForRange:(UITextRange *)range NS_AVAILABLE_IOS(6_0);       // Returns an array of UITextSelectionRects
 
 /* Hit testing. */
 - (nullable UITextPosition *)closestPositionToPoint:(CGPoint)point;
@@ -163,7 +164,7 @@
 
 /* Text styling information can affect, for example, the appearance of a correction rect.
  * Returns a dictionary containing NSAttributedString keys. */
-- (nullable NSDictionary<NSString *,id> *)textStylingAtPosition:(UITextPosition *)position inDirection:(UITextStorageDirection)direction;
+- (nullable NSDictionary<NSAttributedStringKey, id> *)textStylingAtPosition:(UITextPosition *)position inDirection:(UITextStorageDirection)direction;
 
 /* To be implemented if there is not a one-to-one correspondence between text positions within range and character offsets into the associated string. */
 - (nullable UITextPosition *)positionWithinRange:(UITextRange *)range atCharacterOffset:(NSInteger)offset;
@@ -298,3 +299,7 @@
 UIKIT_EXTERN NSNotificationName const UITextInputCurrentInputModeDidChangeNotification NS_AVAILABLE_IOS(4_2);
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITextInput.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h	2018-05-30 21:11:08.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextInputTraits.h>)
 //
 //  UITextInputTraits.h
 //  UIKit
@@ -8,6 +9,8 @@
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
 
+NS_ASSUME_NONNULL_BEGIN
+
 //
 // UITextAutocapitalizationType
 //
@@ -145,11 +148,21 @@
 };
 
 #if UIKIT_STRING_ENUMS
-typedef NSString * UITextContentType NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * UITextContentType NS_TYPED_ENUM;
 #else
 typedef NSString * UITextContentType;
 #endif
 
+NS_CLASS_AVAILABLE_IOS(12_0) @interface UITextInputPasswordRules : NSObject <NSSecureCoding, NSCopying>
+
+@property (nonatomic,readonly) NSString *passwordRulesDescriptor;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
++ (instancetype)passwordRulesWithDescriptor:(NSString *)passwordRulesDescriptor;
+
+@end
+
 //
 // UITextInputTraits
 //
@@ -173,7 +186,14 @@
 @property(nonatomic,getter=isSecureTextEntry) BOOL secureTextEntry;       // default is NO
 
 // The textContentType property is to provide the keyboard with extra information about the semantic intent of the text document.
-@property(nonatomic,copy) UITextContentType textContentType NS_AVAILABLE_IOS(10_0); // default is nil
+@property(null_unspecified,nonatomic,copy) UITextContentType textContentType NS_AVAILABLE_IOS(10_0); // default is nil
+
+// The passwordRules property is used to communicate requirements for passwords for your service
+// to ensure iOS can generate compatible passwords for users. It only works when secureTextEntry
+// is YES. You do not need to use this property if the passwords that iOS generates are already
+// compatible with your service. You can learn more about the purpose of and syntax for these rules
+// on the Password Rules documentation guide.
+@property(nullable,nonatomic,copy) UITextInputPasswordRules *passwordRules NS_AVAILABLE_IOS(12_0); // default is nil
 
 @end
 
@@ -203,4 +223,12 @@
 UIKIT_EXTERN UITextContentType const UITextContentTypeCreditCardNumber          NS_AVAILABLE_IOS(10_0);
 UIKIT_EXTERN UITextContentType const UITextContentTypeUsername                  NS_AVAILABLE_IOS(11_0);
 UIKIT_EXTERN UITextContentType const UITextContentTypePassword                  NS_AVAILABLE_IOS(11_0);
+UIKIT_EXTERN UITextContentType const UITextContentTypeNewPassword               NS_AVAILABLE_IOS(12_0);
+UIKIT_EXTERN UITextContentType const UITextContentTypeOneTimeCode               NS_AVAILABLE_IOS(12_0);
+
+
+NS_ASSUME_NONNULL_END
 
+#else
+#import <UIKitCore/UITextInputTraits.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInteraction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInteraction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInteraction.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInteraction.h	1969-12-31 16:00:00.000000000 -0800
@@ -1,12 +0,0 @@
-//
-//  UITextInteraction.h
-//  UIKit
-//
-//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
-//
-
-typedef NS_ENUM(NSInteger, UITextItemInteraction) {
-    UITextItemInteractionInvokeDefaultAction,
-    UITextItemInteractionPresentActions,
-    UITextItemInteractionPreview,
-} NS_ENUM_AVAILABLE_IOS(10_0);
\ No newline at end of file
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextItemInteraction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextItemInteraction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextItemInteraction.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextItemInteraction.h	2018-05-31 01:40:44.000000000 -0700
@@ -0,0 +1,17 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextItemInteraction.h>)
+//
+//  UITextItemInteraction.h
+//  UIKit
+//
+//  Copyright (c) 2016-2017 Apple Inc. All rights reserved.
+//
+
+typedef NS_ENUM(NSInteger, UITextItemInteraction) {
+    UITextItemInteractionInvokeDefaultAction,
+    UITextItemInteractionPresentActions,
+    UITextItemInteractionPreview,
+} NS_ENUM_AVAILABLE_IOS(10_0);
+
+#else
+#import <UIKitCore/UITextItemInteraction.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteConfigurationSupporting.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteConfigurationSupporting.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteConfigurationSupporting.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteConfigurationSupporting.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextPasteConfigurationSupporting.h>)
 //
 //  UITextPasteConfigurationSupporting.h
 //  UIKit 
@@ -20,3 +21,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITextPasteConfigurationSupporting.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteDelegate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteDelegate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteDelegate.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteDelegate.h	2018-05-30 21:11:08.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextPasteDelegate.h>)
 //
 //  UITextPasteDelegate.h
 //  UIKit Framework
@@ -115,7 +116,7 @@
 // These will be the default attributes that will
 // be applied to plain strings when they are provided.
 // You can use these to make your own attributed string if you want.
-@property (nonatomic, readonly) NSDictionary<NSString *, id> *defaultAttributes;
+@property (nonatomic, readonly) NSDictionary<NSAttributedStringKey, id> *defaultAttributes;
 
 // provide a plain string representation result from this NSItemProvider's data
 - (void)setStringResult:(NSString*)string;
@@ -140,3 +141,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITextPasteDelegate.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITextView.h>)
 //
 //  UITextView.h
 //  UIKit
@@ -14,7 +15,7 @@
 #import <UIKit/UITextInput.h>
 #import <UIKit/UIKitDefines.h>
 #import <UIKit/UIDataDetectors.h>
-#import <UIKit/UITextInteraction.h>
+#import <UIKit/UITextItemInteraction.h>
 #import <UIKit/UIContentSizeCategoryAdjusting.h>
 #import <UIKit/UITextPasteConfigurationSupporting.h>
 
@@ -60,7 +61,7 @@
 
 @property(nonatomic) BOOL allowsEditingTextAttributes NS_AVAILABLE_IOS(6_0); // defaults to NO
 @property(null_resettable,copy) NSAttributedString *attributedText NS_AVAILABLE_IOS(6_0);
-@property(nonatomic,copy) NSDictionary<NSString *, id> *typingAttributes NS_AVAILABLE_IOS(6_0); // automatically resets when the selection changes
+@property(nonatomic,copy) NSDictionary<NSAttributedStringKey, id> *typingAttributes NS_AVAILABLE_IOS(6_0); // automatically resets when the selection changes
 
 - (void)scrollRangeToVisible:(NSRange)range;
 
@@ -86,7 +87,7 @@
 @property(nonatomic,readonly,strong) NSTextStorage *textStorage NS_AVAILABLE_IOS(7_0);
 
 // Style for links
-@property(null_resettable, nonatomic, copy) NSDictionary<NSString *, id> *linkTextAttributes NS_AVAILABLE_IOS(7_0);
+@property(null_resettable, nonatomic, copy) NSDictionary<NSAttributedStringKey,id> *linkTextAttributes NS_AVAILABLE_IOS(7_0);
 
 @end
 
@@ -102,3 +103,7 @@
 UIKIT_EXTERN NSNotificationName const UITextViewTextDidEndEditingNotification;
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITextView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITimingCurveProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITimingCurveProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITimingCurveProvider.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITimingCurveProvider.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITimingCurveProvider.h>)
 //
 //  UITimingCurveProvider.h
 //  UIKit
@@ -27,3 +28,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITimingCurveProvider.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITimingParameters.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITimingParameters.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITimingParameters.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITimingParameters.h	2018-05-31 01:40:44.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITimingParameters.h>)
 //
 //  UITimingParameters.h
 //  UIKit
@@ -59,3 +60,7 @@
 
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITimingParameters.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIToolbar.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIToolbar.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIToolbar.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIToolbar.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIToolbar.h>)
 //
 //  UIToolbar.h
 //  UIKit
@@ -73,3 +74,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIToolbar.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITouch.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITouch.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITouch.h	2018-04-25 17:24:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITouch.h	2018-05-30 21:11:08.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITouch.h>)
 //
 //  UITouch.h
 //  UIKit
@@ -30,7 +31,8 @@
 typedef NS_ENUM(NSInteger, UITouchType) {
     UITouchTypeDirect,                       // A direct touch from a finger (on a screen)
     UITouchTypeIndirect,                     // An indirect touch (not a screen)
-    UITouchTypeStylus NS_AVAILABLE_IOS(9_1), // A touch from a stylus
+    UITouchTypePencil NS_AVAILABLE_IOS(9_1), // Add pencil name variant
+    UITouchTypeStylus NS_AVAILABLE_IOS(9_1) = UITouchTypePencil, // A touch from a stylus (deprecated name, use pencil)
 } NS_ENUM_AVAILABLE_IOS(9_0);
 
 typedef NS_OPTIONS(NSInteger, UITouchProperties) {
@@ -96,3 +98,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITouch.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h	2018-05-31 01:40:45.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UITraitCollection.h>)
 //
 //  UITraitCollection.h
 //  UIKit
@@ -31,8 +32,9 @@
 + (UITraitCollection *)traitCollectionWithUserInterfaceIdiom:(UIUserInterfaceIdiom)idiom;
 @property (nonatomic, readonly) UIUserInterfaceIdiom userInterfaceIdiom; // unspecified: UIUserInterfaceIdiomUnspecified
 
-+ (UITraitCollection *)traitCollectionWithUserInterfaceStyle:(UIUserInterfaceStyle)userInterfaceStyle __TVOS_AVAILABLE(10_0) __WATCHOS_PROHIBITED __IOS_PROHIBITED;
-@property (nonatomic, readonly) UIUserInterfaceStyle userInterfaceStyle __TVOS_AVAILABLE(10_0) __WATCHOS_PROHIBITED __IOS_PROHIBITED; // unspecified: UIUserInterfaceStyleUnspecified
+/*! On iOS, UIUserInterfaceStyle is only available on trait environments with UIUserInterfaceIdiomCarPlay. */
++ (UITraitCollection *)traitCollectionWithUserInterfaceStyle:(UIUserInterfaceStyle)userInterfaceStyle __TVOS_AVAILABLE(10_0) __IOS_AVAILABLE(12_0) __WATCHOS_PROHIBITED;
+@property (nonatomic, readonly) UIUserInterfaceStyle userInterfaceStyle __TVOS_AVAILABLE(10_0) __IOS_AVAILABLE(12_0) __WATCHOS_PROHIBITED; // unspecified: UIUserInterfaceStyleUnspecified
 
 + (UITraitCollection *)traitCollectionWithLayoutDirection:(UITraitEnvironmentLayoutDirection)layoutDirection NS_AVAILABLE_IOS(10_0);
 @property (nonatomic, readonly) UITraitEnvironmentLayoutDirection layoutDirection NS_AVAILABLE_IOS(10_0); // unspecified: UITraitEnvironmentLayoutDirectionUnspecified
@@ -66,3 +68,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UITraitCollection.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIUserActivity.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIUserActivity.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIUserActivity.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIUserActivity.h	2018-05-31 01:40:45.000000000 -0700
@@ -0,0 +1,26 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIUserActivity.h>)
+//
+//  UIUserActivity.h
+//  UIKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_SWIFT_FORWARD_DECLARE(@class NSUserActivity)
+
+API_AVAILABLE(ios(8.0)) @protocol UIUserActivityRestoring <NSObject>
+
+- (void)restoreUserActivityState:(NSUserActivity *)userActivity;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIUserActivity.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIUserNotificationSettings.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIUserNotificationSettings.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIUserNotificationSettings.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIUserNotificationSettings.h	2018-05-31 01:41:20.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIUserNotificationSettings.h>)
 //
 //  UIUserNotificationSettings.h
 //  UIKit
@@ -134,3 +135,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIUserNotificationSettings.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVibrancyEffect.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVibrancyEffect.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVibrancyEffect.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVibrancyEffect.h	2018-05-31 01:40:45.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIVibrancyEffect.h>)
 //
 //  UIVibrancyEffect.h
 //  UIKit
@@ -20,3 +21,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIVibrancyEffect.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVideoEditorController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVideoEditorController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVideoEditorController.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVideoEditorController.h	2018-05-31 01:40:45.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIVideoEditorController.h>)
 //
 //  UIVideoEditorController.h
 //  UIKit
@@ -38,3 +39,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIVideoEditorController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h	2018-05-31 01:40:45.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIView.h>)
 //
 //  UIView.h
 //  UIKit
@@ -139,7 +140,7 @@
 
 @class UIBezierPath, UIEvent, UIWindow, UIViewController, UIColor, UIGestureRecognizer, UIMotionEffect, CALayer, UILayoutGuide;
 
-NS_CLASS_AVAILABLE_IOS(2_0) @interface UIView : UIResponder <NSCoding, UIAppearance, UIAppearanceContainer, UIDynamicItem, UITraitEnvironment, UICoordinateSpace, UIFocusItem, CALayerDelegate>
+NS_CLASS_AVAILABLE_IOS(2_0) @interface UIView : UIResponder <NSCoding, UIAppearance, UIAppearanceContainer, UIDynamicItem, UITraitEnvironment, UICoordinateSpace, UIFocusItem, UIFocusItemContainer, CALayerDelegate>
 
 #if UIKIT_DEFINE_AS_PROPERTIES
 @property(class, nonatomic, readonly) Class layerClass;                        // default is [CALayer class]. Used when creating the underlying layer for the view.
@@ -672,3 +673,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewAnimating.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewAnimating.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewAnimating.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewAnimating.h	2018-05-31 01:40:45.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIViewAnimating.h>)
 //
 //  UIViewAnimating.h
 //  UIKit
@@ -83,3 +84,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIViewAnimating.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h	2018-05-31 01:40:45.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIViewController.h>)
 //
 //  UIViewController.h
 //  UIKit
@@ -410,7 +411,7 @@
 - (void)beginAppearanceTransition:(BOOL)isAppearing animated:(BOOL)animated __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_5_0);
 - (void)endAppearanceTransition __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_5_0);
 
-// Override to return a child view controller or nil. If non-nil, that view controller's status bar appearance attributes will be used. If nil, self is used. Whenever the return values from these methods change, -setNeedsUpdatedStatusBarAttributes should be called.
+// Override to return a child view controller or nil. If non-nil, that view controller's status bar appearance attributes will be used. If nil, self is used. Whenever the return values from these methods change, -setNeedsStatusBarAppearanceUpdate should be called.
 #if UIKIT_DEFINE_AS_PROPERTIES
 @property(nonatomic, readonly, nullable) UIViewController *childViewControllerForStatusBarStyle NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
 @property(nonatomic, readonly, nullable) UIViewController *childViewControllerForStatusBarHidden NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
@@ -587,10 +588,10 @@
 @interface UIViewController (UIScreenEdgesDeferringSystemGestures)
 
 // Override to return a child view controller or nil. If non-nil, that view controller's screen edges deferring system gestures will be used. If nil, self is used. Whenever the return value changes, -setNeedsScreenEdgesDeferringSystemGesturesUpdate should be called.
-- (nullable UIViewController *)childViewControllerForScreenEdgesDeferringSystemGestures API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+@property (nonatomic, readonly, nullable) UIViewController *childViewControllerForScreenEdgesDeferringSystemGestures API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 // Controls the application's preferred screen edges deferring system gestures when this view controller is shown. Default is UIRectEdgeNone.
-- (UIRectEdge)preferredScreenEdgesDeferringSystemGestures API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+@property (nonatomic, readonly) UIRectEdge preferredScreenEdgesDeferringSystemGestures API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 // This should be called whenever the return values for the view controller's screen edges deferring system gestures have changed.
 - (void)setNeedsUpdateOfScreenEdgesDeferringSystemGestures API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
@@ -601,10 +602,10 @@
 @interface UIViewController (UIHomeIndicatorAutoHidden)
 
 // Override to return a child view controller or nil. If non-nil, that view controller's home indicator auto-hiding will be used. If nil, self is used. Whenever the return value changes, -setNeedsHomeIndicatorAutoHiddenUpdate should be called.
-- (nullable UIViewController *)childViewControllerForHomeIndicatorAutoHidden API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+@property (nonatomic, readonly, nullable) UIViewController *childViewControllerForHomeIndicatorAutoHidden API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 // Controls the application's preferred home indicator auto-hiding when this view controller is shown.
-- (BOOL)prefersHomeIndicatorAutoHidden API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+@property (nonatomic, readonly) BOOL prefersHomeIndicatorAutoHidden API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 // This should be called whenever the return values for the view controller's home indicator auto-hiding have changed.
 - (void)setNeedsUpdateOfHomeIndicatorAutoHidden API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
@@ -648,3 +649,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIViewController.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewControllerTransitionCoordinator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewControllerTransitionCoordinator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewControllerTransitionCoordinator.h	2018-04-25 17:12:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewControllerTransitionCoordinator.h	2018-05-31 01:41:21.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIViewControllerTransitionCoordinator.h>)
 //
 //  UIViewControllerTransitionCoordinator.h
 //  UIKit
@@ -13,8 +14,8 @@
 NS_ASSUME_NONNULL_BEGIN
 
 #if UIKIT_STRING_ENUMS
-typedef NSString * UITransitionContextViewControllerKey NS_EXTENSIBLE_STRING_ENUM;
-typedef NSString * UITransitionContextViewKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * UITransitionContextViewControllerKey NS_TYPED_ENUM;
+typedef NSString * UITransitionContextViewKey NS_TYPED_ENUM;
 #else
 typedef NSString * UITransitionContextViewControllerKey;
 typedef NSString * UITransitionContextViewKey;
@@ -176,3 +177,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIViewControllerTransitionCoordinator.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewControllerTransitioning.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewControllerTransitioning.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewControllerTransitioning.h	2018-04-25 17:12:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewControllerTransitioning.h	2018-05-30 21:11:09.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIViewControllerTransitioning.h>)
 //
 //  UIViewControllerTransitioning.h
 //  UIKit
@@ -270,3 +271,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIViewControllerTransitioning.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewPropertyAnimator.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewPropertyAnimator.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewPropertyAnimator.h	2018-05-11 18:44:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewPropertyAnimator.h	2018-05-31 01:41:21.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIViewPropertyAnimator.h>)
 //
 //  UIViewPropertyAnimator.h
 //  UIKit
@@ -90,3 +91,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIViewPropertyAnimator.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffect.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffect.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffect.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffect.h	2018-05-31 01:40:45.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIVisualEffect.h>)
 //
 //  UIVisualEffect.h
 //  UIKit
@@ -14,3 +15,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIVisualEffect.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffectView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffectView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffectView.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffectView.h	2018-05-31 01:40:45.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIVisualEffectView.h>)
 //
 //  UIVisualEffectView.h
 //  UIKit
@@ -35,3 +36,7 @@
 
 NS_ASSUME_NONNULL_END
 
+
+#else
+#import <UIKitCore/UIVisualEffectView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWebView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWebView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWebView.h	2018-05-11 18:44:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWebView.h	2018-05-31 01:40:45.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIWebView.h>)
 //
 //  UIWebView.h
 //  UIKit
@@ -9,6 +10,7 @@
 #import <UIKit/UIKitDefines.h>
 #import <UIKit/UIDataDetectors.h>
 #import <UIKit/UIScrollView.h>
+#import <Availability.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -37,7 +39,7 @@
 @class UIWebViewInternal;
 @protocol UIWebViewDelegate;
 
-NS_CLASS_AVAILABLE_IOS(2_0) __TVOS_PROHIBITED @interface UIWebView : UIView <NSCoding, UIScrollViewDelegate> 
+UIKIT_EXTERN API_DEPRECATED("No longer supported; please adopt WKWebView.", ios(2.0, 12.0)) API_PROHIBITED(tvos, macos) @interface UIWebView : UIView <NSCoding, UIScrollViewDelegate>
 
 @property (nullable, nonatomic, assign) id <UIWebViewDelegate> delegate;
 
@@ -89,11 +91,15 @@
 __TVOS_PROHIBITED @protocol UIWebViewDelegate <NSObject>
 
 @optional
-- (BOOL)webView:(UIWebView *)webView shouldStartLoadWithRequest:(NSURLRequest *)request navigationType:(UIWebViewNavigationType)navigationType;
-- (void)webViewDidStartLoad:(UIWebView *)webView;
-- (void)webViewDidFinishLoad:(UIWebView *)webView;
-- (void)webView:(UIWebView *)webView didFailLoadWithError:(NSError *)error;
+- (BOOL)webView:(UIWebView *)webView shouldStartLoadWithRequest:(NSURLRequest *)request navigationType:(UIWebViewNavigationType)navigationType API_DEPRECATED("No longer supported.", ios(2.0, 12.0));
+- (void)webViewDidStartLoad:(UIWebView *)webView API_DEPRECATED("No longer supported.", ios(2.0, 12.0));
+- (void)webViewDidFinishLoad:(UIWebView *)webView API_DEPRECATED("No longer supported.", ios(2.0, 12.0));
+- (void)webView:(UIWebView *)webView didFailLoadWithError:(NSError *)error API_DEPRECATED("No longer supported.", ios(2.0, 12.0));
 
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIWebView.h>
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWindow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWindow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWindow.h	2018-05-11 18:43:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWindow.h	2018-05-30 21:11:09.000000000 -0700
@@ -1,3 +1,4 @@
+#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<UIKitCore/UIWindow.h>)
 //
 //  UIWindow.h
 //  UIKit
@@ -13,7 +14,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef CGFloat UIWindowLevel;
+typedef CGFloat UIWindowLevel NS_TYPED_EXTENSIBLE_ENUM;
 
 @class UIEvent, UIScreen, NSUndoManager, UIViewController;
 
@@ -75,3 +76,7 @@
 UIKIT_EXTERN NSString *const UIKeyboardBoundsUserInfoKey        NS_DEPRECATED_IOS(2_0, 3_2) __TVOS_PROHIBITED;
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIWindow.h>
+#endif

```