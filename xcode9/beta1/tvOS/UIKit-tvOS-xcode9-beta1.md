#UIKit.framework
##Vincent

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h	2016-09-23 21:43:02.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSAttributedString.h	2017-05-30 01:57:43.000000000 -0400
@@ -2,42 +2,45 @@
 //  NSAttributedString.h
 //  UIKit
 //
-//  Copyright (c) 2011-2015, Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2017, Apple Inc. All rights reserved.
 //
 
 #import <Foundation/NSAttributedString.h>
+#import <Foundation/NSItemProvider.h>
 #import <UIKit/UIKitDefines.h>
+
+@class NSAttributedString;
 @class NSFileWrapper;
 @class NSURL;
 
 NS_ASSUME_NONNULL_BEGIN
 /************************ Attributes ************************/
 
-// Predefined character attributes for text. If the key is not in the dictionary, then use the default values as described below.
-UIKIT_EXTERN NSString * const NSFontAttributeName NS_AVAILABLE(10_0, 6_0);                // UIFont, default Helvetica(Neue) 12
-UIKIT_EXTERN NSString * const NSParagraphStyleAttributeName NS_AVAILABLE(10_0, 6_0);      // NSParagraphStyle, default defaultParagraphStyle
-UIKIT_EXTERN NSString * const NSForegroundColorAttributeName NS_AVAILABLE(10_0, 6_0);     // UIColor, default blackColor
-UIKIT_EXTERN NSString * const NSBackgroundColorAttributeName NS_AVAILABLE(10_0, 6_0);     // UIColor, default nil: no background
-UIKIT_EXTERN NSString * const NSLigatureAttributeName NS_AVAILABLE(10_0, 6_0);            // NSNumber containing integer, default 1: default ligatures, 0: no ligatures
-UIKIT_EXTERN NSString * const NSKernAttributeName NS_AVAILABLE(10_0, 6_0);                // NSNumber containing floating point value, in points; amount to modify default kerning. 0 means kerning is disabled.
-UIKIT_EXTERN NSString * const NSStrikethroughStyleAttributeName NS_AVAILABLE(10_0, 6_0);  // NSNumber containing integer, default 0: no strikethrough
-UIKIT_EXTERN NSString * const NSUnderlineStyleAttributeName NS_AVAILABLE(10_0, 6_0);      // NSNumber containing integer, default 0: no underline
-UIKIT_EXTERN NSString * const NSStrokeColorAttributeName NS_AVAILABLE(10_0, 6_0);         // UIColor, default nil: same as foreground color
-UIKIT_EXTERN NSString * const NSStrokeWidthAttributeName NS_AVAILABLE(10_0, 6_0);         // NSNumber containing floating point value, in percent of font point size, default 0: no stroke; positive for stroke alone, negative for stroke and fill (a typical value for outlined text would be 3.0)
-UIKIT_EXTERN NSString * const NSShadowAttributeName NS_AVAILABLE(10_0, 6_0);              // NSShadow, default nil: no shadow
-UIKIT_EXTERN NSString *const NSTextEffectAttributeName NS_AVAILABLE(10_10, 7_0);          // NSString, default nil: no text effect
-
-UIKIT_EXTERN NSString * const NSAttachmentAttributeName NS_AVAILABLE(10_0, 7_0);          // NSTextAttachment, default nil
-UIKIT_EXTERN NSString * const NSLinkAttributeName NS_AVAILABLE(10_0, 7_0);                // NSURL (preferred) or NSString
-UIKIT_EXTERN NSString * const NSBaselineOffsetAttributeName NS_AVAILABLE(10_0, 7_0);      // NSNumber containing floating point value, in points; offset from baseline, default 0
-UIKIT_EXTERN NSString * const NSUnderlineColorAttributeName NS_AVAILABLE(10_0, 7_0);      // UIColor, default nil: same as foreground color
-UIKIT_EXTERN NSString * const NSStrikethroughColorAttributeName NS_AVAILABLE(10_0, 7_0);  // UIColor, default nil: same as foreground color
-UIKIT_EXTERN NSString * const NSObliquenessAttributeName NS_AVAILABLE(10_0, 7_0);         // NSNumber containing floating point value; skew to be applied to glyphs, default 0: no skew
-UIKIT_EXTERN NSString * const NSExpansionAttributeName NS_AVAILABLE(10_0, 7_0);           // NSNumber containing floating point value; log of expansion factor to be applied to glyphs, default 0: no expansion
+// Predefined character attributes for text. If the key is not present in the dictionary, it indicates the default value described below.
+UIKIT_EXTERN NSAttributedStringKey const NSFontAttributeName NS_AVAILABLE(10_0, 6_0);                // UIFont, default Helvetica(Neue) 12
+UIKIT_EXTERN NSAttributedStringKey const NSParagraphStyleAttributeName NS_AVAILABLE(10_0, 6_0);      // NSParagraphStyle, default defaultParagraphStyle
+UIKIT_EXTERN NSAttributedStringKey const NSForegroundColorAttributeName NS_AVAILABLE(10_0, 6_0);     // UIColor, default blackColor
+UIKIT_EXTERN NSAttributedStringKey const NSBackgroundColorAttributeName NS_AVAILABLE(10_0, 6_0);     // UIColor, default nil: no background
+UIKIT_EXTERN NSAttributedStringKey const NSLigatureAttributeName NS_AVAILABLE(10_0, 6_0);            // NSNumber containing integer, default 1: default ligatures, 0: no ligatures
+UIKIT_EXTERN NSAttributedStringKey const NSKernAttributeName NS_AVAILABLE(10_0, 6_0);                // NSNumber containing floating point value, in points; amount to modify default kerning. 0 means kerning is disabled.
+UIKIT_EXTERN NSAttributedStringKey const NSStrikethroughStyleAttributeName NS_AVAILABLE(10_0, 6_0);  // NSNumber containing integer, default 0: no strikethrough
+UIKIT_EXTERN NSAttributedStringKey const NSUnderlineStyleAttributeName NS_AVAILABLE(10_0, 6_0);      // NSNumber containing integer, default 0: no underline
+UIKIT_EXTERN NSAttributedStringKey const NSStrokeColorAttributeName NS_AVAILABLE(10_0, 6_0);         // UIColor, default nil: same as foreground color
+UIKIT_EXTERN NSAttributedStringKey const NSStrokeWidthAttributeName NS_AVAILABLE(10_0, 6_0);         // NSNumber containing floating point value, in percent of font point size, default 0: no stroke; positive for stroke alone, negative for stroke and fill (a typical value for outlined text would be 3.0)
+UIKIT_EXTERN NSAttributedStringKey const NSShadowAttributeName NS_AVAILABLE(10_0, 6_0);              // NSShadow, default nil: no shadow
+UIKIT_EXTERN NSAttributedStringKey const NSTextEffectAttributeName NS_AVAILABLE(10_10, 7_0);          // NSString, default nil: no text effect
+
+UIKIT_EXTERN NSAttributedStringKey const NSAttachmentAttributeName NS_AVAILABLE(10_0, 7_0);          // NSTextAttachment, default nil
+UIKIT_EXTERN NSAttributedStringKey const NSLinkAttributeName NS_AVAILABLE(10_0, 7_0);                // NSURL (preferred) or NSString
+UIKIT_EXTERN NSAttributedStringKey const NSBaselineOffsetAttributeName NS_AVAILABLE(10_0, 7_0);      // NSNumber containing floating point value, in points; offset from baseline, default 0
+UIKIT_EXTERN NSAttributedStringKey const NSUnderlineColorAttributeName NS_AVAILABLE(10_0, 7_0);      // UIColor, default nil: same as foreground color
+UIKIT_EXTERN NSAttributedStringKey const NSStrikethroughColorAttributeName NS_AVAILABLE(10_0, 7_0);  // UIColor, default nil: same as foreground color
+UIKIT_EXTERN NSAttributedStringKey const NSObliquenessAttributeName NS_AVAILABLE(10_0, 7_0);         // NSNumber containing floating point value; skew to be applied to glyphs, default 0: no skew
+UIKIT_EXTERN NSAttributedStringKey const NSExpansionAttributeName NS_AVAILABLE(10_0, 7_0);           // NSNumber containing floating point value; log of expansion factor to be applied to glyphs, default 0: no expansion
 
-UIKIT_EXTERN NSString * const NSWritingDirectionAttributeName NS_AVAILABLE(10_6, 7_0);    // NSArray of NSNumbers representing the nested levels of writing direction overrides as defined by Unicode LRE, RLE, LRO, and RLO characters.  The control characters can be obtained by masking NSWritingDirection and NSWritingDirectionFormatType values.  LRE: NSWritingDirectionLeftToRight|NSWritingDirectionEmbedding, RLE: NSWritingDirectionRightToLeft|NSWritingDirectionEmbedding, LRO: NSWritingDirectionLeftToRight|NSWritingDirectionOverride, RLO: NSWritingDirectionRightToLeft|NSWritingDirectionOverride,
+UIKIT_EXTERN NSAttributedStringKey const NSWritingDirectionAttributeName NS_AVAILABLE(10_6, 7_0);    // NSArray of NSNumbers representing the nested levels of writing direction overrides as defined by Unicode LRE, RLE, LRO, and RLO characters.  The control characters can be obtained by masking NSWritingDirection and NSWritingDirectionFormatType values.  LRE: NSWritingDirectionLeftToRight|NSWritingDirectionEmbedding, RLE: NSWritingDirectionRightToLeft|NSWritingDirectionEmbedding, LRO: NSWritingDirectionLeftToRight|NSWritingDirectionOverride, RLO: NSWritingDirectionRightToLeft|NSWritingDirectionOverride,
 
-UIKIT_EXTERN NSString * const NSVerticalGlyphFormAttributeName NS_AVAILABLE(10_7, 6_0);   // An NSNumber containing an integer value.  0 means horizontal text.  1 indicates vertical text.  If not specified, it could follow higher-level vertical orientation settings.  Currently on iOS, it's always horizontal.  The behavior for any other value is undefined.
+UIKIT_EXTERN NSAttributedStringKey const NSVerticalGlyphFormAttributeName NS_AVAILABLE(10_7, 6_0);   // An NSNumber containing an integer value.  0 means horizontal text.  1 indicates vertical text.  If not specified, it could follow higher-level vertical orientation settings.  Currently on iOS, it's always horizontal.  The behavior for any other value is undefined.
 
 
 
@@ -65,7 +68,8 @@
 } NS_ENUM_AVAILABLE(10_11, 9_0);
 
 // NSTextEffectAttributeName values
-UIKIT_EXTERN NSString *const NSTextEffectLetterpressStyle NS_AVAILABLE(10_10, 7_0);
+typedef NSString * NSTextEffectStyle NS_STRING_ENUM;
+UIKIT_EXTERN NSTextEffectStyle const NSTextEffectLetterpressStyle NS_AVAILABLE(10_10, 7_0);
 
 
 /************************ Attribute fixing ************************/
@@ -79,64 +83,76 @@
 
 /************************ Document formats ************************/
 
+typedef NSString * NSAttributedStringDocumentType NS_EXTENSIBLE_STRING_ENUM;
+
 // Supported document types for the NSDocumentTypeDocumentAttribute key in the document attributes dictionary.
-UIKIT_EXTERN NSString * const NSPlainTextDocumentType NS_AVAILABLE(10_0, 7_0);
-UIKIT_EXTERN NSString * const NSRTFTextDocumentType NS_AVAILABLE(10_0, 7_0);
-UIKIT_EXTERN NSString * const NSRTFDTextDocumentType NS_AVAILABLE(10_0, 7_0);
-UIKIT_EXTERN NSString * const NSHTMLTextDocumentType NS_AVAILABLE(10_0, 7_0);
+UIKIT_EXTERN NSAttributedStringDocumentType const NSPlainTextDocumentType NS_AVAILABLE(10_0, 7_0);
+UIKIT_EXTERN NSAttributedStringDocumentType const NSRTFTextDocumentType  NS_AVAILABLE(10_0, 7_0);
+UIKIT_EXTERN NSAttributedStringDocumentType const NSRTFDTextDocumentType NS_AVAILABLE(10_0, 7_0);
+UIKIT_EXTERN NSAttributedStringDocumentType const NSHTMLTextDocumentType  NS_AVAILABLE(10_0, 7_0);
+
+typedef NSString * NSTextLayoutSectionKey NS_STRING_ENUM;
 
 // Keys for NSLayoutOrientationSectionsAttribute.
-UIKIT_EXTERN NSString * const NSTextLayoutSectionOrientation NS_AVAILABLE(10_7, 7_0); // NSNumber containing NSTextLayoutOrientation value. default: NSTextLayoutOrientationHorizontal
-UIKIT_EXTERN NSString * const NSTextLayoutSectionRange NS_AVAILABLE(10_7, 7_0); // NSValue containing NSRange representing a character range. default: a range covering the whole document
+UIKIT_EXTERN NSTextLayoutSectionKey const NSTextLayoutSectionOrientation NS_AVAILABLE(10_7, 7_0); // NSNumber containing NSTextLayoutOrientation value. default: NSTextLayoutOrientationHorizontal
+UIKIT_EXTERN NSTextLayoutSectionKey const NSTextLayoutSectionRange NS_AVAILABLE(10_7, 7_0); // NSValue containing NSRange representing a character range. default: a range covering the whole document
 
+typedef NSString * NSAttributedStringDocumentAttributeKey NS_EXTENSIBLE_STRING_ENUM;
 
 // Keys for options and document attributes dictionaries.  They are in and out document properties used by both read/write methods.
 
-UIKIT_EXTERN NSString * const NSDocumentTypeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"DocumentType", one of the document types declared above.  For reader methods, this key in options can specify the document type for interpreting the contents.  Upon return, the document attributes can contain this key for indicating the actual format used to read the contents.  For write methods, this key specifies the format for generating the data.
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSDocumentTypeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"DocumentType", one of the document types declared above.  For reader methods, this key in options can specify the document type for interpreting the contents.  Upon return, the document attributes can contain this key for indicating the actual format used to read the contents.  For write methods, this key specifies the format for generating the data.
 
 
 // NSPlainTextDocumentType document attributes
-UIKIT_EXTERN NSString * const NSCharacterEncodingDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"CharacterEncoding", NSNumber containing integer specifying NSStringEncoding for the file; default for plain text is the default encoding.  This key in options can specify the string encoding for reading the data.  Upon return, the document attributes can contain the actual encoding used.  For writing methods, this value is used for generating the plain text data.
-UIKIT_EXTERN NSString * const NSDefaultAttributesDocumentAttribute NS_AVAILABLE(10_11, 7_0);  // @"DefaultAttributes", NSDictionary containing attributes to be applied to plain files.  Used by reader methods.  This key in options can specify the default attributes applied to the entire document contents.  The document attributes can contain this key indicating the actual attributes used.
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSCharacterEncodingDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"CharacterEncoding", NSNumber containing integer specifying NSStringEncoding for the file; default for plain text is the default encoding.  This key in options can specify the string encoding for reading the data.  Upon return, the document attributes can contain the actual encoding used.  For writing methods, this value is used for generating the plain text data.
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSDefaultAttributesDocumentAttribute NS_AVAILABLE(10_11, 7_0);  // @"DefaultAttributes", NSDictionary containing attributes to be applied to plain files.  Used by reader methods.  This key in options can specify the default attributes applied to the entire document contents.  The document attributes can contain this key indicating the actual attributes used.
 
 
 // NSRTFTextDocumentType and NSRTFDTextDocumentType document attributes
 // Document dimension
 // They are document attributes used by read/write methods.
-UIKIT_EXTERN NSString * const NSPaperSizeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"PaperSize", NSValue containing CGSize (in points)
-UIKIT_EXTERN NSString * const NSPaperMarginDocumentAttribute NS_AVAILABLE_IOS(7_0);  // @"PaperMargin", NSValue containing UIEdgeInsets
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSPaperSizeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"PaperSize", NSValue containing CGSize (in points)
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSPaperMarginDocumentAttribute NS_AVAILABLE_IOS(7_0);  // @"PaperMargin", NSValue containing UIEdgeInsets
 
-UIKIT_EXTERN NSString * const NSViewSizeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewSize", NSValue containing CGSize (in points)
-UIKIT_EXTERN NSString * const NSViewZoomDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewZoom", NSNumber containing floating point value (100 == 100% zoom)
-UIKIT_EXTERN NSString * const NSViewModeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewMode", NSNumber containing integer; 0 = normal; 1 = page layout
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSViewSizeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewSize", NSValue containing CGSize (in points)
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSViewZoomDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewZoom", NSNumber containing floating point value (100 == 100% zoom)
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSViewModeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewMode", NSNumber containing integer; 0 = normal; 1 = page layout
 
 // Document settings
 // They are document attributes used by read/write methods.
-UIKIT_EXTERN NSString * const NSReadOnlyDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ReadOnly", NSNumber containing integer; if missing, or 0 or negative, not readonly; 1 or more, readonly. Note that this has nothing to do with the file system protection on the file, but instead, on how the file should be displayed to the user
-UIKIT_EXTERN NSString * const NSBackgroundColorDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"BackgroundColor", UIColor, representing the document-wide page background color
-UIKIT_EXTERN NSString * const NSHyphenationFactorDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"HyphenationFactor", NSNumber containing floating point value (0=off, 1=full hyphenation)
-UIKIT_EXTERN NSString * const NSDefaultTabIntervalDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"DefaultTabInterval", NSNumber containing floating point value, representing the document-wide default tab stop interval, in points
-UIKIT_EXTERN NSString * const NSTextLayoutSectionsAttribute NS_AVAILABLE(10_7, 7_0);  // NSArray of dictionaries.  Each dictionary describing a layout orientation section.  The dictionary can have two attributes: NSTextLayoutSectionOrientation and NSTextLayoutSectionRange.  When there is a gap between sections, it's assumed to have NSTextLayoutOrientationHorizontal.
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSReadOnlyDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ReadOnly", NSNumber containing integer; if missing, or 0 or negative, not readonly; 1 or more, readonly. Note that this has nothing to do with the file system protection on the file, but instead, on how the file should be displayed to the user
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSBackgroundColorDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"BackgroundColor", UIColor, representing the document-wide page background color
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSHyphenationFactorDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"HyphenationFactor", NSNumber containing floating point value (0=off, 1=full hyphenation)
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSDefaultTabIntervalDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"DefaultTabInterval", NSNumber containing floating point value, representing the document-wide default tab stop interval, in points
+UIKIT_EXTERN NSAttributedStringDocumentAttributeKey const NSTextLayoutSectionsAttribute NS_AVAILABLE(10_7, 7_0);  // NSArray of dictionaries.  Each dictionary describing a layout orientation section.  The dictionary can have two attributes: NSTextLayoutSectionOrientation and NSTextLayoutSectionRange.  When there is a gap between sections, it's assumed to have NSTextLayoutOrientationHorizontal.
+
+
+typedef NSString * NSAttributedStringDocumentReadingOptionKey NS_EXTENSIBLE_STRING_ENUM;
+
+UIKIT_EXTERN NSAttributedStringDocumentReadingOptionKey const NSDocumentTypeDocumentOption;  // @"DocumentType", NSString indicating a document type to be forced when loading the document, specified as one of the NSDocumentTypeDocumentAttribute constants listed above
+UIKIT_EXTERN NSAttributedStringDocumentReadingOptionKey const NSDefaultAttributesDocumentOption;  // @"DefaultAttributes", for plain text only; NSDictionary containing attributes to be applied to plain files
+UIKIT_EXTERN NSAttributedStringDocumentReadingOptionKey const NSCharacterEncodingDocumentOption;  // @"CharacterEncoding", for plain text and HTML; NSNumber containing integer specifying NSStringEncoding to be used to interpret the file
 
 
 
 @interface NSAttributedString (NSAttributedStringDocumentFormats)
 // Methods initializing the receiver contents with an external document data.  options specify document attributes for interpreting the document contents.  NSDocumentTypeDocumentAttribute, NSCharacterEncodingDocumentAttribute, and NSDefaultAttributesDocumentAttribute are supported options key.  When they are not specified, these methods will examine the data and do their best to detect the appropriate attributes.  If dict is non-NULL, it will return a dictionary with various document-wide attributes accessible via NS...DocumentAttribute keys.
-- (nullable instancetype)initWithURL:(NSURL *)url options:(NSDictionary<NSString *, id> *)options documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict error:(NSError **)error NS_AVAILABLE(10_4, 9_0);
-- (nullable instancetype)initWithData:(NSData *)data options:(NSDictionary<NSString *, id> *)options documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict error:(NSError **)error NS_AVAILABLE(10_0, 7_0);
+- (nullable instancetype)initWithURL:(NSURL *)url options:(NSDictionary<NSAttributedStringDocumentReadingOptionKey, id> *)options documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict error:(NSError **)error NS_AVAILABLE(10_4, 9_0);
+- (nullable instancetype)initWithData:(NSData *)data options:(NSDictionary<NSAttributedStringDocumentReadingOptionKey, id> *)options documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict error:(NSError **)error NS_AVAILABLE(10_0, 7_0);
 
 // Generates an NSData object for the receiver contents in range.  It requires a document attributes dict specifying at least the NSDocumentTypeDocumentAttribute to determine the format to be written.
-- (nullable NSData *)dataFromRange:(NSRange)range documentAttributes:(NSDictionary<NSString *, id> *)dict error:(NSError **)error NS_AVAILABLE(10_0, 7_0);
+- (nullable NSData *)dataFromRange:(NSRange)range documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> *)dict error:(NSError **)error NS_AVAILABLE(10_0, 7_0);
 
 // Returns an NSFileWrapper object for the receiver contents in range.  It requires a document attributes dict specifying at least the NSDocumentTypeDocumentAttribute to determine the format to be written.  The method returns a directory file wrapper for those document types represented by a file package such as NSRTFDTextDocumentType; otherwise, it returns a regular-file file wrapper.
-- (nullable NSFileWrapper *)fileWrapperFromRange:(NSRange)range documentAttributes:(NSDictionary<NSString *, id> *)dict error:(NSError **)error NS_AVAILABLE(10_0, 7_0);
+- (nullable NSFileWrapper *)fileWrapperFromRange:(NSRange)range documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> *)dict error:(NSError **)error NS_AVAILABLE(10_0, 7_0);
 
 @end
 
 @interface NSMutableAttributedString (NSMutableAttributedStringDocumentFormats)
 // Methods replacing the receiver contents with an external document data.  options specify document attributes for interpreting the document contents.  NSDocumentTypeDocumentAttribute, NSCharacterEncodingDocumentAttribute, and NSDefaultAttributesDocumentAttribute are supported options key.  When they are not specified, these methods will examine the data and do their best to detect the appropriate attributes.  If dict is non-NULL, it will return a dictionary with various document-wide attributes accessible via NS...DocumentAttribute keys.
-- (BOOL)readFromURL:(NSURL *)url options:(NSDictionary<NSString *, id> *)opts documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict error:(NSError **)error  NS_AVAILABLE(10_11, 9_0);
-- (BOOL)readFromData:(NSData *)data options:(NSDictionary<NSString *, id> *)opts documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict error:(NSError **)error NS_AVAILABLE(10_0, 7_0);
+- (BOOL)readFromURL:(NSURL *)url options:(NSDictionary<NSAttributedStringDocumentReadingOptionKey, id> *)opts documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict error:(NSError **)error  API_AVAILABLE(macosx(10.5), ios(9.0), watchos(2.0), tvos(9.0));
+- (BOOL)readFromData:(NSData *)data options:(NSDictionary<NSAttributedStringDocumentReadingOptionKey, id> *)opts documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict error:(NSError **)error NS_AVAILABLE(10_0, 7_0);
 @end
 
 
@@ -146,6 +162,11 @@
 - (BOOL)containsAttachmentsInRange:(NSRange)range NS_AVAILABLE(10_11, 9_0);
 @end
 
+
+@interface NSAttributedString (UINSItemProvider) <NSItemProviderReading, NSItemProviderWriting>
+
+@end
+
 /************************ Deprecated ************************/
 
 typedef NS_ENUM(NSInteger, NSTextWritingDirection) {
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSFileProviderExtension.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSFileProviderExtension.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSFileProviderExtension.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSFileProviderExtension.h	2017-05-27 22:37:29.000000000 -0400
@@ -7,54 +7,10 @@
 
 #import <Foundation/Foundation.h>
 
-NS_ASSUME_NONNULL_BEGIN
+#if __has_include(<FileProvider/NSFileProviderExtension.h>)
 
-NS_CLASS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED @interface NSFileProviderExtension : NSObject
-// You don't want to override these
+// NSFileProviderExtension has moved to its own framework.
+// Please modify your project to link against and include FileProvider.framework instead of UIKit.
+#import <FileProvider/NSFileProviderExtension.h>
 
-// metadata contains NSURLNameKey, NSURLFileSizeKey, NSURLIsPackageKey
-+ (BOOL)writePlaceholderAtURL:(NSURL *)placeholderURL withMetadata:(NSDictionary *)metadata error:(NSError **)error;
-+ (NSURL *)placeholderURLForURL:(NSURL *)url;
-
-// An identifier unique to this provider.
-// When modifying the files stored in the directory returned by documentStorageURL, you should pass this identifier
-// to your file coordinator's setPurposeIdentifier: method.
-// By default, this returns the bundle identifier of the application containing your extension. You need to make sure to use the same identifier in your containing app.
-#if UIKIT_DEFINE_AS_PROPERTIES
-@property(nonatomic, readonly) NSString *providerIdentifier;
-#else
-- (NSString *)providerIdentifier;
-#endif
-
-// The root URL for provided documents. This URL must be writable from your app extension, and must only be used for the extension's files or their placeholders.
-#if UIKIT_DEFINE_AS_PROPERTIES
-@property(nonatomic, readonly) NSURL *documentStorageURL;
-#else
-- (NSURL *)documentStorageURL;
 #endif
-
-// You may want to override these.
-
-// Should return the URL corresponding to a specific identifier. Fail if it's not a subpath of documentStorageURL.
-// This is a static mapping; each identifier must always return a path corresponding to the same file.
-// By default, this returns the path relative to the path returned by documentStorageURL.
-- (nullable NSURL *)URLForItemWithPersistentIdentifier:(NSString *)identifier;
-- (nullable NSString *)persistentIdentifierForItemAtURL:(NSURL *)url;
-
-// These need to be overridden. None of them should call super.
-
-// Should call + writePlaceholderAtURL: with the placeholder URL, then call the completion handler with that URL.
-- (void)providePlaceholderAtURL:(NSURL *)url completionHandler:(void (^)(NSError * __nullable error))completionHandler;
-
-// Should ensure that the actual file is in the position returned by URLForItemWithIdentifier:, then call the completion handler
-- (void)startProvidingItemAtURL:(NSURL *)url completionHandler:(void (^)(NSError * __nullable error))completionHandler;
-
-// Called at some point after the file has changed; the provider may then trigger an upload
-- (void)itemChangedAtURL:(NSURL *)url;
-
-// Called after the last claim to the file has been released. At this point, it is safe for the file provider to remove the content file.
-// Care should be taken that the corresponding placeholder file stays behind after the content file has been deleted.
-- (void)stopProvidingItemAtURL:(NSURL *)url;
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSIndexPath+UIKitAdditions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSIndexPath+UIKitAdditions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSIndexPath+UIKitAdditions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSIndexPath+UIKitAdditions.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  NSIndexPath+UIKitAdditions.h
+//  UIKit
+//
+//  Copyright (c) 2005-2016 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// This category provides convenience methods to make it easier to use an NSIndexPath to represent a section and row/item, for use with UITableView and UICollectionView.
+@interface NSIndexPath (UIKitAdditions)
+
++ (instancetype)indexPathForRow:(NSInteger)row inSection:(NSInteger)section;
++ (instancetype)indexPathForItem:(NSInteger)item inSection:(NSInteger)section NS_AVAILABLE_IOS(6_0);
+
+// Returns the index at position 0.
+@property (nonatomic, readonly) NSInteger section;
+
+// Returns the index at position 1.
+@property (nonatomic, readonly) NSInteger row;
+// Returns the index at position 1 if it exists, otherwise returns NSNotFound.
+@property (nonatomic, readonly) NSInteger item NS_AVAILABLE_IOS(6_0);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,19 @@
+//
+//  NSItemProvider+UIKitAdditions.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface NSItemProvider (UIKitAdditions)
+
+@property (nonatomic, copy, nullable) NSData *teamData API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h	2017-05-27 22:37:30.000000000 -0400
@@ -3,10 +3,12 @@
 */
 
 #import <Foundation/Foundation.h>
-#import <UIKit/NSLayoutConstraint.h>
+#import <CoreGraphics/CoreGraphics.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class NSLayoutConstraint;
+
 /* An NSLayoutAnchor represents an edge or dimension of a layout item.  Its concrete 
  subclasses allow concise creation of constraints.  
     Instead of invoking 
@@ -39,18 +41,48 @@
 
 /* Axis-specific subclasses for location anchors: top/bottom, leading/trailing, baseline, etc.
  */
-@class NSLayoutXAxisAnchor, NSLayoutYAxisAnchor;
+@class NSLayoutXAxisAnchor, NSLayoutYAxisAnchor, NSLayoutDimension;
 NS_CLASS_AVAILABLE_IOS(9_0)
 @interface NSLayoutXAxisAnchor : NSLayoutAnchor<NSLayoutXAxisAnchor *>
+// A composite anchor for creating constraints relating horizontal distances between locations.
+- (NSLayoutDimension *)anchorWithOffsetToAnchor:(NSLayoutXAxisAnchor *)otherAnchor API_AVAILABLE(ios(10.0),tvos(10.0));
+
+@end
+
+@interface NSLayoutXAxisAnchor (UIViewDynamicSystemSpacingSupport)
+/* Constraints of the form,
+        receiver [= | ≥ | ≤] 'anchor' + 'multiplier' * system space, 
+ where the value of the system space is determined from information available from the anchors.
+    The constraint affects how far the receiver will be positioned trailing 'anchor', per the effective user interface layout direction.
+ */
+- (NSLayoutConstraint *)constraintEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier API_AVAILABLE(ios(11.0),tvos(11.0));
+- (NSLayoutConstraint *)constraintGreaterThanOrEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier API_AVAILABLE(ios(11.0),tvos(11.0));
+- (NSLayoutConstraint *)constraintLessThanOrEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier API_AVAILABLE(ios(11.0),tvos(11.0));
+
 @end
 NS_CLASS_AVAILABLE_IOS(9_0)
 @interface NSLayoutYAxisAnchor : NSLayoutAnchor<NSLayoutYAxisAnchor *>
+// A composite anchor for creating constraints relating vertical distances between locations.
+- (NSLayoutDimension *)anchorWithOffsetToAnchor:(NSLayoutYAxisAnchor *)otherAnchor API_AVAILABLE(ios(10.0),tvos(10.0));
+
+@end
+
+@interface NSLayoutYAxisAnchor (UIViewDynamicSystemSpacingSupport)
+/* Constraints of the form,
+        receiver [= | ≥ | ≤] 'anchor' + 'multiplier' * system space, 
+ where the value of the system space is determined from information available from the anchors.
+    The constraint affects how far the receiver will be positioned below 'anchor'. 
+    If either the receiver or 'anchor' is the firstBaselineAnchor or lastBaselineAnchor of a view with text content
+ then the spacing will depend on the fonts involved and will change when those do.
+ */
+- (NSLayoutConstraint *)constraintEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier API_AVAILABLE(ios(11.0),tvos(11.0));
+- (NSLayoutConstraint *)constraintGreaterThanOrEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier API_AVAILABLE(ios(11.0),tvos(11.0));
+- (NSLayoutConstraint *)constraintLessThanOrEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier API_AVAILABLE(ios(11.0),tvos(11.0));
 @end
 
 
 /* This layout anchor subclass is used for sizes (width & height).
  */
-@class NSLayoutDimension;
 NS_CLASS_AVAILABLE_IOS(9_0)
 @interface NSLayoutDimension : NSLayoutAnchor<NSLayoutDimension *>
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h	2016-08-12 01:05:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h	2017-05-30 01:57:27.000000000 -0400
@@ -69,9 +69,24 @@
     NSLayoutFormatDirectionRightToLeft = 2 << 16,  
     
     NSLayoutFormatDirectionMask = 0x3 << 16,  
+    
+    /* choose only one spacing format
+     */
+    NSLayoutFormatSpacingEdgeToEdge API_AVAILABLE(ios(11.0),tvos(11.0)) = 0 << 19, // default
+    
+    /* Valid only for vertical layouts. Between views with text content the value
+     will be used to determine the distance from the last baseline of the view above
+     to the first baseline of the view below. For views without text content the top
+     or bottom edge will be used in lieu of the baseline position.
+     The default spacing "]-[" will be determined from the line heights of the fonts
+     involved in views with text content, when present.
+     */
+    NSLayoutFormatSpacingBaselineToBaseline API_AVAILABLE(ios(11.0),tvos(11.0)) = 1 << 19,
+    
+    NSLayoutFormatSpacingMask API_AVAILABLE(ios(11.0),tvos(11.0)) = 0x1 << 19,
 };
 
-typedef float UILayoutPriority;
+typedef float UILayoutPriority NS_TYPED_EXTENSIBLE_ENUM;
 static const UILayoutPriority UILayoutPriorityRequired NS_AVAILABLE_IOS(6_0) = 1000; // A required constraint.  Do not exceed this.
 static const UILayoutPriority UILayoutPriorityDefaultHigh NS_AVAILABLE_IOS(6_0) = 750; // This is the priority level with which a button resists compressing its content.
 static const UILayoutPriority UILayoutPriorityDefaultLow NS_AVAILABLE_IOS(6_0) = 250; // This is the priority level at which a button hugs its contents horizontally.
@@ -111,7 +126,7 @@
  firstItem.firstAttribute {==,<=,>=} secondItem.secondAttribute * multiplier + constant
  Access to these properties is not recommended. Use the `firstAnchor` and `secondAnchor` properties instead.
  */
-@property (readonly, assign) id firstItem;
+@property (nullable, readonly, assign) id firstItem;
 @property (readonly) NSLayoutAttribute firstAttribute;
 @property (nullable, readonly, assign) id secondItem;
 @property (readonly) NSLayoutAttribute secondAttribute;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutManager.h	2016-08-12 01:05:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutManager.h	2017-05-27 22:37:38.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSLayoutManager.h
 //  UIKit
 //
-//  Copyright (c) 2011-2015, Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2017, Apple Inc. All rights reserved.
 //
 
 #import <Foundation/NSObject.h>
@@ -40,7 +40,7 @@
 
 @protocol NSTextLayoutOrientationProvider
 // A property describing the receiver's layout orientation.  This property defines the default value for the range of string laid out in the receiver in absence of explicit NSVerticalGlyphFormAttributeName attribute.  For example, when NSTextLayoutOrientationVertical, the default value for NSVerticalGlyphFormAttributeName is 1.  When rendering into the receiver, the Text System assumes the coordinate system is appropriately rotated.
-@property(readonly, NS_NONATOMIC_IOSONLY) NSTextLayoutOrientation layoutOrientation NS_AVAILABLE(10_7, 7_0);
+@property (readonly, NS_NONATOMIC_IOSONLY) NSTextLayoutOrientation layoutOrientation NS_AVAILABLE(10_7, 7_0);
 @end
 
 
@@ -58,14 +58,14 @@
 
 // Accessor for the NSTextStorage object owning the receiver.
 // Avoid assigning a text storage directly through this property.  Adding a layout manager to a text storage through -[NSTextStorage addLayoutManager:] will use the property for assigning the new text storage.
-@property(nullable, assign, NS_NONATOMIC_IOSONLY) NSTextStorage *textStorage;
+@property (nullable, assign, NS_NONATOMIC_IOSONLY) NSTextStorage *textStorage;
 
 
 
 /**************************** Text containers ****************************/
 
 // NSTextContainer objects owner by the receiver.
-@property(readonly, NS_NONATOMIC_IOSONLY) NSArray<NSTextContainer *> *textContainers;
+@property (readonly, NS_NONATOMIC_IOSONLY) NSArray<NSTextContainer *> *textContainers;
 
 // Add a container to the end of the array.  Must invalidate layout of all glyphs after the previous last container (i.e., glyphs that were not previously laid out because they would not fit anywhere).
 - (void)addTextContainer:(NSTextContainer *)container;
@@ -83,28 +83,28 @@
 
 /**************************** Delegate ****************************/
 
-@property(nullable, assign, NS_NONATOMIC_IOSONLY) id <NSLayoutManagerDelegate> delegate;
+@property (nullable, weak, NS_NONATOMIC_IOSONLY) id <NSLayoutManagerDelegate> delegate;
 
 
 /*********************** Global layout manager options ***********************/
 
 // If YES, then whitespace and other "invisible" characters will be shown with special glyphs or other drawing.  The default is NO.
-@property(NS_NONATOMIC_IOSONLY) BOOL showsInvisibleCharacters;
+@property (NS_NONATOMIC_IOSONLY) BOOL showsInvisibleCharacters;
 
 // If YES, then control characters will be rendered visibly (usually like "^M").  The default is NO.
-@property(NS_NONATOMIC_IOSONLY) BOOL showsControlCharacters;
+@property (NS_NONATOMIC_IOSONLY) BOOL showsControlCharacters;
 
 // 0.0 - 1.0.  Whenever (width of the real contents of the line) / (the line fragment width) is below this value, hyphenation will be attempted when laying out the line.  By default, the value is 0.0, meaning hyphenation is off.  A value of 1.0 causes hyphenation to be attempted always.  Note that hyphenation will slow down text layout and increase memory usage, so it should be used sparingly.  Maybe overridden on a per-paragraph basis by the NSParagraphStyle's hyphenationFactor.
-@property(NS_NONATOMIC_IOSONLY) CGFloat hyphenationFactor;
+@property (NS_NONATOMIC_IOSONLY) CGFloat hyphenationFactor;
 
 // By default, a layout manager will use leading as specified by the font.  However, this is not appropriate for most UI text, for which a fixed leading is usually specified by UI layout guidelines.  These methods allow the use of the font's leading to be turned off.
-@property(NS_NONATOMIC_IOSONLY) BOOL usesFontLeading;
+@property (NS_NONATOMIC_IOSONLY) BOOL usesFontLeading;
 
 // If YES, then the layout manager may perform glyph generation and layout for a given portion of the text, without having glyphs or layout for preceding portions.  The default is NO.  Turning this setting on will significantly alter which portions of the text will have glyph generation or layout performed when a given generation-causing method is invoked.  It also gives significant performance benefits, especially for large documents.
-@property(NS_NONATOMIC_IOSONLY) BOOL allowsNonContiguousLayout NS_AVAILABLE(10_5, 7_0);
+@property (NS_NONATOMIC_IOSONLY) BOOL allowsNonContiguousLayout NS_AVAILABLE(10_5, 7_0);
 
 // Even if non-contiguous layout is allowed, it may not always be used, and there may not always be layout holes.  This method returns YES if there might currently be non-contiguous portions of the text laid out.
-@property(readonly, NS_NONATOMIC_IOSONLY) BOOL hasNonContiguousLayout NS_AVAILABLE(10_5, 7_0);
+@property (readonly, NS_NONATOMIC_IOSONLY) BOOL hasNonContiguousLayout NS_AVAILABLE(10_5, 7_0);
 
 
 
@@ -144,12 +144,12 @@
 /************************ Get glyphs and glyph properties ************************/
 
 // Returns the total number of glyphs.  If non-contiguous layout is not enabled, this will force generation of glyphs for all characters.
-@property(readonly, NS_NONATOMIC_IOSONLY) NSUInteger numberOfGlyphs;
+@property (readonly, NS_NONATOMIC_IOSONLY) NSUInteger numberOfGlyphs;
 
 // If non-contiguous layout is not enabled, these will cause generation of all glyphs up to and including glyphIndex.  The first CGGlyphAtIndex variant returns kCGFontIndexInvalid if the requested index is out of the range (0, numberOfGlyphs), and optionally returns a flag indicating whether the requested index is in range.  The second CGGlyphAtIndex variant raises a NSRangeError if the requested index is out of range.
 - (CGGlyph)CGGlyphAtIndex:(NSUInteger)glyphIndex isValidIndex:(nullable BOOL *)isValidIndex NS_AVAILABLE(10_11,7_0);
 - (CGGlyph)CGGlyphAtIndex:(NSUInteger)glyphIndex NS_AVAILABLE(10_11,7_0);
-- (BOOL)isValidGlyphIndex:(NSUInteger)glyphIndex NS_AVAILABLE(10_11,7_0);
+- (BOOL)isValidGlyphIndex:(NSUInteger)glyphIndex API_AVAILABLE(macosx(10.0), ios(7.0), watchos(2.0), tvos(9.0));
 
 // If non-contiguous layout is not enabled, this will cause generation of all glyphs up to and including glyphIndex.  It will return the glyph property associated with the glyph at the specified index.
 - (NSGlyphProperty)propertyForGlyphAtIndex:(NSUInteger)glyphIndex NS_AVAILABLE(10_5, 7_0);
@@ -192,14 +192,8 @@
 
 // Returns (by reference for the "get" method) the character index or glyph index or both of the first unlaid character/glyph in the layout manager at this time.
 - (void)getFirstUnlaidCharacterIndex:(nullable NSUInteger *)charIndex glyphIndex:(nullable NSUInteger *)glyphIndex;
-
-#if UIKIT_DEFINE_AS_PROPERTIES
-@property(nonatomic, readonly) NSUInteger firstUnlaidCharacterIndex;
-@property(nonatomic, readonly) NSUInteger firstUnlaidGlyphIndex;
-#else
 - (NSUInteger)firstUnlaidCharacterIndex;
 - (NSUInteger)firstUnlaidGlyphIndex;
-#endif
 
 // Returns the container in which the given glyph is laid and (optionally) by reference the whole range of glyphs that are in that container.  This will cause glyph generation and layout for the line fragment containing the specified glyph, or if non-contiguous layout is not enabled, up to and including that line fragment; if non-contiguous layout is not enabled and effectiveGlyphRange is non-NULL, this will additionally cause glyph generation and layout for the entire text container containing the specified glyph.
 - (nullable NSTextContainer *)textContainerForGlyphAtIndex:(NSUInteger)glyphIndex effectiveRange:(nullable NSRangePointer)effectiveGlyphRange;
@@ -218,9 +212,9 @@
 - (CGRect)lineFragmentUsedRectForGlyphAtIndex:(NSUInteger)glyphIndex effectiveRange:(nullable NSRangePointer)effectiveGlyphRange withoutAdditionalLayout:(BOOL)flag NS_AVAILABLE(10_0, 9_0);
 
 // Return info about the extra line fragment.  The extra line fragment is used for displaying the line at the end of document when the last character in the document causes a line or paragraph break.  Since the extra line is not associated with any glyph inside the layout manager, the information is handed separately from other line fragment rects.  Typically the extra line fragment is placed in the last document content text container along with other normal line fragment rects.  Line fragment rects and line fragment used rects are always in container coordinates.
-@property(readonly, NS_NONATOMIC_IOSONLY) CGRect extraLineFragmentRect;
-@property(readonly, NS_NONATOMIC_IOSONLY) CGRect extraLineFragmentUsedRect;
-@property(nullable, readonly, NS_NONATOMIC_IOSONLY) NSTextContainer *extraLineFragmentTextContainer;
+@property (readonly, NS_NONATOMIC_IOSONLY) CGRect extraLineFragmentRect;
+@property (readonly, NS_NONATOMIC_IOSONLY) CGRect extraLineFragmentUsedRect;
+@property (nullable, readonly, NS_NONATOMIC_IOSONLY) NSTextContainer *extraLineFragmentTextContainer;
 
 
 // Returns the location for the given glyph within its line fragment.  If this glyph does not have an explicit location set for it (i.e., it is part of (but not first in) a sequence of nominally spaced characters), the location is calculated by glyph advancements from the location of the most recent preceding glyph with a location set.  Glyph locations are relative to their line fragment rect's origin.  This will cause glyph generation and layout for the line fragment containing the specified glyph, or if non-contiguous layout is not enabled, up to and including that line fragment.
@@ -285,7 +279,7 @@
 - (void)drawGlyphsForGlyphRange:(NSRange)glyphsToShow atPoint:(CGPoint)origin;
 
 // This is the glyph rendering primitive method.  Renders glyphs at positions into the graphicsContext.  The positions are in the user space coordinate system.  graphicsContext that passed in is already configured according to the text attributes arguments: font, textMatrix, and attributes.  The font argument represents the font applied to the graphics state.  The value can be different from the NSFontAttributeName value in the attributes argument because of various font substitutions that the system automatically executes.  The textMatrix is the affine transform mapping the text space coordinate system to the user space coordinate system.  The tx and ty components of textMatrix are ignored since Quartz overrides them with the glyph positions.
-- (void)showCGGlyphs:(const CGGlyph *)glyphs positions:(const CGPoint *)positions count:(NSUInteger)glyphCount font:(UIFont *)font matrix:(CGAffineTransform)textMatrix attributes:(NSDictionary<NSString *, id> *)attributes inContext:(CGContextRef)graphicsContext NS_AVAILABLE(10_7, 7_0);
+- (void)showCGGlyphs:(const CGGlyph *)glyphs positions:(const CGPoint *)positions count:(NSUInteger)glyphCount font:(UIFont *)font matrix:(CGAffineTransform)textMatrix attributes:(NSDictionary<NSAttributedStringKey, id> *)attributes inContext:(CGContextRef)graphicsContext NS_AVAILABLE(10_7, 7_0);
 
 // This is the primitive used by -drawBackgroundForGlyphRange:atPoint: for actually filling rects with a particular background color, whether due to a background color attribute, a selected or marked range highlight, a block decoration, or any other rect fill needed by that method.  As with -showCGGlyphs:..., the character range and color are merely for informational purposes; the color will already be set in the graphics state.  If for any reason you modify it, you must restore it before returning from this method.  You should never call this method, but you might override it.  The default implementation will simply fill the specified rect array.
 - (void)fillBackgroundRectArray:(const CGRect *)rectArray count:(NSUInteger)rectCount forCharacterRange:(NSRange)charRange color:(UIColor *)color NS_AVAILABLE(10_6, 7_0);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h	2016-09-23 19:10:16.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h	2017-05-25 06:42:45.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSParagraphStyle.h
 //  UIKit
 //
-//  Copyright (c) 2011-2015, Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2017, Apple Inc. All rights reserved.
 //
 // NSParagraphStyle and NSMutableParagraphStyle hold paragraph style information
 // NSTextTab holds information about a single tab stop
@@ -15,18 +15,19 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // NSTextTab
-UIKIT_EXTERN NSString *const NSTabColumnTerminatorsAttributeName NS_AVAILABLE(10_0, 7_0); // An attribute for NSTextTab options.  The value is NSCharacterSet.  The character set is used to determine the tab column terminating character.  The tab and newline characters are implied even if not included in the character set.
+typedef NSString * NSTextTabOptionKey NS_STRING_ENUM;
+UIKIT_EXTERN NSTextTabOptionKey const NSTabColumnTerminatorsAttributeName NS_AVAILABLE(10_0, 7_0); // An attribute for NSTextTab options.  The value is NSCharacterSet.  The character set is used to determine the tab column terminating character.  The tab and newline characters are implied even if not included in the character set.
 
 NS_CLASS_AVAILABLE(10_0, 7_0) @interface NSTextTab : NSObject <NSCopying, NSCoding, NSSecureCoding>
 
 + (NSCharacterSet *)columnTerminatorsForLocale:(nullable NSLocale *)aLocale NS_AVAILABLE(10_11, 7_0); // Returns the column terminators for locale. Passing nil returns an instance corresponding to +[NSLocale systemLocale]. For matching user's formatting preferences, pass +[NSLocale currentLocale]. Can be used as the value for NSTabColumnTerminatorsAttributeName to make a decimal tab stop.
 
-- (instancetype)initWithTextAlignment:(NSTextAlignment)alignment location:(CGFloat)loc options:(NSDictionary<NSString *, id> *)options NS_DESIGNATED_INITIALIZER; // Initializes a text tab with the text alignment, location, and options.  The text alignment is used to determine the position of text inside the tab column.
+- (instancetype)initWithTextAlignment:(NSTextAlignment)alignment location:(CGFloat)loc options:(NSDictionary<NSTextTabOptionKey, id> *)options NS_DESIGNATED_INITIALIZER; // Initializes a text tab with the text alignment, location, and options.  The text alignment is used to determine the position of text inside the tab column.
 
 
-@property(readonly, NS_NONATOMIC_IOSONLY) NSTextAlignment alignment;  // Defines the alignment of tab column contents. NSTextAlignmentNatural and NSTextAlignmentJustified are resolved either NSTextAlignmentLeft or NSTextAlignmentRight based on the user's preferred language.
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat location; // Location of the tab stop inside the line fragment rect coordinate system
-@property(readonly, NS_NONATOMIC_IOSONLY) NSDictionary<NSString *, id> *options; // Optional configuration attributes
+@property (readonly, NS_NONATOMIC_IOSONLY) NSTextAlignment alignment;  // Defines the alignment of tab column contents. NSTextAlignmentNatural and NSTextAlignmentJustified are resolved either NSTextAlignmentLeft or NSTextAlignmentRight based on the user's preferred language.
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat location; // Location of the tab stop inside the line fragment rect coordinate system
+@property (readonly, NS_NONATOMIC_IOSONLY) NSDictionary<NSTextTabOptionKey, id> *options; // Optional configuration attributes
 @end
 
 
@@ -43,62 +44,58 @@
 
 NS_CLASS_AVAILABLE(10_0, 6_0) @interface NSParagraphStyle : NSObject <NSCopying, NSMutableCopying, NSSecureCoding>
 
-#if UIKIT_DEFINE_AS_PROPERTIES
-@property(class, nonatomic, readonly) NSParagraphStyle *defaultParagraphStyle; // This class method returns a shared and cached NSParagraphStyle instance with the default style settings, with same value as the result of [[NSParagraphStyle alloc] init].
-#else
-+ (NSParagraphStyle *)defaultParagraphStyle; // This class method returns a shared and cached NSParagraphStyle instance with the default style settings, with same value as the result of [[NSParagraphStyle alloc] init].
-#endif
+@property (class, readonly, copy, NS_NONATOMIC_IOSONLY) NSParagraphStyle *defaultParagraphStyle; // This class property returns a shared and cached NSParagraphStyle instance with the default style settings, with same value as the result of [[NSParagraphStyle alloc] init].
 
 + (NSWritingDirection)defaultWritingDirectionForLanguage:(nullable NSString *)languageName;  // languageName is in ISO lang region format
 
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat lineSpacing; // "Leading": distance between the bottom of one line fragment and top of next (applied between lines in the same container). This value is included in the line fragment heights in layout manager.
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat paragraphSpacing; // Distance between the bottom of this paragraph and top of next (or the beginning of its paragraphSpacingBefore, if any).
-@property(readonly, NS_NONATOMIC_IOSONLY) NSTextAlignment alignment;
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat lineSpacing; // "Leading": distance between the bottom of one line fragment and top of next (applied between lines in the same container). This value is included in the line fragment heights in layout manager.
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat paragraphSpacing; // Distance between the bottom of this paragraph and top of next (or the beginning of its paragraphSpacingBefore, if any).
+@property (readonly, NS_NONATOMIC_IOSONLY) NSTextAlignment alignment;
 
 // The following values are relative to the appropriate margin (depending on the paragraph direction)
 
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat headIndent; // Distance from margin to front edge of paragraph
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat tailIndent; // Distance from margin to back edge of paragraph; if negative or 0, from other margin
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat firstLineHeadIndent; // Distance from margin to edge appropriate for text direction
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat headIndent; // Distance from margin to front edge of paragraph
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat tailIndent; // Distance from margin to back edge of paragraph; if negative or 0, from other margin
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat firstLineHeadIndent; // Distance from margin to edge appropriate for text direction
 
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat minimumLineHeight; // Line height is the distance from bottom of descenders to top of ascenders; basically the line fragment height. Does not include lineSpacing (which is added after this computation).
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat maximumLineHeight; // 0 implies no maximum.
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat minimumLineHeight; // Line height is the distance from bottom of descenders to top of ascenders; basically the line fragment height. Does not include lineSpacing (which is added after this computation).
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat maximumLineHeight; // 0 implies no maximum.
 
-@property(readonly, NS_NONATOMIC_IOSONLY) NSLineBreakMode lineBreakMode;
+@property (readonly, NS_NONATOMIC_IOSONLY) NSLineBreakMode lineBreakMode;
 
-@property(readonly, NS_NONATOMIC_IOSONLY) NSWritingDirection baseWritingDirection;
+@property (readonly, NS_NONATOMIC_IOSONLY) NSWritingDirection baseWritingDirection;
 
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat lineHeightMultiple; // Natural line height is multiplied by this factor (if positive) before being constrained by minimum and maximum line height.
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat paragraphSpacingBefore; // Distance between the bottom of the previous paragraph (or the end of its paragraphSpacing, if any) and the top of this paragraph.
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat lineHeightMultiple; // Natural line height is multiplied by this factor (if positive) before being constrained by minimum and maximum line height.
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat paragraphSpacingBefore; // Distance between the bottom of the previous paragraph (or the end of its paragraphSpacing, if any) and the top of this paragraph.
 
 // Specifies the threshold for hyphenation.  Valid values lie between 0.0 and 1.0 inclusive.  Hyphenation will be attempted when the ratio of the text width as broken without hyphenation to the width of the line fragment is less than the hyphenation factor.  When this takes on its default value of 0.0, the layout manager's hyphenation factor is used instead.  When both are 0.0, hyphenation is disabled.
-@property(readonly, NS_NONATOMIC_IOSONLY) float hyphenationFactor;
+@property (readonly, NS_NONATOMIC_IOSONLY) float hyphenationFactor;
 
-@property(readonly,copy, NS_NONATOMIC_IOSONLY) NSArray<NSTextTab *> *tabStops NS_AVAILABLE(10_0, 7_0); // An array of NSTextTabs. Contents should be ordered by location. The default value is an array of 12 left-aligned tabs at 28pt interval
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat defaultTabInterval NS_AVAILABLE(10_0, 7_0); // The default tab interval used for locations beyond the last element in tabStops
+@property (readonly,copy, NS_NONATOMIC_IOSONLY) NSArray<NSTextTab *> *tabStops NS_AVAILABLE(10_0, 7_0); // An array of NSTextTabs. Contents should be ordered by location. The default value is an array of 12 left-aligned tabs at 28pt interval
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat defaultTabInterval NS_AVAILABLE(10_0, 7_0); // The default tab interval used for locations beyond the last element in tabStops
 
-@property(readonly, NS_NONATOMIC_IOSONLY) BOOL allowsDefaultTighteningForTruncation NS_AVAILABLE(10_11, 9_0); // Tightens inter-character spacing in attempt to fit lines wider than the available space if the line break mode is one of the truncation modes before starting to truncate. NO by default. The maximum amount of tightening performed is determined by the system based on contexts such as font, line width, etc.
+@property (readonly, NS_NONATOMIC_IOSONLY) BOOL allowsDefaultTighteningForTruncation NS_AVAILABLE(10_11, 9_0); // Tightens inter-character spacing in attempt to fit lines wider than the available space if the line break mode is one of the truncation modes before starting to truncate. NO by default. The maximum amount of tightening performed is determined by the system based on contexts such as font, line width, etc.
 @end
 
 
 NS_CLASS_AVAILABLE(10_0, 6_0) @interface NSMutableParagraphStyle : NSParagraphStyle
 
-@property(NS_NONATOMIC_IOSONLY) CGFloat lineSpacing;
-@property(NS_NONATOMIC_IOSONLY) CGFloat paragraphSpacing;
-@property(NS_NONATOMIC_IOSONLY) NSTextAlignment alignment;
-@property(NS_NONATOMIC_IOSONLY) CGFloat firstLineHeadIndent;
-@property(NS_NONATOMIC_IOSONLY) CGFloat headIndent;
-@property(NS_NONATOMIC_IOSONLY) CGFloat tailIndent;
-@property(NS_NONATOMIC_IOSONLY) NSLineBreakMode lineBreakMode;
-@property(NS_NONATOMIC_IOSONLY) CGFloat minimumLineHeight;
-@property(NS_NONATOMIC_IOSONLY) CGFloat maximumLineHeight;
-@property(NS_NONATOMIC_IOSONLY) NSWritingDirection baseWritingDirection;
-@property(NS_NONATOMIC_IOSONLY) CGFloat lineHeightMultiple;
-@property(NS_NONATOMIC_IOSONLY) CGFloat paragraphSpacingBefore;
-@property(NS_NONATOMIC_IOSONLY) float hyphenationFactor;
-@property(null_resettable, copy, NS_NONATOMIC_IOSONLY) NSArray<NSTextTab *> *tabStops NS_AVAILABLE(10_0, 7_0);
-@property(NS_NONATOMIC_IOSONLY) CGFloat defaultTabInterval NS_AVAILABLE(10_0, 7_0);
-@property(NS_NONATOMIC_IOSONLY) BOOL allowsDefaultTighteningForTruncation NS_AVAILABLE(10_11, 9_0);
+@property (NS_NONATOMIC_IOSONLY) CGFloat lineSpacing;
+@property (NS_NONATOMIC_IOSONLY) CGFloat paragraphSpacing;
+@property (NS_NONATOMIC_IOSONLY) NSTextAlignment alignment;
+@property (NS_NONATOMIC_IOSONLY) CGFloat firstLineHeadIndent;
+@property (NS_NONATOMIC_IOSONLY) CGFloat headIndent;
+@property (NS_NONATOMIC_IOSONLY) CGFloat tailIndent;
+@property (NS_NONATOMIC_IOSONLY) NSLineBreakMode lineBreakMode;
+@property (NS_NONATOMIC_IOSONLY) CGFloat minimumLineHeight;
+@property (NS_NONATOMIC_IOSONLY) CGFloat maximumLineHeight;
+@property (NS_NONATOMIC_IOSONLY) NSWritingDirection baseWritingDirection;
+@property (NS_NONATOMIC_IOSONLY) CGFloat lineHeightMultiple;
+@property (NS_NONATOMIC_IOSONLY) CGFloat paragraphSpacingBefore;
+@property (NS_NONATOMIC_IOSONLY) float hyphenationFactor;
+@property (null_resettable, copy, NS_NONATOMIC_IOSONLY) NSArray<NSTextTab *> *tabStops NS_AVAILABLE(10_0, 7_0);
+@property (NS_NONATOMIC_IOSONLY) CGFloat defaultTabInterval NS_AVAILABLE(10_0, 7_0);
+@property (NS_NONATOMIC_IOSONLY) BOOL allowsDefaultTighteningForTruncation NS_AVAILABLE(10_11, 9_0);
 
 - (void)addTabStop:(NSTextTab *)anObject NS_AVAILABLE(10_0, 9_0);
 - (void)removeTabStop:(NSTextTab *)anObject NS_AVAILABLE(10_0, 9_0);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSStringDrawing.h	2017-05-25 06:42:45.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSStringDrawing.h
 //  UIKit
 //
-//  Copyright (c) 2011-2015, Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2017, Apple Inc. All rights reserved.
 //
 
 #import <Foundation/NSString.h>
@@ -19,20 +19,20 @@
 NS_CLASS_AVAILABLE(10_11, 6_0) @interface NSStringDrawingContext : NSObject
 
 // Minimum scale factor for drawWithRect:options:context: and boundingRectWithSize:options:context: methods. If this property is set, the extended string drawing methods will attempt to draw the attributed string in the given bounds by proportionally scaling the font(s) in the attributed string
-@property(NS_NONATOMIC_IOSONLY) CGFloat minimumScaleFactor;
+@property (NS_NONATOMIC_IOSONLY) CGFloat minimumScaleFactor;
 
 // actual scale factor used by the last drawing call where minimum scale factor was specified
-@property(readonly, NS_NONATOMIC_IOSONLY) CGFloat actualScaleFactor;
+@property (readonly, NS_NONATOMIC_IOSONLY) CGFloat actualScaleFactor;
 
 // bounds of the string drawn by the previous invocation of drawWithRect:options:context:
-@property(readonly, NS_NONATOMIC_IOSONLY) CGRect totalBounds;
+@property (readonly, NS_NONATOMIC_IOSONLY) CGRect totalBounds;
 
 @end
 
 @interface NSString(NSStringDrawing)
-- (CGSize)sizeWithAttributes:(nullable NSDictionary<NSString *, id> *)attrs NS_AVAILABLE(10_0, 7_0);
-- (void)drawAtPoint:(CGPoint)point withAttributes:(nullable NSDictionary<NSString *, id> *)attrs NS_AVAILABLE(10_0, 7_0);
-- (void)drawInRect:(CGRect)rect withAttributes:(nullable NSDictionary<NSString *, id> *)attrs NS_AVAILABLE(10_0, 7_0);
+- (CGSize)sizeWithAttributes:(nullable NSDictionary<NSAttributedStringKey, id> *)attrs NS_AVAILABLE(10_0, 7_0);
+- (void)drawAtPoint:(CGPoint)point withAttributes:(nullable NSDictionary<NSAttributedStringKey, id> *)attrs NS_AVAILABLE(10_0, 7_0);
+- (void)drawInRect:(CGRect)rect withAttributes:(nullable NSDictionary<NSAttributedStringKey, id> *)attrs NS_AVAILABLE(10_0, 7_0);
 @end
 
 @interface NSAttributedString(NSStringDrawing)
@@ -53,8 +53,8 @@
 // NOTE: All of the following methods will default to drawing on a baseline, limiting drawing to a single line.
 // To correctly draw and size multi-line text, pass NSStringDrawingUsesLineFragmentOrigin in the options parameter.
 @interface NSString (NSExtendedStringDrawing)
-- (void)drawWithRect:(CGRect)rect options:(NSStringDrawingOptions)options attributes:(nullable NSDictionary<NSString *, id> *)attributes context:(nullable NSStringDrawingContext *)context NS_AVAILABLE(10_11, 7_0);
-- (CGRect)boundingRectWithSize:(CGSize)size options:(NSStringDrawingOptions)options attributes:(nullable NSDictionary<NSString *, id> *)attributes context:(nullable NSStringDrawingContext *)context NS_AVAILABLE(10_11, 7_0);
+- (void)drawWithRect:(CGRect)rect options:(NSStringDrawingOptions)options attributes:(nullable NSDictionary<NSAttributedStringKey, id> *)attributes context:(nullable NSStringDrawingContext *)context NS_AVAILABLE(10_11, 7_0);
+- (CGRect)boundingRectWithSize:(CGSize)size options:(NSStringDrawingOptions)options attributes:(nullable NSDictionary<NSAttributedStringKey, id> *)attributes context:(nullable NSStringDrawingContext *)context NS_AVAILABLE(10_11, 7_0);
 @end
 
 @interface NSAttributedString (NSExtendedStringDrawing)
@@ -64,8 +64,8 @@
 
 /************************ Deprecated ************************/
 @interface NSStringDrawingContext (NSStringDrawingContextDeprecated)
-@property(nonatomic) CGFloat minimumTrackingAdjustment NS_DEPRECATED_IOS(6_0,7_0) __TVOS_PROHIBITED;
-@property(nonatomic, readonly) CGFloat actualTrackingAdjustment NS_DEPRECATED_IOS(6_0,7_0) __TVOS_PROHIBITED;
+@property (nonatomic) CGFloat minimumTrackingAdjustment NS_DEPRECATED_IOS(6_0,7_0) __TVOS_PROHIBITED;
+@property (nonatomic, readonly) CGFloat actualTrackingAdjustment NS_DEPRECATED_IOS(6_0,7_0) __TVOS_PROHIBITED;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextAttachment.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextAttachment.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextAttachment.h	2016-05-03 18:21:26.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextAttachment.h	2017-05-30 01:57:43.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSTextAttachment.h
 //  UIKit
 //
-//  Copyright (c) 2011-2015, Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2017, Apple Inc. All rights reserved.
 //
 
 #import <Foundation/NSObject.h>
@@ -47,22 +47,22 @@
 /**************************** Content properties ****************************/
 
 // These two properties define the contents for the text attachment.  Modifying these properties have a side effect of invalidating -image and -fileWrapper properties. -fileType is an UTI describing the format for -contents.
-@property(nullable, copy, NS_NONATOMIC_IOSONLY) NSData *contents NS_AVAILABLE(10_11, 7_0);
-@property(nullable, copy, NS_NONATOMIC_IOSONLY) NSString *fileType NS_AVAILABLE(10_11, 7_0);
+@property (nullable, copy, NS_NONATOMIC_IOSONLY) NSData *contents NS_AVAILABLE(10_11, 7_0);
+@property (nullable, copy, NS_NONATOMIC_IOSONLY) NSString *fileType NS_AVAILABLE(10_11, 7_0);
 
 /**************************** Rendering/layout properties ****************************/
 
 // Image representing the text attachment contents. Modifying this property invalidates -contents, -fileType, and -FileWrapper properties.
-@property(nullable, strong, NS_NONATOMIC_IOSONLY) UIImage *image NS_AVAILABLE(10_11, 7_0);
+@property (nullable, strong, NS_NONATOMIC_IOSONLY) UIImage *image NS_AVAILABLE(10_11, 7_0);
 
 // Defines the layout bounds of the receiver's graphical representation in the text coordinate system.  The origin is at the glyph location on the text baseline.  The default value is CGRectZero.
-@property(NS_NONATOMIC_IOSONLY) CGRect bounds NS_AVAILABLE(10_11, 7_0);
+@property (NS_NONATOMIC_IOSONLY) CGRect bounds NS_AVAILABLE(10_11, 7_0);
 #endif
 
 /**************************** Non-image contents properties ****************************/
 
 // Optionally, NSTextAttachment can be associated with a file wrapper. Modifying this property has a side effect of invalidating -image, -contents, and fileType properties.
-@property(nullable, strong, NS_NONATOMIC_IOSONLY) NSFileWrapper *fileWrapper;
+@property (nullable, strong, NS_NONATOMIC_IOSONLY) NSFileWrapper *fileWrapper;
 
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextContainer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextContainer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextContainer.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextContainer.h	2017-05-27 22:37:29.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSTextContainer.h
 //  UIKit
 //
-//  Copyright (c) 2011-2015, Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2017, Apple Inc. All rights reserved.
 //
 
 #import <Foundation/NSObject.h>
@@ -25,7 +25,7 @@
 
 // Accessor for the NSLayoutManager object owning the receiver.
 // Avoid assigning a layout manager directly through this property.  Adding a text container to a layout manager through -[NSLayoutManager addTextContainer:] will use the property for assigning the new layout manager.
-@property(nullable, assign, NS_NONATOMIC_IOSONLY) NSLayoutManager *layoutManager;
+@property (nullable, assign, NS_NONATOMIC_IOSONLY) NSLayoutManager *layoutManager;
 
 // This method should be used instead of the primitive -setLayoutManager: if you need to replace a container's layoutManager with a new one leaving the rest of the web intact.  All the NSTextContainers on the old NSLayoutManager get transferred to the new one.  This method deals with all the work of making sure the containers don't get deallocated and removing the old layoutManager from the text storage and replacing it with the new one.
 - (void)replaceLayoutManager:(NSLayoutManager *)newLayoutManager NS_AVAILABLE(10_0, 9_0);
@@ -34,21 +34,21 @@
 /************************* Container shape properties *************************/
 
 // Default value: CGSizeZero  Defines the maximum size for the layout area returned from -lineFragmentRectForProposedRect:writingDirection:remainingRect:.  0.0 and less means no limitation.
-@property(NS_NONATOMIC_IOSONLY) CGSize size NS_AVAILABLE(10_11, 7_0);
+@property (NS_NONATOMIC_IOSONLY) CGSize size NS_AVAILABLE(10_11, 7_0);
 
 // Default value : empty array  An array of UIBezierPath representing the exclusion paths inside the receiver's bounding rect.
-@property(copy, NS_NONATOMIC_IOSONLY) NSArray<UIBezierPath *> *exclusionPaths NS_AVAILABLE(10_11, 7_0);
+@property (copy, NS_NONATOMIC_IOSONLY) NSArray<UIBezierPath *> *exclusionPaths NS_AVAILABLE(10_11, 7_0);
 
 // Default value: NSLineBreakByWordWrapping  The line break mode defines the behavior of the last line inside the text container.
-@property(NS_NONATOMIC_IOSONLY) NSLineBreakMode lineBreakMode NS_AVAILABLE(10_11, 7_0);
+@property (NS_NONATOMIC_IOSONLY) NSLineBreakMode lineBreakMode NS_AVAILABLE(10_11, 7_0);
 
 /************************* Layout constraint properties *************************/
 
 // Default value: 5.0  The layout padding at the beginning and end of the line fragment rects insetting the layout width available for the contents.  This value is utilized by NSLayoutManager for determining the layout width.
-@property(NS_NONATOMIC_IOSONLY) CGFloat lineFragmentPadding;
+@property (NS_NONATOMIC_IOSONLY) CGFloat lineFragmentPadding;
 
 // Default value: 0 (no limit)  The maximum number of lines that can be stored in the receiver.  This value is utilized by NSLayoutManager for determining the maximum number of lines associated with the text container.
-@property(NS_NONATOMIC_IOSONLY) NSUInteger maximumNumberOfLines NS_AVAILABLE(10_11, 7_0);
+@property (NS_NONATOMIC_IOSONLY) NSUInteger maximumNumberOfLines NS_AVAILABLE(10_11, 7_0);
 
 /**************************** Line fragments ****************************/
 
@@ -62,8 +62,8 @@
 /**************************** View synchronization ****************************/
 
 // Default value: NO  Define whether the text container view bounds changes can affect the text container size.
-@property(NS_NONATOMIC_IOSONLY) BOOL widthTracksTextView;
-@property(NS_NONATOMIC_IOSONLY) BOOL heightTracksTextView;
+@property (NS_NONATOMIC_IOSONLY) BOOL widthTracksTextView;
+@property (NS_NONATOMIC_IOSONLY) BOOL heightTracksTextView;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextStorage.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextStorage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextStorage.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTextStorage.h	2017-05-30 01:57:43.000000000 -0400
@@ -2,7 +2,7 @@
 //  NSTextStorage.h
 //  UIKit
 //
-//  Copyright (c) 2011-2015, Apple Inc. All rights reserved.
+//  Copyright (c) 2011-2017, Apple Inc. All rights reserved.
 //
 
 #import <Foundation/NSObject.h>
@@ -37,7 +37,7 @@
 /**************************** Layout manager ****************************/
 
 // NSLayoutManager objects owned by the receiver.
-@property(readonly, copy, NS_NONATOMIC_IOSONLY) NSArray<NSLayoutManager *> *layoutManagers;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSArray<NSLayoutManager *> *layoutManagers;
 
 // Adds aLayoutManager to the receiver.  Sends -[NSLayoutManager setTextStorage:] to aLayoutManager with the receiver.
 - (void)addLayoutManager:(NSLayoutManager *)aLayoutManager;
@@ -50,18 +50,18 @@
 // These methods return information about the editing status. Especially useful when there are outstanding beginEditing calls or during processEditing...
 
 // The NSTextStorageEditActions mask indicating that there are pending changes for attributes, characters, or both.
-@property(readonly, NS_NONATOMIC_IOSONLY) NSTextStorageEditActions editedMask;
+@property (readonly, NS_NONATOMIC_IOSONLY) NSTextStorageEditActions editedMask;
 
 // The range for pending changes. {NSNotFound, 0} when there is no pending changes.
-@property(readonly, NS_NONATOMIC_IOSONLY) NSRange editedRange;
+@property (readonly, NS_NONATOMIC_IOSONLY) NSRange editedRange;
 
 // The length delta for the pending changes.
-@property(readonly, NS_NONATOMIC_IOSONLY) NSInteger changeInLength;
+@property (readonly, NS_NONATOMIC_IOSONLY) NSInteger changeInLength;
 
 
 /**************************** Delegate ****************************/
 
-@property(nullable, assign, NS_NONATOMIC_IOSONLY) id <NSTextStorageDelegate> delegate;
+@property (nullable, weak, NS_NONATOMIC_IOSONLY) id <NSTextStorageDelegate> delegate;
 
 
 /**************************** Edit management ****************************/
@@ -76,7 +76,7 @@
 /**************************** Attribute fixing ****************************/
 
 // Indicates if the receiver fixes invalidated attributes lazily.  The concrete UIKit subclass fixes attributes lazily by default.  The abstract class (hence, all custom subclasses) is not lazy.
-@property(readonly, NS_NONATOMIC_IOSONLY) BOOL fixesAttributesLazily;
+@property (readonly, NS_NONATOMIC_IOSONLY) BOOL fixesAttributesLazily;
 
 // Notes the range of attributes that requires validation.  If the NSTextStorage is not lazy this just calls fixAttributesInRange:.  If it is lazy this instead just records the range needing fixing in order to do it later.
 - (void)invalidateAttributesInRange:(NSRange)range;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h	2016-09-23 21:43:03.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h	2017-05-27 22:37:30.000000000 -0400
@@ -13,12 +13,14 @@
 
 #import <UIKit/UIAccessibilityAdditions.h>
 #import <UIKit/UIAccessibilityConstants.h>
+#import <UIKit/UIAccessibilityContainer.h>
 #import <UIKit/UIAccessibilityCustomAction.h>
 #import <UIKit/UIAccessibilityCustomRotor.h>
 #import <UIKit/UIAccessibilityElement.h>
 #import <UIKit/UIAccessibilityIdentification.h>
 #import <UIKit/UIAccessibilityZoom.h>
 #import <UIKit/UIGuidedAccessRestrictions.h>
+#import <UIKit/UIAccessibilityLocationDescriptor.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -61,6 +63,12 @@
 @property (nullable, nonatomic, copy) NSString *accessibilityLabel;
 
 /*
+ The underlying attributed version of the accessibility label. Setting this property will change the
+ value of the accessibilityLabel property and vice-versa.
+ */
+@property (nullable, nonatomic, copy) NSAttributedString *accessibilityAttributedLabel API_AVAILABLE(ios(11.0),tvos(11.0));
+
+/*
  Returns a localized string that describes the result of performing an action on the element, when the result is non-obvious.
  The hint should be a brief phrase.
  For example: "Purchases the item." or "Downloads the attachment."
@@ -70,6 +78,12 @@
 @property (nullable, nonatomic, copy) NSString *accessibilityHint;
 
 /*
+ The underlying attributed version of the accessibility hint. Setting this property will change the
+ value of the accessibilityHint property and vice-versa.
+ */
+@property (nullable, nonatomic, copy) NSAttributedString *accessibilityAttributedHint API_AVAILABLE(ios(11.0),tvos(11.0));
+
+/*
  Returns a localized string that represents the value of the element, such as the value 
  of a slider or the text in a text field. Use only when the label of the element
  differs from a value. For example: A volume slider has a label of "Volume", but a value of "60%".
@@ -80,6 +94,12 @@
 @property (nullable, nonatomic, copy) NSString *accessibilityValue;
 
 /*
+ The underlying attributed version of the accessibility value. Setting this property will change the
+ value of the accessibilityValue property and vice-versa.
+ */
+@property (nullable, nonatomic, copy) NSAttributedString *accessibilityAttributedValue API_AVAILABLE(ios(11.0),tvos(11.0));
+
+/*
  Returns a UIAccessibilityTraits mask that is the OR combination of
  all accessibility traits that best characterize the element.
  See UIAccessibilityConstants.h for a list of traits.
@@ -174,47 +194,6 @@
 @end
 
 
-/*
- UIAccessibilityContainer
- 
- UIAccessibilityContainer methods can be overridden to vend individual elements
- that are managed by a single UIView.
- 
- For example, a single UIView might draw several items that (to an
- end user) have separate meaning and functionality.  It is important to vend
- each item as an individual accessibility element.
- 
- Sub-elements of a container that are not represented by concrete UIView
- instances (perhaps painted text or icons) can be represented using instances
- of UIAccessibilityElement class (see UIAccessibilityElement.h).
- 
- Accessibility containers MUST return NO to -isAccessibilityElement.
- */
-@interface NSObject (UIAccessibilityContainer)
-
-/*
- Returns the number of accessibility elements in the container.
- */
-- (NSInteger)accessibilityElementCount;
-
-/*
- Returns the accessibility element in order, based on index.
- default == nil 
- */
-- (nullable id)accessibilityElementAtIndex:(NSInteger)index;
-
-/*
- Returns the ordered index for an accessibility element
- default == NSNotFound 
- */
-- (NSInteger)indexOfAccessibilityElement:(id)element;
-
-// A list of container elements managed by the receiver.
-// This can be used as an alternative to implementing the dynamic methods.
-// default == nil
-@property (nullable, nonatomic, strong) NSArray *accessibilityElements NS_AVAILABLE_IOS(8_0);
-
-@end
 
 /*
  UIAccessibilityFocus
@@ -333,6 +312,55 @@
 // Returns a string representing the text displayed on the current page.
 - (nullable NSString *)accessibilityPageContent NS_AVAILABLE_IOS(5_0);
 
+@optional
+// If an object adopting this protocol responds to these methods, the system will try sending them before sending the non-attributed versions.
+- (nullable NSAttributedString *)accessibilityAttributedContentForLineNumber:(NSInteger)lineNumber API_AVAILABLE(ios(11.0), tvos(11.0));
+- (nullable NSAttributedString *)accessibilityAttributedPageContent API_AVAILABLE(ios(11.0), tvos(11.0));
+
+@end
+
+@interface NSObject(UIAccessibilityDragging)
+
+/* By default, if an accessible view or its subtree has drag and/or drop interactions, they will be
+ * automatically exposed by assistive technologies. However, if there is more than one such
+ * interaction, each drag or drop should have a name to disambiguate it and give a good user
+ * experience. Also, there may be situations in which you want to expose drags or drops from an
+ * element, and those interactions are installed on views that are not part of that element's view
+ * hierarchy subtree.
+ *
+ * This is trivially the case when the element is not a view at all, but an instance of
+ * UIAccessibilityElement.
+ *
+ * Another example is when a container view maintains interactions that are logically
+ * associated with subviews. For instance, UITableView has associated drag interactions that allow
+ * for dragging its rows; to make the rows draggable by assistive technologies, UITableViewCell has
+ * drag descriptors that describe where in the table view to start a drag to activate dragging of
+ * the cell.
+ * (Note that this implementation detail is noted here for expository purposes only and may change
+ * at any time without warning.)
+ *
+ * Properties defined here allow you to fine-tune how drags and drops are exposed to assistive
+ * technologies. Both of their getter methods can be overridden to provide information on-demand.
+ * For each location descriptor, the associated view should be the UIView with the appropriate
+ * UIInteraction object for that drag or drop.
+ *
+ * `accessibilityDragSourceDescriptors` is an array of UIAccessibilityLocationDescriptor
+ * objects and is used to define and describe what drags are available from an element.
+ *
+ * `accessibilityDropPointDescriptors` is similarly an array of
+ * UIAccessibilityLocationDescriptor objects and is used to define and describe where
+ * drops are possible on this element.
+ *
+ * To restore the default automatic behavior for these properties, assign (or return) the default
+ * value of nil. Note that nil does not describe the same behavior as the empty array, which
+ * specifies that there are no relevant interactions for this element.
+ *
+ */
+@property (nullable, nonatomic, copy) NSArray<UIAccessibilityLocationDescriptor *> *accessibilityDragSourceDescriptors API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+@property (nullable, nonatomic, copy) NSArray<UIAccessibilityLocationDescriptor *> *accessibilityDropPointDescriptors API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+
 @end
 
 /*
@@ -349,10 +377,11 @@
  Assistive Technology
  
  Use UIAccessibilityIsVoiceOverRunning() to determine if VoiceOver is running.
- Listen for UIAccessibilityVoiceOverStatusChanged to know when VoiceOver starts or stops.
+ Listen for UIAccessibilityVoiceOverStatusDidChangeNotification to know when VoiceOver starts or stops.
  */
 UIKIT_EXTERN BOOL UIAccessibilityIsVoiceOverRunning(void) NS_AVAILABLE_IOS(4_0);
-UIKIT_EXTERN NSString *const UIAccessibilityVoiceOverStatusChanged NS_AVAILABLE_IOS(4_0);
+UIKIT_EXTERN NSString *const UIAccessibilityVoiceOverStatusChanged API_DEPRECATED_WITH_REPLACEMENT("UIAccessibilityVoiceOverStatusDidChangeNotification", ios(4.0, 11.0), tvos(9.0, 11.0));
+UIKIT_EXTERN NSNotificationName const UIAccessibilityVoiceOverStatusDidChangeNotification API_AVAILABLE(ios(11.0), tvos(11.0));
 
 // Returns whether system audio is mixed down from stereo to mono.
 UIKIT_EXTERN BOOL UIAccessibilityIsMonoAudioEnabled(void) NS_AVAILABLE_IOS(5_0);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h	2017-05-27 22:37:30.000000000 -0400
@@ -25,6 +25,10 @@
 - (nullable NSString *)pickerView:(UIPickerView *)pickerView accessibilityLabelForComponent:(NSInteger)component;
 - (nullable NSString *)pickerView:(UIPickerView *)pickerView accessibilityHintForComponent:(NSInteger)component;
 
+// If an object adopting this protocol responds to these methods, the system will try sending them before sending their non-attributed versions.
+- (nullable NSAttributedString *)pickerView:(UIPickerView *)pickerView accessibilityAttributedLabelForComponent:(NSInteger)component API_AVAILABLE(ios(11.0), tvos(11.0));
+- (nullable NSAttributedString *)pickerView:(UIPickerView *)pickerView accessibilityAttributedHintForComponent:(NSInteger)component API_AVAILABLE(ios(11.0), tvos(11.0));
+
 @end
 
 /*
@@ -38,6 +42,23 @@
 @optional
 - (nullable NSString *)accessibilityScrollStatusForScrollView:(UIScrollView *)scrollView;
 
+// If an object adopting this protocol responds to this method, the system will try sending it before sending its non-attributed version.
+- (nullable NSAttributedString *)accessibilityAttributedScrollStatusForScrollView:(UIScrollView *)scrollView API_AVAILABLE(ios(11.0), tvos(11.0));
+
 @end
 
+/* Invert Colors is often used by those with light or color sensitivities to make bright
+   colors darker. However, this has a destructive effect on content like images and videos.
+  
+   Set accessibilityIgnoresInvertColors to YES on a view that contains content that should
+   not be inverted. This effect will apply to the entire subview hierarchy of a view.
+
+   If a view already uses a dark themed design, it may also be appropriate to set this
+   property.
+ */
+@interface UIView (UIAccessibilityInvertColors)
+@property(nonatomic) BOOL accessibilityIgnoresInvertColors API_AVAILABLE(ios(11_0), tvos(11_0));
+@end
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h	2016-08-12 01:05:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h	2017-05-25 06:42:45.000000000 -0400
@@ -214,6 +214,14 @@
     UIAccessibilityNavigationStyleCombined = 2,
 } NS_ENUM_AVAILABLE_IOS(8_0);
 
+
+typedef NS_ENUM(NSInteger, UIAccessibilityContainerType) {
+    UIAccessibilityContainerTypeNone = 0,
+    UIAccessibilityContainerTypeDataTable,     // If using this container type, you must also implement the UIAccessibilityContainerDataTable protocol.
+    UIAccessibilityContainerTypeList,
+    UIAccessibilityContainerTypeLandmark,
+} NS_ENUM_AVAILABLE_IOS(11_0);
+
 /*
  Accessibility Speech Attributes
  
@@ -235,5 +243,32 @@
 // Default value == 1.0f.
 UIKIT_EXTERN NSString *const UIAccessibilitySpeechAttributePitch NS_AVAILABLE_IOS(7_0);
 
+// The corresponding value for this key should be a NSNumber with a YES or NO value.
+// If YES, then this announcement will be queued behind existing speech; if NO, then it will interrupt existing speech.
+// Default behavior is to interrupt existing speech.
+UIKIT_EXTERN NSString *const UIAccessibilitySpeechAttributeQueueAnnouncement NS_AVAILABLE_IOS(11_0);
+
+// Use an NSString, containing International Phonetic Alphabet (IPA) symbols.
+// Controls the pronunciation of a word or phrase, e.g. a proper name.
+UIKIT_EXTERN NSString *const UIAccessibilitySpeechAttributeIPANotation NS_AVAILABLE_IOS(11_0);
+
+/*
+ Accessibility Text Attributes
+ 
+ The following attributes can be used in the NSAttributedString returned by attributeText methods of views conforming to UITextInput
+ to convey extra information about the text.
+ 
+ Use existing NSAttributedString attributes for properties not defined here from <UIKit/NSAttributedString.h>
+ 
+ To include an inline element (like an image or table), use NSAttachmentAttributeName and set the value to the element.
+ */
+
+// Use an NSNumber where the value is [0, 6]. Use 0 to indicate the absence of a specific heading level.
+UIKIT_EXTERN NSString *const UIAccessibilityTextAttributeHeadingLevel NS_AVAILABLE_IOS(11_0);
+
+// Use an NSArray of localized NSStrings to convey custom text attributes.
+// For example, a range of text may have multiple custom 'annotation styles, which can be described with this key.
+UIKIT_EXTERN NSString *const UIAccessibilityTextAttributeCustom NS_AVAILABLE_IOS(11_0);
+
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContainer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContainer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContainer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContainer.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,93 @@
+//
+//  UIAccessibilityContainer.h
+//  UIKit
+//
+//  Copyright (c) 2016 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIAccessibilityConstants.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ UIAccessibilityContainer
+ 
+ UIAccessibilityContainer methods can be overridden to vend individual elements
+ that are managed by a single UIView.
+ 
+ For example, a single UIView might draw several items that (to an
+ end user) have separate meaning and functionality.  It is important to vend
+ each item as an individual accessibility element.
+ 
+ Sub-elements of a container that are not represented by concrete UIView
+ instances (perhaps painted text or icons) can be represented using instances
+ of UIAccessibilityElement class (see UIAccessibilityElement.h).
+ 
+ Accessibility containers MUST return NO to -isAccessibilityElement.
+ */
+@interface NSObject (UIAccessibilityContainer)
+
+/*
+ Returns the number of accessibility elements in the container.
+ */
+- (NSInteger)accessibilityElementCount;
+
+/*
+ Returns the accessibility element in order, based on index.
+ default == nil
+ */
+- (nullable id)accessibilityElementAtIndex:(NSInteger)index;
+
+/*
+ Returns the ordered index for an accessibility element
+ default == NSNotFound
+ */
+- (NSInteger)indexOfAccessibilityElement:(id)element;
+
+// A list of container elements managed by the receiver.
+// This can be used as an alternative to implementing the dynamic methods.
+// default == nil
+@property (nullable, nonatomic, strong) NSArray *accessibilityElements NS_AVAILABLE_IOS(8_0);
+
+// Some containers provide more context for accessibility elements, such as tables or lists.
+// Set this property so that assistive technologies can output more information.
+// default == UIAccessibilityContainerTypeNone
+@property (nonatomic) UIAccessibilityContainerType accessibilityContainerType NS_AVAILABLE_IOS(11_0);
+
+@end
+
+/* 
+ The UIAccessibilityContainerDataTable and UIAccessibilityContainerDataTableCell protocols
+ convey more information specific to tables that contain structured data.
+ */
+
+NS_CLASS_AVAILABLE_IOS(11_0) @protocol UIAccessibilityContainerDataTableCell <NSObject>
+@required
+
+// The row/column index + the row/column span.
+// default == { NSNotFound, 0 }
+- (NSRange)accessibilityRowRange;
+- (NSRange)accessibilityColumnRange;
+
+@end
+
+NS_CLASS_AVAILABLE_IOS(11_0) @protocol UIAccessibilityContainerDataTable <NSObject>
+@required
+
+// Return the cell element for a specific row/column, including elements that span rows/columns.
+// default == nil
+- (nullable id<UIAccessibilityContainerDataTableCell>)accessibilityDataTableCellElementForRow:(NSUInteger)row column:(NSUInteger)column;
+
+- (NSUInteger)accessibilityRowCount;
+- (NSUInteger)accessibilityColumnCount;
+
+@optional
+// Return header elements for a specific row or column.
+// default == nil
+- (nullable NSArray<id<UIAccessibilityContainerDataTableCell>> *)accessibilityHeaderElementsForRow:(NSUInteger)row;
+- (nullable NSArray<id<UIAccessibilityContainerDataTableCell>> *)accessibilityHeaderElementsForColumn:(NSUInteger)column;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContentSizeCategoryImageAdjusting.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContentSizeCategoryImageAdjusting.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContentSizeCategoryImageAdjusting.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityContentSizeCategoryImageAdjusting.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,42 @@
+//
+//  UIAccessibilityContentSizeCategoryImageAdjusting.h
+//  UIKit
+//
+//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIImageView.h>
+#import <UIKit/UIButton.h>
+#import <UIKit/NSTextAttachment.h>
+
+// These should be used in conjunction with the "Preserve vector data" checkbox for an asset catalog asset, to allow smooth scaling of symbolic glyphs.
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0),tvos(11.0))
+@protocol UIAccessibilityContentSizeCategoryImageAdjusting <NSObject>
+
+// When this is equal to YES, the receiver's intrinsic size will increase for users who prefer an accessibility content size category.
+@property (nonatomic) BOOL adjustsImageSizeForAccessibilityContentSizeCategory;
+
+@end
+
+// If the contentMode of the UIImageView is set to a mode that scales the image (e.g. the default one), the image will be scaled for an accessibility content size category. If not, the behavior is undefined.
+@interface UIImageView (UIAccessibilityContentSizeCategoryImageAdjusting) <UIAccessibilityContentSizeCategoryImageAdjusting>
+
+@end
+
+// If applicable, the image (not the background image) will be scaled for an accessibility content size category. Image edge insets are left unchanged.
+@interface UIButton (UIAccessibilityContentSizeCategoryImageAdjusting) <UIAccessibilityContentSizeCategoryImageAdjusting>
+
+@end
+
+// If an image is set, the attachment bounds' size will increase for users who prefer an accessibility content size category.
+// This should be used in a UIContentSizeCategoryAdjusting view that responds YES to adjustsFontForContentSizeCategory and has a font that can be adjusted. If not, the behavior is undefined.
+@interface NSTextAttachment (UIAccessibilityContentSizeCategoryImageAdjusting) <UIAccessibilityContentSizeCategoryImageAdjusting>
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h	2017-05-27 22:37:30.000000000 -0400
@@ -12,6 +12,7 @@
 NS_CLASS_AVAILABLE_IOS(8_0) @interface UIAccessibilityCustomAction : NSObject
 
 - (instancetype)initWithName:(NSString *)name target:(nullable id)target selector:(SEL)selector;
+- (instancetype)initWithAttributedName:(NSAttributedString *)attributedName target:(nullable id)target selector:(SEL)selector API_AVAILABLE(ios(11.0), tvos(11.0));
 
 /*
  A localized name that describes the action.
@@ -19,6 +20,12 @@
 @property (nonatomic, copy) NSString *name;
 
 /*
+ Underlying attributed version of the "name" property. Setting this property will change the
+ value of the "name" property and vice-versa.
+ */
+@property (nonatomic, copy) NSAttributedString *attributedName API_AVAILABLE(ios(11.0), tvos(11.0));
+
+/*
  The object that will perform the action.
  */
 @property (nullable, nonatomic, weak) id target;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomRotor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomRotor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomRotor.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomRotor.h	2017-05-27 22:37:30.000000000 -0400
@@ -31,6 +31,32 @@
     UIAccessibilityCustomRotorDirectionNext NS_ENUM_AVAILABLE_IOS(10_0),
 };
 
+/*
+ UIAccessibilityCustomSystemRotorType should be used when you want to allow searching for one of the following types.
+ This will allow VoiceOver to use appropriate gestures and keyboard commands for these specific search types.
+ */
+typedef NS_ENUM(NSInteger, UIAccessibilityCustomSystemRotorType) {
+    UIAccessibilityCustomSystemRotorTypeNone = 0,
+    UIAccessibilityCustomSystemRotorTypeLink,
+    UIAccessibilityCustomSystemRotorTypeVisitedLink,
+    UIAccessibilityCustomSystemRotorTypeHeading,
+    UIAccessibilityCustomSystemRotorTypeHeadingLevel1,
+    UIAccessibilityCustomSystemRotorTypeHeadingLevel2,
+    UIAccessibilityCustomSystemRotorTypeHeadingLevel3,
+    UIAccessibilityCustomSystemRotorTypeHeadingLevel4,
+    UIAccessibilityCustomSystemRotorTypeHeadingLevel5,
+    UIAccessibilityCustomSystemRotorTypeHeadingLevel6,
+    UIAccessibilityCustomSystemRotorTypeBoldText,
+    UIAccessibilityCustomSystemRotorTypeItalicText,
+    UIAccessibilityCustomSystemRotorTypeUnderlineText,
+    UIAccessibilityCustomSystemRotorTypeMisspelledWord,
+    UIAccessibilityCustomSystemRotorTypeImage,
+    UIAccessibilityCustomSystemRotorTypeTextField,
+    UIAccessibilityCustomSystemRotorTypeTable,
+    UIAccessibilityCustomSystemRotorTypeList,
+    UIAccessibilityCustomSystemRotorTypeLandmark,
+} NS_AVAILABLE_IOS(11_0);
+
 typedef UIAccessibilityCustomRotorItemResult *_Nullable(^UIAccessibilityCustomRotorSearch)(UIAccessibilityCustomRotorSearchPredicate *predicate);
 
 // Create the array of UIAccessibilityCustomRotors and set it on the target element or ancestor element to which it applies.
@@ -48,16 +74,27 @@
 NS_CLASS_AVAILABLE_IOS(10_0) @interface UIAccessibilityCustomRotor : NSObject
 
 - (instancetype)initWithName:(NSString *)name itemSearchBlock:(UIAccessibilityCustomRotorSearch)itemSearchBlock;
+- (instancetype)initWithAttributedName:(NSAttributedString *)attributedName itemSearchBlock:(UIAccessibilityCustomRotorSearch)itemSearchBlock API_AVAILABLE(ios(11.0), tvos(11.0));
+- (instancetype)initWithSystemType:(UIAccessibilityCustomSystemRotorType)type itemSearchBlock:(UIAccessibilityCustomRotorSearch)itemSearchBlock NS_AVAILABLE_IOS(11_0);
 
 // The localized name the assistive technology will use to describe the custom rotor.
 @property (nonatomic, copy) NSString *name;
 
+// Underlying attributed version of the "name" property. Setting this property will change the
+// value of the "name" property and vice-versa.
+@property (nonatomic, copy) NSAttributedString *attributedName API_AVAILABLE(ios(11.0), tvos(11.0));
+
 // A block that takes a UIAccessibilityCustomRotorItemResult and the search direction and returns the next/previous instance of that rotor item.
 // If the currentItem is nil, that implies the first/last item should be returned.
 @property (nonatomic, copy) UIAccessibilityCustomRotorSearch itemSearchBlock;
 
+// The system rotor type that was optionally used during initialization.
+// default = UIAccessibilityCustomSystemRotorTypeNone
+@property (nonatomic, readonly) UIAccessibilityCustomSystemRotorType systemRotorType;
+
 @end
 
+
 NS_CLASS_AVAILABLE_IOS(10_0) @interface UIAccessibilityCustomRotorItemResult : NSObject
 
 - (instancetype)initWithTargetElement:(id<NSObject>)targetElement targetRange:(nullable UITextRange *)targetRange;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityLocationDescriptor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityLocationDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityLocationDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityLocationDescriptor.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,63 @@
+//
+//  UIAccessibilityLocationDescriptor.h
+//  UIKit
+//
+//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//
+
+
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ * UIAccessibilityLocationDescriptor objects are used to describe to assistive
+ * technologies points of interest within a view; where they are and how an assistive technology
+ * should describe them. For example, the `accessibilityDragSourceDescriptors` and
+ * `accessibilityDropPointDescriptors` properties in the UIAccessibilityDragging informal protocol
+ * use UIAccessibilityLocationDescriptor objects to describe where drags may begin and end.
+ */
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @interface UIAccessibilityLocationDescriptor : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/* Convenience initializer that uses the view's accessibilityActivationPoint. (This point will be
+ * converted to the coordinate space of the view).
+ *
+ * Note that by default, the accessibilityActivationPoint of a view is its center.
+ */
+- (instancetype)initWithName:(NSString *)name view:(UIView *)view;
+
+/* Provide the view, the point in that view's coordinate space that is of interest, and a name to
+ * use to describe it to the user.
+ */
+- (instancetype)initWithName:(NSString *)name point:(CGPoint)point inView:(UIView *)view;
+- (instancetype)initWithAttributedName:(NSAttributedString *)attributedName point:(CGPoint)point inView:(UIView *)view NS_DESIGNATED_INITIALIZER;
+
+/* The view in which the described point resides.
+ *
+ * This property is weak to make it simple to avoid reference cycles. Descriptors whose views have
+ * been deallocated (or are no longer in a visible window, or are obscured) will be silently
+ * ignored. That said, you should still clean up after yourself.
+ */
+@property (nonatomic, readonly, weak) UIView *view;
+
+/* The point in the view that is being described. The point is in the view's coordinate space.
+ */
+@property (nonatomic, readonly) CGPoint point;
+
+/* The "name" property and initializer are conveniences for referring to the "attributedName"
+ * property, which is the real underlying property.
+ */
+@property (nonatomic, readonly, strong) NSString *name;
+
+/* Assistive technologies will use the attributedName of the descriptor when describing it to the
+ * user (for instance, VoiceOver will speak it).
+ */
+@property (nonatomic, readonly, strong) NSAttributedString *attributedName;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivity.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivity.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivity.h	2016-09-23 21:43:03.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivity.h	2017-05-30 01:57:44.000000000 -0400
@@ -33,6 +33,7 @@
 UIKIT_EXTERN UIActivityType const UIActivityTypePostToTencentWeibo NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
 UIKIT_EXTERN UIActivityType const UIActivityTypeAirDrop            NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
 UIKIT_EXTERN UIActivityType const UIActivityTypeOpenInIBooks       NS_AVAILABLE_IOS(9_0) __TVOS_PROHIBITED;
+UIKIT_EXTERN UIActivityType const UIActivityTypeMarkupAsPDF        NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;
 
 typedef NS_ENUM(NSInteger, UIActivityCategory) {
     UIActivityCategoryAction,
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemProvider.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemProvider.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemProvider.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemProvider.h	2017-05-27 22:37:30.000000000 -0400
@@ -18,7 +18,7 @@
 @required
 
 - (id)activityViewControllerPlaceholderItem:(UIActivityViewController *)activityViewController;	// called to determine data type. only the class of the return type is consulted. it should match what -itemForActivityType: returns later
-- (nullable id)activityViewController:(UIActivityViewController *)activityViewController itemForActivityType:(UIActivityType)activityType;	// called to fetch data after an activity is selected. you can return nil.
+- (nullable id)activityViewController:(UIActivityViewController *)activityViewController itemForActivityType:(nullable UIActivityType)activityType;	// called to fetch data after an activity is selected. you can return nil.
 
 @optional
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertController.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAlertController.h	2017-05-27 22:37:30.000000000 -0400
@@ -6,6 +6,7 @@
 //
 
 #import <UIKit/UIViewController.h>
+#import <UIKit/UISpringLoadedInteractionSupporting.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -49,4 +50,9 @@
 
 @end
 
+#if TARGET_OS_IOS
+@interface UIAlertController (SpringLoading) <UISpringLoadedInteractionSupporting>
+@end
+#endif
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2017-03-06 23:58:51.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2017-05-30 01:57:43.000000000 -0400
@@ -83,7 +83,7 @@
     UIBackgroundRefreshStatusRestricted, //< unavailable on this system due to device configuration; the user cannot enable the feature
     UIBackgroundRefreshStatusDenied,     //< explicitly disabled by the user for this application
     UIBackgroundRefreshStatusAvailable   //< enabled for this application
-} NS_ENUM_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
+} API_AVAILABLE(ios(7.0), tvos(11.0));
     
 typedef NS_ENUM(NSInteger, UIApplicationState) {
     UIApplicationStateActive,
@@ -94,13 +94,15 @@
 typedef NSUInteger UIBackgroundTaskIdentifier;
 UIKIT_EXTERN const UIBackgroundTaskIdentifier UIBackgroundTaskInvalid  NS_AVAILABLE_IOS(4_0);
 UIKIT_EXTERN const NSTimeInterval UIMinimumKeepAliveTimeout  NS_AVAILABLE_IOS(4_0);
-UIKIT_EXTERN const NSTimeInterval UIApplicationBackgroundFetchIntervalMinimum NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
-UIKIT_EXTERN const NSTimeInterval UIApplicationBackgroundFetchIntervalNever NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
+UIKIT_EXTERN const NSTimeInterval UIApplicationBackgroundFetchIntervalMinimum API_AVAILABLE(ios(7.0), tvos(11.0));
+UIKIT_EXTERN const NSTimeInterval UIApplicationBackgroundFetchIntervalNever API_AVAILABLE(ios(7.0), tvos(11.0));
 
 @class CKShareMetadata;
 @class UIView, UIWindow;
 @class UIStatusBar, UIStatusBarWindow, UILocalNotification;
 @protocol UIApplicationDelegate;
+@class INIntent;
+@class INIntentResponse;
 
 NS_CLASS_AVAILABLE_IOS(2_0) @interface UIApplication : UIResponder
 
@@ -177,12 +179,12 @@
     This setter will have no effect unless your application has the "fetch" 
     UIBackgroundMode. See the UIApplicationDelegate method
     `application:performFetchWithCompletionHandler:` for more. */
-- (void)setMinimumBackgroundFetchInterval:(NSTimeInterval)minimumBackgroundFetchInterval NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
+- (void)setMinimumBackgroundFetchInterval:(NSTimeInterval)minimumBackgroundFetchInterval API_AVAILABLE(ios(7.0), tvos(11.0));
 
 /*! When background refresh is available for an application, it may launched or resumed in the background to handle significant
     location changes, remote notifications, background fetches, etc. Observe UIApplicationBackgroundRefreshStatusDidChangeNotification to
     be notified of changes. */
-@property (nonatomic, readonly) UIBackgroundRefreshStatus backgroundRefreshStatus NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
+@property (nonatomic, readonly) UIBackgroundRefreshStatus backgroundRefreshStatus API_AVAILABLE(ios(7.0), tvos(11.0));
 
 @property(nonatomic,readonly,getter=isProtectedDataAvailable) BOOL protectedDataAvailable NS_AVAILABLE_IOS(4_0);
 
@@ -231,13 +233,13 @@
 @interface UIApplication (UIUserNotificationSettings)
 
 // Registering UIUserNotificationSettings more than once results in previous settings being overwritten.
-- (void)registerUserNotificationSettings:(UIUserNotificationSettings *)notificationSettings NS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
+- (void)registerUserNotificationSettings:(UIUserNotificationSettings *)notificationSettings NS_DEPRECATED_IOS(8_0, 10_0, "Use UserNotifications Framework's -[UNUserNotificationCenter requestAuthorizationWithOptions:completionHandler:] and -[UNUserNotificationCenter setNotificationCategories:]") __TVOS_PROHIBITED;
 
 // Returns the enabled user notification settings, also taking into account any systemwide settings.
 #if UIKIT_DEFINE_AS_PROPERTIES
-@property(nonatomic, readonly, nullable) UIUserNotificationSettings *currentUserNotificationSettings NS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
+@property(nonatomic, readonly, nullable) UIUserNotificationSettings *currentUserNotificationSettings NS_DEPRECATED_IOS(8_0, 10_0, "Use UserNotifications Framework's -[UNUserNotificationCenter getNotificationSettingsWithCompletionHandler:] and -[UNUserNotificationCenter getNotificationCategoriesWithCompletionHandler:]") __TVOS_PROHIBITED;
 #else
-- (nullable UIUserNotificationSettings *)currentUserNotificationSettings NS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
+- (nullable UIUserNotificationSettings *)currentUserNotificationSettings NS_DEPRECATED_IOS(8_0, 10_0, "Use UserNotifications Framework's -[UNUserNotificationCenter getNotificationSettingsWithCompletionHandler:] and -[UNUserNotificationCenter getNotificationCategoriesWithCompletionHandler:]") __TVOS_PROHIBITED;
 #endif
 
 @end
@@ -334,7 +336,7 @@
 - (void)application:(UIApplication *)application didChangeStatusBarFrame:(CGRect)oldStatusBarFrame __TVOS_PROHIBITED;
 
 // This callback will be made upon calling -[UIApplication registerUserNotificationSettings:]. The settings the user has granted to the application will be passed in as the second argument.
- - (void)application:(UIApplication *)application didRegisterUserNotificationSettings:(UIUserNotificationSettings *)notificationSettings NS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
+ - (void)application:(UIApplication *)application didRegisterUserNotificationSettings:(UIUserNotificationSettings *)notificationSettings NS_DEPRECATED_IOS(8_0, 10_0, "Use UserNotifications Framework's -[UNUserNotificationCenter requestAuthorizationWithOptions:completionHandler:]") __TVOS_PROHIBITED;
 
 - (void)application:(UIApplication *)application didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken NS_AVAILABLE_IOS(3_0);
 
@@ -364,7 +366,7 @@
 - (void)application:(UIApplication *)application didReceiveRemoteNotification:(NSDictionary *)userInfo fetchCompletionHandler:(void (^)(UIBackgroundFetchResult result))completionHandler NS_AVAILABLE_IOS(7_0);
 
 /// Applications with the "fetch" background mode may be given opportunities to fetch updated content in the background or when it is convenient for the system. This method will be called in these situations. You should call the fetchCompletionHandler as soon as you're finished performing that operation, so the system can accurately estimate its power and data cost.
-- (void)application:(UIApplication *)application performFetchWithCompletionHandler:(void (^)(UIBackgroundFetchResult result))completionHandler NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
+- (void)application:(UIApplication *)application performFetchWithCompletionHandler:(void (^)(UIBackgroundFetchResult result))completionHandler API_AVAILABLE(ios(7.0), tvos(11.0));
 
 // Called when the user activates your application by selecting a shortcut on the home screen,
 // except when -application:willFinishLaunchingWithOptions: or -application:didFinishLaunchingWithOptions returns NO.
@@ -381,6 +383,8 @@
 
 - (void)applicationShouldRequestHealthAuthorization:(UIApplication *)application NS_AVAILABLE_IOS(9_0);
 
+- (void)application:(UIApplication *)application handleIntent:(INIntent *)intent completionHandler:(void(^)(INIntentResponse *intentResponse))completionHandler NS_AVAILABLE_IOS(11_0);
+
 - (void)applicationDidEnterBackground:(UIApplication *)application NS_AVAILABLE_IOS(4_0);
 - (void)applicationWillEnterForeground:(UIApplication *)application NS_AVAILABLE_IOS(4_0);
 
@@ -455,14 +459,14 @@
 @property(readwrite, nonatomic,getter=isStatusBarHidden) BOOL statusBarHidden NS_DEPRECATED_IOS(2_0, 9_0, "Use -[UIViewController prefersStatusBarHidden]") __TVOS_PROHIBITED;
 - (void)setStatusBarHidden:(BOOL)hidden withAnimation:(UIStatusBarAnimation)animation NS_DEPRECATED_IOS(3_2, 9_0, "Use -[UIViewController prefersStatusBarHidden]") __TVOS_PROHIBITED;
 
-- (BOOL)setKeepAliveTimeout:(NSTimeInterval)timeout handler:(void(^ __nullable)(void))keepAliveHandler NS_DEPRECATED_IOS(4_0, 9_0, "Please use UIRemoteNotificationTypeVoIP remote notifications for VoIP applications") __TVOS_PROHIBITED;
-- (void)clearKeepAliveTimeout NS_DEPRECATED_IOS(4_0, 9_0, "Please use UIRemoteNotificationTypeVoIP remote notifications for VoIP applications") __TVOS_PROHIBITED;
+- (BOOL)setKeepAliveTimeout:(NSTimeInterval)timeout handler:(void(^ __nullable)(void))keepAliveHandler NS_DEPRECATED_IOS(4_0, 9_0, "Please use PushKit for VoIP applications instead of calling this method") __TVOS_PROHIBITED;
+- (void)clearKeepAliveTimeout NS_DEPRECATED_IOS(4_0, 9_0, "Please use PushKit for VoIP applications instead of calling this method") __TVOS_PROHIBITED;
 
 @end
 
 // If nil is specified for principalClassName, the value for NSPrincipalClass from the Info.plist is used. If there is no
 // NSPrincipalClass key specified, the UIApplication class is used. The delegate class will be instantiated using init.
-UIKIT_EXTERN int UIApplicationMain(int argc, char *argv[], NSString * __nullable principalClassName, NSString * __nullable delegateClassName);
+UIKIT_EXTERN int UIApplicationMain(int argc, char * _Nonnull * _Null_unspecified argv, NSString * _Nullable principalClassName, NSString * _Nullable delegateClassName);
 
 UIKIT_EXTERN NSRunLoopMode const UITrackingRunLoopMode;
 
@@ -481,7 +485,7 @@
 UIKIT_EXTERN NSNotificationName const UIApplicationWillChangeStatusBarFrameNotification __TVOS_PROHIBITED;       // userInfo contains NSValue with new frame
 UIKIT_EXTERN NSNotificationName const UIApplicationDidChangeStatusBarFrameNotification __TVOS_PROHIBITED;        // userInfo contains NSValue with old frame
 UIKIT_EXTERN NSString *const UIApplicationStatusBarFrameUserInfoKey __TVOS_PROHIBITED;                  // userInfo dictionary key for status bar frame
-UIKIT_EXTERN NSNotificationName const UIApplicationBackgroundRefreshStatusDidChangeNotification NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED;
+UIKIT_EXTERN NSNotificationName const UIApplicationBackgroundRefreshStatusDidChangeNotification API_AVAILABLE(ios(7.0), tvos(11.0));
 
 UIKIT_EXTERN NSNotificationName const UIApplicationProtectedDataWillBecomeUnavailable    NS_AVAILABLE_IOS(4_0);
 UIKIT_EXTERN NSNotificationName const UIApplicationProtectedDataDidBecomeAvailable       NS_AVAILABLE_IOS(4_0);
@@ -525,7 +529,7 @@
 #if UIKIT_STRING_ENUMS
 UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsSourceApplicationKey NS_SWIFT_NAME(sourceApplication) NS_AVAILABLE_IOS(9_0);   // value is an NSString containing the bundle ID of the originating application
 UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsAnnotationKey NS_SWIFT_NAME(annotation) NS_AVAILABLE_IOS(9_0);   // value is a property-list typed object corresponding to what the originating application passed in UIDocumentInteractionController's annotation property
-UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsOpenInPlaceKey NS_SWIFT_NAME(openInPlace) NS_AVAILABLE_IOS(9_0);   // value is a bool NSNumber, set to YES if the file needs to be copied before use
+UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsOpenInPlaceKey NS_SWIFT_NAME(openInPlace) NS_AVAILABLE_IOS(9_0);   // value is a bool NSNumber. Copy the file before use if this value is NO, or is not present.
 #else
 UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsSourceApplicationKey NS_AVAILABLE_IOS(9_0);   // value is an NSString containing the bundle ID of the originating application
 UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsAnnotationKey NS_AVAILABLE_IOS(9_0);   // value is a property-list typed object corresponding to what the originating application passed in UIDocumentInteractionController's annotation property
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h	2016-05-03 18:21:21.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h	2017-05-27 22:37:30.000000000 -0400
@@ -12,6 +12,7 @@
 #import <UIKit/UIAppearance.h>
 #import <UIKit/UIApplication.h>
 #import <UIKit/UIBarCommon.h>
+#import <UIKit/UISpringLoadedInteractionSupporting.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -45,7 +46,7 @@
     UIBarButtonSystemItemFastForward,
     UIBarButtonSystemItemUndo NS_ENUM_AVAILABLE_IOS(3_0),
     UIBarButtonSystemItemRedo NS_ENUM_AVAILABLE_IOS(3_0),
-    UIBarButtonSystemItemPageCurl NS_ENUM_AVAILABLE_IOS(4_0),
+    UIBarButtonSystemItemPageCurl NS_ENUM_DEPRECATED_IOS(4_0, 11_0)
 };
 
 @class UIImage, UIView;
@@ -118,5 +119,10 @@
 
 @end
 
+#if TARGET_OS_IOS
+@interface UIBarButtonItem (SpringLoading) <UISpringLoadedInteractionSupporting>
+@end
+#endif
+
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarItem.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarItem.h	2017-05-27 22:37:30.000000000 -0400
@@ -24,8 +24,13 @@
 @property(nullable, nonatomic,copy)             NSString    *title;        // default is nil
 @property(nullable, nonatomic,strong)           UIImage     *image;        // default is nil
 @property(nullable, nonatomic,strong)           UIImage     *landscapeImagePhone NS_AVAILABLE_IOS(5_0) __TVOS_PROHIBITED; // default is nil
+
+// Higher-resolution version of the standard image. Default is nil. Used for rendering assistive UI (e.g. for users with visual impairments who need large text). If not provided, the system may attempt to generate an image based on the standard image (for instance, by rasterizing matching PDF representations at a higher resolution).
+@property(nullable, nonatomic,strong)           UIImage     *largeContentSizeImage API_AVAILABLE(ios(11.0));
+
 @property(nonatomic)                  UIEdgeInsets imageInsets;  // default is UIEdgeInsetsZero
 @property(nonatomic)                  UIEdgeInsets landscapeImagePhoneInsets NS_AVAILABLE_IOS(5_0) __TVOS_PROHIBITED;  // default is UIEdgeInsetsZero. These insets apply only when the landscapeImagePhone property is set.
+@property(nonatomic)                  UIEdgeInsets largeContentSizeImageInsets API_AVAILABLE(ios(11.0)); // default is UIEdgeInsetsZero. These insets apply only when the largeContentSizeImage property is set.
 @property(nonatomic)                  NSInteger    tag;          // default is 0
 
 /* You may specify the font, text color, and shadow properties for the title in the text attributes dictionary, using the keys found in NSAttributedString.h.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h	2017-05-27 22:37:29.000000000 -0400
@@ -19,7 +19,7 @@
     UIRectCornerAllCorners  = ~0UL
 };
 
-NS_CLASS_AVAILABLE_IOS(3_2) @interface UIBezierPath : NSObject<NSCopying, NSCoding>
+NS_CLASS_AVAILABLE_IOS(3_2) @interface UIBezierPath : NSObject<NSCopying, NSSecureCoding>
 
 + (instancetype)bezierPath;
 + (instancetype)bezierPathWithRect:(CGRect)rect;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBlurEffect.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBlurEffect.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBlurEffect.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBlurEffect.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  UIBlurEffect.h
+//  UIKit
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIVisualEffect.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, UIBlurEffectStyle) {
+    UIBlurEffectStyleExtraLight,
+    UIBlurEffectStyleLight,
+    UIBlurEffectStyleDark,
+    UIBlurEffectStyleExtraDark __TVOS_AVAILABLE(10_0) __IOS_PROHIBITED __WATCHOS_PROHIBITED,
+    UIBlurEffectStyleRegular NS_ENUM_AVAILABLE_IOS(10_0), // Adapts to user interface style
+    UIBlurEffectStyleProminent NS_ENUM_AVAILABLE_IOS(10_0), // Adapts to user interface style
+} NS_ENUM_AVAILABLE_IOS(8_0);
+
+/* UIBlurEffect will provide a blur that appears to have been applied to the content layered behind the UIVisualEffectView. Views added to the contentView of a blur visual effect are not blurred themselves. */
+NS_CLASS_AVAILABLE_IOS(8.0) @interface UIBlurEffect : UIVisualEffect
+
++ (UIBlurEffect *)effectWithStyle:(UIBlurEffectStyle)style;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2017-05-30 01:57:43.000000000 -0400
@@ -10,6 +10,7 @@
 #import <UIKit/UIGeometry.h>
 #import <UIKit/UIStringDrawing.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UISpringLoadedInteractionSupporting.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -24,7 +25,9 @@
     UIButtonTypeInfoDark,
     UIButtonTypeContactAdd,
     
-    UIButtonTypeRoundedRect = UIButtonTypeSystem,   // Deprecated, use UIButtonTypeSystem instead
+    UIButtonTypePlain API_AVAILABLE(tvos(11.0)), // standard system button without the blurred background view
+    
+    UIButtonTypeRoundedRect = UIButtonTypeSystem   // Deprecated, use UIButtonTypeSystem instead
 };
 
 NS_CLASS_AVAILABLE_IOS(2_0) @interface UIButton : UIControl <NSCoding>
@@ -92,4 +95,9 @@
 
 @end
 
+#if TARGET_OS_IOS
+@interface UIButton (SpringLoading) <UISpringLoadedInteractionSupporting>
+@end
+#endif
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2017-03-06 23:59:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2017-05-30 01:57:44.000000000 -0400
@@ -5,9 +5,13 @@
 //  Copyright (c) 2011-2016 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
+#import <UIKit/NSIndexPath+UIKitAdditions.h>
 #import <UIKit/UIScrollView.h>
 #import <UIKit/UIKitDefines.h>
-#import <Foundation/Foundation.h>
+#import <UIKit/UIDataSourceTranslating.h>
+#import <UIKit/UIDropInteraction.h>
+#import <UIKit/UISpringLoadedInteractionSupporting.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -26,14 +30,19 @@
     UICollectionViewScrollPositionRight                = 1 << 5
 };
 
-@class UICollectionView;
-@class UICollectionViewCell;
-@class UICollectionViewLayout;
-@class UICollectionViewTransitionLayout;
-@class UICollectionViewLayoutAttributes;
-@class UITouch;
-@class UINib;
-@class UICollectionReusableView;
+
+typedef NS_ENUM(NSInteger, UICollectionViewReorderingCadence) {
+    UICollectionViewReorderingCadenceImmediate,
+    UICollectionViewReorderingCadenceFast,
+    UICollectionViewReorderingCadenceSlow
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
+@class UICollectionView, UICollectionReusableView, UICollectionViewCell, UICollectionViewLayout, UICollectionViewTransitionLayout, UICollectionViewLayoutAttributes, UITouch, UINib;
+@class UIDragItem, UIDragPreviewParameters, UIDragPreviewTarget;
+@class UICollectionViewDropProposal;
+@protocol UIDataSourceTranslating, UISpringLoadedInteractionContext;
+@protocol UIDragSession, UIDropSession;
+@protocol UICollectionViewDragDelegate, UICollectionViewDropDelegate, UICollectionViewDropCoordinator, UICollectionViewDropItem, UICollectionViewDropPlaceholderContext;
 
 // layout transition block signature
 typedef void (^UICollectionViewLayoutInteractiveTransitionCompletion)(BOOL completed, BOOL finished);
@@ -130,9 +139,20 @@
 
 - (CGPoint)collectionView:(UICollectionView *)collectionView targetContentOffsetForProposedContentOffset:(CGPoint)proposedContentOffset NS_AVAILABLE_IOS(9_0); // customize the content offset to be applied during transition or update animations
 
+// Spring Loading
+
+/* Allows opting-out of spring loading for an particular item.
+ *
+ * If you want the interaction effect on a different subview of the spring loaded cell, modify the context.targetView property.
+ * The default is the cell.
+ *
+ * If this method is not implemented, the default is YES.
+ */
+- (BOOL)collectionView:(UICollectionView *)collectionView shouldSpringLoadItemAtIndexPath:(NSIndexPath *)indexPath withContext:(id<UISpringLoadedInteractionContext>)context API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
 @end
 
-NS_CLASS_AVAILABLE_IOS(6_0) @interface UICollectionView : UIScrollView
+NS_CLASS_AVAILABLE_IOS(6_0) @interface UICollectionView : UIScrollView <UIDataSourceTranslating>
 
 - (instancetype)initWithFrame:(CGRect)frame collectionViewLayout:(UICollectionViewLayout *)layout NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
@@ -144,6 +164,21 @@
 @property (nonatomic, weak, nullable) id<UICollectionViewDataSourcePrefetching> prefetchDataSource NS_AVAILABLE_IOS(10_0);
 @property (nonatomic, getter=isPrefetchingEnabled) BOOL prefetchingEnabled NS_AVAILABLE_IOS(10_0);
 
+@property (nonatomic, weak, nullable) id <UICollectionViewDragDelegate> dragDelegate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+@property (nonatomic, weak, nullable) id <UICollectionViewDropDelegate> dropDelegate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
+
+/* To enable intra-app drags on iPhone, set this to YES.
+ * You can also force drags to be disabled for this collection view by setting this to NO.
+ * By default, For iPad this will return YES and iPhone will return NO.
+ */
+@property (nonatomic) BOOL dragInteractionEnabled API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
+/* Reordering cadence affects how easily reordering occurs while dragging around a reorder-capable drop destination.
+ * Default is UICollectionViewReorderingCadenceImmediate.
+ */
+@property (nonatomic) UICollectionViewReorderingCadence reorderingCadence API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
 @property (nonatomic, strong, nullable) UIView *backgroundView; // will be automatically resized to track the size of the collection view and placed behind all cells and supplementary views.
 
 // For each reuse identifier that the collection view will use, register either a class or a nib from which to instantiate a cell.
@@ -170,6 +205,10 @@
 - (void)selectItemAtIndexPath:(nullable NSIndexPath *)indexPath animated:(BOOL)animated scrollPosition:(UICollectionViewScrollPosition)scrollPosition;
 - (void)deselectItemAtIndexPath:(NSIndexPath *)indexPath animated:(BOOL)animated;
 
+// Returns YES if the collection view is reordering or has drop placeholders.
+@property (nonatomic, readonly) BOOL hasUncommittedUpdates API_AVAILABLE(ios(11.0));
+
+// Note: -reloadData will discard any uncommitted updates (e.g. placeholders)
 - (void)reloadData; // discard the dataSource and delegate data and requery as necessary
 
 - (void)setCollectionViewLayout:(UICollectionViewLayout *)layout animated:(BOOL)animated; // transition from one layout to another
@@ -233,14 +272,233 @@
 // Support for Focus
 @property (nonatomic) BOOL remembersLastFocusedIndexPath NS_AVAILABLE_IOS(9_0); // defaults to NO. If YES, when focusing on a collection view the last focused index path is focused automatically. If the collection view has never been focused, then the preferred focused index path is used.
 
+// Drag & Drop
+
+/* YES if a drag session is currently active. A drag session begins after items are "lifted" from the collection view.
+ */
+@property (nonatomic, readonly) BOOL hasActiveDrag API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
+/* YES if collection view is currently tracking a drop session.
+ */
+@property (nonatomic, readonly) BOOL hasActiveDrop API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
 @end
 
-@interface NSIndexPath (UICollectionViewAdditions)
+// _______________________________________________________________________________________________________________
+// Drag & Drop
+
+
+#if TARGET_OS_IOS
+@interface UICollectionView (UIDragAndDrop) <UISpringLoadedInteractionSupporting>
+@end
+#endif
 
-+ (instancetype)indexPathForItem:(NSInteger)item inSection:(NSInteger)section NS_AVAILABLE_IOS(6_0);
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UICollectionViewDragDelegate <NSObject>
+
+@required
+
+/* Provide items to begin a drag associated with a given indexPath.
+ * If an empty array is returned a drag session will not begin.
+ */
+- (NSArray<UIDragItem *> *)collectionView:(UICollectionView *)collectionView itemsForBeginningDragSession:(id<UIDragSession>)session atIndexPath:(NSIndexPath *)indexPath;
+
+@optional
+
+/* Called to request items to add to an existing drag session in response to the add item gesture.
+ * You can use the provided point (in the collection view's coordinate space) to do additional hit testing if desired.
+ * If not implemented, or if an empty array is returned, no items will be added to the drag and the gesture
+ * will be handled normally.
+ */
+- (NSArray<UIDragItem *> *)collectionView:(UICollectionView *)collectionView itemsForAddingToDragSession:(id<UIDragSession>)session atIndexPath:(NSIndexPath *)indexPath point:(CGPoint)point;
+
+/* Allows customization of the preview used for the item being lifted from or cancelling back to the collection view.
+ * If not implemented or if nil is returned, the entire cell will be used for the preview.
+ */
+- (nullable UIDragPreviewParameters *)collectionView:(UICollectionView *)collectionView dragPreviewParametersForItemAtIndexPath:(NSIndexPath *)indexPath;
+
+/* Called after the lift animation has completed to signal the start of a drag session.
+ * This call will always be balanced with a corresponding call to -collectionView:dragSessionDidEnd:
+ */
+- (void)collectionView:(UICollectionView *)collectionView dragSessionWillBegin:(id<UIDragSession>)session;
+
+/* Called to signal the end of the drag session.
+ */
+- (void)collectionView:(UICollectionView *)collectionView dragSessionDidEnd:(id<UIDragSession>)session;
+
+@end
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UICollectionViewDropDelegate <NSObject>
+
+@required
+
+/* Called when the user initiates the drop.
+ * Use the dropCoordinator to specify how you wish to animate the dropSession's items into their final position as
+ * well as update the collection view's data source with data retrieved from the dropped items.
+ * If the supplied method does nothing, default drop animations will be supplied and the collection view will
+ * revert back to its initial pre-drop session state.
+ */
+- (void)collectionView:(UICollectionView *)collectionView performDropWithCoordinator:(id<UICollectionViewDropCoordinator>)coordinator;
+
+@optional
 
-@property (nonatomic, readonly) NSInteger item NS_AVAILABLE_IOS(6_0);
+/* If NO is returned no further delegate methods will be called for this drop session.
+ * If not implemented, a default value of YES is assumed.
+ */
+- (BOOL)collectionView:(UICollectionView *)collectionView canHandleDropSession:(id<UIDropSession>)session;
+
+/* Called when the drop session begins tracking in the collection view's coordinate space.
+ */
+- (void)collectionView:(UICollectionView *)collectionView dropSessionDidEnter:(id<UIDropSession>)session;
+
+/* Called frequently while the drop session being tracked inside the collection view's coordinate space.
+ * When the drop is at the end of a section, the destination index path passed will be for a item that does not yet exist (equal
+ * to the number of items in that section), where an inserted item would append to the end of the section.
+ * The destination index path may be nil in some circumstances (e.g. when dragging over empty space where there are no cells).
+ * Note that in some cases your proposal may not be allowed and the system will enforce a different proposal.
+ * You may perform your own hit testing via -[UIDropSession locationInView]
+ */
+- (UICollectionViewDropProposal *)collectionView:(UICollectionView *)collectionView dropSessionDidUpdate:(id<UIDropSession>)session withDestinationIndexPath:(nullable NSIndexPath *)destinationIndexPath;
+
+/* Called when the drop session is no longer being tracked inside the collection view's coordinate space.
+ */
+- (void)collectionView:(UICollectionView *)collectionView dropSessionDidExit:(id<UIDropSession>)session;
+
+/* Called when the drop session completed, regardless of outcome. Useful for performing any cleanup.
+ */
+- (void)collectionView:(UICollectionView *)collectionView dropSessionDidEnd:(id<UIDropSession>)session;
 
 @end
 
+typedef NS_ENUM(NSInteger, UICollectionViewDropIntent) {
+    /* Collection view will accept the drop, but the location is not yet known and will be determined later.
+     * Will not open a gap. You may wish to provide some visual treatment to communicate this to the user.
+     */
+    UICollectionViewDropIntentUnspecified,
+    
+    /* The drop will be placed in item(s) inserted at the destination index path.
+     * Opens a gap at the specified location simulating the final dropped layout.
+     */
+    UICollectionViewDropIntentInsertAtDestinationIndexPath,
+    
+    /* The drop will be placed inside the item at the destination index path (e.g. the item is a container of other items).
+     * Will not open a gap. Collection view will highlight the item at the destination index path.
+     */
+    UICollectionViewDropIntentInsertIntoDestinationIndexPath,
+    
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@interface UICollectionViewDropProposal : UIDropProposal
+
+- (instancetype)initWithDropOperation:(UIDropOperation)operation intent:(UICollectionViewDropIntent)intent;
+
+/* The default is UICollectionViewDropIntentUnspecified.
+ */
+@property (nonatomic, readonly) UICollectionViewDropIntent intent;
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UICollectionViewDropCoordinator <NSObject>
+
+/* Ordered list of items available for this drop.
+ */
+@property (nonatomic, readonly) NSArray<id<UICollectionViewDropItem>> *items;
+
+/* The last hit-tested index path known during the drop session.
+ * If this is nil, the proposal's intent will be .unspecified
+ */
+@property (nonatomic, readonly, nullable) NSIndexPath *destinationIndexPath;
+
+/* The current drop proposal at the time of the drop.
+ */
+@property (nonatomic, readonly) UICollectionViewDropProposal *proposal;
+
+
+@property (nonatomic, readonly) id<UIDropSession> session;
+
+/* Animate the dragItem to an automatically inserted placeholder item.
+ * A placeholder cell will be created for the reuse identifier and inserted at the specified indexPath without requiring a dataSource update.
+ * The cellUpdateHandler will be called whenever the placeholder cell becomes visible; -collectionView:cellForItemAtIndexPath: will not be called
+ * for the placeholder. The itemHeight you provide will be used for the placeholder, or you may pass UICollectionViewAutomaticDimension for the
+ * itemHeight to have the placeholder cell self-size if the collection view is using estimated item heights.
+ *
+ * Once the dragItem data is available, you can exchange the temporary placeholder cell with the final cell using
+ * the placeholder context method -commitInsertionWithDataSourceUpdates:
+ */
+- (id<UICollectionViewDropPlaceholderContext>)dropItem:(UIDragItem *)dragItem toPlaceholderInsertedAtIndexPath:(NSIndexPath *)indexPath withReuseIdentifier:(NSString *)reuseIdentifier cellUpdateHandler:(void (^)(__kindof UICollectionViewCell *))cellUpdateHandler;
+
+/* Animate the dragItem to a newly inserted item at the specified index path.
+ * You must call -performBatchUpdates:completion: to update your data source and insert a new item into the collection view prior to calling this method.
+ */
+- (void)dropItem:(UIDragItem *)dragItem toItemAtIndexPath:(NSIndexPath *)indexPath;
+
+/* Animate the dragItem to a rect inside an existing item.
+ * The rect is in the coordinate space of the cell at this index path.
+ * The item will be animated with an aspect fit scale transform to fit inside the rect. Use a rect with zero size to shrink the item to a single point.
+ */
+- (void)dropItem:(UIDragItem *)dragItem intoItemAtIndexPath:(NSIndexPath *)indexPath rect:(CGRect)rect;
+
+/* Animate the dragItem to a location specified by the UIDragPreviewTarget.
+ */
+- (void)dropItem:(UIDragItem *)dragItem toTarget:(UIDragPreviewTarget *)target;
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UICollectionViewDropItem <NSObject>
+
+@property (nonatomic, readonly) UIDragItem *dragItem;
+
+/* If this drop item is also from this collection view this indexPath will specify the location of the item.
+ * If the dragItem comes from some other source (e.g. another source inside or outside of the app), it will be nil.
+ * This is useful for directly accessing the model objects in the data source instead of using the item provider
+ * to retrieve the data.
+ */
+@property (nonatomic, readonly, nullable) NSIndexPath *sourceIndexPath;
+
+/* May be useful for computing the UIDragPreviewTarget transform for UICollectionViewDropCoordinator dropItem:toTarget:
+ * Returns CGPointZero if the dragItem does not have a visible drop preview.
+ */
+@property (nonatomic, readonly) CGSize previewSize;
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UICollectionViewDropPlaceholderContext <NSObject>
+
+/* Retrieve drop data from the dragItem's itemProvider.
+ */
+@property (nonatomic, readonly) UIDragItem *dragItem;
+
+
+/* Exchange the placeholder for the final cell.
+ * You are only responsible for updating your data source inside the block using the provided insertionIndexPath.
+ * If the placeholder is no longer available (e.g. -reloadData has been called) the dataSourceUpdates block
+ * will not be executed and this will return NO.
+ */
+- (BOOL)commitInsertionWithDataSourceUpdates:(void(NS_NOESCAPE ^)(NSIndexPath *insertionIndexPath))dataSourceUpdates;
+
+/* If the placeholder is no longer needed or you wish to manually insert a cell for the drop data, you can
+ * remove the placeholder via this method.
+ * If the placeholder is no longer available (e.g. -reloadData has been called) this will return NO.
+ */
+- (BOOL)deletePlaceholder;
+
+/* Call this method to request an update of the placeholder cell's content via the updateCellHandler.
+ * This will only be called if the placeholder is visible. If the placeholder becomes visible via scrolling,
+ * the updateCellHandler will automatically be called.
+ */
+- (void)setNeedsCellUpdate;
+
+@end
+
+
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h	2017-05-27 22:37:30.000000000 -0400
@@ -16,6 +16,19 @@
 @class UICollectionViewLayoutAttributes;
 @class UILongPressGestureRecognizer;
 
+typedef NS_ENUM(NSInteger, UICollectionViewCellDragState) {
+    UICollectionViewCellDragStateNone,
+    /* The cell is in the "lifting" state.
+     */
+    UICollectionViewCellDragStateLifting,
+    
+    /* A cell in the "dragging" state is left behind with a
+     * "ghosted" appearance to denote where the drag
+     * started from.
+     */
+    UICollectionViewCellDragStateDragging
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
 NS_CLASS_AVAILABLE_IOS(6_0) @interface UICollectionReusableView : UIView
 
 @property (nonatomic, readonly, copy, nullable) NSString *reuseIdentifier;
@@ -50,6 +63,13 @@
 @property (nonatomic, getter=isSelected) BOOL selected;
 @property (nonatomic, getter=isHighlighted) BOOL highlighted;
 
+// Override this method to modify the visual appearance for a particular
+// dragState.
+//
+// Call super if you want to add to the existing default implementation.
+//
+- (void)dragStateDidChange:(UICollectionViewCellDragState)dragState API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
 // The background view is a subview behind all other views.
 // If selectedBackgroundView is different than backgroundView, it will be placed above the background view and animated in on selection.
 @property (nonatomic, strong, nullable) UIView *backgroundView;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h	2017-05-30 01:57:44.000000000 -0400
@@ -10,6 +10,7 @@
 #import <CoreGraphics/CoreGraphics.h>
 #import <QuartzCore/CATransform3D.h>
 #import <UIKit/UIDynamicBehavior.h>
+#import <UIKit/UIInterface.h>
 
 // The UICollectionViewLayout class is provided as an abstract class for subclassing to define custom collection layouts.
 // Defining a custom layout is an advanced operation intended for applications with complex needs.
@@ -145,6 +146,9 @@
 - (CGSize)collectionViewContentSize; // Subclasses must override this method and use it to return the width and height of the collection view’s content. These values represent the width and height of all the content, not just the content that is currently visible. The collection view uses this information to configure its own content size to facilitate scrolling.
 #endif
 
+@property (nonatomic, readonly) UIUserInterfaceLayoutDirection developmentLayoutDirection; // Default implementation returns the layout direction of the main bundle's development region; FlowLayout returns leftToRight. Subclasses may override this to specify the implementation-time layout direction of the layout.
+@property(nonatomic, readonly) BOOL flipsHorizontallyInOppositeLayoutDirection; // Base implementation returns false. If your subclass’s implementation overrides this property to return true, a UICollectionView showing this layout will ensure its bounds.origin is always found at the leading edge, flipping its coordinate system horizontally if necessary.
+
 @end
 
 @interface UICollectionViewLayout (UIUpdateSupportHooks)
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h	2016-09-23 18:42:41.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h	2017-05-25 06:42:45.000000000 -0400
@@ -12,9 +12,11 @@
 #endif
 #import <UIKit/UIKitDefines.h>
 
+
 NS_ASSUME_NONNULL_BEGIN
 
 @class UIImage;
+@class UITraitCollection;
 
 NS_CLASS_AVAILABLE_IOS(2_0) @interface UIColor : NSObject <NSSecureCoding, NSCopying>
 
@@ -101,6 +103,12 @@
 
 @end
 
+
+@interface UIColor (UINSItemProvider) <NSItemProviderReading, NSItemProviderWriting>
+
+@end
+
+
 #if __has_include(<CoreImage/CoreImage.h>)
 @interface CIColor(UIKitAdditions)
 
@@ -109,4 +117,9 @@
 @end
 #endif
 
+@interface UIColor (UIColorNamedColors)
++ (nullable UIColor *)colorNamed:(NSString *)name NS_AVAILABLE_IOS(11_0);      // load from main bundle
++ (nullable UIColor *)colorNamed:(NSString *)name inBundle:(nullable NSBundle *)bundle compatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection NS_AVAILABLE_IOS(11_0);
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategory.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategory.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategory.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategory.h	2017-05-27 22:37:29.000000000 -0400
@@ -34,4 +34,7 @@
 UIKIT_EXTERN NSNotificationName const UIContentSizeCategoryDidChangeNotification NS_AVAILABLE_IOS(7_0); // userInfo dictionary will contain new value for UIContentSizeCategoryNewValueKey
 UIKIT_EXTERN NSString *const UIContentSizeCategoryNewValueKey NS_AVAILABLE_IOS(7_0); // NSString instance with new content size category in userInfo
 
+UIKIT_EXTERN BOOL UIContentSizeCategoryIsAccessibilityCategory(UIContentSizeCategory category) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0)) NS_REFINED_FOR_SWIFT;
+UIKIT_EXTERN NSComparisonResult UIContentSizeCategoryCompareToCategory(UIContentSizeCategory lhs, UIContentSizeCategory rhs) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0)) NS_REFINED_FOR_SWIFT;
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategoryAdjusting.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategoryAdjusting.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategoryAdjusting.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentSizeCategoryAdjusting.h	2017-05-27 22:37:30.000000000 -0400
@@ -14,7 +14,9 @@
 
 /*
  Indicates whether the corresponding element should automatically update its font when the device’s UIContentSizeCategory is changed.
- For this property to take effect, the element’s font must be a font vended using +preferredFontForTextStyle: or +preferredFontForTextStyle:compatibleWithTraitCollection: with a valid UIFontTextStyle.
+ For this property to take effect, the element’s font must be one of the following:
+ - a font vended using +preferredFontForTextStyle: or +preferredFontForTextStyle:compatibleWithTraitCollection: with a valid UIFontTextStyle
+ - a font vended using - [UIFontMetrics scaledFontForFont:] or one of its variants
  */
 @property (nonatomic) BOOL adjustsFontForContentSizeCategory;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextualAction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextualAction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextualAction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextualAction.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  UIContextualAction.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIContextualAction;
+
+// call the completionHandler to reset the context to its normal state (e.g. when swiping, resets to unswiped state)
+// pass YES to the completionHandler if the action was actually performed, to show a visual indication of the successful completion
+typedef void (^UIContextualActionHandler)(UIContextualAction *action, __kindof UIView *sourceView, void(^completionHandler)(BOOL actionPerformed));
+
+typedef NS_ENUM(NSInteger, UIContextualActionStyle) {
+    UIContextualActionStyleNormal,
+    UIContextualActionStyleDestructive
+} NS_SWIFT_NAME(UIContextualAction.Style) API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos)
+@interface UIContextualAction : NSObject
+
++ (instancetype)contextualActionWithStyle:(UIContextualActionStyle)style title:(nullable NSString *)title handler:(UIContextualActionHandler)handler;
+
+@property (nonatomic, readonly) UIContextualActionStyle style;
+@property (nonatomic, copy, readonly) UIContextualActionHandler handler;
+
+@property (nonatomic, copy, nullable) NSString *title;
+@property (nonatomic, copy, nullable) UIColor *backgroundColor; // a default background color is set from the action style
+@property (nonatomic, copy, nullable) UIImage *image;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h	2016-09-23 21:43:02.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h	2017-05-30 01:57:27.000000000 -0400
@@ -49,6 +49,8 @@
     UIControlContentHorizontalAlignmentLeft   = 1,
     UIControlContentHorizontalAlignmentRight  = 2,
     UIControlContentHorizontalAlignmentFill   = 3,
+    UIControlContentHorizontalAlignmentLeading  API_AVAILABLE(ios(11.0), tvos(11.0)) = 4,
+    UIControlContentHorizontalAlignmentTrailing API_AVAILABLE(ios(11.0), tvos(11.0)) = 5,
 };
 
 typedef NS_OPTIONS(NSUInteger, UIControlState) {
@@ -73,7 +75,8 @@
 @property(nonatomic,getter=isSelected) BOOL selected;                                // default is NO may be used by some subclasses or by application
 @property(nonatomic,getter=isHighlighted) BOOL highlighted;                          // default is NO. this gets set/cleared automatically when touch enters/exits during tracking and cleared on up
 @property(nonatomic) UIControlContentVerticalAlignment contentVerticalAlignment;     // how to position content vertically inside control. default is center
-@property(nonatomic) UIControlContentHorizontalAlignment contentHorizontalAlignment; // how to position content hozontally inside control. default is center
+@property(nonatomic) UIControlContentHorizontalAlignment contentHorizontalAlignment; // how to position content horizontally inside control. default is center
+@property(nonatomic, readonly) UIControlContentHorizontalAlignment effectiveContentHorizontalAlignment; // how to position content horizontally inside control, guaranteed to return 'left' or 'right' for any 'leading' or 'trailing'
 
 @property(nonatomic,readonly) UIControlState state;                  // could be more than one state (e.g. disabled|selected). synthesized from other flags.
 @property(nonatomic,readonly,getter=isTracking) BOOL tracking;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataSourceTranslating.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataSourceTranslating.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataSourceTranslating.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDataSourceTranslating.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,50 @@
+//
+//  UIDataSourceTranslating.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/* For advanced clients with data model centric layouts (i.e. the layout refers to the data source
+ * to gather information in order to create UICollectionViewLayoutAttributes) this protocol allows
+ * translation between the data source index path into the presentation index path (i.e. layout) state.
+ */
+API_AVAILABLE(ios(11.0), tvos(11.0))
+@protocol UIDataSourceTranslating <NSObject>
+
+/* Translate (if needed) a Data Source section index to its Presentation section index value.
+ * If section was deleted during a transaction, this will return NSNotFound.
+ * If no effective change took place, will return passed value.
+ */
+- (NSInteger)presentationSectionIndexForDataSourceSectionIndex:(NSInteger)dataSourceSectionIndex;
+
+/* Translate (if needed) a Presentation section index to its Data Source section index value.
+ * If section was inserted and not known the Data Source, this will return NSNotFound.
+ * If no effective change took place, will return passed value.
+ */
+- (NSInteger)dataSourceSectionIndexForPresentationSectionIndex:(NSInteger)presentationSectionIndex;
+
+/* Translate (if needed) a Data Source index path to the Presentation index path.
+ * If the item was deleted at the index path, this will return nil.
+ * If no effective change took place, will return passed value.
+ */
+- (nullable NSIndexPath *)presentationIndexPathForDataSourceIndexPath:(nullable NSIndexPath *)dataSourceIndexPath;
+
+/* Translate (if needed) a Presentation index path to the Data Source index path.
+ * If the item was inserted at the index path, this will return nil.
+ * If no effective change took place, will return passed value.
+ */
+- (nullable NSIndexPath *)dataSourceIndexPathForPresentationIndexPath:(nullable NSIndexPath *)presentationIndexPath;
+
+/* Arguments passed to actions performed inside the scope of this block will be interpreted as values in the presentation state,
+ * and the values returned from these actions will also be in the presentation state.
+ */
+- (void)performUsingPresentationValues:(void (NS_NOESCAPE ^)(void))actionsToTranslate NS_SWIFT_NAME(performUsingPresentationValues(_:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h	2017-05-30 01:57:28.000000000 -0400
@@ -22,11 +22,11 @@
 
 @property(nullable, nonatomic, weak) id<UIDocumentInteractionControllerDelegate> delegate; // default is nil
 
-@property(nullable, strong)   NSURL    *URL;             // default is nil. if set, updates UTI, icon and name
-@property(nullable, nonatomic, copy)     NSString *UTI;             // determined from name if set, URL otherwise, override if the name or URL uses a custom scheme and the UTI can't be determined automatically
-@property(nullable, copy)               NSString *name;            // determined from URL, override if the URL uses a custom scheme and the name can't be determined automatically
-@property(nonatomic, readonly) NSArray<UIImage *>  *icons;           // determined from name if set, URL otherwise. will return a generic document icon if an icon cannot be determined. returns an array of icons sorted from smallest to largest.
-@property(nullable, nonatomic, strong)   id        annotation;      // additional plist information for application to pass to receiver (must be a plist object). default is nil.
+@property(nullable, strong)             NSURL    *URL;              // default is nil. if set, updates UTI, icon and name
+@property(nullable, nonatomic, copy)    NSString *UTI;              // determined from name if set, URL otherwise, override if the name or URL uses a custom scheme and the UTI can't be determined automatically
+@property(nullable, copy)               NSString *name;             // determined from URL, override if the URL uses a custom scheme and the name can't be determined automatically
+@property(nonatomic, readonly)          NSArray<UIImage *>  *icons; // determined from name if set, URL otherwise. will return a generic document icon if an icon cannot be determined. returns an array of icons sorted from smallest to largest.
+@property(nullable, nonatomic, strong)  id annotation;              // additional plist information for application to pass to receiver (must be a plist object). default is nil.
 
 // This is the default method you should call to give your users the option to quick look, open, or copy the document.
 // Presents a menu allowing the user to Quick Look, open, or copy the item specified by URL.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentMenuViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentMenuViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentMenuViewController.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentMenuViewController.h	2017-05-27 22:37:30.000000000 -0400
@@ -14,7 +14,7 @@
 typedef NS_ENUM(NSUInteger, UIDocumentMenuOrder) {
     UIDocumentMenuOrderFirst,
     UIDocumentMenuOrderLast
-} NS_ENUM_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
+} NS_ENUM_DEPRECATED_IOS(8_0,11_0) __TVOS_PROHIBITED;
 
 __TVOS_PROHIBITED @protocol UIDocumentMenuDelegate <NSObject>
 
@@ -24,7 +24,8 @@
 
 @end
 
-NS_CLASS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED @interface UIDocumentMenuViewController : UIViewController
+NS_CLASS_DEPRECATED_IOS(8_0, 11_0, "UIDocumentMenuViewController is deprecated. Use UIDocumentPickerViewController directly.")
+__TVOS_PROHIBITED @interface UIDocumentMenuViewController : UIViewController
 
 - (instancetype)initWithDocumentTypes:(NSArray <NSString *> *)allowedUTIs inMode:(UIDocumentPickerMode)mode NS_DESIGNATED_INITIALIZER;
 - (instancetype)initWithURL:(NSURL *)url inMode:(UIDocumentPickerMode)mode NS_DESIGNATED_INITIALIZER;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2017-05-27 22:37:30.000000000 -0400
@@ -7,18 +7,22 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIViewController.h>
-
+	
 NS_ASSUME_NONNULL_BEGIN
 
 @class UIDocumentPickerViewController, UIDocumentMenuViewController;
 
 __TVOS_PROHIBITED @protocol UIDocumentPickerDelegate <NSObject>
 
-- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentAtURL:(NSURL *)url;
-
 @optional
+
+// Required
+- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentsAtURLs:(NSArray <NSURL *>*)urls NS_AVAILABLE_IOS(11_0);
+
 // called if the user dismisses the document picker without selecting a document (using the Cancel button)
 - (void)documentPickerWasCancelled:(UIDocumentPickerViewController *)controller;
+
+- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentAtURL:(NSURL *)url NS_DEPRECATED_IOS(8_0, 11_0, "Implement documentPicker:didPickDocumentsAtURLs: instead");
 @end
 
 typedef NS_ENUM(NSUInteger, UIDocumentPickerMode) {
@@ -39,6 +43,7 @@
 
 @property (nullable, nonatomic, weak) id<UIDocumentPickerDelegate> delegate;
 @property (nonatomic, assign, readonly) UIDocumentPickerMode documentPickerMode;
+@property (nonatomic, assign) BOOL allowsMultipleSelection NS_AVAILABLE_IOS(11_0);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragInteraction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragInteraction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragInteraction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragInteraction.h	2017-05-27 22:37:39.000000000 -0400
@@ -0,0 +1,218 @@
+//
+//  UIDragInteraction.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIDropInteraction.h>
+#import <UIKit/UIInteraction.h>
+#import <UIKit/UIViewAnimating.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol UIDragInteractionDelegate, UIDragSession;
+@class UIDragItem, UITargetedDragPreview;
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIDragAnimating <NSObject>
+
+/* Instances of UIDragAnimating provide you a way to animate your own changes
+ * alongside the drag and drop system's animations.
+ *
+ * Animatable view properties that are set by the animation block will be
+ * animated to their new values. 
+ */
+- (void)addAnimations:(void (^)(void))animations;
+- (void)addCompletion:(void (^)(UIViewAnimatingPosition finalPosition))completion;
+
+@end
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @interface UIDragInteraction : NSObject <UIInteraction>
+
+- (instancetype)initWithDelegate:(id<UIDragInteractionDelegate>)delegate NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, nullable, readonly, weak) id<UIDragInteractionDelegate> delegate;
+
+/* Whether this interaction is allowed to drag.
+ * If true, the interaction will use touches to begin drags and/or add items to drags.
+ * If false, it will ignore touches.
+ */
+@property (nonatomic, getter=isEnabled) BOOL enabled;
+
+/* The default value of `enabled` in newly created UIDragInteractions.
+ * The value depends on the device.
+ */
+@property (class, nonatomic, readonly, getter=isEnabledByDefault) BOOL enabledByDefault;
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIDragInteractionDelegate <NSObject>
+
+@required
+
+/* Provide items to begin a drag.
+ *
+ * If these items represent things that are displayed in a linear order
+ * (for example, rows in a table), provide them in the same order, first
+ * to last.
+ *
+ * If an empty array is returned, then no drag will begin.
+ */
+- (NSArray<UIDragItem *> *)dragInteraction:(UIDragInteraction *)interaction itemsForBeginningSession:(id<UIDragSession>)session;
+
+@optional
+
+/* Provide a preview to display while lifting the drag item.
+ * Return nil to indicate that this item is not visible and should have no lift animation.
+ * If not implemented, a UITargetedDragPreview initialized with interaction.view will be used.
+ */
+- (nullable UITargetedDragPreview *)dragInteraction:(UIDragInteraction *)interaction previewForLiftingItem:(UIDragItem *)item session:(id<UIDragSession>)session;
+
+/* Called when the lift animation is about to start.
+ * Use the animator to animate your own changes alongside the system animation.
+ * Use the animator completion block to draw the source view differently
+ * and indicate that its items are being dragged.
+ */
+- (void)dragInteraction:(UIDragInteraction *)interaction willAnimateLiftWithAnimator:(id<UIDragAnimating>)animator session:(id<UIDragSession>)session;
+
+/* Drag session lifecycle. */
+
+/* Called when the the items are in their fully lifted appearance,
+ * and the user has started to drag the items away.
+ */
+- (void)dragInteraction:(UIDragInteraction *)interaction sessionWillBegin:(id<UIDragSession>)session;
+
+/* Return whether this drag allows the "move" drop operation to happen.
+ * This only applies to drops inside the same app. Drops in other apps are always copies.
+ *
+ * If true, then a UIDropInteraction's delegate's -dropInteraction:sessionDidUpdate:
+ * may choose to return UIDropOperationMove, and that operation will be provided to
+ * -dragInteraction:session:willEndWithOperation: and -dragInteraction:session:didEndWithOperation:.
+ *
+ * If not implemented, defaults to true.
+ */
+- (BOOL)dragInteraction:(UIDragInteraction *)interaction sessionAllowsMoveOperation:(id<UIDragSession>)session;
+
+/* Return whether this drag is restricted to only this application.
+ *
+ * If true, then the drag will be restricted. Only this application will be
+ * able to see the drag, and other applications will not.
+ * If the user drops it on another application, the drag will be cancelled.
+ *
+ * If false, then the drag is not restricted. Other applications may see the drag,
+ * and the user may drop it onto them.
+ *
+ * If not implemented, defaults to false.
+ */
+- (BOOL)dragInteraction:(UIDragInteraction *)interaction sessionIsRestrictedToDraggingApplication:(id<UIDragSession>)session;
+
+/* Return whether this drag's items' previews should be shown in their full
+ * original size while over the source view. For instance, if you are reordering
+ * items, you may want them not to shrink like they otherwise would.
+ *
+ * If not implemented, defaults to false.
+ */
+- (BOOL)dragInteraction:(UIDragInteraction *)interaction prefersFullSizePreviewsForSession:(id<UIDragSession>)session;
+
+/* Called when the drag has moved (because the user's touch moved).
+ * Use -[UIDragSession locationInView:] to get its new location.
+ */
+- (void)dragInteraction:(UIDragInteraction *)interaction sessionDidMove:(id<UIDragSession>)session;
+
+/* Called when the user is done dragging, and the drag will finish.
+ *
+ * If the operation is UIDropOperationCancel or UIDropOperationForbidden,
+ * the delegate should prepare its views to show an appropriate appearance 
+ * before the cancel animation starts.
+ */
+- (void)dragInteraction:(UIDragInteraction *)interaction session:(id<UIDragSession>)session willEndWithOperation:(UIDropOperation)operation;
+
+/* Called when the user is done dragging and all related animations are
+ * completed. The app should now return to its normal appearance.
+ *
+ * If the operation is UIDropOperationCopy or UIDropOperationMove, 
+ * then data transfer will begin, and -dragInteraction:sessionDidTransferItems: will be called later.
+ */
+- (void)dragInteraction:(UIDragInteraction *)interaction session:(id<UIDragSession>)session didEndWithOperation:(UIDropOperation)operation;
+
+/* Called after a drop happened and the handler of the drop has received
+ * all of the data that it requested. You may now clean up any extra information
+ * relating to those items or their item providers.
+ */
+- (void)dragInteraction:(UIDragInteraction *)interaction sessionDidTransferItems:(id<UIDragSession>)session;
+
+/* Adding items to an existing drag. */
+
+/* To allow touches on this view to add items to an existing drag,
+ * implement `-dragInteraction:itemsForAddingToSession:withTouchAtPoint:`.
+ *
+ * If the provided session is an appropriate one to use, then return an array of items,
+ * just like in `-dragInteraction:itemsForBeginningSession:`. They will be added to the 
+ * drag session.
+ * Afterwards, `-dragInteraction:session:willAddItems:forInteraction:` will be sent
+ * to each interaction which has contributed items to the session, including this one.
+ *
+ * Otherwise, return an empty array. No items will be added, and the touch
+ * will be handled as if the other drag session did not exist.
+ *
+ * If this method is not implemented, acts as though an an empty array was returned.
+ *
+ * Use the point, in the view's coordinate space, to determine what part of your view
+ * has been touched.
+ */
+- (NSArray<UIDragItem *> *)dragInteraction:(UIDragInteraction *)interaction itemsForAddingToSession:(id<UIDragSession>)session withTouchAtPoint:(CGPoint)point;
+
+/* If there are two or more existing drag sessions, it may not be clear to the user
+ * which session items will be added to. Therefore, by default, we do not add to any session.
+ *
+ * If you *do* want to add the item to a session, implement
+ * `-dragInteraction:sessionForAddingItems:withTouchAtPoint:` and return the
+ * appropriate session. This should be rare.
+ *
+ * To continue without adding items, return nil.
+ *
+ * If this method is not implemented, defaults to nil.
+ */
+- (nullable id<UIDragSession>)dragInteraction:(UIDragInteraction *)interaction sessionForAddingItems:(NSArray<id<UIDragSession>> *)sessions withTouchAtPoint:(CGPoint)point;
+
+/* Similar to -dragInteraction:sessionWillBegin:, but for
+ * items added to an session after it has already begun.
+ *
+ * Note that the interaction that is causing the items to be added
+ * may be different than the interaction that started the drag.
+ * This method is called on the delegates of all interactions that ever added items
+ * to this session. `addingInteraction` is the interaction that is causing
+ * these new items to be dragged.
+ */
+- (void)dragInteraction:(UIDragInteraction *)interaction session:(id<UIDragSession>)session willAddItems:(NSArray<UIDragItem *> *)items forInteraction:(UIDragInteraction *)addingInteraction;
+
+/* Drag cancellation animation. */
+
+/* Called when the drag is cancelled, once for each visible item.
+ * Provide a preview to animate the item back to where it belongs.
+ * We provide `defaultPreview` which would move the current preview back to where it came from.
+ * You may return:
+ * - defaultPreview, to use it as-is
+ * - nil, to fade the drag item in place
+ * - [defaultPreview retargetedPreviewWithTarget:] to move the preview to a different target
+ * - a UITargetedDragPreview that you create however you like
+ */
+- (nullable UITargetedDragPreview *)dragInteraction:(UIDragInteraction *)interaction previewForCancellingItem:(UIDragItem *)item withDefault:(UITargetedDragPreview *)defaultPreview;
+
+/* Called when the cancel animation is about to start, once for each
+ * visible item. 
+ * Use the animator to animate your own changes alongside the system animation.
+ *
+ * (Note that the drag shows a limited number of items, so some of the items
+ *  may not be visible.)
+ */
+- (void)dragInteraction:(UIDragInteraction *)interaction item:(UIDragItem *)item willAnimateCancelWithAnimator:(id<UIDragAnimating>)animator;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragItem.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,45 @@
+//
+//  UIDragItem.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIDragPreview;
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @interface UIDragItem : NSObject
+
+- (instancetype)initWithItemProvider:(NSItemProvider *)itemProvider NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, readonly) __kindof NSItemProvider *itemProvider;
+
+/* Use `localObject` to attach additional information to
+ * this drag item, visible only inside the app that started the drag.
+ */
+@property (nonatomic, strong, nullable) id localObject;
+
+/* Use `previewProvider` to change the preview for an item.
+ *
+ * Each item is usually given a preview when the drag begins,
+ * either by the UIDragInteractionDelegate's `-dragInteraction:previewForLiftingItem:session:`
+ * method, or by creating a preview from the dragging view.
+ *
+ * During the drag, applications may attempt to change the item's preview,
+ * by setting `previewProvider` to a block that returns a preview.
+ * It will be called when and if the system requests it.
+ *
+ * To use the default preview, set `previewProvider` to nil.
+ * To hide the preview, set `previewProvider` to a block that returns nil.
+ */
+@property (nonatomic, copy, nullable) UIDragPreview * _Nullable (^previewProvider)(void);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreview.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreview.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreview.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreview.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,46 @@
+//
+//  UIDragPreview.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <CoreGraphics/CoreGraphics.h>
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIDragPreviewParameters, UIView;
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @interface UIDragPreview : NSObject <NSCopying>
+
+/* UIDragPreview is a preview used after a drag has started,
+ * when no lift, drop, or cancel animation is running.
+ *
+ * A UIDragItem's `previewProvider` may be set to a block that
+ * creates and returns a UIDragPreview.
+ *
+ * The preview will show a static snapshot of the provided view. Subsequent changes
+ * to the view will not appear. The UIDragPreview will not change or move the view.
+ */
+
+/* Create a preview based on a view and parameters.
+ * Note: it doesn't matter whether this view is in a window or not.
+ */
+- (instancetype)initWithView:(UIView *)view parameters:(UIDragPreviewParameters *)parameters NS_DESIGNATED_INITIALIZER;
+
+/* Use the default parameters.
+ */
+- (instancetype)initWithView:(UIView *)view;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, readonly) UIView *view;
+
+@property (nonatomic, readonly, copy) UIDragPreviewParameters *parameters;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreviewParameters.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreviewParameters.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreviewParameters.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragPreviewParameters.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,46 @@
+//
+//  UIDragPreviewParameters.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <CoreGraphics/CoreGraphics.h>
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIBezierPath, UIColor;
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @interface UIDragPreviewParameters : NSObject <NSCopying>
+
+/* The default parameters. Use these for most drags.
+ */
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+/* Parameters to show a preview of text.
+ *
+ * To clip the preview to only specific lines of text, specify one or more
+ * `NSValue`s containing `CGRect`s of those lines, in the view's coordinate
+ * system.
+ *
+ * The `visiblePath` property below will be set to a path based on the rects.
+ * If `textLineRects` is empty, the whole view will be shown.
+ */
+- (instancetype)initWithTextLineRects:(NSArray<NSValue /* CGRect */ *> *)textLineRects;
+
+/* The part of the view that should be shown in the preview.
+ * If `nil`, the whole view will be shown.
+ * Specify a path in the coordinate space of the view.
+ */
+@property (nonatomic, copy, nullable) UIBezierPath *visiblePath;
+
+/* The background color that the preview draws behind the specified view.
+ * Set this to `nil` to reset to the default value.
+ */
+@property (nonatomic, copy, null_resettable) UIColor *backgroundColor;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragSession.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragSession.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDragSession.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,116 @@
+//
+//  UIDragSession.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <CoreGraphics/CoreGraphics.h>
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIDragItem, UIView;
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIDragDropSession <NSObject>
+
+/* A common protocol used for both drag and drop sessions. */
+
+/* The items in the session.
+ *
+ * Before the drop happens, the items' NSItemProviders do not allow
+ * the data in the NSItemProvider to be loaded.
+ * However, `registeredTypeIdentifiers` and metadata are available at any time.
+ * You may request the data only inside the UIDropInteractionDelegate's implementation
+ * of `-dropInteraction:performDrop:`.
+ *
+ * When handling the drop, if you display dropped items in a linear order,
+ * place them in this order, first to last.
+ */
+@property (nonatomic, readonly) NSArray<UIDragItem *> *items;
+
+/* The location of the drag in the specified view.
+ */
+- (CGPoint)locationInView:(nullable UIView *)view;
+
+/* Whether this session allows moving, or not.
+ *
+ * This is determined based on the UIDragInteraction's delegate's
+ * `-dragInteraction:sessionAllowsMoveOperation:`.
+ *
+ * If true, then the delegate of UIDropInteraction is allowed to return `UIDropOperationMove`
+ * from `-dropInteraction:sessionDidUpdate:`.
+ */
+@property (nonatomic, readonly) BOOL allowsMoveOperation;
+
+/* Whether this session is restricted to the application that began the drag.
+ *
+ * This is determined based on the UIDragInteraction's delegate's
+ * `-dragInteraction:sessionIsRestrictedToDraggingApplication:`.
+ */
+@property (nonatomic, readonly, getter=isRestrictedToDraggingApplication) BOOL restrictedToDraggingApplication;
+
+/* Convenience methods to iterate through this session's `items`.
+ *
+ * Returns true if any of the session's items conforms to any of the specified UTIs.
+ */
+- (BOOL)hasItemsConformingToTypeIdentifiers:(NSArray<NSString *> *)typeIdentifiers;
+
+/* Returns true if any of the session's items could create any objects of the specified class.
+ */
+- (BOOL)canLoadObjectsOfClass:(Class<NSItemProviderReading>)aClass;
+
+/* DEPRECATED, DO NOT USE. Will be removed in a later seed.
+ */
+- (BOOL)canLoadObjectsOfClasses:(NSArray<Class<NSItemProviderReading>> *)classes API_DEPRECATED_WITH_REPLACEMENT("canLoadObjectsOfClass:", ios(11.0, 11.0));
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIDragSession <UIDragDropSession>
+
+/* Use `localContext` to attach additional information to this drag session,
+ * visible only inside the app that started the drag.
+ */
+@property (nonatomic, strong, nullable) id localContext;
+
+@end
+
+
+typedef NS_ENUM(NSUInteger, UIDropSessionProgressIndicatorStyle) {
+    UIDropSessionProgressIndicatorStyleNone,       // No indicator is displayed
+    UIDropSessionProgressIndicatorStyleDefault,    // A default indicator is displayed
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIDropSession <UIDragDropSession, NSProgressReporting>
+
+/* The `UIDragSession` that corresponds to this `UIDropSession`.
+ * If the drag was started in a different app, this is nil.
+ */
+@property (nonatomic, readonly, nullable) id<UIDragSession> localDragSession;
+
+/* The kind of progress and cancellation UI that UIKit will display
+ * if handling this session's drop takes a significant amount of time.
+ *
+ * The default value is UIDropSessionProgressIndicatorStyleDefault,
+ * meaning that some progress UI will be shown. If you show your own
+ * progress indicator, hide the system progress UI by setting this
+ * property to UIDropSessionProgressIndicatorStyleNone.
+ */
+@property (nonatomic) UIDropSessionProgressIndicatorStyle progressIndicatorStyle;
+
+/* A convenience method that can be used only during the UIDropInteractionDelegate's
+ * implementation of `-dropInteraction:performDrop:`.
+ * Asynchronously instantiates objects of the provided class for each
+ * drag item that can do so. The completion handler is called on the
+ * main queue, with an array of all objects that were created, in the
+ * same order as `items`.
+ * The progress returned is an aggregate of the progress for all objects
+ * that are loaded.
+ */
+- (NSProgress *)loadObjectsOfClass:(Class<NSItemProviderReading>)aClass completion:(void(^)(NSArray<__kindof id<NSItemProviderReading>> *objects))completion;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDropInteraction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDropInteraction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDropInteraction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDropInteraction.h	2017-05-27 22:37:39.000000000 -0400
@@ -0,0 +1,201 @@
+//
+//  UIDropInteraction.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIInteraction.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol UIDragAnimating, UIDropInteractionDelegate, UIDropSession;
+@class UIDragItem, UITargetedDragPreview;
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @interface UIDropInteraction : NSObject <UIInteraction>
+
+- (instancetype)initWithDelegate:(id<UIDropInteractionDelegate>)delegate NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, nullable, readonly, weak) id<UIDropInteractionDelegate> delegate;
+
+/* Whether to allow this interaction to handle more than one drop session
+ * at the same time. A well-behaved delegate can handle this correctly,
+ * but many will find it challenging, so the default value is false.
+ * If false, then after one session has entered the view, other sessions will
+ * be ignored until the first session exits and the other session enters again.
+ */
+@property (nonatomic, assign) BOOL allowsSimultaneousDropSessions;
+
+@end
+
+
+/* The UIDropInteraction's delegate uses a UIDropOperation to tell the system
+ * what operation it will perform if the user drops.
+ */
+typedef NS_ENUM(NSUInteger, UIDropOperation) {
+    /* Operations that do NOT cause data transfer.
+     *
+     * If the user drops here, the UIDropInteraction's -dropInteraction:performDrop:
+     * method will NOT be called.
+     */
+
+    /* The drag will be cancelled.
+     */
+    UIDropOperationCancel   = 0,
+
+    /* The drag will be cancelled.
+     * Use this operation to signal that this interaction would *normally* perform
+     * a different operation, but that it explicitly forbids a drop at this specific
+     * time and place.
+     * This may cause a special symbol to be displayed on the drag image.
+     */
+    UIDropOperationForbidden = 1,
+
+    /* Operations that cause data transfer.
+     *
+     * If the user drops here, the UIDropInteraction's -dropInteraction:performDrop:
+     * method will be called.
+     */
+
+    /* The data represented by the drag item(s) will be copied.
+     * This is the most common operation to use.
+     */
+    UIDropOperationCopy      = 2,
+
+    /* The data represented by the drag item(s) will be moved.
+     *
+     * You may use this only if UIDropSession's allowsMoveOperation is true.
+     * Otherwise it will be treated as UIDropOperationCancel.
+     *
+     * Note that the system does not give any special meaning to this operation.
+     * The delegates of both the UIDragInteraction and UIDropInteraction must
+     * cooperate to produce the correct result. For instance, the UIDropInteraction's
+     * delegate might insert the data in the new location, and the UIDragInteraction's
+     * delegate might remove the data from the old location.
+     */
+    UIDropOperationMove      = 3,
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @interface UIDropProposal : NSObject <NSCopying>
+
+- (instancetype)initWithDropOperation:(UIDropOperation)operation NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/* The operation that this interaction proposes to perform.
+ */
+@property (nonatomic, readonly) UIDropOperation operation;
+
+/* Set `precise` to true to specify that this drop interaction wants to handle the drop
+ * in a precise way, e.g. dropping into text. The drag system may move the drag point
+ * away from the touch in order to make it easier to hit a small target.
+ */
+@property (nonatomic, getter=isPrecise) BOOL precise;
+
+/* Signals that this drop interaction wants the preview to be shown
+ * at its full original size, not scaled smaller, while this proposal is in effect.
+ * For instance, you might set this to true if the items are being moved from some
+ * other nearby view, and scaling them smaller would be distracting.
+ * This only applies to drags that started in the same app.
+ */
+@property (nonatomic) BOOL prefersFullSizePreview;
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIDropInteractionDelegate <NSObject>
+
+@optional
+
+/* Return whether the delegate is interested in the given session.
+ * If this method is not implemented, or if it returns true, then the
+ * other delegate methods will be called, starting with `-dropInteraction:sessionDidEnter:`.
+ * If it returns false, this interaction will ignore this session. (We may ask again
+ * if something significant about the session changes, like the items in it.)
+ *
+ * Note that returning true does not mean that the delegate definitely *will* accept this drop,
+ * just that it *might* want to accept the drop.
+ * To accept it, you must also implement `-dropInteraction:sessionDidUpdate:` and return a
+ * UIDropProposal with an appropriate operation.
+ *
+ * This method is commonly used to check whether the session contains any
+ * items that this delegate can consume. Use `UIDropSession`'s convenience methods
+ * `-hasItemsConformingToTypeIdentifiers:`, `-canLoadObjectsOfClass:`, etc.
+ */
+- (BOOL)dropInteraction:(UIDropInteraction *)interaction canHandleSession:(id<UIDropSession>)session;
+
+/* Called when a drag enters the view.
+ */
+- (void)dropInteraction:(UIDropInteraction *)interaction sessionDidEnter:(id<UIDropSession>)session;
+
+/* Called when the drag enters the interaction's view, or when when the drag 
+ * moves while inside the view, or if items are added to the drag while inside the view.
+ *
+ * You *must* implement this method to accept a drop.
+ * Return a `UIDropProposal` that contains the operation that the delegate
+ * would like to perform. (Note that you may use `UIDropOperationMove` only if
+ * session.allowsMoveOperation is true.)
+ *
+ * You may also set other properties on the `UIDropProposal` to change the appearance
+ * of the drag over this view.
+ *
+ * Use the session's `-locationInView:` to get a point to use for hit testing.
+ */
+- (UIDropProposal *)dropInteraction:(UIDropInteraction *)interaction sessionDidUpdate:(id<UIDropSession>)session;
+
+/* Called when the drag has exited the interaction's view.
+ */
+- (void)dropInteraction:(UIDropInteraction *)interaction sessionDidExit:(id<UIDropSession>)session;
+
+/* Called when the user drops onto this interaction's view.
+ * The delegate should now request data from the session's
+ * items' item providers. Data may be requested *only* during
+ * the scope of this method.
+ */
+- (void)dropInteraction:(UIDropInteraction *)interaction performDrop:(id<UIDropSession>)session;
+
+/* Called when the user has dropped onto this interaction's view,
+ * after `-dropInteraction:performDrop:` has been called,
+ * and all resulting drop animations have completed.
+ *
+ * The delegate should cause the interaction's view to draw in its final post-drop state.
+ */
+- (void)dropInteraction:(UIDropInteraction *)interaction concludeDrop:(id<UIDropSession>)session;
+
+/* When the drag session ends, for any reason, this method will be called
+ * for *every* interaction that ever received `-dropInteraction:sessionDidEnter:`,
+ * `-dropInteraction:sessionDidUpdate:`, or `-dropInteraction:sessionDidExit:`.
+ *
+ * If you were keeping track of the session for any reason, you may now forget it.
+ */
+- (void)dropInteraction:(UIDropInteraction *)interaction sessionDidEnd:(id<UIDropSession>)session;
+
+/* Drop animation. */
+
+/* Called when the drop happens, after `-dropInteraction:performDrop:`, once for each visible item.
+ * Provide a preview to animate the item to where it belongs.
+ * We provide `defaultPreview` which would move the current preview to the center of the interaction's view.
+ * You may return:
+ * - defaultPreview, to use it as-is
+ * - nil, to fade the drag item in place
+ * - [defaultPreview retargetedPreviewWithTarget:] to move the preview to a different target
+ * - a UITargetedDragPreview that you create however you like
+ */
+- (nullable UITargetedDragPreview *)dropInteraction:(UIDropInteraction *)interaction previewForDroppingItem:(UIDragItem *)item withDefault:(UITargetedDragPreview *)defaultPreview;
+
+/* Called when the drop animation is about to start, once for each
+ * visible item. Use the animator to animate your own changes alongside
+ * the system animation.
+ *
+ * (Note that the drag shows a limited number of items, so some of the items
+ *  may not be visible.)
+ */
+- (void)dropInteraction:(UIDropInteraction *)interaction item:(UIDragItem *)item willAnimateDropWithAnimator:(id<UIDragAnimating>)animator;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h	2016-09-23 21:28:35.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h	2017-05-30 01:57:44.000000000 -0400
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <UIKit/UIFocusGuide.h>
 #import <UIKit/UIFocusAnimationCoordinator.h>
+#import <UIKit/UIKitDefines.h>
 
 @class UIView, UIFocusUpdateContext;
 
@@ -21,6 +22,12 @@
     UIFocusHeadingPrevious      = 1 << 5,
 } NS_ENUM_AVAILABLE_IOS(9_0);
 
+#if UIKIT_STRING_ENUMS
+typedef NSString * UIFocusSoundIdentifier NS_EXTENSIBLE_STRING_ENUM;
+#else
+typedef NSString * UIFocusSoundIdentifier;
+#endif
+
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -46,6 +53,12 @@
 
 @optional
 
+/// Specifies an identifier corresponding to a sound that should be played for a focus update.
+/// Return UIFocusSoundIdentifierNone to opt out of sounds, UIFocusSoundIdentifierDefault for the system
+/// default sounds, a previously registered identifier for a custom sound, or nil to defer the decision
+/// to the parent.
+- (nullable UIFocusSoundIdentifier)soundIdentifierForFocusUpdateInContext:(UIFocusUpdateContext *)context API_AVAILABLE(tvos(11.0));
+
 @property (nonatomic, weak, readonly, nullable) UIView *preferredFocusedView NS_DEPRECATED_IOS(9_0, 10_0, "Use -preferredFocusEnvironments instead.");
 
 @end
@@ -77,10 +90,12 @@
 
 /// The view that was focused before the update. May be nil if no view was focused, such as when setting initial focus.
 /// If previouslyFocusedItem is not a view, this returns that item's containing view, otherwise they are equal.
+/// NOTE: This property will be deprecated in a future release. Use previouslyFocusedItem instead.
 @property (nonatomic, weak, readonly, nullable) UIView *previouslyFocusedView;
 
 /// The view that will be focused after the update. May be nil if no view will be focused.
 /// If nextFocusedItem is not a view, this returns that item's containing view, otherwise they are equal.
+/// NOTE: This property will be deprecated in a future release. Use nextFocusedItem instead.
 @property (nonatomic, weak, readonly, nullable) UIView *nextFocusedView;
 
 /// The focus heading in which the update is occuring.
@@ -88,4 +103,17 @@
 
 @end
 
+
+UIKIT_EXTERN NSNotificationName const UIFocusDidUpdateNotification API_AVAILABLE(ios(11.0), tvos(11.0));
+UIKIT_EXTERN NSNotificationName const UIFocusMovementDidFailNotification API_AVAILABLE(ios(11.0), tvos(11.0));
+
+UIKIT_EXTERN NSString * const UIFocusUpdateContextKey API_AVAILABLE(ios(11.0), tvos(11.0));
+UIKIT_EXTERN NSString * const UIFocusUpdateAnimationCoordinatorKey API_AVAILABLE(ios(11.0), tvos(11.0));
+
+/// Sound identifier for disabling sound during a focus update.
+UIKIT_EXTERN UIFocusSoundIdentifier const UIFocusSoundIdentifierNone API_AVAILABLE(tvos(11.0));
+
+/// Sound identifier for playing the default sound during a focus update.
+UIKIT_EXTERN UIFocusSoundIdentifier const UIFocusSoundIdentifierDefault API_AVAILABLE(tvos(11.0));
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusAnimationCoordinator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusAnimationCoordinator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusAnimationCoordinator.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusAnimationCoordinator.h	2017-05-27 22:37:30.000000000 -0400
@@ -9,6 +9,15 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+
+/// UIFocusAnimationContext is used to provide UIKit-determined context about animations that are related to a focus update.
+NS_CLASS_AVAILABLE_IOS(11_0) @protocol UIFocusAnimationContext <NSObject>
+
+/// The duration of the main animations in seconds.
+@property (nonatomic, readonly) NSTimeInterval duration;
+
+@end
+
 /// UIFocusAnimationCoordinator is used to coordinate disparate animations that are related to a focus update.
 NS_CLASS_AVAILABLE_IOS(9_0) @interface UIFocusAnimationCoordinator : NSObject
 
@@ -22,6 +31,28 @@
  */
 - (void)addCoordinatedAnimations:(nullable void (^)(void))animations completion:(nullable void (^)(void))completion;
 
+/**
+ Specifies focus-related animations that should be coordinated with the animations of the focusing item.
+
+ Any animations specified will be run in the same animation context as the main animation. The completion block is invoked after the UIKit-defined animations complete.
+
+ It is perfectly legitimate to only specify a completion block.
+
+ A context object is provided in the animation block with details of the UIKit-defined animations being run for the focusing item.
+ */
+- (void)addCoordinatedFocusingAnimations:(void (^ _Nullable)(id<UIFocusAnimationContext> context))animations completion:(void (^ _Nullable)(void))completion API_AVAILABLE(ios(11.0), tvos(11.0));
+
+/**
+ Specifies focus-related animations that should be coordinated with the animations of the un-focusing item.
+
+ Any animations specified will be run in the same animation context as the main animation. The completion block is invoked after the UIKit-defined animations complete.
+
+ It is perfectly legitimate to only specify a completion block.
+
+ A context object is provided in the animation block with details of the UIKit-defined animations being run for the un-focusing item.
+ */
+- (void)addCoordinatedUnfocusingAnimations:(void (^ _Nullable)(id<UIFocusAnimationContext> context))animations completion:(void (^ _Nullable)(void))completion API_AVAILABLE(ios(11.0), tvos(11.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusDebugger.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusDebugger.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusDebugger.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusDebugger.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,43 @@
+//
+//  UIFocusDebugger.h
+//  UIKit Framework
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+@protocol UIFocusDebuggerOutput, UIFocusEnvironment, UIFocusItem;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// UIFocusDebugger provides a collection of runtime utilities for debugging issues related to focus interaction.
+NS_CLASS_AVAILABLE_IOS(11_0) @interface UIFocusDebugger : NSObject
+
+/// Outputs an overview of all supported debugging utilities and other relevant information.
+///   - To use in Swift, enter `po UIFocusDebugger.help()` when paused in lldb.
+///   - To use in Objective-C, enter `po [UIFocusDebugger help]` when paused in lldb.
++ (id<UIFocusDebuggerOutput>)help;
+
+/// Outputs information for the currently focused item.
+///   - To use in Swift, enter `po UIFocusDebugger.status()` when paused in lldb.
+///   - To use in Objective-C, enter `po [UIFocusDebugger status]` when paused in lldb.
++ (id<UIFocusDebuggerOutput>)status;
+
+/// Outputs a diagnosis of the specified item's focusability, including any known issues that may be preventing focusability.
+///   - To use in Swift, enter `po UIFocusDebugger.checkFocusability(for: <item reference>)` when paused in lldb.
+///   - To use in Objective-C, enter `po [UIFocusDebugger checkFocusabilityForItem:<item reference>]` when paused in lldb.
++ (id<UIFocusDebuggerOutput>)checkFocusabilityForItem:(id<UIFocusItem>)item;
+
+/// Simulates a fake focus update requested by the specified environment (e.g. `[environment setNeedsFocusUpdate]`), outlining each step of the process for determining the next focused item.
+///   - To use in Swift, enter `po UIFocusDebugger.simulateFocusUpdateRequest(from: <environment reference>)` when paused in lldb.
+///   - To use in Objective-C, enter `po [UIFocusDebugger simulateFocusUpdateRequestFromEnvironment:<environment reference>]` when paused in lldb.
++ (id<UIFocusDebuggerOutput>)simulateFocusUpdateRequestFromEnvironment:(id<UIFocusEnvironment>)environment;
+
+@end
+
+NS_CLASS_AVAILABLE_IOS(11_0) @protocol UIFocusDebuggerOutput <NSObject>
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusSystem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusSystem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusSystem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocusSystem.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,38 @@
+//
+//  UIFocusSystem.h
+//  UIKit
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIFocus.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// UIFocusSystem instances manage focus state within a part of the user interface. They are in charge of tracking the current focused item, as well as processing focus updates.
+NS_CLASS_AVAILABLE_IOS(11_0) @interface UIFocusSystem : NSObject
+
+/// The currently focused item in this focus system.
+@property (nonatomic, weak, readonly, nullable) id<UIFocusItem> focusedItem;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// Requests a focus update to the specified environment. If accepted, the focus update will happen in the next run loop cycle.
+- (void)requestFocusUpdateToEnvironment:(id<UIFocusEnvironment>)environment;
+
+/// Forces any pending focus update to be committed immediately.
+- (void)updateFocusIfNeeded;
+
+/// Return the focus system that the provided environment is contained in. Returns nil if focus interaction is not supported, or if the environment is not associated with any focus system.
++ (nullable UIFocusSystem *)focusSystemForEnvironment:(id<UIFocusEnvironment>)environment;
+
+/// Returns true if `environment` is an ancestor of `otherEnvironment`, or false if otherwise.
++ (BOOL)environment:(id<UIFocusEnvironment>)environment containsEnvironment:(id<UIFocusEnvironment>)otherEnvironment;
+
+/// Registers a sound file for a given identifier.
++ (void)registerURL:(NSURL *)soundFileURL forSoundIdentifier:(UIFocusSoundIdentifier)identifier API_AVAILABLE(tvos(11.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFont.h	2017-05-27 22:37:30.000000000 -0400
@@ -19,7 +19,7 @@
 // Returns an instance of the font associated with the text style and scaled appropriately for the user's selected content size category. See UIFontDescriptor.h for the complete list.
 + (UIFont *)preferredFontForTextStyle:(UIFontTextStyle)style NS_AVAILABLE_IOS(7_0);
 // Returns an instance of the font associated with the text style and scaled appropriately for the content size category defined in the trait collection.
-+ (UIFont *)preferredFontForTextStyle:(UIFontTextStyle)style compatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection NS_AVAILABLE_IOS(10_0);
++ (UIFont *)preferredFontForTextStyle:(UIFontTextStyle)style compatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection NS_AVAILABLE_IOS(10_0) __WATCHOS_PROHIBITED;
 
 // Returns a font using CSS name matching semantics.
 + (nullable UIFont *)fontWithName:(NSString *)fontName size:(CGFloat)fontSize;
@@ -45,8 +45,8 @@
 // Weights used here are analogous to those used with UIFontDescriptor's UIFontWeightTrait.
 // See the UIFontWeight... constants in UIFontDescriptor.h for suggested values.
 // The caveat above about the use of ...systemFont... methods applies to these methods too.
-+ (UIFont *)systemFontOfSize:(CGFloat)fontSize weight:(CGFloat)weight NS_AVAILABLE_IOS(8_2);
-+ (UIFont *)monospacedDigitSystemFontOfSize:(CGFloat)fontSize weight:(CGFloat)weight NS_AVAILABLE_IOS(9_0);
++ (UIFont *)systemFontOfSize:(CGFloat)fontSize weight:(UIFontWeight)weight NS_AVAILABLE_IOS(8_2);
++ (UIFont *)monospacedDigitSystemFontOfSize:(CGFloat)fontSize weight:(UIFontWeight)weight NS_AVAILABLE_IOS(9_0);
 
 
 // Font attributes
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2017-05-25 06:42:45.000000000 -0400
@@ -51,6 +51,10 @@
 #else
 typedef NSString * UIFontTextStyle;
 #endif
+typedef NSString * UIFontDescriptorAttributeName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * UIFontDescriptorTraitKey NS_STRING_ENUM;
+typedef NSString * UIFontDescriptorFeatureKey NS_EXTENSIBLE_STRING_ENUM;
+typedef CGFloat UIFontWeight _NS_TYPED_EXTENSIBLE_ENUM;
 
 @class NSMutableDictionary, NSDictionary, NSArray, NSSet, UITraitCollection;
 
@@ -65,31 +69,31 @@
 @property(nonatomic, readonly) CGAffineTransform matrix;
 @property(nonatomic, readonly) UIFontDescriptorSymbolicTraits symbolicTraits;
 
-- (nullable id)objectForKey:(NSString *)anAttribute;
+- (nullable id)objectForKey:(UIFontDescriptorAttributeName)anAttribute;
 
 #if UIKIT_DEFINE_AS_PROPERTIES
-@property(nonatomic, readonly) NSDictionary<NSString *, id> *fontAttributes;
+@property(nonatomic, readonly) NSDictionary<UIFontDescriptorAttributeName, id> *fontAttributes;
 #else
-- (NSDictionary<NSString *, id> *)fontAttributes;
+- (NSDictionary<UIFontDescriptorAttributeName, id> *)fontAttributes;
 #endif
 
 // Instance conversion
 // Returns "normalized" font descriptors matching the receiver. mandatoryKeys is an NSSet instance containing keys that are required to be identical in order to be matched. mandatoryKeys can be nil.
-- (NSArray<UIFontDescriptor *> *)matchingFontDescriptorsWithMandatoryKeys:(nullable NSSet<NSString *> *)mandatoryKeys;
+- (NSArray<UIFontDescriptor *> *)matchingFontDescriptorsWithMandatoryKeys:(nullable NSSet<UIFontDescriptorAttributeName> *)mandatoryKeys;
 
 // Instantiation
-+ (UIFontDescriptor *)fontDescriptorWithFontAttributes:(NSDictionary<NSString *, id> *)attributes;
++ (UIFontDescriptor *)fontDescriptorWithFontAttributes:(NSDictionary<UIFontDescriptorAttributeName, id> *)attributes;
 + (UIFontDescriptor *)fontDescriptorWithName:(NSString *)fontName size:(CGFloat)size;
 + (UIFontDescriptor *)fontDescriptorWithName:(NSString *)fontName matrix:(CGAffineTransform)matrix;
 
 // Returns a font descriptor containing the text style and containing the user's selected content size category.
 + (UIFontDescriptor *)preferredFontDescriptorWithTextStyle:(UIFontTextStyle)style;
 // Returns a font descriptor containing the text style and containing the content size category defined in the trait collection.
-+ (UIFontDescriptor *)preferredFontDescriptorWithTextStyle:(UIFontTextStyle)style compatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection NS_AVAILABLE_IOS(10_0);
++ (UIFontDescriptor *)preferredFontDescriptorWithTextStyle:(UIFontTextStyle)style compatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection NS_AVAILABLE_IOS(10_0) __WATCHOS_PROHIBITED;
 
-- (instancetype)initWithFontAttributes:(NSDictionary<NSString *, id> *)attributes NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithFontAttributes:(NSDictionary<UIFontDescriptorAttributeName, id> *)attributes NS_DESIGNATED_INITIALIZER;
 
-- (UIFontDescriptor *)fontDescriptorByAddingAttributes:(NSDictionary<NSString *, id> *)attributes; // the new attributes take precedence over the existing ones in the receiver
+- (UIFontDescriptor *)fontDescriptorByAddingAttributes:(NSDictionary<UIFontDescriptorAttributeName, id> *)attributes; // the new attributes take precedence over the existing ones in the receiver
 - (UIFontDescriptor *)fontDescriptorWithSize:(CGFloat)newPointSize;
 - (UIFontDescriptor *)fontDescriptorWithMatrix:(CGAffineTransform)matrix;
 - (UIFontDescriptor *)fontDescriptorWithFace:(NSString *)newFace;
@@ -102,53 +106,53 @@
 
 // Predefined font attributes not defined in NSAttributedString.h
 
-UIKIT_EXTERN NSString *const UIFontDescriptorFamilyAttribute NS_AVAILABLE_IOS(7_0);
-UIKIT_EXTERN NSString *const UIFontDescriptorNameAttribute NS_AVAILABLE_IOS(7_0);
-UIKIT_EXTERN NSString *const UIFontDescriptorFaceAttribute NS_AVAILABLE_IOS(7_0);
-UIKIT_EXTERN NSString *const UIFontDescriptorSizeAttribute NS_AVAILABLE_IOS(7_0);
-UIKIT_EXTERN NSString *const UIFontDescriptorVisibleNameAttribute NS_AVAILABLE_IOS(7_0);
-
-UIKIT_EXTERN NSString *const UIFontDescriptorMatrixAttribute NS_AVAILABLE_IOS(7_0); // An NSValue containing a CGAffineTransform. (default: identity matrix)
-UIKIT_EXTERN NSString *const UIFontDescriptorCharacterSetAttribute NS_AVAILABLE_IOS(7_0); // An NSCharacterSet instance representing a set of Unicode characters covered by the font. (default: supplied by font)
-UIKIT_EXTERN NSString *const UIFontDescriptorCascadeListAttribute NS_AVAILABLE_IOS(7_0); // An NSArray instance. Each member of the array is a sub-descriptor. (default: the system default cascading list for user's locale)
-UIKIT_EXTERN NSString *const UIFontDescriptorTraitsAttribute NS_AVAILABLE_IOS(7_0); // An NSDictionary instance fully describing font traits. (default: supplied by font)
-UIKIT_EXTERN NSString *const UIFontDescriptorFixedAdvanceAttribute NS_AVAILABLE_IOS(7_0); // A float represented as an NSNumber. The value overrides glyph advancement specified by the font. (default: supplied by each glyph)
-UIKIT_EXTERN NSString *const UIFontDescriptorFeatureSettingsAttribute NS_AVAILABLE_IOS(7_0); // An array of dictionaries representing non-default font feature settings. Each dictionary contains UIFontFeatureTypeIdentifierKey and UIFontFeatureSelectorIdentifierKey.
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorFamilyAttribute NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorNameAttribute NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorFaceAttribute NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorSizeAttribute NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorVisibleNameAttribute NS_AVAILABLE_IOS(7_0);
+
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorMatrixAttribute NS_AVAILABLE_IOS(7_0); // An NSValue containing a CGAffineTransform. (default: identity matrix)
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorCharacterSetAttribute NS_AVAILABLE_IOS(7_0); // An NSCharacterSet instance representing a set of Unicode characters covered by the font. (default: supplied by font)
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorCascadeListAttribute NS_AVAILABLE_IOS(7_0); // An NSArray instance. Each member of the array is a sub-descriptor. (default: the system default cascading list for user's locale)
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorTraitsAttribute NS_AVAILABLE_IOS(7_0); // An NSDictionary instance fully describing font traits. (default: supplied by font)
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorFixedAdvanceAttribute NS_AVAILABLE_IOS(7_0); // A float represented as an NSNumber. The value overrides glyph advancement specified by the font. (default: supplied by each glyph)
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorFeatureSettingsAttribute NS_AVAILABLE_IOS(7_0); // An array of dictionaries representing non-default font feature settings. Each dictionary contains UIFontFeatureTypeIdentifierKey and UIFontFeatureSelectorIdentifierKey.
 
 // An NSString containing the desired Text Style
-UIKIT_EXTERN NSString *const UIFontDescriptorTextStyleAttribute NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontDescriptorTextStyleAttribute NS_AVAILABLE_IOS(7_0);
     
 // Font traits keys
 // This key is used with a trait dictionary to get the symbolic traits value as an NSNumber.
-UIKIT_EXTERN NSString *const UIFontSymbolicTrait NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorAttributeName const UIFontSymbolicTrait NS_AVAILABLE_IOS(7_0);
 
 // This key is used with a trait dictionary to get the normalized weight value as an NSNumber. The valid value range is from -1.0 to 1.0. The value of 0.0 corresponds to the regular or medium font weight.
-UIKIT_EXTERN NSString *const UIFontWeightTrait NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorTraitKey const UIFontWeightTrait NS_AVAILABLE_IOS(7_0);
 
 // This key is used with a trait dictionary to get the relative inter-glyph spacing value as an NSNumber. The valid value range is from -1.0 to 1.0. The value of 0.0 corresponds to the regular glyph spacing.
-UIKIT_EXTERN NSString *const UIFontWidthTrait NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorTraitKey const UIFontWidthTrait NS_AVAILABLE_IOS(7_0);
 
 // This key is used with a trait dictionary to get the relative slant angle value as an NSNumber. The valid value range is from -1.0 to 1.0. The value or 0.0 corresponds to 0 degree clockwise rotation from the vertical and 1.0 corresponds to 30 degrees clockwise rotation.
-UIKIT_EXTERN NSString *const UIFontSlantTrait NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorTraitKey const UIFontSlantTrait NS_AVAILABLE_IOS(7_0);
 
 // Suggested values for use with UIFontWeightTrait, and UIFont's systemFontOfSize:weight:
 // Beware that most fonts will _not_ have variants available in all these weights!
-UIKIT_EXTERN const CGFloat UIFontWeightUltraLight NS_AVAILABLE_IOS(8_2);
-UIKIT_EXTERN const CGFloat UIFontWeightThin NS_AVAILABLE_IOS(8_2);
-UIKIT_EXTERN const CGFloat UIFontWeightLight NS_AVAILABLE_IOS(8_2);
-UIKIT_EXTERN const CGFloat UIFontWeightRegular NS_AVAILABLE_IOS(8_2);
-UIKIT_EXTERN const CGFloat UIFontWeightMedium NS_AVAILABLE_IOS(8_2);
-UIKIT_EXTERN const CGFloat UIFontWeightSemibold NS_AVAILABLE_IOS(8_2);
-UIKIT_EXTERN const CGFloat UIFontWeightBold NS_AVAILABLE_IOS(8_2);
-UIKIT_EXTERN const CGFloat UIFontWeightHeavy NS_AVAILABLE_IOS(8_2);
-UIKIT_EXTERN const CGFloat UIFontWeightBlack NS_AVAILABLE_IOS(8_2);
+UIKIT_EXTERN const UIFontWeight UIFontWeightUltraLight NS_AVAILABLE_IOS(8_2);
+UIKIT_EXTERN const UIFontWeight UIFontWeightThin NS_AVAILABLE_IOS(8_2);
+UIKIT_EXTERN const UIFontWeight UIFontWeightLight NS_AVAILABLE_IOS(8_2);
+UIKIT_EXTERN const UIFontWeight UIFontWeightRegular NS_AVAILABLE_IOS(8_2);
+UIKIT_EXTERN const UIFontWeight UIFontWeightMedium NS_AVAILABLE_IOS(8_2);
+UIKIT_EXTERN const UIFontWeight UIFontWeightSemibold NS_AVAILABLE_IOS(8_2);
+UIKIT_EXTERN const UIFontWeight UIFontWeightBold NS_AVAILABLE_IOS(8_2);
+UIKIT_EXTERN const UIFontWeight UIFontWeightHeavy NS_AVAILABLE_IOS(8_2);
+UIKIT_EXTERN const UIFontWeight UIFontWeightBlack NS_AVAILABLE_IOS(8_2);
 
 // Font feature keys
 // A number object specifying font feature type such as ligature, character shape, etc.
-UIKIT_EXTERN NSString *const UIFontFeatureTypeIdentifierKey NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorFeatureKey const UIFontFeatureTypeIdentifierKey NS_AVAILABLE_IOS(7_0);
 
 // A number object specifying font feature selector such as common ligature off, traditional character shape, etc.
-UIKIT_EXTERN NSString *const UIFontFeatureSelectorIdentifierKey NS_AVAILABLE_IOS(7_0);
+UIKIT_EXTERN UIFontDescriptorFeatureKey const UIFontFeatureSelectorIdentifierKey NS_AVAILABLE_IOS(7_0);
 
 // Font text styles, semantic descriptions of the intended use for a font returned by +[UIFont preferredFontForTextStyle:]
 UIKIT_EXTERN UIFontTextStyle const UIFontTextStyleTitle1 NS_AVAILABLE_IOS(9_0);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontMetrics.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  UIFontMetrics.h
+//  UIKit
+//
+//  Copyright (c) 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIFont.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0))
+@interface UIFontMetrics : NSObject
+
+@property (class, readonly, strong) UIFontMetrics *defaultMetrics;
+
++ (instancetype)metricsForTextStyle:(UIFontTextStyle)textStyle;
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initForTextStyle:(UIFontTextStyle)textStyle NS_DESIGNATED_INITIALIZER;
+
+- (UIFont *)scaledFontForFont:(UIFont *)font;
+- (UIFont *)scaledFontForFont:(UIFont *)font maximumPointSize:(CGFloat)maximumPointSize;
+- (UIFont *)scaledFontForFont:(UIFont *)font compatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection __WATCHOS_PROHIBITED;
+- (UIFont *)scaledFontForFont:(UIFont *)font maximumPointSize:(CGFloat)maximumPointSize compatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection __WATCHOS_PROHIBITED;
+
+- (CGFloat)scaledValueForValue:(CGFloat)value;
+- (CGFloat)scaledValueForValue:(CGFloat)value compatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection __WATCHOS_PROHIBITED;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2016-08-12 01:05:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2017-05-27 22:37:29.000000000 -0400
@@ -16,6 +16,12 @@
     CGFloat top, left, bottom, right;  // specify amount to inset (positive) for each of the edges. values can be negative to 'outset'
 } UIEdgeInsets;
 
+/* Specifically for use in methods and functions supporting user interface layout direction
+ */
+typedef struct NSDirectionalEdgeInsets {
+    CGFloat top, leading, bottom, trailing;  // specify amount to inset (positive) for each of the edges. values can be negative to 'outset'
+} NSDirectionalEdgeInsets API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
+
 typedef struct UIOffset {
     CGFloat horizontal, vertical; // specify amount to offset a position, positive for right or down, negative for left or up
 } UIOffset;
@@ -34,6 +40,12 @@
     return insets;
 }
 
+UIKIT_STATIC_INLINE NSDirectionalEdgeInsets NSDirectionalEdgeInsetsMake(CGFloat top, CGFloat leading, CGFloat bottom, CGFloat trailing) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0))
+{
+    NSDirectionalEdgeInsets insets = {top, leading, bottom, trailing};
+    return insets;
+}
+
 UIKIT_STATIC_INLINE CGRect UIEdgeInsetsInsetRect(CGRect rect, UIEdgeInsets insets) {
     rect.origin.x    += insets.left;
     rect.origin.y    += insets.top;
@@ -51,15 +63,22 @@
     return insets1.left == insets2.left && insets1.top == insets2.top && insets1.right == insets2.right && insets1.bottom == insets2.bottom;
 }
 
+UIKIT_STATIC_INLINE BOOL NSDirectionalEdgeInsetsEqualToDirectionalEdgeInsets(NSDirectionalEdgeInsets insets1, NSDirectionalEdgeInsets insets2) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0))
+{
+    return insets1.leading == insets2.leading && insets1.top == insets2.top && insets1.trailing == insets2.trailing && insets1.bottom == insets2.bottom;
+}
+
 UIKIT_STATIC_INLINE BOOL UIOffsetEqualToOffset(UIOffset offset1, UIOffset offset2) {
     return offset1.horizontal == offset2.horizontal && offset1.vertical == offset2.vertical;
 }
 
 #if UIKIT_REMOVE_ZERO_FROM_SWIFT
 UIKIT_EXTERN const UIEdgeInsets UIEdgeInsetsZero NS_SWIFT_UNAVAILABLE("Use UIEdgeInsets.zero instead");
+UIKIT_EXTERN const NSDirectionalEdgeInsets NSDirectionalEdgeInsetsZero API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
 UIKIT_EXTERN const UIOffset UIOffsetZero NS_SWIFT_UNAVAILABLE("Use UIOffset.zero instead");
 #else
 UIKIT_EXTERN const UIEdgeInsets UIEdgeInsetsZero;
+UIKIT_EXTERN const NSDirectionalEdgeInsets NSDirectionalEdgeInsetsZero;
 UIKIT_EXTERN const UIOffset UIOffsetZero;
 #endif
 
@@ -69,6 +88,7 @@
 UIKIT_EXTERN NSString *NSStringFromCGRect(CGRect rect);
 UIKIT_EXTERN NSString *NSStringFromCGAffineTransform(CGAffineTransform transform);
 UIKIT_EXTERN NSString *NSStringFromUIEdgeInsets(UIEdgeInsets insets);
+UIKIT_EXTERN NSString *NSStringFromDirectionalEdgeInsets(NSDirectionalEdgeInsets insets) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
 UIKIT_EXTERN NSString *NSStringFromUIOffset(UIOffset offset);
 
 UIKIT_EXTERN CGPoint CGPointFromString(NSString *string);
@@ -77,6 +97,7 @@
 UIKIT_EXTERN CGRect CGRectFromString(NSString *string);
 UIKIT_EXTERN CGAffineTransform CGAffineTransformFromString(NSString *string);
 UIKIT_EXTERN UIEdgeInsets UIEdgeInsetsFromString(NSString *string);
+UIKIT_EXTERN NSDirectionalEdgeInsets NSDirectionalEdgeInsetsFromString(NSString *string) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
 UIKIT_EXTERN UIOffset UIOffsetFromString(NSString *string);
 
 @interface NSValue (NSValueUIGeometryExtensions)
@@ -87,6 +108,7 @@
 + (NSValue *)valueWithCGRect:(CGRect)rect;
 + (NSValue *)valueWithCGAffineTransform:(CGAffineTransform)transform;
 + (NSValue *)valueWithUIEdgeInsets:(UIEdgeInsets)insets;
++ (NSValue *)valueWithDirectionalEdgeInsets:(NSDirectionalEdgeInsets)insets API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
 + (NSValue *)valueWithUIOffset:(UIOffset)insets NS_AVAILABLE_IOS(5_0);
 
 #if UIKIT_DEFINE_AS_PROPERTIES
@@ -96,6 +118,7 @@
 @property(nonatomic, readonly) CGRect CGRectValue;
 @property(nonatomic, readonly) CGAffineTransform CGAffineTransformValue;
 @property(nonatomic, readonly) UIEdgeInsets UIEdgeInsetsValue;
+@property(nonatomic, readonly) NSDirectionalEdgeInsets directionalEdgeInsetsValue API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
 @property(nonatomic, readonly) UIOffset UIOffsetValue NS_AVAILABLE_IOS(5_0);
 #else
 - (CGPoint)CGPointValue;
@@ -104,6 +127,7 @@
 - (CGRect)CGRectValue;
 - (CGAffineTransform)CGAffineTransformValue;
 - (UIEdgeInsets)UIEdgeInsetsValue;
+- (NSDirectionalEdgeInsets)directionalEdgeInsetsValue API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
 - (UIOffset)UIOffsetValue NS_AVAILABLE_IOS(5_0);
 #endif
 
@@ -117,6 +141,7 @@
 - (void)encodeCGRect:(CGRect)rect forKey:(NSString *)key;
 - (void)encodeCGAffineTransform:(CGAffineTransform)transform forKey:(NSString *)key;
 - (void)encodeUIEdgeInsets:(UIEdgeInsets)insets forKey:(NSString *)key;
+- (void)encodeDirectionalEdgeInsets:(NSDirectionalEdgeInsets)insets forKey:(NSString *)key API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
 - (void)encodeUIOffset:(UIOffset)offset forKey:(NSString *)key NS_AVAILABLE_IOS(5_0);
 
 - (CGPoint)decodeCGPointForKey:(NSString *)key;
@@ -125,6 +150,7 @@
 - (CGRect)decodeCGRectForKey:(NSString *)key;
 - (CGAffineTransform)decodeCGAffineTransformForKey:(NSString *)key;
 - (UIEdgeInsets)decodeUIEdgeInsetsForKey:(NSString *)key;
+- (NSDirectionalEdgeInsets)decodeDirectionalEdgeInsetsForKey:(NSString *)key API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
 - (UIOffset)decodeUIOffsetForKey:(NSString *)key NS_AVAILABLE_IOS(5_0);
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h	2016-09-23 21:43:02.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGestureRecognizer.h	2017-05-30 01:57:27.000000000 -0400
@@ -74,6 +74,8 @@
 #endif
 - (CGPoint)locationOfTouch:(NSUInteger)touchIndex inView:(nullable UIView*)view; // the location of a particular touch
 
+@property (nullable, nonatomic, copy) NSString *name API_AVAILABLE(ios(11.0), tvos(11.0)); // name for debugging to appear in logging
+
 @end
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h	2017-05-27 22:37:30.000000000 -0400
@@ -16,9 +16,14 @@
 
 
 NS_CLASS_AVAILABLE_IOS(10_0) @interface UIGraphicsImageRendererFormat : UIGraphicsRendererFormat
-@property (nonatomic) CGFloat scale; // display scale of the context. defaults to mainScreen scale.
-@property (nonatomic) BOOL opaque; // indicates the bitmap context will draw fully opaque. defaults to NO.
-@property (nonatomic) BOOL prefersExtendedRange; // indicates the bitmap context should draw into a context capable of rendering extended color images. Defaults to NO on hardware that does not support deep color, YES on hardware that does.
+@property (nonatomic) CGFloat scale; // display scale of the context. The defaultFormat uses the scale most appropriate for the device.
+@property (nonatomic) BOOL opaque; // indicates the bitmap context will draw fully opaque. The defaultFormat sets this to NO.
+@property (nonatomic) BOOL prefersExtendedRange; // indicates the bitmap context should draw into a context capable of rendering extended color images. The defaultFormat sets this to NO on hardware that does not support deep color, YES on hardware that does.
+
+// Returns a format optimized for the specified trait collection, taking into account properties such as displayScale and displayGamut.
+// Traits that are not specified will be ignored, with their corresponding format properties defaulting to the values in defaultFormat.
++ (instancetype)formatForTraitCollection:(UITraitCollection *)traitCollection NS_AVAILABLE_IOS(11_0);
+
 @end
 
 NS_CLASS_AVAILABLE_IOS(10_0) @interface UIGraphicsImageRendererContext : UIGraphicsRendererContext
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2016-09-23 21:28:34.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2017-05-27 22:37:29.000000000 -0400
@@ -147,6 +147,12 @@
 
 @end
 
+
+@interface UIImage (UINSItemProvider) <NSItemProviderReading, NSItemProviderWriting>
+
+@end
+
+
 @interface UIImage(UIImageDeprecated)
 
 // use resizableImageWithCapInsets: and capInsets.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h	2016-05-03 18:21:21.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h	2017-05-27 22:37:30.000000000 -0400
@@ -45,15 +45,22 @@
     UIImagePickerControllerCameraFlashModeOn   = 1
 } __TVOS_PROHIBITED;
 
+typedef NS_ENUM(NSInteger, UIImagePickerControllerImageURLExportPreset) {
+    UIImagePickerControllerImageURLExportPresetCompatible = 0,
+    UIImagePickerControllerImageURLExportPresetCurrent
+} NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;
+
 // info dictionary keys
 UIKIT_EXTERN NSString *const UIImagePickerControllerMediaType __TVOS_PROHIBITED;      // an NSString (UTI, i.e. kUTTypeImage)
 UIKIT_EXTERN NSString *const UIImagePickerControllerOriginalImage __TVOS_PROHIBITED;  // a UIImage
 UIKIT_EXTERN NSString *const UIImagePickerControllerEditedImage __TVOS_PROHIBITED;    // a UIImage
 UIKIT_EXTERN NSString *const UIImagePickerControllerCropRect __TVOS_PROHIBITED;       // an NSValue (CGRect)
 UIKIT_EXTERN NSString *const UIImagePickerControllerMediaURL __TVOS_PROHIBITED;       // an NSURL
-UIKIT_EXTERN NSString *const UIImagePickerControllerReferenceURL        NS_AVAILABLE_IOS(4_1) __TVOS_PROHIBITED;  // an NSURL that references an asset in the AssetsLibrary framework
+UIKIT_EXTERN NSString *const UIImagePickerControllerReferenceURL        NS_DEPRECATED_IOS(4_1, 11_0, "Replace with public API: UIImagePickerControllerPHAsset") __TVOS_PROHIBITED;  // an NSURL that references an asset in the AssetsLibrary framework
 UIKIT_EXTERN NSString *const UIImagePickerControllerMediaMetadata       NS_AVAILABLE_IOS(4_1) __TVOS_PROHIBITED;  // an NSDictionary containing metadata from a captured photo
 UIKIT_EXTERN NSString *const UIImagePickerControllerLivePhoto NS_AVAILABLE_IOS(9_1) __TVOS_PROHIBITED;  // a PHLivePhoto
+UIKIT_EXTERN NSString *const UIImagePickerControllerPHAsset NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;  // a PHAsset
+UIKIT_EXTERN NSString *const UIImagePickerControllerImageURL NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;  // an NSURL
 
 NS_CLASS_AVAILABLE_IOS(2_0) __TVOS_PROHIBITED @interface UIImagePickerController : UINavigationController <NSCoding>
 
@@ -71,10 +78,13 @@
     // default value is an array containing kUTTypeImage.
 @property(nonatomic)           BOOL                                  allowsEditing NS_AVAILABLE_IOS(3_1);     // replacement for -allowsImageEditing; default value is NO.
 @property(nonatomic)           BOOL                                  allowsImageEditing NS_DEPRECATED_IOS(2_0, 3_1);
+@property(nonatomic)           UIImagePickerControllerImageURLExportPreset imageExportPreset NS_AVAILABLE_IOS(11_0);   // default value is UIImagePickerControllerImageExportPresetCompatible.
 
 // video properties apply only if mediaTypes includes kUTTypeMovie
 @property(nonatomic)           NSTimeInterval                        videoMaximumDuration NS_AVAILABLE_IOS(3_1); // default value is 10 minutes.
-@property(nonatomic)           UIImagePickerControllerQualityType    videoQuality NS_AVAILABLE_IOS(3_1);         // default value is UIImagePickerControllerQualityTypeMedium. If the cameraDevice does not support the videoQuality, it will use the default value.
+@property(nonatomic)           UIImagePickerControllerQualityType    videoQuality NS_DEPRECATED_IOS(3_1, 11_0, "Use videoExportPreset");         // default value is UIImagePickerControllerQualityTypeMedium. If the cameraDevice does not support the videoQuality, it will use the default value.
+@property(nonatomic, copy)     NSString                              *videoExportPreset NS_AVAILABLE_IOS(11_0);   // default value is AVAssetExportPresetMediumQuality. NSString (of one of the AVAssetExportPreset* constants). // Specifying a value for videoExportPreset will override a value specified for videoQuality
+
 
 // camera additions available only if sourceType is UIImagePickerControllerSourceTypeCamera.
 @property(nonatomic)           BOOL                                  showsCameraControls NS_AVAILABLE_IOS(3_1);   // set to NO to hide all standard camera UI. default is YES
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageView.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageView.h	2017-05-27 22:37:29.000000000 -0400
@@ -51,6 +51,12 @@
 // this layout guide can be used to align other elements with the image view's focused frame.
 @property(readonly,strong) UILayoutGuide *focusedFrameGuide UIKIT_AVAILABLE_TVOS_ONLY(9_0);
 
+// the overlayContentView will be placed above the image, automatically resized to fill the image view's frame, and created if necessary when this property is accessed.
+// You may add your own subviews to this view.
+// By default, the overlayContentView will clip its children to the image view's frame. Set the overlayContentView's clipsToBounds property to false to allow views to draw outside of the image.
+// On tvOS, if adjustsImageWhenAncestorFocused is true, the overlayContentView will receive the same floating effects as the image when focused.
+@property (nonatomic, strong, readonly) UIView *overlayContentView UIKIT_AVAILABLE_TVOS_ONLY(11_0);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputViewController.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInputViewController.h	2017-05-27 22:37:30.000000000 -0400
@@ -18,11 +18,14 @@
 
 @property (nullable, nonatomic, readonly) NSString *documentContextBeforeInput;
 @property (nullable, nonatomic, readonly) NSString *documentContextAfterInput;
+@property (nullable, nonatomic, readonly) NSString *selectedText API_AVAILABLE(ios(11.0));
 
 // An app can store UITextInputMode in its document context, when user switches to the document, the host will pass the inputMode as documentInputMode to the UIInputViewController,
 // which can switch to the inputMode and set primaryLanguage if it supports it.
 @property (nullable, nonatomic, readonly) UITextInputMode *documentInputMode NS_AVAILABLE_IOS(10_0);
 
+@property (nonatomic, readonly, copy) NSUUID *documentIdentifier API_AVAILABLE(ios(11.0));
+
 - (void)adjustTextPositionByCharacterOffset:(NSInteger)offset;
 
 @end
@@ -37,6 +40,9 @@
 // If specified, this will supersede any PrimaryLanguage in the Info.plist.
 @property (nullable, nonatomic, copy) NSString *primaryLanguage;
 
+@property (nonatomic, readonly) BOOL hasFullAccess API_AVAILABLE(ios(11.0));
+@property (nonatomic, readonly) BOOL needsInputModeSwitchKey API_AVAILABLE(ios(11.0));
+
 - (void)dismissKeyboard;
 - (void)advanceToNextInputMode;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInteraction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInteraction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInteraction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInteraction.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,31 @@
+//
+//  UIInteraction.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIInteraction <NSObject>
+
+@property (nonatomic, nullable, weak, readonly) __kindof UIView *view;
+
+- (void)willMoveToView:(nullable UIView *)view;
+- (void)didMoveToView:(nullable UIView *)view;
+
+@end
+
+
+@interface UIView (Interactions)
+
+- (void)addInteraction:(id<UIInteraction>)interaction API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)removeInteraction:(id<UIInteraction>)interaction API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+@property (nonatomic, copy) NSArray<id<UIInteraction>> *interactions API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2017-05-30 01:57:28.000000000 -0400
@@ -0,0 +1,936 @@
+#
+# Swift 3 specific notes are at the end of the file.
+# The following are notes applicable to Swift 3 and Swift 4.
+#
+---
+Name: UIKit
+Classes:
+- Name: UIBezierPath
+  Methods:
+  - Selector: 'reversing'
+    SwiftName: 'reversed'
+    MethodKind: Instance
+- Name: UIPrintInfo
+  Methods:
+  - Selector: printInfo
+    MethodKind: Class
+    SwiftName: 'printInfo()'
+- Name: UIPrintInteractionController
+  Properties:
+  - Name: 'sharedPrintController'
+    SwiftName: shared
+- Name: NSLayoutAnchor
+  Methods:
+  - Selector: 'constraintEqualToAnchor:'
+    SwiftName: constraint(equalTo:)
+    MethodKind: Instance
+  - Selector: 'constraintGreaterThanOrEqualToAnchor:'
+    SwiftName: constraint(greaterThanOrEqualTo:)
+    MethodKind: Instance
+  - Selector: 'constraintLessThanOrEqualToAnchor:'
+    SwiftName: constraint(lessThanOrEqualTo:)
+    MethodKind: Instance
+  - Selector: 'constraintEqualToAnchor:constant:'
+    SwiftName: constraint(equalTo:constant:)
+    MethodKind: Instance
+  - Selector: 'constraintGreaterThanOrEqualToAnchor:constant:'
+    SwiftName: constraint(greaterThanOrEqualTo:constant:)
+    MethodKind: Instance
+  - Selector: 'constraintLessThanOrEqualToAnchor:constant:'
+    SwiftName: constraint(lessThanOrEqualTo:constant:)
+    MethodKind: Instance
+- Name: NSLayoutXAxisAnchor
+  Methods:
+  - Selector: 'constraintEqualToSystemSpacingAfterAnchor:multiplier:'
+    SwiftName: constraintEqualToSystemSpacingAfter(_:multiplier:)
+    MethodKind: Instance
+  - Selector: 'constraintGreaterThanOrEqualToSystemSpacingAfterAnchor:multiplier:'
+    SwiftName: constraintGreaterThanOrEqualToSystemSpacingAfter(_:multiplier:)
+    MethodKind: Instance
+  - Selector: 'constraintLessThanOrEqualToSystemSpacingAfterAnchor:multiplier:'
+    SwiftName: constraintLessThanOrEqualToSystemSpacingAfter(_:multiplier:)
+    MethodKind: Instance
+- Name: NSLayoutYAxisAnchor
+  Methods:
+  - Selector: 'constraintEqualToSystemSpacingBelowAnchor:multiplier:'
+    SwiftName: constraintEqualToSystemSpacingBelow(_:multiplier:)
+    MethodKind: Instance
+  - Selector: 'constraintGreaterThanOrEqualToSystemSpacingBelowAnchor:multiplier:'
+    SwiftName: constraintGreaterThanOrEqualToSystemSpacingBelow(_:multiplier:)
+    MethodKind: Instance
+  - Selector: 'constraintLessThanOrEqualToSystemSpacingBelowAnchor:multiplier:'
+    SwiftName: constraintLessThanOrEqualToSystemSpacingBelow(_:multiplier:)
+    MethodKind: Instance
+- Name: NSLayoutDimension
+  Methods:
+  - Selector: 'constraintEqualToConstant:'
+    SwiftName: constraint(equalToConstant:)
+    MethodKind: Instance
+  - Selector: 'constraintGreaterThanOrEqualToConstant:'
+    SwiftName: constraint(greaterThanOrEqualToConstant:)
+    MethodKind: Instance
+  - Selector: 'constraintLessThanOrEqualToConstant:'
+    SwiftName: constraint(lessThanOrEqualToConstant:)
+    MethodKind: Instance
+  - Selector: 'constraintEqualToAnchor:multiplier:'
+    SwiftName: constraint(equalTo:multiplier:)
+    MethodKind: Instance
+  - Selector: 'constraintGreaterThanOrEqualToAnchor:multiplier:'
+    SwiftName: constraint(greaterThanOrEqualTo:multiplier:)
+    MethodKind: Instance
+  - Selector: 'constraintLessThanOrEqualToAnchor:multiplier:'
+    SwiftName: constraint(lessThanOrEqualTo:multiplier:)
+    MethodKind: Instance
+  - Selector: 'constraintEqualToAnchor:multiplier:constant:'
+    SwiftName: constraint(equalTo:multiplier:constant:)
+    MethodKind: Instance
+  - Selector: 'constraintGreaterThanOrEqualToAnchor:multiplier:constant:'
+    SwiftName: constraint(greaterThanOrEqualTo:multiplier:constant:)
+    MethodKind: Instance
+  - Selector: 'constraintLessThanOrEqualToAnchor:multiplier:constant:'
+    SwiftName: constraint(lessThanOrEqualTo:multiplier:constant:)
+    MethodKind: Instance
+- Name: NSLayoutConstraint
+  Properties:
+  - Name: firstItem
+    Nullability: O
+- Name: NSLayoutManager
+  Methods:
+  - Selector: 'getGlyphsInRange:glyphs:properties:characterIndexes:bidiLevels:'
+    SwiftName: getGlyphs(in:glyphs:properties:characterIndexes:bidiLevels:)
+    MethodKind: Instance
+  - Selector: 'textContainerForGlyphAtIndex:effectiveRange:'
+    SwiftName: textContainer(forGlyphAt:effectiveRange:)
+    MethodKind: Instance
+  - Selector: 'textContainerForGlyphAtIndex:effectiveRange:withoutAdditionalLayout:'
+    SwiftName: textContainer(forGlyphAt:effectiveRange:withoutAdditionalLayout:)
+    MethodKind: Instance
+  - Selector: 'lineFragmentRectForGlyphAtIndex:effectiveRange:'
+    SwiftName: lineFragmentRect(forGlyphAt:effectiveRange:)
+    MethodKind: Instance
+  - Selector: 'lineFragmentRectForGlyphAtIndex:effectiveRange:withoutAdditionalLayout:'
+    SwiftName: lineFragmentRect(forGlyphAt:effectiveRange:withoutAdditionalLayout:)
+    MethodKind: Instance
+  - Selector: 'lineFragmentUsedRectForGlyphAtIndex:effectiveRange:'
+    SwiftName: lineFragmentUsedRect(forGlyphAt:effectiveRange:)
+    MethodKind: Instance
+  - Selector: 'lineFragmentUsedRectForGlyphAtIndex:effectiveRange:withoutAdditionalLayout:'
+    SwiftName: lineFragmentUsedRect(forGlyphAt:effectiveRange:withoutAdditionalLayout:)
+    MethodKind: Instance
+  - Selector: 'locationForGlyphAtIndex:'
+    SwiftName: location(forGlyphAt:)
+    MethodKind: Instance
+  - Selector: 'notShownAttributeForGlyphAtIndex:'
+    SwiftName: notShownAttribute(forGlyphAt:)
+    MethodKind: Instance
+  - Selector: 'drawsOutsideLineFragmentForGlyphAtIndex:'
+    SwiftName: drawsOutsideLineFragment(forGlyphAt:)
+    MethodKind: Instance
+  - Selector: 'attachmentSizeForGlyphAtIndex:'
+    SwiftName: attachmentSize(forGlyphAt:)
+    MethodKind: Instance
+  - Selector: 'truncatedGlyphRangeInLineFragmentForGlyphAtIndex:'
+    SwiftName: truncatedGlyphRange(inLineFragmentForGlyphAt:)
+    MethodKind: Instance
+  - Selector: 'getLineFragmentInsertionPointsForCharacterAtIndex:alternatePositions:inDisplayOrder:positions:characterIndexes:'
+    SwiftName: getLineFragmentInsertionPoints(forCharacterAt:alternatePositions:inDisplayOrder:positions:characterIndexes:)
+    MethodKind: Instance
+- Name: NSString
+  Methods:
+  - Selector: 'sizeWithAttributes:'
+    SwiftName: size(withAttributes:)
+    MethodKind: Instance
+- Name: UIApplication
+  Methods:
+  - Selector: 'openURL:'
+    SwiftName: openURL(_:)
+    MethodKind: Instance
+  - Selector: 'canOpenURL:'
+    SwiftName: canOpenURL(_:)
+    MethodKind: Instance
+  - Selector: 'sendEvent:'
+    SwiftName: sendEvent(_:)
+    MethodKind: Instance
+  - Selector: 'registerForRemoteNotificationTypes:'
+    SwiftName: registerForRemoteNotifications(matching:)
+    MethodKind: Instance
+  - Selector: 'cancelLocalNotification:'
+    SwiftName: cancelLocalNotification(_:)
+    MethodKind: Instance
+  - Selector: 'registerUserNotificationSettings:'
+    SwiftName: registerUserNotificationSettings(_:)
+    MethodKind: Instance
+- Name: NSIndexPath
+  Methods:
+  - Selector: 'indexPathForItem:inSection:'
+    SwiftName: init(item:section:)
+    MethodKind: Class
+  - Selector: 'indexPathForRow:inSection:'
+    SwiftName: init(row:section:)
+    MethodKind: Class
+- Name: UICollisionBehavior
+  Methods:
+  - Selector: 'setTranslatesReferenceBoundsIntoBoundaryWithInsets:'
+    SwiftName: setTranslatesReferenceBoundsIntoBoundary(with:)
+    MethodKind: Instance
+- Name: UIControl
+  Methods:
+  - Selector: 'beginTrackingWithTouch:withEvent:'
+    SwiftName: beginTracking(_:with:)
+    MethodKind: Instance
+  - Selector: 'continueTrackingWithTouch:withEvent:'
+    SwiftName: continueTracking(_:with:)
+    MethodKind: Instance
+  - Selector: 'endTrackingWithTouch:withEvent:'
+    SwiftName: endTracking(_:with:)
+    MethodKind: Instance
+- Name: UIFieldBehavior
+  Methods:
+  - Selector: 'radialGravityFieldWithPosition:'
+    SwiftName: radialGravityField(position:)
+    MethodKind: Class
+  - Selector: 'linearGravityFieldWithVector:'
+    SwiftName: linearGravityField(direction:)
+    MethodKind: Class
+  - Selector: 'velocityFieldWithVector:'
+    SwiftName: velocityField(direction:)
+    MethodKind: Class
+  - Selector: 'noiseFieldWithSmoothness:animationSpeed:'
+    SwiftName: noiseField(smoothness:animationSpeed:)
+    MethodKind: Class
+  - Selector: 'turbulenceFieldWithSmoothness:animationSpeed:'
+    SwiftName: turbulenceField(smoothness:animationSpeed:)
+    MethodKind: Class
+- Name: UIFontMetrics
+  Methods:
+  - Selector: 'scaledValueForValue:compatibleWithTraitCollection:'
+    SwiftName: scaledValue(for:compatibleWith:)
+    MethodKind: Instance
+  - Selector: 'scaledValueForValue:'
+    SwiftName: scaledValue(for:)
+    MethodKind: Instance
+- Name: UIImageAsset
+  Methods:
+  - Selector: 'unregisterImageWithTraitCollection:'
+    SwiftName: unregister(imageWith:)
+    MethodKind: Instance
+- Name: UILocalizedIndexedCollation
+  Methods:
+  - Selector: 'sectionForSectionIndexTitleAtIndex:'
+    SwiftName: section(forSectionIndexTitle:)
+    MethodKind: Instance
+- Name: UINavigationBar
+  Methods:
+  - Selector: 'pushNavigationItem:animated:'
+    SwiftName: pushItem(_:animated:)
+    MethodKind: Instance
+  - Selector: 'popNavigationItemAnimated:'
+    SwiftName: popItem(animated:)
+    MethodKind: Instance
+- Name: UINavigationController
+  Methods:
+  - Selector: 'popToViewController:animated:'
+    SwiftName: popToViewController(_:animated:)
+    MethodKind: Instance
+- Name: UIPageControl
+  Methods:
+  - Selector: 'sizeForNumberOfPages:'
+    SwiftName: size(forNumberOfPages:)
+    MethodKind: Instance
+- Name: UIPasteboard
+  Properties:
+  - Name: pasteboardTypes
+    SwiftName: types
+  Methods:
+  - Selector: 'containsPasteboardTypes:'
+    SwiftName: contains(pasteboardTypes:)
+    MethodKind: Instance
+  - Selector: 'pasteboardTypesForItemSet:'
+    SwiftName: types(forItemSet:)
+    MethodKind: Instance
+  - Selector: 'containsPasteboardTypes:inItemSet:'
+    SwiftName: contains(pasteboardTypes:inItemSet:)
+    MethodKind: Instance
+- Name: UIPopoverController
+  Properties:
+  - Name: popoverContentSize
+    SwiftName: contentSize
+  - Name: isPopoverVisible
+    SwiftName: isVisible
+  - Name: popoverArrowDirection
+    SwiftName: arrowDirection
+  - Name: popoverLayoutMargins
+    SwiftName: layoutMargins
+  - Name: popoverBackgroundViewClass
+    SwiftName: backgroundViewClass
+  Methods:
+  - Selector: 'setPopoverContentSize:animated:'
+    SwiftName: setContentSize(_:animated:)
+    MethodKind: Instance
+  - Selector: 'presentPopoverFromRect:inView:permittedArrowDirections:animated:'
+    SwiftName: present(from:in:permittedArrowDirections:animated:)
+    MethodKind: Instance
+  - Selector: 'presentPopoverFromBarButtonItem:permittedArrowDirections:animated:'
+    SwiftName: present(from:permittedArrowDirections:animated:)
+    MethodKind: Instance
+  - Selector: 'dismissPopoverAnimated:'
+    SwiftName: dismiss(animated:)
+    MethodKind: Instance
+- Name: UIScrollView
+  Methods:
+  - Selector: 'touchesShouldBegin:withEvent:inContentView:'
+    SwiftName: touchesShouldBegin(_:with:in:)
+    MethodKind: Instance
+  - Selector: 'touchesShouldCancelInContentView:'
+    SwiftName: touchesShouldCancel(in:)
+    MethodKind: Instance
+- Name: UIStoryboardSegue
+  Properties:
+  - Name: sourceViewController
+    SwiftName: source
+  - Name: destinationViewController
+    SwiftName: destination
+- Name: UIStoryboardUnwindSegueSource
+  Properties:
+  - Name: sourceViewController
+    SwiftName: source
+- Name: UITextDragPreviewRenderer
+  Methods:
+  - Selector: 'adjustFirstLineRect:bodyRect:lastLineRect:textOrigin:'
+    SwiftName: adjust(firstLineRect:bodyRect:lastLineRect:textOrigin:)
+    MethodKind: Instance
+- Name: UIUserNotificationSettings
+  Methods:
+  - Selector: 'settingsForTypes:categories:'
+    SwiftName: init(types:categories:)
+    MethodKind: Class
+- Name: UIView
+  Methods:
+  - Selector: 'willMoveToWindow:'
+    SwiftName: willMove(toWindow:)
+    MethodKind: Instance
+  - Selector: 'viewWithTag:'
+    SwiftName: viewWithTag(_:)
+    MethodKind: Instance
+  - Selector: 'setNeedsDisplayInRect:'
+    SwiftName: setNeedsDisplay(_:)
+    MethodKind: Instance
+- Name: UIViewController
+  Properties:
+  - Name: presentedViewController
+    SwiftName: presentedViewController
+  - Name: presentingViewController
+    SwiftName: presentingViewController
+- Name: UIVibrancyEffect
+  Methods:
+  - Selector: 'effectForBlurEffect:'
+    SwiftName: init(blurEffect:)
+    MethodKind: Class
+- Name: UIWindow
+  Properties:
+  - Name: isKeyWindow
+    SwiftName: isKey
+  Methods:
+  - Selector: becomeKeyWindow
+    SwiftName: becomeKey()
+    MethodKind: Instance
+  - Selector: resignKeyWindow
+    SwiftName: resignKey()
+    MethodKind: Instance
+  - Selector: makeKeyWindow
+    SwiftName: makeKey()
+    MethodKind: Instance
+  - Selector: 'sendEvent:'
+    SwiftName: sendEvent(_:)
+    MethodKind: Instance
+- Name: UIGraphicsImageRendererFormat
+  Methods:
+  - Selector: 'formatForTraitCollection:'
+    SwiftName: init(for:)
+    MethodKind: Class
+- Name: UIDropProposal
+  Methods:
+  - Selector: 'initWithDropOperation:'
+    SwiftName: 'init(operation:)'
+    MethodKind: Instance
+- Name: UIPasteConfiguration
+  Methods:
+  - Selector: 'addTypeIdentifiersForAcceptingClass:'
+    SwiftName: 'addTypeIdentifiers(forAccepting:)'
+    MethodKind: Instance
+  - Selector: 'initWithTypeIdentifiersForAcceptingClass:'
+    MethodKind: Instance
+    SwiftName: 'init(forAccepting:)'
+Protocols:
+- Name: UIAppearance
+  Methods:
+  - Selector: 'appearanceWhenContainedInInstancesOfClasses:'
+    SwiftName: 'appearance(whenContainedInInstancesOf:)'
+    MethodKind: Class
+  - Selector: 'appearanceForTraitCollection:'
+    SwiftName: 'appearance(for:)'
+    MethodKind: Class
+  - Selector: 'appearanceForTraitCollection:whenContainedInInstancesOfClasses:'
+    SwiftName: 'appearance(for:whenContainedInInstancesOf:)'
+    MethodKind: Class
+- Name: UIActivityItemSource
+  Methods:
+  - Selector: 'activityViewController:itemForActivityType:'
+    MethodKind: Instance
+    Parameters:
+    - Position: 0
+      Nullability: N
+    - Position: 1
+      Nullability: O
+- Name: UIBarPositioningDelegate
+  Methods:
+  - Selector: 'positionForBar:'
+    SwiftName: position(for:)
+    MethodKind: Instance
+- Name: UIDocumentInteractionControllerDelegate
+  Methods:
+  - Selector: 'documentInteractionControllerViewControllerForPreview:'
+    SwiftName: documentInteractionControllerViewControllerForPreview(_:)
+    MethodKind: Instance
+  - Selector: 'documentInteractionControllerRectForPreview:'
+    SwiftName: documentInteractionControllerRectForPreview(_:)
+    MethodKind: Instance
+  - Selector: 'documentInteractionControllerViewForPreview:'
+    SwiftName: documentInteractionControllerViewForPreview(_:)
+    MethodKind: Instance
+  - Selector: 'documentInteractionControllerWillPresentOpenInMenu:'
+    SwiftName: documentInteractionControllerWillPresentOpenInMenu(_:)
+    MethodKind: Instance
+  - Selector: 'documentInteractionControllerDidDismissOpenInMenu:'
+    SwiftName: documentInteractionControllerDidDismissOpenInMenu(_:)
+    MethodKind: Instance
+- Name: UIDragInteractionDelegate
+  Methods:
+  - Selector: 'dragInteraction:previewForLiftingItem:session:'
+    SwiftName: 'dragInteraction(_:previewForLifting:session:)'
+    MethodKind: Instance
+  - Selector: 'dragInteraction:willAnimateLiftWithAnimator:session:'
+    SwiftName: 'dragInteraction(_:willAnimateLiftWith:session:)'
+    MethodKind: Instance
+  - Selector: 'dragInteraction:item:willAnimateCancelWithAnimator:'
+    SwiftName: 'dragInteraction(_:item:willAnimateCancelWith:)'
+    MethodKind: Instance
+- Name: UIDropInteractionDelegate
+  Methods:
+  - Selector: 'dropInteraction:item:willAnimateDropWithAnimator:'
+    SwiftName: 'dropInteraction(_:item:willAnimateDropWith:)'
+    MethodKind: Instance
+- Name: UINavigationControllerDelegate
+  Methods:
+  - Selector: 'navigationControllerPreferredInterfaceOrientationForPresentation:'
+    SwiftName: navigationControllerPreferredInterfaceOrientationForPresentation(_:)
+    MethodKind: Instance
+  - Selector: 'navigationController:interactionControllerForAnimationController:'
+    SwiftName: navigationController(_:interactionControllerFor:)
+    MethodKind: Instance
+- Name: UIPageViewControllerDelegate
+  Methods:
+  - Selector: 'pageViewControllerPreferredInterfaceOrientationForPresentation:'
+    SwiftName: pageViewControllerPreferredInterfaceOrientationForPresentation(_:)
+    MethodKind: Instance
+- Name: UIPasteConfigurationSupporting
+  Methods:
+  - Selector: 'pasteItemProviders:'
+    SwiftName: paste(itemProviders:)
+    MethodKind: Instance
+- Name: UIPopoverPresentationControllerDelegate
+  Methods:
+  - Selector: 'prepareForPopoverPresentation:'
+    SwiftName: prepareForPopoverPresentation(_:)
+    MethodKind: Instance
+- Name: UIScrollViewDelegate
+  Methods:
+  - Selector: 'scrollViewShouldScrollToTop:'
+    SwiftName: scrollViewShouldScrollToTop(_:)
+    MethodKind: Instance
+  - Selector: 'scrollViewDidScrollToTop:'
+    SwiftName: scrollViewDidScrollToTop(_:)
+    MethodKind: Instance
+- Name: UISearchControllerDelegate
+  Methods:
+  - Selector: 'willPresentSearchController:'
+    SwiftName: willPresentSearchController(_:)
+    MethodKind: Instance
+  - Selector: 'didPresentSearchController:'
+    SwiftName: didPresentSearchController(_:)
+    MethodKind: Instance
+  - Selector: 'willDismissSearchController:'
+    SwiftName: willDismissSearchController(_:)
+    MethodKind: Instance
+  - Selector: 'didDismissSearchController:'
+    SwiftName: didDismissSearchController(_:)
+    MethodKind: Instance
+  - Selector: 'presentSearchController:'
+    SwiftName: presentSearchController(_:)
+    MethodKind: Instance
+- Name: UISplitViewControllerDelegate
+  Methods:
+  - Selector: 'splitViewController:showDetailViewController:sender:'
+    SwiftName: splitViewController(_:showDetail:sender:)
+    MethodKind: Instance
+  - Selector: 'splitViewController:collapseSecondaryViewController:ontoPrimaryViewController:'
+    SwiftName: splitViewController(_:collapseSecondary:onto:)
+    MethodKind: Instance
+  - Selector: 'splitViewController:separateSecondaryViewControllerFromPrimaryViewController:'
+    SwiftName: splitViewController(_:separateSecondaryFrom:)
+    MethodKind: Instance
+  - Selector: 'splitViewControllerPreferredInterfaceOrientationForPresentation:'
+    SwiftName: splitViewControllerPreferredInterfaceOrientationForPresentation(_:)
+    MethodKind: Instance
+  - Selector: 'splitViewController:willShowViewController:invalidatingBarButtonItem:'
+    SwiftName: splitViewController(_:willShow:invalidating:)
+    MethodKind: Instance
+- Name: UITabBarControllerDelegate
+  Methods:
+  - Selector: 'tabBarControllerPreferredInterfaceOrientationForPresentation:'
+    SwiftName: tabBarControllerPreferredInterfaceOrientationForPresentation(_:)
+    MethodKind: Instance
+  - Selector: 'tabBarController:interactionControllerForAnimationController:'
+    SwiftName: tabBarController(_:interactionControllerFor:)
+    MethodKind: Instance
+- Name: UITextPasteItem
+  Methods:
+  - Selector: 'setStringResult:'
+    SwiftName: setResult(string:)
+    MethodKind: Instance
+  - Selector: 'setAttributedStringResult:'
+    SwiftName: setResult(attributedString:)
+    MethodKind: Instance
+  - Selector: 'setAttachmentResult:'
+    SwiftName: setResult(attachment:)
+    MethodKind: Instance
+- Name: UIViewControllerAnimatedTransitioning
+  Methods:
+  - Selector: 'transitionDuration:'
+    SwiftName: 'transitionDuration(using:)'
+    MethodKind: Instance
+  - Selector: 'animateTransition:'
+    SwiftName: 'animateTransition(using:)'
+    MethodKind: Instance
+  - Selector: 'interruptibleAnimatorForTransition:'
+    SwiftName: 'interruptibleAnimator(using:)'
+    MethodKind: Instance
+- Name: UIViewControllerTransitioningDelegate
+  Methods:
+  - Selector: 'animationControllerForPresentedController:presentingController:sourceController:'
+    SwiftName: 'animationController(forPresented:presenting:source:)'
+    MethodKind: Instance
+  - Selector: 'animationControllerForDismissedController:'
+    SwiftName: 'animationController(forDismissed:)'
+    MethodKind: Instance
+  - Selector: 'interactionControllerForPresentation:'
+    SwiftName: 'interactionControllerForPresentation(using:)'
+    MethodKind: Instance
+  - Selector: 'interactionControllerForDismissal:'
+    SwiftName: 'interactionControllerForDismissal(using:)'
+    MethodKind: Instance
+  - Selector: 'presentationControllerForPresentedViewController:presentingViewController:sourceViewController:'
+    SwiftName: 'presentationController(forPresented:presenting:source:)'
+    MethodKind: Instance
+Tags:
+- Name: NSTextLayoutOrientation
+  SwiftName: NSLayoutManager.TextLayoutOrientation
+- Name: NSGlyphProperty
+  SwiftName: NSLayoutManager.GlyphProperty
+- Name: NSControlCharacterAction
+  SwiftName: NSLayoutManager.ControlCharacterAction
+- Name: NSTypesetterBehavior
+  SwiftName: NSLayoutManager.TypesetterBehavior
+Typedefs:
+- Name: NSAttributedStringDocumentAttributeKey
+  SwiftName: NSAttributedString.DocumentAttributeKey
+- Name: NSAttributedStringDocumentReadingOptionKey
+  SwiftName: NSAttributedString.DocumentReadingOptionKey
+- Name: NSAttributedStringDocumentType
+  SwiftName: NSAttributedString.DocumentType
+- Name: NSTextEffectStyle
+  SwiftName: NSAttributedString.TextEffectStyle
+- Name: NSTextLayoutSectionKey
+  SwiftName: NSAttributedString.TextLayoutSectionKey
+- Name: NSTextTabOptionKey
+  SwiftName: NSTextTab.OptionKey
+- Name: UIFontDescriptorAttributeName
+  SwiftName: UIFontDescriptor.AttributeName
+- Name: UIFontDescriptorTraitKey
+  SwiftName: UIFontDescriptor.TraitKey
+- Name: UIFontDescriptorFeatureKey
+  SwiftName: UIFontDescriptor.FeatureKey
+- Name: UIFontWeight
+  SwiftName: UIFont.Weight
+Enumerators:
+- Name: NSLayoutFormatDirectionLeadingToTrailing
+  SwiftName: directionLeadingToTrailing
+- Name: UIViewAnimationOptionCurveEaseInOut
+  SwiftName: curveEaseInOut
+- Name: UIViewKeyframeAnimationOptionCalculationModeLinear
+  SwiftName: calculationModeLinear
+- Name: UIControlStateNormal
+  SwiftName: normal
+- Name: UIDocumentStateNormal
+  SwiftName: normal
+- Name: UIPrinterJobTypeUnknown
+  SwiftName: unknown
+- Name: UIUserInterfaceIdiomTV
+  SwiftName: tv
+- Name: UITextDragOptionStripTextColorFromPreviews
+  SwiftName: stripTextColorFromPreviews
+Globals:
+- Name: NSDirectionalEdgeInsetsZero
+  SwiftName: NSDirectionalEdgeInsets.zero
+- Name: UIStackViewSpacingUseDefault
+  SwiftName: UIStackView.spacingUseDefault
+- Name: UIStackViewSpacingUseSystem
+  SwiftName: UIStackView.spacingUseSystem
+- Name: NSFontAttributeName
+  SwiftName: font
+- Name: NSParagraphStyleAttributeName
+  SwiftName: paragraphStyle
+- Name: NSForegroundColorAttributeName
+  SwiftName: foregroundColor
+- Name: NSBackgroundColorAttributeName
+  SwiftName: backgroundColor
+- Name: NSLigatureAttributeName
+  SwiftName: ligature
+- Name: NSKernAttributeName
+  SwiftName: kern
+- Name: NSStrikethroughStyleAttributeName
+  SwiftName: strikethroughStyle
+- Name: NSUnderlineStyleAttributeName
+  SwiftName: underlineStyle
+- Name: NSStrokeColorAttributeName
+  SwiftName: strokeColor
+- Name: NSStrokeWidthAttributeName
+  SwiftName: strokeWidth 
+- Name: NSShadowAttributeName
+  SwiftName: shadow
+- Name: NSTextEffectAttributeName
+  SwiftName: textEffect 
+- Name: NSAttachmentAttributeName
+  SwiftName: attachment 
+- Name: NSLinkAttributeName
+  SwiftName: link 
+- Name: NSBaselineOffsetAttributeName
+  SwiftName: baselineOffset
+- Name: NSUnderlineColorAttributeName
+  SwiftName: underlineColor
+- Name: NSStrikethroughColorAttributeName
+  SwiftName: strikethroughColor
+- Name: NSObliquenessAttributeName
+  SwiftName: obliqueness
+- Name: NSExpansionAttributeName
+  SwiftName: expansion
+- Name: NSWritingDirectionAttributeName
+  SwiftName: writingDirection
+- Name: NSVerticalGlyphFormAttributeName
+  SwiftName: verticalGlyphForm
+- Name: NSPlainTextDocumentType
+  SwiftName: plain
+- Name: NSRTFTextDocumentType
+  SwiftName: rtf
+- Name: NSRTFDTextDocumentType
+  SwiftName: rtfd
+- Name: NSHTMLTextDocumentType
+  SwiftName: html
+- Name: NSDocumentTypeDocumentAttribute
+  SwiftName: documentType
+- Name: NSCharacterEncodingDocumentAttribute
+  SwiftName: characterEncoding
+- Name: NSDefaultAttributesDocumentAttribute
+  SwiftName: defaultAttributes
+- Name: NSPaperSizeDocumentAttribute
+  SwiftName: paperSize
+- Name: NSViewSizeDocumentAttribute
+  SwiftName: viewSize
+- Name: NSViewZoomDocumentAttribute
+  SwiftName: viewZoom
+- Name: NSViewModeDocumentAttribute
+  SwiftName: viewMode
+- Name: NSReadOnlyDocumentAttribute
+  SwiftName: readOnly
+- Name: NSBackgroundColorDocumentAttribute
+  SwiftName: backgroundColor
+- Name: NSHyphenationFactorDocumentAttribute
+  SwiftName: hyphenationFactor
+- Name: NSDefaultTabIntervalDocumentAttribute
+  SwiftName: defaultTabInterval
+- Name: NSTextLayoutSectionsAttribute
+  SwiftName: textLayoutSections
+- Name: NSTabColumnTerminatorsAttributeName
+  SwiftName: columnTerminators
+- Name: NSTextEffectLetterpressStyle
+  SwiftName: letterpressStyle
+- Name: NSPaperMarginDocumentAttribute 
+  SwiftName: paperMargin
+- Name: NSDocumentTypeDocumentOption
+  SwiftName: documentType
+- Name: NSDefaultAttributesDocumentOption
+  SwiftName: defaultAttributes
+- Name: NSCharacterEncodingDocumentOption
+  SwiftName: characterEncoding
+- Name: UIFontDescriptorFamilyAttribute
+  SwiftName: family
+- Name: UIFontDescriptorNameAttribute
+  SwiftName: name
+- Name: UIFontDescriptorFaceAttribute
+  SwiftName: face
+- Name: UIFontDescriptorSizeAttribute
+  SwiftName: size
+- Name: UIFontDescriptorVisibleNameAttribute
+  SwiftName: visibleName
+- Name: UIFontDescriptorMatrixAttribute
+  SwiftName: matrix
+- Name: UIFontDescriptorCharacterSetAttribute
+  SwiftName: characterSet
+- Name: UIFontDescriptorCascadeListAttribute
+  SwiftName: cascadeList
+- Name: UIFontDescriptorTraitsAttribute
+  SwiftName: traits
+- Name: UIFontDescriptorFixedAdvanceAttribute
+  SwiftName: fixedAdvance
+- Name: UIFontDescriptorFeatureSettingsAttribute
+  SwiftName: featureSettings
+- Name: UIFontDescriptorTextStyleAttribute
+  SwiftName: textStyle
+- Name: UIFontSymbolicTrait
+  SwiftName: symbolic
+- Name: UIFontWeightTrait
+  SwiftName: weight
+- Name: UIFontWidthTrait
+  SwiftName: width
+- Name: UIFontSlantTrait
+  SwiftName: slant
+- Name: UIFontFeatureTypeIdentifierKey
+  SwiftName: featureIdentifier
+- Name: UIFontFeatureSelectorIdentifierKey
+  SwiftName: typeIdentifier
+- Name: UIFontWeightUltraLight
+  SwiftName: ultraLight
+- Name: UIFontWeightThin
+  SwiftName: thin
+- Name: UIFontWeightLight
+  SwiftName: light
+- Name: UIFontWeightRegular
+  SwiftName: regular
+- Name: UIFontWeightMedium
+  SwiftName: medium
+- Name: UIFontWeightSemibold
+  SwiftName: semibold
+- Name: UIFontWeightBold
+  SwiftName: bold
+- Name: UIFontWeightHeavy
+  SwiftName: heavy
+- Name: UIFontWeightBlack
+  SwiftName: black
+Functions:
+- Name: NSDirectionalEdgeInsetsMake
+  Availability: nonswift
+- Name: NSDirectionalEdgeInsetsEqualToDirectionalEdgeInsets
+  Availability: nonswift
+#
+# Swift 3 specific conversions
+#
+SwiftVersions:
+- Version: 3
+  Classes:
+  - Name: NSLayoutConstraint
+    Properties:
+    - Name: firstItem
+      Nullability: U
+  - Name: UIKeyCommand
+    Properties:
+    - Name: input
+      Nullability: N
+  - Name: NSString
+    Methods:
+    - Selector: 'sizeWithAttributes:'
+      SwiftName: size(attributes:)
+      MethodKind: Instance
+  Protocols:
+  - Name: UIActivityItemSource
+    Methods:
+    - Selector: 'activityViewController:itemForActivityType:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Nullability: N
+      - Position: 1
+        Nullability: N
+  Tags:
+  - Name: NSTextLayoutOrientation
+    SwiftName: NSTextLayoutOrientation
+  - Name: NSGlyphProperty
+    SwiftName: NSGlyphProperty
+  - Name: NSControlCharacterAction
+    SwiftName: NSControlCharacterAction
+  - Name: NSTypesetterBehavior
+    SwiftName: NSTypesetterBehavior
+  Typedefs:
+  - Name: NSAttributedStringDocumentAttributeKey
+    SwiftWrapper: none
+  - Name: NSAttributedStringDocumentType
+    SwiftWrapper: none
+  - Name: NSTextLayoutSectionKey
+    SwiftWrapper: none
+  - Name: NSTextEffectStyle
+    SwiftWrapper: none
+  - Name: NSTextTabOptionKey
+    SwiftWrapper: none
+  - Name: NSAttributedStringDocumentReadingOptionKey
+    SwiftWrapper: none
+    Availability: nonswift
+  - Name: UIFontDescriptorAttributeName
+    SwiftWrapper: none
+  - Name: UIFontDescriptorTraitKey
+    SwiftWrapper: none
+  - Name: UIFontDescriptorFeatureKey
+    SwiftWrapper: none
+  - Name: UIFontWeight
+    SwiftWrapper: none
+  - Name: UILayoutPriority
+    SwiftWrapper: none
+  Globals:
+  - Name: NSFontAttributeName
+    SwiftName: NSFontAttributeName
+  - Name: NSParagraphStyleAttributeName
+    SwiftName: NSParagraphStyleAttributeName
+  - Name: NSForegroundColorAttributeName
+    SwiftName: NSForegroundColorAttributeName
+  - Name: NSBackgroundColorAttributeName
+    SwiftName: NSBackgroundColorAttributeName
+  - Name: NSLigatureAttributeName
+    SwiftName: NSLigatureAttributeName
+  - Name: NSKernAttributeName
+    SwiftName: NSKernAttributeName
+  - Name: NSStrikethroughStyleAttributeName
+    SwiftName: NSStrikethroughStyleAttributeName
+  - Name: NSUnderlineStyleAttributeName 
+    SwiftName: NSUnderlineStyleAttributeName
+  - Name: NSStrokeColorAttributeName 
+    SwiftName: NSStrokeColorAttributeName
+  - Name: NSStrokeWidthAttributeName
+    SwiftName: NSStrokeWidthAttributeName
+  - Name: NSShadowAttributeName 
+    SwiftName: NSShadowAttributeName 
+  - Name: NSTextEffectAttributeName
+    SwiftName: NSTextEffectAttributeName 
+  - Name: NSAttachmentAttributeName
+    SwiftName: NSAttachmentAttributeName
+  - Name: NSLinkAttributeName 
+    SwiftName: NSLinkAttributeName
+  - Name: NSBaselineOffsetAttributeName
+    SwiftName: NSBaselineOffsetAttributeName
+  - Name: NSUnderlineColorAttributeName
+    SwiftName: NSUnderlineColorAttributeName
+  - Name: NSStrikethroughColorAttributeName
+    SwiftName: NSStrikethroughColorAttributeName
+  - Name: NSObliquenessAttributeName
+    SwiftName: NSObliquenessAttributeName
+  - Name: NSExpansionAttributeName
+    SwiftName: NSExpansionAttributeName
+  - Name: NSWritingDirectionAttributeName
+    SwiftName: NSWritingDirectionAttributeName
+  - Name: NSVerticalGlyphFormAttributeName 
+    SwiftName: NSVerticalGlyphFormAttributeName
+  - Name: NSPlainTextDocumentType 
+    SwiftName: NSPlainTextDocumentType
+  - Name: NSRTFTextDocumentType 
+    SwiftName: NSRTFTextDocumentType
+  - Name: NSRTFDTextDocumentType 
+    SwiftName: NSRTFDTextDocumentType
+  - Name: NSHTMLTextDocumentType 
+    SwiftName: NSHTMLTextDocumentType
+  - Name: NSDocumentTypeDocumentAttribute 
+    SwiftName: NSDocumentTypeDocumentAttribute
+  - Name: NSCharacterEncodingDocumentAttribute 
+    SwiftName: NSCharacterEncodingDocumentAttribute
+  - Name: NSDefaultAttributesDocumentAttribute 
+    SwiftName: NSDefaultAttributesDocumentAttribute
+  - Name: NSPaperSizeDocumentAttribute
+    SwiftName: NSPaperSizeDocumentAttribute
+  - Name: NSViewSizeDocumentAttribute
+    SwiftName: NSViewSizeDocumentAttribute
+  - Name: NSViewZoomDocumentAttribute
+    SwiftName: NSViewZoomDocumentAttribute
+  - Name: NSViewModeDocumentAttribute
+    SwiftName: NSViewModeDocumentAttribute
+  - Name: NSReadOnlyDocumentAttribute
+    SwiftName: NSReadOnlyDocumentAttribute
+  - Name: NSBackgroundColorDocumentAttribute
+    SwiftName: NSBackgroundColorDocumentAttribute
+  - Name: NSHyphenationFactorDocumentAttribute
+    SwiftName: NSHyphenationFactorDocumentAttribute
+  - Name: NSDefaultTabIntervalDocumentAttribute
+    SwiftName: NSDefaultTabIntervalDocumentAttribute
+  - Name: NSTextLayoutSectionsAttribute
+    SwiftName: NSTextLayoutSectionsAttribute
+  - Name: NSTabColumnTerminatorsAttributeName
+    SwiftName: NSTabColumnTerminatorsAttributeName
+  - Name: NSTextEffectLetterpressStyle
+    SwiftName: NSTextEffectLetterpressStyle
+  - Name: NSPaperMarginDocumentAttribute 
+    SwiftName: NSPaperMarginDocumentAttribute
+  - Name: NSDocumentTypeDocumentOption
+    Availability: nonswift
+  - Name: NSDefaultAttributesDocumentOption
+    Availability: nonswift
+  - Name: NSCharacterEncodingDocumentOption
+    Availability: nonswift
+  - Name: UIFontDescriptorFamilyAttribute
+    SwiftName: UIFontDescriptorFamilyAttribute
+  - Name: UIFontDescriptorNameAttribute
+    SwiftName: UIFontDescriptorNameAttribute
+  - Name: UIFontDescriptorFaceAttribute
+    SwiftName: UIFontDescriptorFaceAttribute
+  - Name: UIFontDescriptorSizeAttribute
+    SwiftName: UIFontDescriptorSizeAttribute
+  - Name: UIFontDescriptorVisibleNameAttribute
+    SwiftName: UIFontDescriptorVisibleNameAttribute
+  - Name: UIFontDescriptorMatrixAttribute
+    SwiftName: UIFontDescriptorMatrixAttribute
+  - Name: UIFontDescriptorCharacterSetAttribute
+    SwiftName: UIFontDescriptorCharacterSetAttribute
+  - Name: UIFontDescriptorCascadeListAttribute
+    SwiftName: UIFontDescriptorCascadeListAttribute
+  - Name: UIFontDescriptorTraitsAttribute
+    SwiftName: UIFontDescriptorTraitsAttribute
+  - Name: UIFontDescriptorFixedAdvanceAttribute
+    SwiftName: UIFontDescriptorFixedAdvanceAttribute
+  - Name: UIFontDescriptorFeatureSettingsAttribute
+    SwiftName: UIFontDescriptorFeatureSettingsAttribute
+  - Name: UIFontDescriptorTextStyleAttribute
+    SwiftName: UIFontDescriptorTextStyleAttribute
+  - Name: UIFontSymbolicTrait
+    SwiftName: UIFontSymbolicTrait
+  - Name: UIFontWeightTrait
+    SwiftName: UIFontWeightTrait
+  - Name: UIFontWidthTrait
+    SwiftName: UIFontWidthTrait
+  - Name: UIFontSlantTrait
+    SwiftName: UIFontSlantTrait
+  - Name: UIFontFeatureTypeIdentifierKey
+    SwiftName: UIFontFeatureTypeIdentifierKey
+  - Name: UIFontFeatureSelectorIdentifierKey
+    SwiftName: UIFontFeatureSelectorIdentifierKey
+  - Name: UIFontWeightUltraLight
+    SwiftName: UIFontWeightUltraLight
+  - Name: UIFontWeightThin
+    SwiftName: UIFontWeightThin
+  - Name: UIFontWeightLight
+    SwiftName: UIFontWeightLight
+  - Name: UIFontWeightRegular
+    SwiftName: UIFontWeightRegular
+  - Name: UIFontWeightMedium
+    SwiftName: UIFontWeightMedium
+  - Name: UIFontWeightSemibold
+    SwiftName: UIFontWeightSemibold
+  - Name: UIFontWeightBold
+    SwiftName: UIFontWeightBold
+  - Name: UIFontWeightHeavy
+    SwiftName: UIFontWeightHeavy
+  - Name: UIFontWeightBlack
+    SwiftName: UIFontWeightBlack
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h	2016-09-23 21:28:34.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.h	2017-05-30 01:57:43.000000000 -0400
@@ -14,6 +14,10 @@
 
 #import <UIKit/UIAccessibilityConstants.h>
 
+#if __has_include(<UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>)
+#import <UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>
+#endif
+
 #if __has_include(<UIKit/UIActivityIndicatorView.h>)
 #import <UIKit/UIActivityIndicatorView.h>
 #import <UIKit/UIActivity.h>
@@ -58,12 +62,16 @@
 #import <UIKit/UIDocumentPickerExtensionViewController.h>
 #import <UIKit/UICloudSharingController.h>
 #import <UIKit/NSFileProviderExtension.h>
+#import <UIKit/UIVisualEffect.h>
+#import <UIKit/UIBlurEffect.h>
+#import <UIKit/UIVibrancyEffect.h>
 #import <UIKit/UIVisualEffectView.h>
 #import <UIKit/UIEvent.h>
 #endif
 
 #import <UIKit/UIFont.h>
 #import <UIKit/UIFontDescriptor.h>
+#import <UIKit/UIFontMetrics.h>
 #import <UIKit/UIGeometry.h>
 
 #if __has_include(<UIKit/UIGestureRecognizer.h>)
@@ -98,8 +106,10 @@
 #import <UIKit/UIApplicationShortcutItem.h>
 #import <UIKit/UIUserNotificationSettings.h>
 #import <UIKit/UIFocus.h>
+#import <UIKit/UIFocusSystem.h>
 #import <UIKit/UIFocusGuide.h>
 #import <UIKit/UIFocusAnimationCoordinator.h>
+#import <UIKit/UIFocusDebugger.h>
 #import <UIKit/UILocalizedIndexedCollation.h>
 #import <UIKit/UILongPressGestureRecognizer.h>
 #import <UIKit/UIManagedDocument.h>
@@ -114,6 +124,8 @@
 #import <UIKit/UIPageViewController.h>
 #import <UIKit/UIPanGestureRecognizer.h>
 #import <UIKit/UIPasteboard.h>
+#import <UIKit/UIPasteConfiguration.h>
+#import <UIKit/UIPasteConfigurationSupporting.h>
 #import <UIKit/UIPickerView.h>
 #import <UIKit/UIPinchGestureRecognizer.h>
 #import <UIKit/UIPopoverController.h>
@@ -172,10 +184,26 @@
 #import <UIKit/UIViewController.h>
 #import <UIKit/UIWebView.h>
 #import <UIKit/UIWindow.h>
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
 #endif
 
 #import <UIKit/NSAttributedString.h>
 
+#if __has_include(<UIKit/NSItemProvider+UIKitAdditions.h>)
+#import <UIKit/NSItemProvider+UIKitAdditions.h>
+#endif
+
 #if __has_include(<UIKit/NSLayoutConstraint.h>)
 #import <UIKit/NSLayoutConstraint.h>
 #import <UIKit/NSLayoutAnchor.h>
@@ -186,6 +214,7 @@
 
 #import <UIKit/NSParagraphStyle.h>
 
+
 #if __has_include(<UIKit/NSShadow.h>)
 #import <UIKit/NSShadow.h>
 #endif
@@ -215,6 +244,15 @@
 #import <UIKit/UIRegion.h>
 #endif
 
+#if __has_include(<UIKit/UITextDragging.h>)
+#import <UIKit/UITextDragging.h>
+#import <UIKit/UITextDropping.h>
+#import <UIKit/UITextDropProposal.h>
+#import <UIKit/UITextDragPreviewRenderer.h>
+#import <UIKit/UITextDragURLPreviews.h>
+#import <UIKit/UIURLDragPreviewView.h>
+#endif
+
 #if __has_include(<UIKit/UIViewPropertyAnimator.h>)
 #import <UIKit/UIViewPropertyAnimator.h>
 #endif
@@ -225,3 +263,7 @@
 #import <UIKit/UIImpactFeedbackGenerator.h>
 #import <UIKit/UINotificationFeedbackGenerator.h>
 #endif
+
+#if __has_include(<DocumentManager/DocumentManager.h>)
+#import <DocumentManager/DocumentManager.h>
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h	2016-08-12 01:05:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h	2017-05-27 22:37:29.000000000 -0400
@@ -43,7 +43,7 @@
 
 @property(nonatomic) NSInteger numberOfLines;
 
-// these next 3 property allow the label to be autosized to fit a certain width by scaling the font size(s) by a scaling factor >= the minimum scaling factor
+// these next 3 properties allow the label to be autosized to fit a certain width by scaling the font size(s) by a scaling factor >= the minimum scaling factor
 // and to specify how the text baseline moves when it needs to shrink the font.
 
 @property(nonatomic) BOOL adjustsFontSizeToFitWidth;         // default is NO
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILayoutGuide.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILayoutGuide.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILayoutGuide.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILayoutGuide.h	2017-05-27 22:37:29.000000000 -0400
@@ -41,16 +41,16 @@
 
 /* Constraint creation conveniences. See NSLayoutAnchor.h for details.
  */
-@property(readonly, strong) NSLayoutXAxisAnchor *leadingAnchor;
-@property(readonly, strong) NSLayoutXAxisAnchor *trailingAnchor;
-@property(readonly, strong) NSLayoutXAxisAnchor *leftAnchor;
-@property(readonly, strong) NSLayoutXAxisAnchor *rightAnchor;
-@property(readonly, strong) NSLayoutYAxisAnchor *topAnchor;
-@property(readonly, strong) NSLayoutYAxisAnchor *bottomAnchor;
-@property(readonly, strong) NSLayoutDimension *widthAnchor;
-@property(readonly, strong) NSLayoutDimension *heightAnchor;
-@property(readonly, strong) NSLayoutXAxisAnchor *centerXAnchor;
-@property(readonly, strong) NSLayoutYAxisAnchor *centerYAnchor;
+@property(nonatomic,readonly,strong) NSLayoutXAxisAnchor *leadingAnchor;
+@property(nonatomic,readonly,strong) NSLayoutXAxisAnchor *trailingAnchor;
+@property(nonatomic,readonly,strong) NSLayoutXAxisAnchor *leftAnchor;
+@property(nonatomic,readonly,strong) NSLayoutXAxisAnchor *rightAnchor;
+@property(nonatomic,readonly,strong) NSLayoutYAxisAnchor *topAnchor;
+@property(nonatomic,readonly,strong) NSLayoutYAxisAnchor *bottomAnchor;
+@property(nonatomic,readonly,strong) NSLayoutDimension *widthAnchor;
+@property(nonatomic,readonly,strong) NSLayoutDimension *heightAnchor;
+@property(nonatomic,readonly,strong) NSLayoutXAxisAnchor *centerXAnchor;
+@property(nonatomic,readonly,strong) NSLayoutYAxisAnchor *centerYAnchor;
 
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationBar.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationBar.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationBar.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationBar.h	2017-05-27 22:37:38.000000000 -0400
@@ -11,9 +11,8 @@
 #import <UIKit/UIInterface.h>
 #import <UIKit/UIFont.h>
 #import <UIKit/UIKitDefines.h>
-#import <UIKit/UIButton.h>
-#import <UIKit/UIBarButtonItem.h>
 #import <UIKit/UIBarCommon.h>
+#import <UIKit/UINavigationItem.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -50,6 +49,9 @@
 @property(nullable,nonatomic,copy) NSArray<UINavigationItem *> *items;
 - (void)setItems:(nullable NSArray<UINavigationItem *> *)items animated:(BOOL)animated; // If animated is YES, then simulate a push or pop depending on whether the new top item was previously in the stack.
 
+/// When set to YES, the navigation bar will use a larger out-of-line title view when requested by the current navigation item. To specify when the large out-of-line title view appears, see UINavigationItem.largeTitleDisplayMode. Defaults to NO.
+@property (nonatomic, readwrite, assign) BOOL prefersLargeTitles UI_APPEARANCE_SELECTOR API_AVAILABLE(ios(11.0)); //API_UNAVAILABLE(tvos)
+
 /*
  The behavior of tintColor for bars has changed on iOS 7.0. It no longer affects the bar's background
  and behaves as described for the tintColor property added to UIView.
@@ -105,51 +107,4 @@
 
 @end
 
-NS_CLASS_AVAILABLE_IOS(2_0) @interface UINavigationItem : NSObject <NSCoding>
-
-- (instancetype)initWithTitle:(NSString *)title NS_DESIGNATED_INITIALIZER;
-- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
-
-@property(nullable, nonatomic,copy)   NSString        *title;             // Title when topmost on the stack. default is nil
-@property(nullable, nonatomic,strong) UIView          *titleView;         // Custom view to use in lieu of a title. May be sized horizontally. Only used when item is topmost on the stack.
-
-@property(nullable,nonatomic,copy)   NSString *prompt __TVOS_PROHIBITED;     // Explanatory text to display above the navigation bar buttons.
-@property(nullable,nonatomic,strong) UIBarButtonItem *backBarButtonItem __TVOS_PROHIBITED; // Bar button item to use for the back button in the child navigation item.
-
-@property(nonatomic,assign) BOOL hidesBackButton __TVOS_PROHIBITED; // If YES, this navigation item will hide the back button when it's on top of the stack.
-- (void)setHidesBackButton:(BOOL)hidesBackButton animated:(BOOL)animated __TVOS_PROHIBITED;
-
-/* Use these properties to set multiple items in a navigation bar.
- The older single properties (leftBarButtonItem and rightBarButtonItem) now refer to 
- the first item in the respective array of items.
- 
- NOTE: You'll achieve the best results if you use either the singular properties or
- the plural properties consistently and don't try to mix them.
- 
-   leftBarButtonItems are placed in the navigation bar left to right with the first
- item in the list at the left outside edge and left aligned.
-   rightBarButtonItems are placed right to left with the first item in the list at
- the right outside edge and right aligned.
- */
-@property(nullable,nonatomic,copy) NSArray<UIBarButtonItem *> *leftBarButtonItems NS_AVAILABLE_IOS(5_0);
-@property(nullable,nonatomic,copy) NSArray<UIBarButtonItem *> *rightBarButtonItems NS_AVAILABLE_IOS(5_0);
-- (void)setLeftBarButtonItems:(nullable NSArray<UIBarButtonItem *> *)items animated:(BOOL)animated NS_AVAILABLE_IOS(5_0);
-- (void)setRightBarButtonItems:(nullable NSArray<UIBarButtonItem *> *)items animated:(BOOL)animated NS_AVAILABLE_IOS(5_0);
-
-/* By default, the leftItemsSupplementBackButton property is NO. In this case,
- the back button is not drawn and the left item or items replace it. If you
- would like the left items to appear in addition to the back button (as opposed to instead of it)
- set leftItemsSupplementBackButton to YES.
- */
-@property(nonatomic) BOOL leftItemsSupplementBackButton NS_AVAILABLE_IOS(5_0) __TVOS_PROHIBITED;
-
-// Some navigation items want to display a custom left or right item when they're on top of the stack.
-// A custom left item replaces the regular back button unless you set leftItemsSupplementBackButton to YES
-@property(nullable, nonatomic,strong) UIBarButtonItem *leftBarButtonItem;
-@property(nullable, nonatomic,strong) UIBarButtonItem *rightBarButtonItem;
-- (void)setLeftBarButtonItem:(nullable UIBarButtonItem *)item animated:(BOOL)animated;
-- (void)setRightBarButtonItem:(nullable UIBarButtonItem *)item animated:(BOOL)animated;
-
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h	2017-05-30 01:57:27.000000000 -0400
@@ -0,0 +1,82 @@
+//
+//  UINavigationItem.h
+//  UIKit
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIView.h>
+#import <UIKit/UIBarButtonItem.h>
+
+@class UISearchController;
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, UINavigationItemLargeTitleDisplayMode) {
+    /// Automatically use the large out-of-line title based on the state of the previous item in the navigation bar. An item with largeTitleDisplayMode=Automatic will show or hide the large title based on the request of the previous navigation item. If the first item pushed is set to Automatic, then it will show the large title if the navigation bar has prefersLargeTitles=YES.
+    UINavigationItemLargeTitleDisplayModeAutomatic,
+    /// Always use a larger title when this item is top most.
+    UINavigationItemLargeTitleDisplayModeAlways,
+    /// Never use a larger title when this item is top most.
+    UINavigationItemLargeTitleDisplayModeNever,
+} NS_SWIFT_NAME(UINavigationItem.LargeTitleDisplayMode);
+
+NS_CLASS_AVAILABLE_IOS(2_0) @interface UINavigationItem : NSObject <NSCoding>
+
+- (instancetype)initWithTitle:(NSString *)title NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
+@property(nullable, nonatomic,copy)   NSString        *title;             // Title when topmost on the stack. default is nil
+@property(nullable, nonatomic,strong) UIView          *titleView;         // Custom view to use in lieu of a title. May be sized horizontally. Only used when item is topmost on the stack.
+
+@property(nullable,nonatomic,copy)   NSString *prompt __TVOS_PROHIBITED;     // Explanatory text to display above the navigation bar buttons.
+@property(nullable,nonatomic,strong) UIBarButtonItem *backBarButtonItem __TVOS_PROHIBITED; // Bar button item to use for the back button in the child navigation item.
+
+@property(nonatomic,assign) BOOL hidesBackButton __TVOS_PROHIBITED; // If YES, this navigation item will hide the back button when it's on top of the stack.
+- (void)setHidesBackButton:(BOOL)hidesBackButton animated:(BOOL)animated __TVOS_PROHIBITED;
+
+/* Use these properties to set multiple items in a navigation bar.
+ The older single properties (leftBarButtonItem and rightBarButtonItem) now refer to
+ the first item in the respective array of items.
+ 
+ NOTE: You'll achieve the best results if you use either the singular properties or
+ the plural properties consistently and don't try to mix them.
+ 
+ leftBarButtonItems are placed in the navigation bar left to right with the first
+ item in the list at the left outside edge and left aligned.
+ rightBarButtonItems are placed right to left with the first item in the list at
+ the right outside edge and right aligned.
+ */
+@property(nullable,nonatomic,copy) NSArray<UIBarButtonItem *> *leftBarButtonItems NS_AVAILABLE_IOS(5_0);
+@property(nullable,nonatomic,copy) NSArray<UIBarButtonItem *> *rightBarButtonItems NS_AVAILABLE_IOS(5_0);
+- (void)setLeftBarButtonItems:(nullable NSArray<UIBarButtonItem *> *)items animated:(BOOL)animated NS_AVAILABLE_IOS(5_0);
+- (void)setRightBarButtonItems:(nullable NSArray<UIBarButtonItem *> *)items animated:(BOOL)animated NS_AVAILABLE_IOS(5_0);
+
+/* By default, the leftItemsSupplementBackButton property is NO. In this case,
+ the back button is not drawn and the left item or items replace it. If you
+ would like the left items to appear in addition to the back button (as opposed to instead of it)
+ set leftItemsSupplementBackButton to YES.
+ */
+@property(nonatomic) BOOL leftItemsSupplementBackButton NS_AVAILABLE_IOS(5_0) __TVOS_PROHIBITED;
+
+// Some navigation items want to display a custom left or right item when they're on top of the stack.
+// A custom left item replaces the regular back button unless you set leftItemsSupplementBackButton to YES
+@property(nullable, nonatomic,strong) UIBarButtonItem *leftBarButtonItem;
+@property(nullable, nonatomic,strong) UIBarButtonItem *rightBarButtonItem;
+- (void)setLeftBarButtonItem:(nullable UIBarButtonItem *)item animated:(BOOL)animated;
+- (void)setRightBarButtonItem:(nullable UIBarButtonItem *)item animated:(BOOL)animated;
+
+/// When UINavigationBar.prefersLargeTitles=YES, this property controls when the larger out-of-line title is displayed. If prefersLargeTitles=NO, this property has no effect. The default value is Automatic.
+@property (nonatomic, readwrite, assign) UINavigationItemLargeTitleDisplayMode largeTitleDisplayMode API_AVAILABLE(ios(11.0)); //API_UNAVAILABLE(tvos)
+
+// A view controller that will be shown inside of a navigation controller can assign a UISearchController to this property to display the search controller’s search bar in its containing navigation controller’s navigation bar.
+@property (nonatomic, retain, nullable) UISearchController *searchController API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
+
+// If this property is true (the default), the searchController’s search bar will hide as the user scrolls in the top view controller’s scroll view. If false, the search bar will remain visible and pinned underneath the navigation bar.
+@property (nonatomic) BOOL hidesSearchBarWhenScrolling API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
+
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfiguration.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfiguration.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfiguration.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  UIPasteConfiguration.h
+//  UIKit
+//
+//  Copyright © 2007-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@interface UIPasteConfiguration : NSObject <NSSecureCoding, NSCopying>
+
+@property (nonatomic, copy) NSArray<NSString *> *acceptableTypeIdentifiers;
+
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)initWithAcceptableTypeIdentifiers:(NSArray<NSString *> *)acceptableTypeIdentifiers;
+- (void)addAcceptableTypeIdentifiers:(NSArray<NSString *> *)acceptableTypeIdentifiers;
+
+// Uses the readableTypeIdentifiersForItemProvider class property to get acceptable types.
+- (instancetype)initWithTypeIdentifiersForAcceptingClass:(Class<NSItemProviderReading>)aClass;
+- (void)addTypeIdentifiersForAcceptingClass:(Class<NSItemProviderReading>)aClass;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfigurationSupporting.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfigurationSupporting.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfigurationSupporting.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteConfigurationSupporting.h	2017-05-27 22:37:29.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  UIPasteConfigurationSupporting.h
+//  UIKit
+//
+//  Copyright © 2007-2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIPasteConfiguration;
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UIPasteConfigurationSupporting <NSObject>
+
+@property (nonatomic, copy, nullable) UIPasteConfiguration *pasteConfiguration;
+
+@optional
+- (void)pasteItemProviders:(NSArray<NSItemProvider *> *)itemProviders;
+- (BOOL)canPasteItemProviders:(NSArray<NSItemProvider *> *)itemProviders;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h	2016-09-23 21:28:34.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h	2017-05-27 22:37:39.000000000 -0400
@@ -40,6 +40,16 @@
 - (void)setPersistent:(BOOL)persistent NS_DEPRECATED_IOS(3_0, 10_0, "Do not set persistence on pasteboards. This property is set automatically.");
 @property(readonly,nonatomic) NSInteger changeCount;
 
+// Item provider interface
+
+@property (nonatomic, copy) NSArray<__kindof NSItemProvider *> *itemProviders API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+- (void)setItemProviders:(NSArray<NSItemProvider *> *)itemProviders localOnly:(BOOL)localOnly expirationDate:(NSDate * _Nullable)expirationDate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+// Automatically creates item providers wrapping the objects passed in.
+- (void)setObjects:(NSArray<id<NSItemProviderWriting>> *)objects API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)setObjects:(NSArray<id<NSItemProviderWriting>> *)objects localOnly:(BOOL)localOnly expirationDate:(NSDate * _Nullable)expirationDate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
 // First item
 
 #if UIKIT_DEFINE_AS_PROPERTIES
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2016-09-23 21:28:34.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2017-05-27 22:37:38.000000000 -0400
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
 #import <UIKit/UIEvent.h>
+#import <UIKit/UIPasteConfigurationSupporting.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -112,7 +113,7 @@
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
 
-@property (nonatomic,readonly) NSString *input;
+@property (nullable,nonatomic,readonly) NSString *input;
 @property (nonatomic,readonly) UIKeyModifierFlags modifierFlags;
 @property (nullable,nonatomic,copy) NSString *discoverabilityTitle NS_AVAILABLE_IOS(9_0);
 
@@ -157,7 +158,7 @@
 @property (nullable, nonatomic, readonly, strong) UITextInputMode *textInputMode NS_AVAILABLE_IOS(7_0);
 /* When the first responder changes and an identifier is queried, the system will establish a context to
  * track the textInputMode automatically. The system will save and restore the state of that context to
- * the user defaults via the app identifier. Use of -textInputMode above will supercede use of -textInputContextIdentifier. */
+ * the user defaults via the app identifier. Use of -textInputMode above will supersede use of -textInputContextIdentifier. */
 @property (nullable, nonatomic, readonly, strong) NSString *textInputContextIdentifier NS_AVAILABLE_IOS(7_0);
 // This call is to remove stored app identifier state that is no longer needed.
 + (void)clearTextInputContextIdentifier:(NSString *)identifier NS_AVAILABLE_IOS(7_0);
@@ -180,5 +181,10 @@
 - (void)restoreUserActivityState:(NSUserActivity *)activity NS_AVAILABLE_IOS(8_0);
 @end
 
+#if TARGET_OS_IOS
+@interface UIResponder (UIPasteConfigurationSupporting) <UIPasteConfigurationSupporting>
+@end
+#endif
+
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreen.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreen.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreen.h	2017-02-24 03:01:40.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreen.h	2017-05-30 01:57:43.000000000 -0400
@@ -71,8 +71,8 @@
 
 @property (readonly) NSInteger maximumFramesPerSecond  NS_AVAILABLE_IOS(10_3); // The maximumFramesPerSecond this screen is capable of
 
-@property (nullable, nonatomic, weak, readonly) id<UIFocusItem> focusedItem NS_AVAILABLE_IOS(10_0);
-@property (nullable, nonatomic, weak, readonly) UIView *focusedView NS_AVAILABLE_IOS(9_0); // If focusedItem is not a view, this returns that item's containing view. Otherwise they are equal.
+@property (nullable, nonatomic, weak, readonly) id<UIFocusItem> focusedItem NS_AVAILABLE_IOS(10_0); // Returns the focused item for this screen's focus system. Use UIFocusSystem's focusedItem property instead – this property will be deprecated in a future release.
+@property (nullable, nonatomic, weak, readonly) UIView *focusedView NS_AVAILABLE_IOS(9_0); // If focusedItem is not a view, this returns that item's containing view. Otherwise they are equal. Use UIFocusSystem's focusedItem property instead – this property will be deprecated in a future release.
 @property (readonly, nonatomic) BOOL supportsFocus NS_AVAILABLE_IOS(9_0);
 
 @property(nonatomic,readonly) CGRect applicationFrame NS_DEPRECATED_IOS(2_0, 9_0, "Use -[UIScreen bounds]") __TVOS_PROHIBITED;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScrollView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScrollView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScrollView.h	2017-03-06 23:59:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScrollView.h	2017-05-30 01:57:43.000000000 -0400
@@ -31,6 +31,13 @@
     UIScrollViewIndexDisplayModeAlwaysHidden, // the index will never be displayed
 } API_AVAILABLE(tvos(10.2));
 
+typedef NS_ENUM(NSInteger, UIScrollViewContentInsetAdjustmentBehavior) {
+    UIScrollViewContentInsetAdjustmentAutomatic, // Similar to .scrollableAxes, but will also adjust the top & bottom contentInset when the scroll view is owned by a view controller with automaticallyAdjustsScrollViewContentInset = YES inside a navigation controller, regardless of whether the scroll view is scrollable
+    UIScrollViewContentInsetAdjustmentScrollableAxes, // Edges for scrollable axes are adjusted (i.e., contentSize.width/height > frame.size.width/height or alwaysBounceHorizontal/Vertical = YES)
+    UIScrollViewContentInsetAdjustmentNever, // contentInset is not adjusted
+    UIScrollViewContentInsetAdjustmentAlways, // contentInset is always adjusted by the scroll view's safeAreaInsets
+} API_AVAILABLE(ios(11.0),tvos(11.0));
+
 UIKIT_EXTERN const CGFloat UIScrollViewDecelerationRateNormal NS_AVAILABLE_IOS(3_0);
 UIKIT_EXTERN const CGFloat UIScrollViewDecelerationRateFast NS_AVAILABLE_IOS(3_0);
 
@@ -42,6 +49,31 @@
 @property(nonatomic)         CGPoint                      contentOffset;                  // default CGPointZero
 @property(nonatomic)         CGSize                       contentSize;                    // default CGSizeZero
 @property(nonatomic)         UIEdgeInsets                 contentInset;                   // default UIEdgeInsetsZero. add additional scroll area around content
+
+/* When contentInsetAdjustmentBehavior allows, UIScrollView may incorporate
+ its safeAreaInsets into the adjustedContentInset.
+ */
+@property(nonatomic, readonly) UIEdgeInsets adjustedContentInset API_AVAILABLE(ios(11.0),tvos(11.0));
+
+/* Also see -scrollViewDidChangeAdjustedContentInset: in the UIScrollViewDelegate protocol.
+ */
+- (void)adjustedContentInsetDidChange API_AVAILABLE(ios(11.0),tvos(11.0)) NS_REQUIRES_SUPER;
+
+/* Configure the behavior of adjustedContentInset.
+ Default is UIScrollViewContentInsetAdjustmentAutomatic.
+ */
+@property(nonatomic) UIScrollViewContentInsetAdjustmentBehavior contentInsetAdjustmentBehavior API_AVAILABLE(ios(11.0),tvos(11.0));
+
+/* contentLayoutGuide anchors (e.g., contentLayoutGuide.centerXAnchor, etc.) refer to
+ the untranslated content area of the scroll view.
+ */
+@property(nonatomic,readonly,strong) UILayoutGuide *contentLayoutGuide API_AVAILABLE(ios(11.0),tvos(11.0));
+
+/* frameLayoutGuide anchors (e.g., frameLayoutGuide.centerXAnchor) refer to
+ the untransformed frame of the scroll view.
+ */
+@property(nonatomic,readonly,strong) UILayoutGuide *frameLayoutGuide API_AVAILABLE(ios(11.0),tvos(11.0));
+
 @property(nullable,nonatomic,weak) id<UIScrollViewDelegate>        delegate;                       // default nil. weak reference
 @property(nonatomic,getter=isDirectionalLockEnabled) BOOL directionalLockEnabled;         // default NO. if YES, try to lock vertical or horizontal scrolling while dragging
 @property(nonatomic)         BOOL                         bounces;                        // default YES. if YES, bounces past edge of content and back again
@@ -105,7 +137,7 @@
 @property(nonatomic,readonly,getter=isZooming)       BOOL zooming;       // returns YES if user in zoom gesture
 @property(nonatomic,readonly,getter=isZoomBouncing)  BOOL zoomBouncing;  // returns YES if we are in the middle of zooming back to the min/max value
 
-// When the user taps the status bar, the scroll view beneath the touch which is closest to the status bar will be scrolled to top, but only if its `scrollsToTop` property is YES, its delegate does not return NO from `shouldScrollViewScrollToTop`, and it is not already at the top.
+// When the user taps the status bar, the scroll view beneath the touch which is closest to the status bar will be scrolled to top, but only if its `scrollsToTop` property is YES, its delegate does not return NO from `-scrollViewShouldScrollToTop:`, and it is not already at the top.
 // On iPhone, we execute this gesture only if there's one on-screen scroll view with `scrollsToTop` == YES. If more than one is found, none will be scrolled.
 @property(nonatomic) BOOL  scrollsToTop __TVOS_PROHIBITED;          // default is YES.
 
@@ -117,7 +149,7 @@
 // `pinchGestureRecognizer` will return nil when zooming is disabled.
 @property(nullable, nonatomic, readonly) UIPinchGestureRecognizer *pinchGestureRecognizer NS_AVAILABLE_IOS(5_0);
 // `directionalPressGestureRecognizer` is disabled by default, but can be enabled to perform scrolling in response to up / down / left / right arrow button presses directly, instead of scrolling indirectly in response to focus updates.
-@property(nonatomic, readonly) UIGestureRecognizer *directionalPressGestureRecognizer UIKIT_AVAILABLE_TVOS_ONLY(9_0);
+@property(nonatomic, readonly) UIGestureRecognizer *directionalPressGestureRecognizer API_DEPRECATED("Configuring the panGestureRecognizer for indirect scrolling automatically supports directional presses now, so this property is no longer useful.", tvos(9.0, 11.0));
 
 @property(nonatomic) UIScrollViewKeyboardDismissMode keyboardDismissMode NS_AVAILABLE_IOS(7_0); // default is UIScrollViewKeyboardDismissModeNone
 
@@ -151,6 +183,10 @@
 - (BOOL)scrollViewShouldScrollToTop:(UIScrollView *)scrollView;   // return a yes if you want to scroll to the top. if not defined, assumes YES
 - (void)scrollViewDidScrollToTop:(UIScrollView *)scrollView;      // called when scrolling animation finished. may be called immediately if already at top
 
+/* Also see -[UIScrollView adjustedContentInsetDidChange]
+ */
+- (void)scrollViewDidChangeAdjustedContentInset:(UIScrollView *)scrollView API_AVAILABLE(ios(11.0), tvos(11.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h	2016-08-12 01:05:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h	2017-05-27 22:37:38.000000000 -0400
@@ -12,6 +12,8 @@
 #import <UIKit/UIApplication.h>
 #import <UIKit/UIGeometry.h>
 #import <UIKit/UIBarButtonItem.h>
+#import <UIKit/UISpringLoadedInteractionSupporting.h>
+
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -101,5 +103,10 @@
 
 @end
 
+#if TARGET_OS_IOS
+@interface UISegmentedControl (SpringLoading) <UISpringLoadedInteractionSupporting>
+@end
+#endif
+
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISnapBehavior.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISnapBehavior.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISnapBehavior.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISnapBehavior.h	2017-05-27 22:37:30.000000000 -0400
@@ -17,7 +17,7 @@
 - (instancetype)initWithItem:(id <UIDynamicItem>)item snapToPoint:(CGPoint)point NS_DESIGNATED_INITIALIZER;
 
 @property (nonatomic, assign) CGPoint snapPoint NS_AVAILABLE_IOS(9_0);
-@property (nonatomic, assign) CGFloat damping; // damping value from 0.0 to 1.0. 0.0 is the least oscillation.
+@property (nonatomic, assign) CGFloat damping; // damping value from 0.0 to 1.0. 1.0 is the least oscillation.
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2016-08-12 01:05:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2017-05-27 22:37:30.000000000 -0400
@@ -18,6 +18,11 @@
     UISplitViewControllerDisplayModePrimaryOverlay,
 } NS_ENUM_AVAILABLE_IOS(8_0);
 
+typedef NS_ENUM(NSInteger, UISplitViewControllerPrimaryEdge) {
+    UISplitViewControllerPrimaryEdgeLeading,
+    UISplitViewControllerPrimaryEdgeTrailing,
+} API_AVAILABLE(ios(11.0), tvos(11.0));
+
 // This constant can be used with any sizing-related `UISplitViewController` properties to get the default system behavior.
 UIKIT_EXTERN CGFloat const UISplitViewControllerAutomaticDimension NS_AVAILABLE_IOS(8_0);
 
@@ -57,6 +62,9 @@
 // The current primary view controller's column width.
 @property(nonatomic,readonly) CGFloat primaryColumnWidth NS_AVAILABLE_IOS(8_0);
 
+// The edge of the UISplitViewController where the primary view controller should be positioned
+@property(nonatomic) UISplitViewControllerPrimaryEdge primaryEdge API_AVAILABLE(ios(11.0), tvos(11.0)); // default: UISplitViewControllerPrimaryEdgeLeading
+
 // In a horizontally-regular environment this will set either the master or detail view controller depending on the original target. In a compact environment this defaults to a full screen presentation. In general the master or detail view controller will have implemented showViewController:sender: so this method would not be invoked.
 - (void)showViewController:(UIViewController *)vc sender:(nullable id)sender NS_AVAILABLE_IOS(8_0);
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteraction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteraction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteraction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteraction.h	2017-05-30 01:57:43.000000000 -0400
@@ -0,0 +1,145 @@
+//
+//  UISpringLoadedInteraction.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIView.h>
+#import <UIKit/UIInteraction.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ An object conforming to UISpringLoadedInteractionEffect uses UISpringLoadedInteractionEffectState
+ to style the interaction view for the current springloading state.
+ 
+ - UISpringLoadedInteractionEffectStateInactive: the view is not engaged in springloading and should be displayed with its default style.
+ - UISpringLoadedInteractionEffectStatePossible: the view may springload and should provide a visual cue to the user. The default effect highlights the view.
+ - UISpringLoadedInteractionEffectStateActivating: the view is about to springload. The default effect will briefly flash while in this state.
+ - UISpringLoadedInteractionEffectStateActivated: the view springloaded and the activation handler is called. The default effect will restore the view to its original appearance.
+ */
+typedef NS_ENUM(NSInteger, UISpringLoadedInteractionEffectState) {
+    UISpringLoadedInteractionEffectStateInactive,
+    UISpringLoadedInteractionEffectStatePossible,
+    UISpringLoadedInteractionEffectStateActivating,
+    UISpringLoadedInteractionEffectStateActivated,
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+@protocol UISpringLoadedInteractionBehavior, UISpringLoadedInteractionEffect, UISpringLoadedInteractionContext;
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@interface UISpringLoadedInteraction : NSObject <UIInteraction>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+
+/**
+ The designated `UISpringLoadedInteraction` initializer.
+ 
+ @param interactionBehavior The interaction behavior object controlling the springloaded interaction activation. If nil, the default behavior will be used.
+ @param interactionEffect The interaction effect object styling the interaction's view. If nil, the default effect will be used.
+ @param handler The handler to be performed when springloading is activated.
+ @return An initialied springloaded interaction object or `nil` if the springloaded interaction could not be initialized.
+ */
+- (instancetype)initWithInteractionBehavior:(nullable id<UISpringLoadedInteractionBehavior>)interactionBehavior interactionEffect:(nullable id<UISpringLoadedInteractionEffect>)interactionEffect activationHandler:(void(^)(UISpringLoadedInteraction *interaction, id<UISpringLoadedInteractionContext> context))handler NS_DESIGNATED_INITIALIZER;
+
+
+/**
+ A springloaded interaction with the default interaction behavior and effect.
+ 
+ @param handler The handler to be performed when springloading is activated.
+ @return An initialied springloaded interaction object or `nil` if the springloaded interaction could not be initialized.
+ */
+- (instancetype)initWithActivationHandler:(void(^)(UISpringLoadedInteraction *interaction, id<UISpringLoadedInteractionContext> context))handler;
+
+@property (nonatomic, strong, readonly) id<UISpringLoadedInteractionBehavior> interactionBehavior;
+@property (nonatomic, strong, readonly) id<UISpringLoadedInteractionEffect> interactionEffect;
+
+@end
+
+/**
+ The interaction behavior of a `UISpringLoadedInteraction` object must adopt the `UISpringLoadedInteractionBehavior` protocol.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UISpringLoadedInteractionBehavior <NSObject>
+
+@required
+
+/**
+ Returns whether springloading should begin or continue for a given interaction.
+ 
+ @param interaction The springloaded interaction object requesting this information
+ @param context An object that provides information about the current drag.
+ @return true if the interaction should begin or continue springloading.
+ */
+- (BOOL)shouldAllowInteraction:(UISpringLoadedInteraction *)interaction withContext:(id<UISpringLoadedInteractionContext>)context;
+
+@optional
+/**
+ Informs the behavior that springloading for a given interaction was cancelled or activated.
+ 
+ @param interaction The springloaded interaction object providing this information.
+ */
+- (void)interactionDidFinish:(UISpringLoadedInteraction *)interaction;
+
+@end
+
+/**
+ The interaction effect of a `UISpringLoadedInteraction` object must adopt the `UISpringLoadedInteractionEffect` protocol.
+ It is responsible for styling the interaction view according to the current springloading state.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UISpringLoadedInteractionEffect <NSObject>
+
+@required
+
+// Executed whenever the state of the springloading state machine changes.
+// By default, the effect is performed on the view on which the interaction is installed.
+
+/**
+ Informs the effect that the springloading state changed.
+ 
+ @param interaction The springloaded interaction providing this information.
+ @param context An object that provides information about the current springloading state.
+ */
+- (void)interaction:(UISpringLoadedInteraction *)interaction didChangeWithContext:(id<UISpringLoadedInteractionContext>)context;
+
+@end
+
+
+/**
+ UISpringLoadedContext supplies information about the springloading state and current drag.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UISpringLoadedInteractionContext <NSObject>
+
+/**
+ The state that describes the current springloading style.
+ */
+@property (nonatomic, readonly) UISpringLoadedInteractionEffectState state;
+
+/**
+ The view to which the interaction effect is applied. Defaults to the interaction's view.
+ */
+@property (nonatomic, strong, nullable) UIView *targetView;
+
+/**
+ The `targetItem` allows to distinguish a region of the view on which the interaction is installed.
+ It is convenient to set this property to a model object associated to `targetView`.
+ */
+@property (nonatomic, strong, nullable) id targetItem;
+
+/**
+ Returns the point computed as the location of the current drag in a given view.
+ 
+ @param view A view on which the drag is taking place. Specify nil to indicate the window.
+ @return A point in the local coordinate system of `view`.
+ */
+- (CGPoint)locationInView:(nullable UIView *)view;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteractionSupporting.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteractionSupporting.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteractionSupporting.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISpringLoadedInteractionSupporting.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,20 @@
+//
+//  UISpringLoadedInteractionSupporting.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UISpringLoadedInteractionSupporting <NSObject>
+
+@property (nonatomic, assign, getter=isSpringLoaded) BOOL springLoaded UIKIT_AVAILABLE_IOS_ONLY(11_0);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStackView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStackView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStackView.h	2016-09-23 21:28:35.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStackView.h	2017-05-27 22:37:30.000000000 -0400
@@ -80,6 +80,23 @@
     UIStackViewAlignmentLastBaseline, // Valid for horizontal axis only
 } NS_ENUM_AVAILABLE_IOS(9_0);
 
+/* Used when setting custom spacing after an arranged subview to indicate reverting to 
+ the value specified by the spacing property. 
+ 
+ See -setCustomSpacing:afterView:, -customSpacingAfterView:
+ */
+static const CGFloat UIStackViewSpacingUseDefault API_AVAILABLE(ios(11.0),tvos(11.0)) = FLT_MAX;
+
+/* Used when setting custom spacing after an arranged subview to request the system 
+ spacing to the neighboring view. 
+ 
+ Also used as a token for the spacing property to request system spacing between
+ arranged subviews.
+ 
+ See spacing, -setCustomSpacing:afterView:, -customSpacingAfterView:
+ */
+static const CGFloat UIStackViewSpacingUseSystem API_AVAILABLE(ios(11.0),tvos(11.0)) = FLT_MIN;
+
 /* UIStackView is a non-rendering subclass of UIView, intended for managing layout of its subviews.
  You may not override +[UIStackView layerClass], and -drawLayer:inContext: will not be sent to
  UIStackView.
@@ -160,9 +177,39 @@
  Used as a strict spacing for the Fill distributions, and
  as a minimum spacing for the EqualCentering and EqualSpacing
  distributions. Use negative values to allow overlap.
+ 
+ On iOS 11.0 or later, use UIStackViewSpacingUseSystem (Swift: UIStackView.spacingUseSystem) 
+ to get a system standard spacing value. Setting spacing to UIStackViewSpacingUseDefault 
+ (Swift: UIStackView.spacingUseDefault) will result in a spacing of 0.
+ 
+ System spacing between views depends on the views involved, and may vary across the 
+ stack view.
+ 
+ In vertical stack views with baselineRelativeArrangement == YES, the spacing between 
+ text-containing views (such as UILabels) will depend on the fonts involved.
  */
 @property(nonatomic) CGFloat spacing;
 
+/* Set and get custom spacing after a view. 
+ 
+ This custom spacing takes precedence over any other value that might otherwise be used 
+ for the space following the arranged subview.
+ 
+ Defaults to UIStackViewSpacingUseDefault (Swift: UIStackView.spacingUseDefault), where 
+ resolved value will match the spacing property.
+ 
+ You may also set the custom spacing to UIStackViewSpacingUseSystem (Swift: UIStackView.spacingUseSystem),
+ where the resolved value will match the system-defined value for the space to the neighboring view, 
+ independent of the spacing property.
+ 
+ Maintained when the arranged subview changes position in the stack view, but not after it
+ is removed from the arrangedSubviews list.
+ 
+ Ignored if arrangedSubview is not actually an arranged subview.
+ */
+- (void)setCustomSpacing:(CGFloat)spacing afterView:(UIView *)arrangedSubview API_AVAILABLE(ios(11.0),tvos(11.0));
+- (CGFloat)customSpacingAfterView:(UIView *)arrangedSubview API_AVAILABLE(ios(11.0),tvos(11.0));
+
 /* Baseline-to-baseline spacing in vertical stacks.
     The baselineRelativeArrangement property supports specifications of vertical 
  space from the last baseline of one text-based view to the first baseline of a
@@ -178,5 +225,6 @@
     Defaults to NO.
  */
 @property(nonatomic,getter=isLayoutMarginsRelativeArrangement) BOOL layoutMarginsRelativeArrangement;    
+
 @end
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStateRestoration.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStateRestoration.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStateRestoration.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStateRestoration.h	2017-05-27 22:37:29.000000000 -0400
@@ -20,7 +20,7 @@
 // NSString with value of info.plist's Bundle Version (app version) when state was last saved for the app
 UIKIT_EXTERN NSString *const UIApplicationStateRestorationBundleVersionKey NS_AVAILABLE_IOS(6_0);
 
-// NSNumber containing the UIUSerInterfaceIdiom enum value of the app that saved state
+// NSNumber containing the UIUserInterfaceIdiom enum value of the app that saved state
 UIKIT_EXTERN NSString *const UIApplicationStateRestorationUserInterfaceIdiomKey NS_AVAILABLE_IOS(6_0);
 
 // NSDate specifying the date/time the state restoration archive was saved. This is in UTC.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeActionsConfiguration.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeActionsConfiguration.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeActionsConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwipeActionsConfiguration.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,24 @@
+//
+//  UISwipeActionsConfiguration.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIContextualAction.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos)
+@interface UISwipeActionsConfiguration : NSObject
+
++ (instancetype)configurationWithActions:(NSArray<UIContextualAction *> *)actions;
+
+@property (nonatomic, copy, readonly) NSArray<UIContextualAction *> *actions;
+@property (nonatomic) BOOL performsFirstActionWithFullSwipe; // default YES, set to NO to prevent a full swipe from performing the first action
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarItem.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarItem.h	2017-05-27 22:37:30.000000000 -0400
@@ -9,6 +9,7 @@
 #import <UIKit/UIBarItem.h>
 #import <UIKit/UIGeometry.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UISpringLoadedInteractionSupporting.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -68,4 +69,9 @@
 
 @end
 
+#if TARGET_OS_IOS
+@interface UITabBarItem (SpringLoading) <UISpringLoadedInteractionSupporting>
+@end
+#endif
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2017-02-24 03:22:26.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2017-05-30 01:57:27.000000000 -0400
@@ -7,10 +7,15 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
+#import <UIKit/NSIndexPath+UIKitAdditions.h>
 #import <UIKit/UIScrollView.h>
 #import <UIKit/UISwipeGestureRecognizer.h>
+#import <UIKit/UISwipeActionsConfiguration.h>
 #import <UIKit/UITableViewCell.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UIDataSourceTranslating.h>
+#import <UIKit/UISpringLoadedInteractionSupporting.h>
+#import <UIKit/UIDropInteraction.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -45,14 +50,11 @@
 // tableView:titleForHeaderInSection: or tableView:titleForFooterInSection: if the title is not nil.
 UIKIT_EXTERN const CGFloat UITableViewAutomaticDimension NS_AVAILABLE_IOS(5_0);
 
-@class UITableView;
-@class UINib;
-@protocol UITableViewDataSource;
-@protocol UITableViewDataSourcePrefetching;
-@class UILongPressGestureRecognizer;
-@class UITableViewHeaderFooterView;
-@class UIRefreshControl;
-@class UIVisualEffect;
+@class UITableView, UINib, UITableViewHeaderFooterView, UIVisualEffect;
+@protocol UITableViewDataSource, UITableViewDataSourcePrefetching;
+@class UIDragItem, UIDragPreviewParameters, UIDragPreviewTarget, UITableViewDropProposal;
+@protocol UISpringLoadedInteractionContext, UIDragSession, UIDropSession;
+@protocol UITableViewDragDelegate, UITableViewDropDelegate, UITableViewDropCoordinator, UITableViewDropItem, UITableViewDropPlaceholderContext;
 
 typedef NS_ENUM(NSInteger, UITableViewRowActionStyle) {
     UITableViewRowActionStyleDefault = 0,
@@ -60,7 +62,9 @@
     UITableViewRowActionStyleNormal
 } NS_ENUM_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
 
-NS_CLASS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED @interface UITableViewRowAction : NSObject <NSCopying>
+// Use UIContextualAction instead of this class, which will be deprecated in a future release.
+NS_CLASS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED
+@interface UITableViewRowAction : NSObject <NSCopying>
 
 + (instancetype)rowActionWithStyle:(UITableViewRowActionStyle)style title:(nullable NSString *)title handler:(void (^)(UITableViewRowAction *action, NSIndexPath *indexPath))handler;
 
@@ -136,7 +140,16 @@
 // Allows customization of the editingStyle for a particular cell located at 'indexPath'. If not implemented, all editable cells will have UITableViewCellEditingStyleDelete set for them when the table has editing property set to YES.
 - (UITableViewCellEditingStyle)tableView:(UITableView *)tableView editingStyleForRowAtIndexPath:(NSIndexPath *)indexPath;
 - (nullable NSString *)tableView:(UITableView *)tableView titleForDeleteConfirmationButtonForRowAtIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_IOS(3_0) __TVOS_PROHIBITED;
-- (nullable NSArray<UITableViewRowAction *> *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED; // supercedes -tableView:titleForDeleteConfirmationButtonForRowAtIndexPath: if return value is non-nil
+
+// Use -tableView:trailingSwipeActionsConfigurationForRowAtIndexPath: instead of this method, which will be deprecated in a future release.
+// This method supersedes -tableView:titleForDeleteConfirmationButtonForRowAtIndexPath: if return value is non-nil
+- (nullable NSArray<UITableViewRowAction *> *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED;
+
+// Swipe actions
+// These methods supersede -editActionsForRowAtIndexPath: if implemented
+// return nil to get the default swipe actions
+- (nullable UISwipeActionsConfiguration *)tableView:(UITableView *)tableView leadingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)indexPath API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
+- (nullable UISwipeActionsConfiguration *)tableView:(UITableView *)tableView trailingSwipeActionsConfigurationForRowAtIndexPath:(NSIndexPath *)indexPath API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
 
 // Controls whether the background is indented while editing.  If not implemented, the default is YES.  This is unrelated to the indentation level below.  This method only applies to grouped style table views.
 - (BOOL)tableView:(UITableView *)tableView shouldIndentWhileEditingRowAtIndexPath:(NSIndexPath *)indexPath;
@@ -167,36 +180,52 @@
 - (void)tableView:(UITableView *)tableView didUpdateFocusInContext:(UITableViewFocusUpdateContext *)context withAnimationCoordinator:(UIFocusAnimationCoordinator *)coordinator NS_AVAILABLE_IOS(9_0);
 - (nullable NSIndexPath *)indexPathForPreferredFocusedViewInTableView:(UITableView *)tableView NS_AVAILABLE_IOS(9_0);
 
+// Spring Loading
+
+// Allows opting-out of spring loading for an particular row.
+// If you want the interaction effect on a different subview of the spring loaded cell, modify the context.targetView property. The default is the cell.
+// If this method is not implemented, the default is YES except when the row is part of a drag session.
+- (BOOL)tableView:(UITableView *)tableView shouldSpringLoadRowAtIndexPath:(NSIndexPath *)indexPath withContext:(id<UISpringLoadedInteractionContext>)context API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
 @end
 
 UIKIT_EXTERN NSNotificationName const UITableViewSelectionDidChangeNotification;
 
+typedef NS_ENUM(NSInteger, UITableViewSeparatorInsetReference) {
+    // The value set to the separatorInset property is interpreted as an offset from the edges of the cell.
+    UITableViewSeparatorInsetFromCellEdges,
+    
+    // The value set to the separatorInset property is interpreted as an offset from the automatic separator insets.
+    UITableViewSeparatorInsetFromAutomaticInsets
+} API_AVAILABLE(ios(11.0), tvos(11.0));
+
 
 //_______________________________________________________________________________________________________________
 
-NS_CLASS_AVAILABLE_IOS(2_0) @interface UITableView : UIScrollView <NSCoding>
+NS_CLASS_AVAILABLE_IOS(2_0) @interface UITableView : UIScrollView <NSCoding, UIDataSourceTranslating>
 
 - (instancetype)initWithFrame:(CGRect)frame style:(UITableViewStyle)style NS_DESIGNATED_INITIALIZER; // must specify style at creation. -initWithFrame: calls this with UITableViewStylePlain
 - (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
 
 @property (nonatomic, readonly) UITableViewStyle style;
+
 @property (nonatomic, weak, nullable) id <UITableViewDataSource> dataSource;
 @property (nonatomic, weak, nullable) id <UITableViewDelegate> delegate;
-@property (nonatomic, weak) id<UITableViewDataSourcePrefetching> prefetchDataSource NS_AVAILABLE_IOS(10_0);
-@property (nonatomic) CGFloat rowHeight;             // will return the default value if unset
-@property (nonatomic) CGFloat sectionHeaderHeight;   // will return the default value if unset
-@property (nonatomic) CGFloat sectionFooterHeight;   // will return the default value if unset
-@property (nonatomic) CGFloat estimatedRowHeight NS_AVAILABLE_IOS(7_0); // default is 0, which means there is no estimate
-@property (nonatomic) CGFloat estimatedSectionHeaderHeight NS_AVAILABLE_IOS(7_0); // default is 0, which means there is no estimate
-@property (nonatomic) CGFloat estimatedSectionFooterHeight NS_AVAILABLE_IOS(7_0); // default is 0, which means there is no estimate
-@property (nonatomic) UIEdgeInsets separatorInset NS_AVAILABLE_IOS(7_0) UI_APPEARANCE_SELECTOR; // allows customization of the frame of cell separators
-
-@property (nonatomic, strong, nullable) UIView *backgroundView NS_AVAILABLE_IOS(3_2); // the background view will be automatically resized to track the size of the table view.  this will be placed as a subview of the table view behind all cells and headers/footers.  default may be non-nil for some devices.
+@property (nonatomic, weak, nullable) id <UITableViewDataSourcePrefetching> prefetchDataSource NS_AVAILABLE_IOS(10_0);
+@property (nonatomic, weak, nullable) id <UITableViewDragDelegate> dragDelegate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+@property (nonatomic, weak, nullable) id <UITableViewDropDelegate> dropDelegate API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
+@property (nonatomic) CGFloat rowHeight;             // default is UITableViewAutomaticDimension
+@property (nonatomic) CGFloat sectionHeaderHeight;   // default is UITableViewAutomaticDimension
+@property (nonatomic) CGFloat sectionFooterHeight;   // default is UITableViewAutomaticDimension
+@property (nonatomic) CGFloat estimatedRowHeight NS_AVAILABLE_IOS(7_0); // default is UITableViewAutomaticDimension, set to 0 to disable
+@property (nonatomic) CGFloat estimatedSectionHeaderHeight NS_AVAILABLE_IOS(7_0); // default is UITableViewAutomaticDimension, set to 0 to disable
+@property (nonatomic) CGFloat estimatedSectionFooterHeight NS_AVAILABLE_IOS(7_0); // default is UITableViewAutomaticDimension, set to 0 to disable
 
-// Data
+@property (nonatomic) UIEdgeInsets separatorInset NS_AVAILABLE_IOS(7_0) UI_APPEARANCE_SELECTOR; // allows customization of the frame of cell separators; see also the separatorInsetReference property. Use UITableViewAutomaticDimension for the automatic inset for that edge.
+@property (nonatomic) UITableViewSeparatorInsetReference separatorInsetReference API_AVAILABLE(ios(11.0), tvos(11.0)); // Changes how custom separatorInset values are interpreted. The default value is UITableViewSeparatorInsetFromCellEdges
 
-- (void)reloadData; // reloads everything from scratch. redisplays visible rows. because we only keep info about visible rows, this is cheap. will adjust offset if table shrinks
-- (void)reloadSectionIndexTitles NS_AVAILABLE_IOS(3_0);   // reloads the index bar.
+@property (nonatomic, strong, nullable) UIView *backgroundView NS_AVAILABLE_IOS(3_2); // the background view will be automatically resized to track the size of the table view.  this will be placed as a subview of the table view behind all cells and headers/footers.  default may be non-nil for some devices.
 
 // Info
 
@@ -222,10 +251,14 @@
 - (void)scrollToRowAtIndexPath:(NSIndexPath *)indexPath atScrollPosition:(UITableViewScrollPosition)scrollPosition animated:(BOOL)animated;
 - (void)scrollToNearestSelectedRowAtScrollPosition:(UITableViewScrollPosition)scrollPosition animated:(BOOL)animated;
 
-// Row insertion/deletion/reloading.
+// Reloading and Updating
 
-- (void)beginUpdates;   // allow multiple insert/delete of rows and sections to be animated simultaneously. Nestable
-- (void)endUpdates;     // only call insert/delete/reload calls or change the editing state inside an update block.  otherwise things like row count, etc. may be invalid.
+// Allows multiple insert/delete/reload/move calls to be animated simultaneously. Nestable.
+- (void)performBatchUpdates:(void (NS_NOESCAPE ^ _Nullable)(void))updates completion:(void (^ _Nullable)(BOOL finished))completion API_AVAILABLE(ios(11.0), tvos(11.0));
+
+// Use -performBatchUpdates:completion: instead of these methods, which will be deprecated in a future release.
+- (void)beginUpdates;
+- (void)endUpdates;
 
 - (void)insertSections:(NSIndexSet *)sections withRowAnimation:(UITableViewRowAnimation)animation;
 - (void)deleteSections:(NSIndexSet *)sections withRowAnimation:(UITableViewRowAnimation)animation;
@@ -237,6 +270,15 @@
 - (void)reloadRowsAtIndexPaths:(NSArray<NSIndexPath *> *)indexPaths withRowAnimation:(UITableViewRowAnimation)animation NS_AVAILABLE_IOS(3_0);
 - (void)moveRowAtIndexPath:(NSIndexPath *)indexPath toIndexPath:(NSIndexPath *)newIndexPath NS_AVAILABLE_IOS(5_0);
 
+// Returns YES if the table view is in the middle of reordering, is displaying a drop target gap, or has drop placeholders. If possible, avoid calling -reloadData while there are uncommitted updates to avoid interfering with user-initiated interactions that have not yet completed.
+@property (nonatomic, readonly) BOOL hasUncommittedUpdates API_AVAILABLE(ios(11.0), tvos(11.0));
+
+// Reloads everything from scratch. Redisplays visible rows. Note that this will cause any existing drop placeholder rows to be removed.
+- (void)reloadData;
+
+// Reloads the section index bar.
+- (void)reloadSectionIndexTitles NS_AVAILABLE_IOS(3_0);
+
 // Editing. When set, rows show insert/delete/reorder controls based on data source queries
 
 @property (nonatomic, getter=isEditing) BOOL editing;                             // default is NO. setting is not animated.
@@ -289,8 +331,26 @@
 
 @property (nonatomic) BOOL remembersLastFocusedIndexPath NS_AVAILABLE_IOS(9_0); // defaults to NO. If YES, when focusing on a table view the last focused index path is focused automatically. If the table view has never been focused, then the preferred focused index path is used.
 
+// Drag & Drop
+
+// To enable intra-app drags on iPhone, set this to YES.
+// You can also force drags to be disabled for this table view by setting this to NO.
+// By default, this will return YES on iPad and NO on iPhone.
+@property (nonatomic) BOOL dragInteractionEnabled API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
+// YES if a drag session is currently active. A drag session begins after rows are "lifted" from the table view.
+@property (nonatomic, readonly) BOOL hasActiveDrag API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
+// YES if table view is currently tracking a drop session.
+@property (nonatomic, readonly) BOOL hasActiveDrop API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
 @end
 
+#if TARGET_OS_IOS
+@interface UITableView (UIDragAndDrop) <UISpringLoadedInteractionSupporting>
+@end
+#endif
+
 //_______________________________________________________________________________________________________________
 // this protocol represents the data model object. as such, it supplies no information about appearance (including the cells)
 
@@ -358,15 +418,191 @@
 @end
 
 
-//_______________________________________________________________________________________________________________
+// _______________________________________________________________________________________________________________
+// Drag & Drop
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UITableViewDragDelegate <NSObject>
+
+@required
+
+// Provide items to begin a drag associated with a given index path.
+// You can use -[session locationInView:] to do additional hit testing if desired.
+// If an empty array is returned a drag session will not begin.
+- (NSArray<UIDragItem *> *)tableView:(UITableView *)tableView itemsForBeginningDragSession:(id<UIDragSession>)session atIndexPath:(NSIndexPath *)indexPath;
+
+@optional
+
+// Called to request items to add to an existing drag session in response to the add item gesture.
+// You can use the provided point (in the table view's coordinate space) to do additional hit testing if desired.
+// If not implemented, or if an empty array is returned, no items will be added to the drag and the gesture
+// will be handled normally.
+- (NSArray<UIDragItem *> *)tableView:(UITableView *)tableView itemsForAddingToDragSession:(id<UIDragSession>)session atIndexPath:(NSIndexPath *)indexPath point:(CGPoint)point;
+
+// Allows customization of the preview used for the row when it is lifted or if the drag cancels.
+// If not implemented or if nil is returned, the entire cell will be used for the preview.
+- (nullable UIDragPreviewParameters *)tableView:(UITableView *)tableView dragPreviewParametersForRowAtIndexPath:(NSIndexPath *)indexPath;
+
+// Called after the lift animation has completed to signal the start of a drag session.
+// This call will always be balanced with a corresponding call to -tableView:dragSessionDidEnd:
+- (void)tableView:(UITableView *)tableView dragSessionWillBegin:(id<UIDragSession>)session;
+
+// Called to signal the end of the drag session.
+- (void)tableView:(UITableView *)tableView dragSessionDidEnd:(id<UIDragSession>)session;
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UITableViewDropDelegate <NSObject>
+
+@required
+
+// Called when the user initiates the drop.
+// Use the drop coordinator to access the items in the drop and the final destination index path and proposal for the drop,
+// as well as specify how you wish to animate each item to its final position.
+// If your implementation of this method does nothing, default drop animations will be supplied and the table view will
+// revert back to its initial state before the drop session entered.
+- (void)tableView:(UITableView *)tableView performDropWithCoordinator:(id<UITableViewDropCoordinator>)coordinator;
+
+@optional
+
+// If NO is returned no further delegate methods will be called for this drop session.
+// If not implemented, a default value of YES is assumed.
+- (BOOL)tableView:(UITableView *)tableView canHandleDropSession:(id<UIDropSession>)session;
+
+// Called when the drop session begins tracking in the table view's coordinate space.
+- (void)tableView:(UITableView *)tableView dropSessionDidEnter:(id<UIDropSession>)session;
+
+// Called frequently while the drop session being tracked inside the table view's coordinate space.
+// When the drop is at the end of a section, the destination index path passed will be for a row that does not yet exist (equal
+// to the number of rows in that section), where an inserted row would append to the end of the section.
+// The destination index path may be nil in some circumstances (e.g. when dragging over empty space where there are no cells).
+// Note that in some cases your proposal may not be allowed and the system will enforce a different proposal.
+// You may perform your own hit testing via -[session locationInView:]
+- (UITableViewDropProposal *)tableView:(UITableView *)tableView dropSessionDidUpdate:(id<UIDropSession>)session withDestinationIndexPath:(nullable NSIndexPath *)destinationIndexPath;
+
+// Called when the drop session is no longer being tracked inside the table view's coordinate space.
+- (void)tableView:(UITableView *)tableView dropSessionDidExit:(id<UIDropSession>)session;
+
+// Called when the drop session completed, regardless of outcome. Useful for performing any cleanup.
+- (void)tableView:(UITableView *)tableView dropSessionDidEnd:(id<UIDropSession>)session;
+
+@end
+
+
+typedef NS_ENUM(NSInteger, UITableViewDropIntent) {
+    // Table view will accept the drop, but the location is not yet known and will be determined later.
+    // Will not open a gap. You may wish to provide some visual treatment to communicate this to the user.
+    UITableViewDropIntentUnspecified,
+    
+    // The drop will be placed in row(s) inserted at the destination index path.
+    // Opens a gap at the specified location simulating the final dropped layout.
+    UITableViewDropIntentInsertAtDestinationIndexPath,
+    
+    // The drop will be placed inside the row at the destination index path (e.g. the row is a container of other items).
+    // Will not open a gap. Table view will highlight the row at the destination index path.
+    UITableViewDropIntentInsertIntoDestinationIndexPath,
+    
+    // The table view will automatically choose between .insertAtDestinationIndexPath and
+    // .insertIntoDestinationIndexPath depending on the position of the drop. This should be used instead
+    // of .insertIntoDestinationIndexPath when the item being dropped can either be placed inside the row
+    // at the destination index path or inserted in a new row at the index path of the container row.
+    UITableViewDropIntentAutomatic
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@interface UITableViewDropProposal : UIDropProposal
+
+- (instancetype)initWithDropOperation:(UIDropOperation)operation intent:(UITableViewDropIntent)intent;
+
+// The default is UITableViewDropIntentUnspecified.
+@property (nonatomic, readonly) UITableViewDropIntent intent;
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UITableViewDropCoordinator <NSObject>
+
+// Ordered list of items available for this drop.
+@property (nonatomic, readonly) NSArray<id<UITableViewDropItem>> *items;
+
+// The last hit-tested index path known during the drop session.
+// When the drop is at the end of a section, this index path will be for a row that does not yet exist (equal
+// to the number of rows in that section), where an inserted row would append to the end of the section.
+// This index path may be nil in some circumstances (e.g. when dragging over empty space where there are no cells),
+// and if it is nil, the proposal's intent will always be UITableViewDropIntentUnspecified.
+@property (nonatomic, readonly, nullable) NSIndexPath *destinationIndexPath;
+
+// The current drop proposal at the time of the drop.
+@property (nonatomic, readonly) UITableViewDropProposal *proposal;
+
+// The drop session.
+@property (nonatomic, readonly) id<UIDropSession> session;
+
+// Animate the dragItem to an automatically inserted placeholder row.
+// A placeholder cell will be created for the reuse identifier and inserted at the specified indexPath without requiring a dataSource update.
+// The cellUpdateHandler will be called whenever the placeholder cell becomes visible; -tableView:cellForRowAtIndexPath: will not be called
+// for the placeholder. The rowHeight you provide will be used for the placeholder, or you may pass UITableViewAutomaticDimension for the
+// rowHeight to have the placeholder cell self-size if the table view is using estimated row heights.
+// Once the dragItem data is available, you can exchange the temporary placeholder cell with the final cell using the placeholder context
+// method -commitInsertionWithDataSourceUpdates:
+- (id<UITableViewDropPlaceholderContext>)dropItem:(UIDragItem *)dragItem toPlaceholderInsertedAtIndexPath:(NSIndexPath *)indexPath withReuseIdentifier:(NSString *)reuseIdentifier rowHeight:(CGFloat)rowHeight cellUpdateHandler:(void (^)(__kindof UITableViewCell *))cellUpdateHandler;
+
+// Animate the dragItem to a row that you inserted at this index path.
+// You must call -performBatchUpdates:completion: to update your data source and insert a new row into the table view prior to calling this method.
+- (void)dropItem:(UIDragItem *)dragItem toRowAtIndexPath:(NSIndexPath *)indexPath;
+
+// Animate the dragItem to a rect inside an existing row.
+// The rect is in the coordinate space of the cell at this index path.
+// The item will be animated with an aspect fit scale transform to fit inside the rect. Use a rect with zero size to shrink the item to a single point.
+- (void)dropItem:(UIDragItem *)dragItem intoRowAtIndexPath:(NSIndexPath *)indexPath rect:(CGRect)rect;
+
+// Animate the dragItem to a location specified by the UIDragPreviewTarget.
+// The -[UITableViewDropItem previewSize] may be helpful to compute an appropriate transform.
+- (void)dropItem:(UIDragItem *)dragItem toTarget:(UIDragPreviewTarget *)target;
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UITableViewDropItem <NSObject>
+
+// Retrieve drop data from the dragItem's itemProvider.
+@property (nonatomic, readonly) UIDragItem *dragItem;
+
+// If this drop item is also from this table view this index path will specify the location of the row it came from.
+// If the dragItem comes from some other source (e.g. another source inside or outside of the app), or if the source
+// table view is updated or reloaded after the drag begins, this index path will be nil.
+// This is useful for directly accessing the model object in your data source instead of using the item provider
+// to retrieve the data.
+@property (nonatomic, readonly, nullable) NSIndexPath *sourceIndexPath;
+
+// May be useful for computing the UIDragPreviewTarget transform for UITableViewDropCoordinator dropItem:toTarget:
+// Returns CGPointZero if the dragItem does not have a visible drop preview.
+@property (nonatomic, readonly) CGSize previewSize;
+
+@end
+
 
-// This category provides convenience methods to make it easier to use an NSIndexPath to represent a section and row
-@interface NSIndexPath (UITableView)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UITableViewDropPlaceholderContext <NSObject>
 
-+ (instancetype)indexPathForRow:(NSInteger)row inSection:(NSInteger)section;
+// The drag item this placeholder was created for.
+@property (nonatomic, readonly) UIDragItem *dragItem;
 
-@property (nonatomic, readonly) NSInteger section;
-@property (nonatomic, readonly) NSInteger row;
+// Exchange the placeholder for the final cell.
+// You are only responsible for updating your data source inside the block using the provided insertionIndexPath.
+// If the placeholder is no longer available (e.g. -reloadData has been called) the dataSourceUpdates block
+// will not be executed and this will return NO.
+- (BOOL)commitInsertionWithDataSourceUpdates:(void(NS_NOESCAPE ^)(NSIndexPath *insertionIndexPath))dataSourceUpdates;
+
+// If the placeholder is no longer needed or you wish to manually insert a cell for the drop data, you can
+// remove the placeholder via this method.
+// If the placeholder is no longer available (e.g. -reloadData has been called) this will return NO.
+- (BOOL)deletePlaceholder;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h	2016-05-03 18:21:26.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h	2017-05-30 01:57:27.000000000 -0400
@@ -26,7 +26,7 @@
 typedef NS_ENUM(NSInteger, UITableViewCellSeparatorStyle) {
     UITableViewCellSeparatorStyleNone,
     UITableViewCellSeparatorStyleSingleLine,
-    UITableViewCellSeparatorStyleSingleLineEtched   // This separator style is only supported for grouped style table views currently
+    UITableViewCellSeparatorStyleSingleLineEtched NS_ENUM_DEPRECATED_IOS(2_0, 11_0, "Use UITableViewCellSeparatorStyleSingleLine for a single line separator.")
 } __TVOS_PROHIBITED;
 
 typedef NS_ENUM(NSInteger, UITableViewCellSelectionStyle) {
@@ -61,6 +61,12 @@
     UITableViewCellStateShowingDeleteConfirmationMask   = 1 << 1
 };
 
+typedef NS_ENUM(NSInteger, UITableViewCellDragState) {
+    UITableViewCellDragStateNone,
+    UITableViewCellDragStateLifting, // The cell is lifting from the table view before it joins the drag session.
+    UITableViewCellDragStateDragging // The cell is involved in a drag session.
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
 #define UITableViewCellStateEditingMask UITableViewCellStateShowingEditControlMask
 
 NS_CLASS_AVAILABLE_IOS(2_0) @interface UITableViewCell : UIView <NSCoding, UIGestureRecognizerDelegate>
@@ -88,9 +94,9 @@
 @property (nonatomic, strong, nullable) UIView *multipleSelectionBackgroundView NS_AVAILABLE_IOS(5_0);
 
 @property (nonatomic, readonly, copy, nullable) NSString *reuseIdentifier;
-- (void)prepareForReuse;                                                        // if the cell is reusable (has a reuse identifier), this is called just before the cell is returned from the table view method dequeueReusableCellWithIdentifier:.  If you override, you MUST call super.
+- (void)prepareForReuse NS_REQUIRES_SUPER;                                                        // if the cell is reusable (has a reuse identifier), this is called just before the cell is returned from the table view method dequeueReusableCellWithIdentifier:.  If you override, you MUST call super.
 
-@property (nonatomic) UITableViewCellSelectionStyle   selectionStyle;             // default is UITableViewCellSelectionStyleBlue.
+@property (nonatomic) UITableViewCellSelectionStyle   selectionStyle;             // default is UITableViewCellSelectionStyleDefault.
 @property (nonatomic, getter=isSelected) BOOL         selected;                   // set selected state (title, image, background). default is NO. animated is NO
 @property (nonatomic, getter=isHighlighted) BOOL      highlighted;                // set highlighted state (title, image, background). default is NO. animated is NO
 - (void)setSelected:(BOOL)selected animated:(BOOL)animated;                     // animate between regular and selected state
@@ -122,6 +128,16 @@
 - (void)willTransitionToState:(UITableViewCellStateMask)state NS_AVAILABLE_IOS(3_0);
 - (void)didTransitionToState:(UITableViewCellStateMask)state NS_AVAILABLE_IOS(3_0);
 
+/* Override this method to receive notifications that the cell's drag state has changed.
+ * Call super if you want to apply the default appearance.
+ */
+- (void)dragStateDidChange:(UITableViewCellDragState)dragState API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
+/* Controls whether the cell in the table view allows user interaction once it is part of a drag (UITableViewCellDragStateDragging).
+ * Default is NO.
+ */
+@property (nonatomic) BOOL userInteractionEnabledWhileDragging API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
+
 @end
 
 @interface UITableViewCell (UIDeprecated)
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h	2017-05-27 22:37:30.000000000 -0400
@@ -17,8 +17,6 @@
 - (instancetype)initWithReuseIdentifier:(nullable NSString *)reuseIdentifier NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
 
-@property (nonatomic, strong, null_resettable) UIColor *tintColor;
-
 @property (nonatomic, readonly, strong, nullable) UILabel *textLabel;
 @property (nonatomic, readonly, strong, nullable) UILabel *detailTextLabel; // only supported for headers in grouped style
 
@@ -27,7 +25,7 @@
 
 @property (nonatomic, readonly, copy, nullable) NSString *reuseIdentifier;
 
-- (void)prepareForReuse;  // if the view is reusable (has a reuse identifier), this is called just before the view is returned from the table view method dequeueReusableHeaderFooterViewWithIdentifier:.  If you override, you MUST call super.
+- (void)prepareForReuse NS_REQUIRES_SUPER;  // if the view is reusable (has a reuse identifier), this is called just before the view is returned from the table view method dequeueReusableHeaderFooterViewWithIdentifier:.  If you override, you MUST call super.
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITargetedDragPreview.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITargetedDragPreview.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITargetedDragPreview.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITargetedDragPreview.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,91 @@
+//
+//  UITargetedDragPreview.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <CoreGraphics/CoreGraphics.h>
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIDragPreviewParameters, UIView;
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @interface UIDragPreviewTarget : NSObject <NSCopying>
+
+/* UIDragPreviewTarget specifies where a drag preview should come from, or go to.
+ *
+ * `container` must be a view that is currently in a window.
+ * `center` specifies where the center of the drag preview should go,
+ * in `container`'s coordinate system.
+ * `transform` is an additional transform to apply to the drag preview,
+ * for special effects like rotating or scaling the preview.
+ * Use CGAffineTransformIdentity if you only want the preview to move.
+ */
+- (instancetype)initWithContainer:(UIView *)container center:(CGPoint)center transform:(CGAffineTransform)transform NS_DESIGNATED_INITIALIZER;
+
+/* As above, but with transform = CGAffineTransformIdentity.
+ */
+- (instancetype)initWithContainer:(UIView *)container center:(CGPoint)center;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, readonly) UIView *container;
+@property (nonatomic, readonly) CGPoint center;
+@property (nonatomic, readonly) CGAffineTransform transform;
+
+@end
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @interface UITargetedDragPreview : NSObject <NSCopying>
+
+/* UITargetedDragPreview is a preview used during a lift, drop, or cancel animation.
+ *
+ * The preview will show the view, including all subviews, live. 
+ * The UITargetedDragPreview will not change or move the view.
+ */
+
+/* To use this initializer, the view need not be in a window.
+ */
+- (instancetype)initWithView:(UIView *)view parameters:(UIDragPreviewParameters *)parameters target:(UIDragPreviewTarget *)target NS_DESIGNATED_INITIALIZER;
+
+/* To use this initializer, the view must be in a window.
+ * Sets the target based on the view's current superview, center, and transform.
+ */
+- (instancetype)initWithView:(UIView *)view parameters:(UIDragPreviewParameters *)parameters;
+
+/* To use this initializer, the view must be in a window.
+ * Sets the parameters to defaults.
+ * Sets the target based on the view's current superview, center, and transform.
+ */
+- (instancetype)initWithView:(UIView *)view;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, readonly) UIDragPreviewTarget* target;
+
+@property (nonatomic, readonly) UIView *view;
+
+@property (nonatomic, readonly, copy) UIDragPreviewParameters *parameters;
+
+/* Provide the size of the item.
+ * You might use this size to create an appropriately-sized gap in your view,
+ * where this item will land when it is dropped.
+ */
+@property (nonatomic, readonly) CGSize size;
+
+/* Returns a preview with the same view and parameters, but a new target.
+ *
+ * You might call this in a UIDropInteractionDelegate in
+ * -dropInteraction:previewForDroppingItem:withDefault:, or in
+ * a UIDropInteractionDelegate in -dropInteraction:previewForCancellingItem:withDefault:,
+ * to direct the default UITargetedDragPreview to a different target.
+ */
+- (UITargetedDragPreview *)retargetedPreviewWithTarget:(UIDragPreviewTarget *)newTarget;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragPreviewRenderer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragPreviewRenderer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragPreviewRenderer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragPreviewRenderer.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,36 @@
+//
+//  UITextDragPreviewRenderer.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/NSLayoutManager.h>
+
+@class UIImage;
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@interface UITextDragPreviewRenderer : NSObject
+
+- (instancetype)initWithLayoutManager:(NSLayoutManager*)layoutManager range:(NSRange)range;
+- (instancetype)initWithLayoutManager:(NSLayoutManager*)layoutManager range:(NSRange)range unifyRects:(BOOL)unifyRects NS_DESIGNATED_INITIALIZER;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@property (nonatomic, readonly) NSLayoutManager *layoutManager;
+@property (nonatomic, readonly) UIImage *image;
+@property (nonatomic, readonly) CGRect firstLineRect;
+@property (nonatomic, readonly) CGRect bodyRect;
+@property (nonatomic, readonly) CGRect lastLineRect;
+
+- (void)adjustFirstLineRect:(inout CGRect*)firstLineRect bodyRect:(inout CGRect*)bodyRect lastLineRect:(inout CGRect*)lastLineRect textOrigin:(CGPoint)origin;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragURLPreviews.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragURLPreviews.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragURLPreviews.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragURLPreviews.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,41 @@
+//
+//  UITextDragURLPreviews.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIDragPreview.h>
+#import <UIKit/UITargetedDragPreview.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/* Methods to create previews for dragging a URL.
+ * The previews show a textual representation of the URL, and may not
+ * contain the full URL string.
+ * Should be used only for Internet protocol based URLs, not file URLs.
+ */
+
+@interface UIDragPreview (URLPreviews)
+
++ (instancetype)previewForURL:(NSURL *)url API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+/* If the title is nil or empty, this is the same as `previewForURL:`.
+ */
++ (instancetype)previewForURL:(NSURL *)url title:(NSString * _Nullable)title API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+@end
+
+
+@interface UITargetedDragPreview (URLPreviews)
+
++ (instancetype)previewForURL:(NSURL *)url target:(UIDragPreviewTarget*)target API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+/* If the title is nil or empty, this is the same as `previewForURL:target:`.
+ */
++ (instancetype)previewForURL:(NSURL *)url title:(NSString * _Nullable)title target:(UIDragPreviewTarget*)target API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragging.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragging.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragging.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDragging.h	2017-05-30 01:57:27.000000000 -0400
@@ -0,0 +1,128 @@
+//
+//  UITextDragging.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIDragInteraction.h>
+#import <UIKit/UITextInput.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_OPTIONS(NSInteger, UITextDragOptions) {
+    UITextDragOptionsNone = 0,
+
+    /* By default, previews generated by the system will retain
+     * the foreground and background text colors.
+     * Activating this option causes those colors to be stripped away,
+     * resulting in a text preview with black text on a clear background.
+     * This affects only the preview, not the contents of the drag.
+     * Any embedded images in the preview will remain as they are.
+     */
+    UITextDragOptionStripTextColorFromPreviews = (1 << 0)
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+@protocol UITextDragDelegate;
+
+/* Defines a text draggable control.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UITextDraggable <UITextInput>
+
+@property (nonatomic, weak, nullable) id<UITextDragDelegate> textDragDelegate;
+
+/* The text drag interaction that UIKit installs on the text control.
+ * Use this to explicitly disable drag interactions on system text controls,
+ * if desired.
+ */
+@property (nonatomic, readonly, nullable) UIDragInteraction *textDragInteraction;
+
+/* Returns whether this control currently has at least one active drag session.
+ */
+@property (nonatomic, readonly, getter=isTextDragActive) BOOL textDragActive;
+
+@property (nonatomic) UITextDragOptions textDragOptions;
+
+@end
+
+
+@class UIDragItem, UITargetedDragPreview;
+@protocol UIDragSession, UITextDragRequest;
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UITextDragDelegate <NSObject>
+
+@optional
+
+/* Implement this to provide custom drag items when dragging out of a text control.
+ * If you return an empty array here, no drag will occur.
+ * The drag request provides the text range from which the user is dragging, and
+ * a set of default drag items which would be used if this delegate method were
+ * not implemented. You can modify and/or augment these at will.
+ *
+ * Note: this method might be called more than once. For instance, if the control
+ * is asked to provide more items to add to an existing session.
+ * You can detect this by checking the `existingItems` in the drag request.
+ */
+- (NSArray<UIDragItem *> *)textDraggableView:(UIView<UITextDraggable> *)textDraggableView itemsForDrag:(id<UITextDragRequest>)dragRequest;
+
+/* Provide a preview for lifting the item out of the text control.
+ * If you return nil, the drag interaction will provide a default preview.
+ *
+ * Note: This will not be called for items obtained from a UITextDragRequest’s suggestedItems
+ * (via textDraggableView:itemsForDrag:).
+ * The text control will use its own previews for those items.
+ */
+- (nullable UITargetedDragPreview *)textDraggableView:(UIView<UITextDraggable> *)textDraggableView dragPreviewForLiftingItem:(UIDragItem *)item session:(id<UIDragSession>)session;
+
+/* Called when the user actually begins dragging.
+ * At that point, the text has lifted out of the text control.
+ * `textDraggableView:dragSessionDidEnd:withOperation:` will be called when the drag ends.
+ */
+- (void)textDraggableView:(UIView<UITextDraggable> *)textDraggableView dragSessionWillBegin:(id<UIDragSession>)session;
+
+/* Called when a drag out of this text control has ended.
+ * The operation tells you what happened on the drop side.
+ */
+- (void)textDraggableView:(UIView<UITextDraggable> *)textDraggableView dragSessionDidEnd:(id<UIDragSession>)session withOperation:(UIDropOperation)operation;
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UITextDragRequest <NSObject>
+
+@required
+
+/* The text range being dragged.
+ */
+@property (nonatomic, readonly) UITextRange *dragRange;
+
+/* The suggested items that the text control would return,
+ * if the responsible delegate method were not implemented.
+ * This is populated lazily, so only use it when you need it.
+ */
+@property (nonatomic, readonly) NSArray<UIDragItem *> *suggestedItems;
+
+/* The existing items in the session.
+ * Will be filled when we request new items.
+ */
+@property (nonatomic, readonly) NSArray<UIDragItem *> *existingItems;
+
+/* Indicates whether the drag context contains a selection.
+ * Use this to disable dragging from an attachment or links
+ * without them being selected. (In those cases, `selected` will be false.)
+ * For regular dragged text, this will always be true.
+ */
+@property (nonatomic, readonly, getter=isSelected) BOOL selected;
+
+/* The current drag session.
+ */
+@property (nonatomic, readonly) id<UIDragSession> dragSession;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropProposal.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropProposal.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropProposal.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropProposal.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,65 @@
+//
+//  UITextDropProposal.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIDropInteraction.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSUInteger, UITextDropAction) {
+    /* Inserts the text at the provided location. Other text is not affected.
+     */
+    UITextDropActionInsert = 0,
+    
+    /* If the target has a selection, replaces the selection with the dropped text.
+     * Otherwise, this behaves the same as UITextDropInsert.
+     */
+    UITextDropActionReplaceSelection,
+    
+    /* Replaces all the text in the target with the dropped text,
+     * via `setAttributedText:`.
+     */
+    UITextDropActionReplaceAll,
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+typedef NS_ENUM(NSUInteger, UITextDropProgressMode) {
+    /* Uses the default system UI for progress.
+     * This blocks input to the application while the drop is happening.
+     */
+    UITextDropProgressModeSystem = 0,
+    
+    /* No progress UI is shown. You're on your own.
+     */
+    UITextDropProgressModeCustom
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@interface UITextDropProposal : UIDropProposal <NSCopying>
+
+/* Note: creating a UITextDropProposal sets the superclass's .precise property to true.
+ */
+
+/* The proposed text drop action. The default value is UITextDropInsert.
+ */
+@property (nonatomic) UITextDropAction dropAction;
+
+/* The progress mode to be used. The default value is UITextDropProgressModeSystem.
+ */
+@property (nonatomic) UITextDropProgressMode dropProgressMode;
+
+/* Specifies whether the drop is allowed to use "fast" inline operations
+ * for drags between the same view. This will not use the data in the
+ * items, but instead moves or copies text from the original positions
+ * to the dropped position.
+ * Defaults to YES.
+ */
+@property (nonatomic) BOOL useFastSameViewOperations;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropping.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropping.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropping.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropping.h	2017-05-30 01:57:44.000000000 -0400
@@ -0,0 +1,152 @@
+//
+//  UITextDropping.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UITextInput.h>
+#import <UIKit/UITextDropProposal.h>
+#import <UIKit/UITextPasteConfigurationSupporting.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIDropInteraction;
+@protocol UITextDropDelegate;
+
+/* Defines a text droppable control.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UITextDroppable <UITextInput, UITextPasteConfigurationSupporting>
+
+@property (nonatomic, weak, nullable) id<UITextDropDelegate> textDropDelegate;
+
+/* The text drop interaction that UIKit installs on the text control.
+ * Use this to explicitly disable drop interactions on system text controls,
+ * if desired.
+ */
+@property (nonatomic, readonly, nullable) UIDropInteraction *textDropInteraction;
+
+/* Returns whether this control currently has at least one active drag session.
+ */
+@property (nonatomic, readonly, getter=isTextDropActive) bool textDropActive;
+
+@end
+
+
+typedef NS_ENUM(NSUInteger, UITextDropEditability) {
+    /* A non-editable control will remain non-editable and
+     * the drop will not be allowed.
+     */
+    UITextDropEditabilityNo = 0,
+
+    /* A non-editable control will become editable for the drop
+     * only, but will be restored to non-editable afterwards.
+     */
+    UITextDropEditabilityTemporary,
+
+    /* A non-editable control will become editable and remain
+     * editable after the drop concludes.
+     */
+    UITextDropEditabilityYes,
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+
+@protocol UITextDropRequest;
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UITextDropDelegate <NSObject>
+
+@optional
+
+/* By default, when the text control is not editable, drops will not occur.
+ * However, there might be scenarios where dropping into a non-editable text control
+ * is desirable.
+ * If not implemented, uses UITextDropEditabilityNo.
+ */
+- (UITextDropEditability)textDroppableView:(UIView<UITextDroppable> *)textDroppableView willBecomeEditableForDrop:(id<UITextDropRequest>)drop;
+
+/* Defines whether a text control can accept a drag.
+ * Return a UITextDropProposal here to change the drag behavior.
+ * This will get called:
+ * - when the drag enters the text control,
+ * - when the *text position* changes while the drag moves over the text control
+ * - when the drag session changes (e.g. items were added)
+ *
+ * Note: this is called frequently, so try to do minimal work.
+ */
+- (UITextDropProposal*)textDroppableView:(UIView<UITextDroppable> *)textDroppableView proposalForDrop:(id<UITextDropRequest>)drop;
+
+/* Indicates that the drop is about to be performed.
+ * To modify the result of the items to be dropped, provide a pasteHandler on
+ * the text control, which will handle the conversion and pasting of the text.
+ */
+- (void)textDroppableView:(UIView<UITextDroppable> *)textDroppableView willPerformDrop:(id<UITextDropRequest>)drop;
+
+/* Provide a custom preview for dropping text into the text control.
+ *
+ * Only one preview is used, regardless of the number of items being dropped.
+ * Becase we're animating into one range of text, there is no need for individual
+ * previews.
+ *
+ * The defaultPreview is the preview that the control would normally use
+ * to animate the drop. It is based on the (ordered) combination of text
+ * representations for each item. (See UITextPasteDelegate to customize it.)
+ * It resembles the text that will be inserted into the view.
+ *
+ * If any of the items have not finished loading, this will be an animation into the
+ * location of the caret when the drop was being performed.
+ *
+ * Return nil to use the default preview of the underlying drop interaction.
+ */
+- (nullable UITargetedDragPreview *)textDroppableView:(UIView<UITextDroppable> *)textDroppableView previewForDroppingAllItemsWithDefault:(UITargetedDragPreview *)defaultPreview;
+
+/* Called when a drag has entered the text view.
+ */
+- (void)textDroppableView:(UIView<UITextDroppable> *)textDroppableView dropSessionDidEnter:(id<UIDropSession>)session;
+
+/* Called when the drag has updated. This is often, but not always, preceded by a call
+ * to -textDroppableView:proposalForDrop:.
+ *
+ * Note: this is called *very* frequently, so try to do minimal work.
+ */
+- (void)textDroppableView:(UIView<UITextDroppable> *)textDroppableView dropSessionDidUpdate:(id<UIDropSession>)session;
+
+/* Called when the drag has left the view.
+ */
+- (void)textDroppableView:(UIView<UITextDroppable> *)textDroppableView dropSessionDidExit:(id<UIDropSession>)session;
+
+/* Called when the drag has ended.
+ */
+- (void)textDroppableView:(UIView<UITextDroppable> *)textDroppableView dropSessionDidEnd:(id<UIDropSession>)session;
+
+@end
+
+
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UITextDropRequest <NSObject>
+
+/* The text position that the drag is over.
+ */
+@property (nonatomic, readonly) UITextPosition *dropPosition;
+
+/* The suggested proposal by the text control.
+ */
+@property (nonatomic, readonly) UITextDropProposal *suggestedProposal;
+
+/* Returns whether the drop is a local drop
+ * (that is, the drag and drop are in the same text control).
+ */
+@property (nonatomic, readonly, getter=isSameView) BOOL sameView;
+
+/* The current drop session. Use this to get the location of the
+ * session in the view, for example.
+ */
+@property (nonatomic, readonly) id<UIDropSession> dropSession;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h	2017-05-27 22:37:29.000000000 -0400
@@ -2,7 +2,7 @@
 //  UITextField.h
 //  UIKit
 //
-//  Copyright (c) 2005-2016 Apple Inc. All rights reserved.
+//  Copyright (c) 2005-2017 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -11,8 +11,14 @@
 #import <UIKit/UIControl.h>
 #import <UIKit/UIFont.h>
 #import <UIKit/UIStringDrawing.h>
+#if __has_include(<UIKit/UIDragInteraction.h>)
+// These will be public soon
+#import <UIKit/UITextDragging.h>
+#import <UIKit/UITextDropping.h>
+#endif
 #import <UIKit/UITextInput.h>
 #import <UIKit/UIContentSizeCategoryAdjusting.h>
+#import <UIKit/UITextPasteConfigurationSupporting.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -70,6 +76,7 @@
 @property(nonatomic) BOOL allowsEditingTextAttributes NS_AVAILABLE_IOS(6_0); // default is NO. allows editing text attributes with style operations and pasting rich text
 @property(nullable, nonatomic,copy) NSDictionary<NSString *, id> *typingAttributes NS_AVAILABLE_IOS(6_0); // automatically resets when the selection changes
 
+
 // You can supply custom views which are displayed at the left or right
 // sides of the text field. Uses for such views could be to show an icon or
 // a button to operate on the text in the field in an application-defined
@@ -108,6 +115,16 @@
 
 @end
 
+#if TARGET_OS_IOS
+
+#if __has_include(<UIKit/UIDragInteraction.h>)
+// These will be public soon
+@interface UITextField () <UITextDraggable, UITextDroppable, UITextPasteConfigurationSupporting>
+@end
+#endif
+
+#endif
+
 @interface UIView (UITextField)
 - (BOOL)endEditing:(BOOL)force;    // use to make the view or any subview that is the first responder resign (optionally force)
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h	2016-09-23 21:28:34.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h	2017-05-30 01:57:43.000000000 -0400
@@ -48,6 +48,36 @@
 } NS_ENUM_AVAILABLE_IOS(5_0);
 
 //
+// UITextSmartQuotesType
+//
+// Controls the automatic conversion of typographic quote characters for a text widget.
+typedef NS_ENUM(NSInteger, UITextSmartQuotesType) {
+    UITextSmartQuotesTypeDefault,
+    UITextSmartQuotesTypeNo,
+    UITextSmartQuotesTypeYes,
+} NS_ENUM_AVAILABLE_IOS(11_0);
+
+//
+// UITextSmartDashesType
+//
+// Controls the automatic conversion of hyphens into en/em-dashes for a text widget.
+typedef NS_ENUM(NSInteger, UITextSmartDashesType) {
+    UITextSmartDashesTypeDefault,
+    UITextSmartDashesTypeNo,
+    UITextSmartDashesTypeYes,
+} NS_ENUM_AVAILABLE_IOS(11_0);
+
+//
+// UITextSmartInsertDeleteType
+//
+// Controls the automatic insertion/removal of spaces for a text widget.
+typedef NS_ENUM(NSInteger, UITextSmartInsertDeleteType) {
+    UITextSmartInsertDeleteTypeDefault,
+    UITextSmartInsertDeleteTypeNo,
+    UITextSmartInsertDeleteTypeYes,
+} NS_ENUM_AVAILABLE_IOS(11_0);
+
+//
 // UIKeyboardType
 //
 // Requests that a particular keyboard type be displayed when a text widget
@@ -133,6 +163,9 @@
 @property(nonatomic) UITextAutocapitalizationType autocapitalizationType; // default is UITextAutocapitalizationTypeSentences
 @property(nonatomic) UITextAutocorrectionType autocorrectionType;         // default is UITextAutocorrectionTypeDefault
 @property(nonatomic) UITextSpellCheckingType spellCheckingType NS_AVAILABLE_IOS(5_0); // default is UITextSpellCheckingTypeDefault;
+@property(nonatomic) UITextSmartQuotesType smartQuotesType NS_AVAILABLE_IOS(11_0); // default is UITextSmartQuotesTypeDefault;
+@property(nonatomic) UITextSmartDashesType smartDashesType NS_AVAILABLE_IOS(11_0); // default is UITextSmartDashesTypeDefault;
+@property(nonatomic) UITextSmartInsertDeleteType smartInsertDeleteType NS_AVAILABLE_IOS(11_0); // default is UITextSmartInsertDeleteTypeDefault;
 @property(nonatomic) UIKeyboardType keyboardType;                         // default is UIKeyboardTypeDefault
 @property(nonatomic) UIKeyboardAppearance keyboardAppearance;             // default is UIKeyboardAppearanceDefault
 @property(nonatomic) UIReturnKeyType returnKeyType;                       // default is UIReturnKeyDefault (See note under UIReturnKeyType enum)
@@ -168,4 +201,6 @@
 UIKIT_EXTERN UITextContentType const UITextContentTypeEmailAddress              NS_AVAILABLE_IOS(10_0);
 UIKIT_EXTERN UITextContentType const UITextContentTypeURL                       NS_AVAILABLE_IOS(10_0);
 UIKIT_EXTERN UITextContentType const UITextContentTypeCreditCardNumber          NS_AVAILABLE_IOS(10_0);
+UIKIT_EXTERN UITextContentType const UITextContentTypeUsername                  NS_AVAILABLE_IOS(11_0);
+UIKIT_EXTERN UITextContentType const UITextContentTypePassword                  NS_AVAILABLE_IOS(11_0);
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteConfigurationSupporting.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteConfigurationSupporting.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteConfigurationSupporting.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteConfigurationSupporting.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  UITextPasteConfigurationSupporting.h
+//  UIKit 
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIPasteConfigurationSupporting.h>
+#import <UIKit/UIPasteConfiguration.h>
+#import <UIKit/UITextPasteDelegate.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UITextPasteConfigurationSupporting <UIPasteConfigurationSupporting>
+
+@property (nonatomic, weak, nullable) id<UITextPasteDelegate> pasteDelegate;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteDelegate.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteDelegate.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteDelegate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteDelegate.h	2017-05-30 01:57:43.000000000 -0400
@@ -0,0 +1,136 @@
+//
+//  UITextPasteDelegate.h
+//  UIKit Framework
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol UITextPasteConfigurationSupporting;
+@protocol UITextPasteItem;
+
+@class UITextRange;
+@class NSTextAttachment;
+
+/*
+ * Defines a delegate to handle text paste handling through item providers.
+ * UIKit will handle the state management for pasting several long during item providers
+ * if necessary. While the pasting is ongoing, the state of the text control will not
+ * be altered, and only at the end the resulting string will be pasted at the specified location.
+ *
+ * The location of the paste is referenced from the time the paste was initiated. If the
+ * text changes in the mean time, this might not be at the same location as before.
+ * If the old location is out of bounds of the new text, it will be clamped to the range of the
+ * current state of the text when the paste actually occurs.
+ *
+ * The ranges passed to the 2 optional methods will reflect the actual correct range at the
+ * time of actually pasting the resulting string.
+ *
+ * UITextView and UITextField do not have an explicit .pasteConfiguration set, but will
+ * behave like they have one set implicitly depending on a few factors:
+ *
+ *  - if the view allows editing text attributes (.allowsEditingTextAttributes == YES),
+ *    it accepts items that can be read as:
+ *      - plain strings
+ *      - attributed strings
+ *      - images (but only for UITextView)
+ *  - if the view does not allow editing text attributes (.allowsEditingTextAttributes == NO),
+ *    it accepts items that can be read as:
+ *      - plain strings
+ *
+ * If you modify your text control's pasteConfiguration, you should probably also use
+ * this delegate to properly handle any custom items you have there.
+ */
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UITextPasteDelegate <NSObject>
+
+@optional
+
+/*
+ * Will be called for each item in the paste.
+ * You *must* eventually call on of the result methods (`setFooResult:`
+ * or `discardResult`) on the given UITextPasteItem.
+ *
+ * Note: It is not required to call these result methods in the
+ * same scope as the transformPasteItem:. You can pass these on to any
+ * async handling code (see: NSItemProvider), hold on to them through
+ * a closure and/or invoke them in a completion block.
+ *
+ * Note: You can use this UITextPasteItem on any thread,
+ * but textPasteConfigurationSupporting:transformPasteItem: will be called
+ * on the main thread.
+ */
+- (void)textPasteConfigurationSupporting:(id<UITextPasteConfigurationSupporting>)textPasteConfigurationSupporting transformPasteItem:(id<UITextPasteItem>)item;
+
+/*
+ * When you want to alter how the different item strings are combined
+ * into one string, you can implement this method.
+ * By default, all strings will just be concatenated without any delimiters,
+ * but you are free to do what you want here.
+ * The target text range is provided so you can alter behavior here depending on
+ * where the text will be dropped.
+ */
+- (NSAttributedString *)textPasteConfigurationSupporting:(id<UITextPasteConfigurationSupporting>)textPasteConfigurationSupporting combineItemAttributedStrings:(NSArray<NSAttributedString *> *)itemStrings forRange:(UITextRange*)textRange;
+
+/*
+ * Handle the pasting of the final string. This will be a combination of all pasted items.
+ * It this is not implemented, the standard paste mechanism will be used.
+ * The target range will be a zero length range for normal pastes, but might be
+ * non-zero for text drops (see text drop API).
+ * Please honor this range as doing something different here will be confusing
+ * to the user.
+ * Return the resulting text range from the method (or nil to indicate no changes to the range).
+ * This might be used to select the range for text drops.
+ */
+- (UITextRange*)textPasteConfigurationSupporting:(id<UITextPasteConfigurationSupporting>)textPasteConfigurationSupporting performPasteOfAttributedString:(NSAttributedString*)attributedString toRange:(UITextRange*)textRange;
+
+/* By default, the standard text controls will animate pasting or dropping text.
+ * If you don't want this to happen for a certain paste or range, you can implement
+ * this method and return false here.
+ *
+ * If you don't implement this, the default is true.
+ */
+- (BOOL)textPasteConfigurationSupporting:(id<UITextPasteConfigurationSupporting>)textPasteConfigurationSupporting shouldAnimatePasteOfAttributedString:(NSAttributedString*)attributedString toRange:(UITextRange*)textRange;
+
+@end
+
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UITextPasteItem <NSObject>
+
+// This is the NSItemProvider for the item being pasted.
+// You should set a result for this item using one of the methods below.
+@property (nonatomic, readonly) __kindof NSItemProvider *itemProvider;
+
+// This is nil for normal pastes, but might be filled with the
+// UIDragItem's localObject for pastes from drops.
+@property (nonatomic, readonly, nullable) id localObject;
+
+// These will be the default attributes that will
+// be applied to plain strings when they are provided.
+// You can use these to make your own attributed string if you want.
+@property (nonatomic, readonly) NSDictionary<NSString *, id> *defaultAttributes;
+
+// provide a plain string representation result from this NSItemProvider's data
+- (void)setStringResult:(NSString*)string;
+
+// provide an attributed representation result from this NSItemProvider's data
+- (void)setAttributedStringResult:(NSAttributedString*)string;
+
+// provide an attachment result from this NSItemProvider's data
+- (void)setAttachmentResult:(NSTextAttachment*)textAttachment;
+
+// Use this to indicate that you don't want the data of this NSItemProvider
+// included in the resulting string.
+- (void)setNoResult;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h	2016-09-23 21:28:34.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h	2017-05-27 22:37:38.000000000 -0400
@@ -2,18 +2,24 @@
 //  UITextView.h
 //  UIKit
 //
-//  Copyright (c) 2007-2016 Apple Inc. All rights reserved.
+//  Copyright (c) 2007-2017 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <UIKit/UIScrollView.h>
 #import <UIKit/UIStringDrawing.h>
+#if __has_include(<UIKit/UIDragInteraction.h>)
+// These will be public soon
+#import <UIKit/UITextDragging.h>
+#import <UIKit/UITextDropping.h>
+#endif
 #import <UIKit/UITextInput.h>
 #import <UIKit/UIKitDefines.h>
 #import <UIKit/UIDataDetectors.h>
 #import <UIKit/UITextInteraction.h>
 #import <UIKit/UIContentSizeCategoryAdjusting.h>
+#import <UIKit/UITextPasteConfigurationSupporting.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -45,13 +51,14 @@
 NS_CLASS_AVAILABLE_IOS(2_0) @interface UITextView : UIScrollView <UITextInput, UIContentSizeCategoryAdjusting>
 
 @property(nullable,nonatomic,weak) id<UITextViewDelegate> delegate;
+
 @property(null_resettable,nonatomic,copy) NSString *text;
 @property(nullable,nonatomic,strong) UIFont *font;
 @property(nullable,nonatomic,strong) UIColor *textColor;
 @property(nonatomic) NSTextAlignment textAlignment;    // default is NSLeftTextAlignment
 @property(nonatomic) NSRange selectedRange;
 @property(nonatomic,getter=isEditable) BOOL editable __TVOS_PROHIBITED;
-@property(nonatomic,getter=isSelectable) BOOL selectable NS_AVAILABLE_IOS(7_0); // toggle selectability, which controls the ability of the user to select content and interact with URLs & attachments
+@property(nonatomic,getter=isSelectable) BOOL selectable NS_AVAILABLE_IOS(7_0); // toggle selectability, which controls the ability of the user to select content and interact with URLs & attachments. On tvOS this also makes the text view focusable.
 @property(nonatomic) UIDataDetectorTypes dataDetectorTypes NS_AVAILABLE_IOS(3_0) __TVOS_PROHIBITED;
 
 @property(nonatomic) BOOL allowsEditingTextAttributes NS_AVAILABLE_IOS(6_0); // defaults to NO
@@ -86,6 +93,16 @@
 
 @end
 
+#if TARGET_OS_IOS
+
+#if __has_include(<UIKit/UIDragInteraction.h>)
+// These will be public soon
+@interface UITextView () <UITextDraggable, UITextDroppable, UITextPasteConfigurationSupporting>
+@end
+#endif
+
+#endif
+
 UIKIT_EXTERN NSNotificationName const UITextViewTextDidBeginEditingNotification;
 UIKIT_EXTERN NSNotificationName const UITextViewTextDidChangeNotification;
 UIKIT_EXTERN NSNotificationName const UITextViewTextDidEndEditingNotification;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIToolbar.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIToolbar.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIToolbar.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIToolbar.h	2017-05-27 22:37:29.000000000 -0400
@@ -20,7 +20,7 @@
 
 NS_CLASS_AVAILABLE_IOS(2_0) __TVOS_PROHIBITED @interface UIToolbar : UIView <UIBarPositioning>
 
-@property(nonatomic) UIBarStyle barStyle UI_APPEARANCE_SELECTOR __TVOS_PROHIBITED; // default is UIBarStyleDefault (blue)
+@property(nonatomic) UIBarStyle barStyle UI_APPEARANCE_SELECTOR __TVOS_PROHIBITED; // default is UIBarStyleDefault
 @property(nullable, nonatomic, copy) NSArray<UIBarButtonItem *> *items; // get/set visible UIBarButtonItem. default is nil. changes not animated. shown in order
 
 /*
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h	2016-08-12 00:59:12.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h	2017-05-27 22:37:29.000000000 -0400
@@ -24,7 +24,7 @@
 - (BOOL)containsTraitsInCollection:(nullable UITraitCollection *)trait;
 
 /*! Returns a trait collection by merging the traits in `traitCollections`. The last trait along any given
- axis (e.g. interface usage) will supercede any others. */
+ axis (e.g. interface usage) will supersede any others. */
 + (UITraitCollection *)traitCollectionWithTraitsFromCollections:(NSArray<UITraitCollection *> *)traitCollections;
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIURLDragPreviewView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIURLDragPreviewView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIURLDragPreviewView.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIURLDragPreviewView.h	2017-05-27 22:37:29.000000000 -0400
@@ -0,0 +1,40 @@
+//
+//  UIURLDragPreviewView.h
+//  UIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/* A view showing the system representation of a draggable URL.
+ * 
+ * If you set only the URL, it will show a one-line preview with
+ * a proper text representation of the URL.
+ * If you set the title and URL, it will show a two line preview,
+ * with the title on the first line, and a proper text representation
+ * of the URL on the second line.
+ * If the title is empty, the view will fall back to a one line preview.
+ */
+UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos)
+@interface UIURLDragPreviewView : UIView
+
+@property (nonatomic, copy, nullable) NSString *title;
+@property (nonatomic, copy, nullable) NSURL *url;
+
+/* Creates a UIURLDragPreviewView with a title and URL.
+ * The view will be automatically sized to fit the content.
+ */
++ (instancetype)viewWithTitle:(NSString * _Nullable)title URL:(NSURL *)url;
+
+/* Creates a UIURLDragPreviewView with only a URL.
+ * The view will be automatically sized to fit the content.
+ */
++ (instancetype)viewWithURL:(NSURL *)url;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVibrancyEffect.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVibrancyEffect.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVibrancyEffect.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVibrancyEffect.h	2017-05-27 22:37:29.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  UIVibrancyEffect.h
+//  UIKit
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIVisualEffect.h>
+
+@class UIBlurEffect;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/* UIVibrancyEffect amplifies and adjusts the color of content layered behind the view, allowing content placed inside the contentView to become more vivid. It is intended to be placed over, or as a subview of, a UIVisualEffectView that has been configured with a UIBlurEffect. This effect only affects content added to the contentView. Because the vibrancy effect is color dependent, subviews added to the contentView need to be tintColorDidChange aware and must be prepared to update themselves accordingly. UIImageView will need its image to have a rendering mode of UIImageRenderingModeAlwaysTemplate to receive the proper effect.
+ */
+NS_CLASS_AVAILABLE_IOS(8.0) @interface UIVibrancyEffect : UIVisualEffect
+
++ (UIVibrancyEffect *)effectForBlurEffect:(UIBlurEffect *)blurEffect;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h	2017-03-06 23:59:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h	2017-05-27 22:37:29.000000000 -0400
@@ -238,21 +238,42 @@
 
 - (void)layoutSubviews;    // override point. called by layoutIfNeeded automatically. As of iOS 6.0, when constraints-based layout is used the base implementation applies the constraints-based layout, otherwise it does nothing.
 
-/*
- -layoutMargins returns a set of insets from the edge of the view's bounds that denote a default spacing for laying out content.
- If preservesSuperviewLayoutMargins is YES, margins cascade down the view tree, adjusting for geometry offsets, so that setting the left value of layoutMargins on a superview will affect the left value of layoutMargins for subviews positioned close to the left edge of their superview's bounds
- If your view subclass uses layoutMargins in its layout or drawing, override -layoutMarginsDidChange in order to refresh your view if the margins change.
+/* -layoutMargins returns a set of insets from the edge of the view's bounds that denote a default spacing for laying out content.
+ If preservesSuperviewLayoutMargins is YES, margins cascade down the view tree, adjusting for geometry offsets, so that setting
+ the left value of layoutMargins on a superview will affect the left value of layoutMargins for subviews positioned close to the
+ left edge of their superview's bounds
+   If your view subclass uses layoutMargins in its layout or drawing, override -layoutMarginsDidChange in order to refresh your 
+ view if the margins change.
+   On iOS 11.0 and later, please support both user interface layout directions by setting the directionalLayoutMargins property
+ instead of the layoutMargins property. After setting the directionalLayoutMargins property, the values in the left and right
+ fields of the layoutMargins property will depend on the user interface layout direction.
  */
 @property (nonatomic) UIEdgeInsets layoutMargins NS_AVAILABLE_IOS(8_0);
+
+/* directionalLayoutMargins.leading is used on the left when the user interface direction is LTR and on the right for RTL.
+ Vice versa for directionalLayoutMargins.trailing.
+ */
+@property (nonatomic) NSDirectionalEdgeInsets directionalLayoutMargins API_AVAILABLE(ios(11.0),tvos(11.0));
+
 @property (nonatomic) BOOL preservesSuperviewLayoutMargins NS_AVAILABLE_IOS(8_0); // default is NO - set to enable pass-through or cascading behavior of margins from this view’s parent to its children
+@property (nonatomic) BOOL insetsLayoutMarginsFromSafeArea API_AVAILABLE(ios(11.0),tvos(11.0));  // Default: YES
+
 - (void)layoutMarginsDidChange NS_AVAILABLE_IOS(8_0);
 
+@property (nonatomic,readonly) UIEdgeInsets safeAreaInsets API_AVAILABLE(ios(11.0),tvos(11.0));
+- (void)safeAreaInsetsDidChange API_AVAILABLE(ios(11.0),tvos(11.0));
+
 /* The edges of this guide are constrained to equal the edges of the view inset by the layoutMargins
  */
 @property(readonly,strong) UILayoutGuide *layoutMarginsGuide NS_AVAILABLE_IOS(9_0);
 
 /// This content guide provides a layout area that you can use to place text and related content whose width should generally be constrained to a size that is easy for the user to read. This guide provides a centered region that you can place content within to get this behavior for this view.
 @property (nonatomic, readonly, strong) UILayoutGuide *readableContentGuide  NS_AVAILABLE_IOS(9_0);
+
+/* The top of the safeAreaLayoutGuide indicates the unobscured top edge of the view (e.g, not behind
+ the status bar or navigation bar, if present). Similarly for the other edges.
+ */
+@property(nonatomic,readonly,strong) UILayoutGuide *safeAreaLayoutGuide API_AVAILABLE(ios(11.0),tvos(11.0));
 @end
 
 @interface UIView(UIViewRendering)
@@ -563,18 +584,18 @@
 @interface UIView (UIViewLayoutConstraintCreation)
 /* Constraint creation conveniences. See NSLayoutAnchor.h for details.
  */
-@property(readonly, strong) NSLayoutXAxisAnchor *leadingAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutXAxisAnchor *trailingAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutXAxisAnchor *leftAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutXAxisAnchor *rightAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutYAxisAnchor *topAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutYAxisAnchor *bottomAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutDimension *widthAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutDimension *heightAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutXAxisAnchor *centerXAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutYAxisAnchor *centerYAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutYAxisAnchor *firstBaselineAnchor NS_AVAILABLE_IOS(9_0);
-@property(readonly, strong) NSLayoutYAxisAnchor *lastBaselineAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutXAxisAnchor *leadingAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutXAxisAnchor *trailingAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutXAxisAnchor *leftAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutXAxisAnchor *rightAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutYAxisAnchor *topAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutYAxisAnchor *bottomAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutDimension *widthAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutDimension *heightAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutXAxisAnchor *centerXAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutYAxisAnchor *centerYAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutYAxisAnchor *firstBaselineAnchor NS_AVAILABLE_IOS(9_0);
+@property(nonatomic,readonly,strong) NSLayoutYAxisAnchor *lastBaselineAnchor NS_AVAILABLE_IOS(9_0);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h	2016-08-12 01:05:53.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h	2017-05-27 22:37:38.000000000 -0400
@@ -48,7 +48,8 @@
         UIModalPresentationOverFullScreen NS_ENUM_AVAILABLE_IOS(8_0),
         UIModalPresentationOverCurrentContext NS_ENUM_AVAILABLE_IOS(8_0),
         UIModalPresentationPopover NS_ENUM_AVAILABLE_IOS(8_0) __TVOS_PROHIBITED,
-        UIModalPresentationNone NS_ENUM_AVAILABLE_IOS(7_0) = -1,         
+        UIModalPresentationBlurOverFullScreen __TVOS_AVAILABLE(11_0) __IOS_PROHIBITED __WATCHOS_PROHIBITED,
+        UIModalPresentationNone NS_ENUM_AVAILABLE_IOS(7_0) = -1,
 };
 
 @protocol UIContentContainer <NSObject>
@@ -142,12 +143,15 @@
 - (nullable UIViewController *)childViewControllerContainingSegueSource:(UIStoryboardUnwindSegueSource *)source NS_AVAILABLE_IOS(9_0);
 
 // Deprecated. Returns a direct child of the receiver that responds YES to -canPerformUnwindSegueAction:fromViewController:withSender:, or self if no children respond YES but the receiver itself does. If this method has been overridden, UIViewController's implementation does not consult child view controllers at all, and skips straight to sending -canPerformUnwindSegueAction:... to self.
+// Applications targeting iOS 9 or later should not override this method. Applications can instead override -allowedChildViewControllersForUnwindingFromSource: to guide UIKit’s search for a descendant view controller that returns YES from -canPerformUnwindSegueAction:fromViewController:withSender:.
 - (nullable UIViewController *)viewControllerForUnwindSegueAction:(SEL)action fromViewController:(UIViewController *)fromViewController withSender:(nullable id)sender NS_DEPRECATED_IOS(6_0, 9_0);
 
 // Custom container view controllers should override this method to modify themselves as part of an ongoing unwind segue. The subsequentVC is the parent, child, or presented view controller closest to the receiver in the direction of the segue's destinationViewController. For example, UINavigationController's implementation of this method will pop any necessary view controllers to reveal the subsequentVC.
 - (void)unwindForSegue:(UIStoryboardSegue *)unwindSegue towardsViewController:(UIViewController *)subsequentVC NS_AVAILABLE_IOS(9_0);
 
-// Deprecated. Returns a segue that will unwind from the source to destination view controller via the -unwindForSegue:towardViewController: method. When performing an unwind segue defined in a storyboard, if any view controller along the unwind path has overridden this method and returns non-nil, the runtime will use that segue object instead of constructing an instance of the class specified in Interface Builder.
+// Deprecated. This method is only used for unwind segues whose destination view controller has been returned by an override of the deprecated method -viewControllerForUnwindSegueAction:fromViewController:withSender:. In that case, UIKit will choose a view controller to act as the “executor” of the unwind. If the destination view controller is being modally presented, the destination view controller itself is the executor. Otherwise, the destination view controller’s parent view controller is the executor. If the executor overrides this method, UIKit will ignore the Custom Class specified in Interface Builder and instead call this method on the executor to obtain a segue that can perform the unwind.
+// The returned segue object must be able to perform all steps necessary to unwind, including dismissing any intermediate modal presentations or popping any necessary navigation items.
+// Applications targeting iOS 9 or later should not override this method. Custom container view controllers should instead override -unwindForSegue:towardsViewController: to modify their local state as part of a UIKit-generated incremental unwind segue.
 - (nullable UIStoryboardSegue *)segueForUnwindingToViewController:(UIViewController *)toViewController fromViewController:(UIViewController *)fromViewController identifier:(nullable NSString *)identifier NS_DEPRECATED_IOS(6_0, 9_0);
 
 - (void)viewWillAppear:(BOOL)animated;    // Called when the view is about to made visible. Default does nothing
@@ -241,7 +245,7 @@
 
 // Presentation modes may keep the keyboard visible when not required. Default implementation affects UIModalPresentationFormSheet visibility.
 #if UIKIT_DEFINE_AS_PROPERTIES
-@property(nonatomic,assign) BOOL disablesAutomaticKeyboardDismissal NS_AVAILABLE_IOS(4_3);
+@property(nonatomic, readonly) BOOL disablesAutomaticKeyboardDismissal NS_AVAILABLE_IOS(4_3);
 #else
 - (BOOL)disablesAutomaticKeyboardDismissal NS_AVAILABLE_IOS(4_3);
 #endif
@@ -250,7 +254,7 @@
 
 @property(nonatomic,assign) UIRectEdge edgesForExtendedLayout NS_AVAILABLE_IOS(7_0); // Defaults to UIRectEdgeAll
 @property(nonatomic,assign) BOOL extendedLayoutIncludesOpaqueBars NS_AVAILABLE_IOS(7_0); // Defaults to NO, but bars are translucent by default on 7_0.  
-@property(nonatomic,assign) BOOL automaticallyAdjustsScrollViewInsets NS_AVAILABLE_IOS(7_0); // Defaults to YES
+@property(nonatomic,assign) BOOL automaticallyAdjustsScrollViewInsets API_DEPRECATED_WITH_REPLACEMENT("Use UIScrollView's contentInsetAdjustmentBehavior instead", ios(7.0,11.0),tvos(7.0,11.0)); // Defaults to YES
 
 /* The preferredContentSize is used for any container laying out a child view controller.
  */
@@ -282,6 +286,12 @@
 /* This method will show a view controller within the semantic "detail" UI associated with the current size-class environment. It's implementation calls  `[self targetViewControllerForAction:sender:]` first and redirects accordingly if the return value is not `self`, otherwise it will present the vc.  */
 - (void)showDetailViewController:(UIViewController *)vc sender:(nullable id)sender NS_AVAILABLE_IOS(8_0);
 
+// Subclasses may override if they prefer a user interface style other than the one preferred by the application.
+@property (nonatomic, readonly) UIUserInterfaceStyle preferredUserInterfaceStyle API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios, watchos); // Defaults to UIUserInterfaceStyleUnspecified
+
+// This should be called whenever the view controller's preferredUserInterfaceStyle changes.
+- (void)setNeedsUserInterfaceAppearanceUpdate API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios, watchos);
+
 @end
 
 // To make it more convenient for applications to adopt rotation, a view controller may implement the below methods. Your UIWindow's frame should use [UIScreen mainScreen].bounds as its frame.
@@ -413,6 +423,9 @@
 - (void)setOverrideTraitCollection:(nullable UITraitCollection *)collection forChildViewController:(UIViewController *)childViewController NS_AVAILABLE_IOS(8_0);
 - (nullable UITraitCollection *)overrideTraitCollectionForChildViewController:(UIViewController *)childViewController NS_AVAILABLE_IOS(8_0);
 
+// Override to return a child view controller or nil. If non-nil, that view controller's preferred user interface style will be used. If nil, self is used. Whenever the preferredUserInterfaceStyle for a view controller has changed setNeedsUserInterfaceAppearanceUpdate should be called.
+@property (nonatomic, readonly, nullable) UIViewController *childViewControllerForUserInterfaceStyle API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios, watchos);
+
 @end
 
 @interface UIViewController (UIContainerViewControllerCallbacks)
@@ -488,8 +501,33 @@
 
 @interface UIViewController (UILayoutSupport)
 // These objects may be used as layout items in the NSLayoutConstraint API
-@property(nonatomic,readonly,strong) id<UILayoutSupport> topLayoutGuide NS_AVAILABLE_IOS(7_0);
-@property(nonatomic,readonly,strong) id<UILayoutSupport> bottomLayoutGuide NS_AVAILABLE_IOS(7_0);
+@property(nonatomic,readonly,strong) id<UILayoutSupport> topLayoutGuide API_DEPRECATED_WITH_REPLACEMENT("-[UIView safeAreaLayoutGuide]", ios(7.0,11.0), tvos(7.0,11.0));
+@property(nonatomic,readonly,strong) id<UILayoutSupport> bottomLayoutGuide API_DEPRECATED_WITH_REPLACEMENT("-[UIView safeAreaLayoutGuide]", ios(7.0,11.0), tvos(7.0,11.0));
+
+/* The top of the safeAreaLayoutGuide indicates the unobscured top edge of the view (e.g, not behind
+ the status bar or navigation bar, if present). Similarly for the other edges.
+ */
+@property(nonatomic,readonly,strong) UILayoutGuide *safeAreaLayoutGuide API_DEPRECATED_WITH_REPLACEMENT("-[UIView safeAreaLayoutGuide]", ios(11.0,11.0), tvos(11.0,11.0));
+
+/* Custom container UIViewController subclasses can use this property to add to the overlay
+ that UIViewController calculates for the safeAreaInsets for contained view controllers.
+ */
+@property(nonatomic) UIEdgeInsets additionalSafeAreaInsets API_AVAILABLE(ios(11.0), tvos(11.0));
+
+/* Minimum layoutMargins for the view determined by the view controller from context and hardware information.
+ Please use view.layoutMarginsGuide.layoutFrame to determine the effective margins resolved from the safeAreaLayoutGuide,
+ the systemMinimumLayoutMargins and view.layoutMargins.
+ */
+@property(nonatomic,readonly) NSDirectionalEdgeInsets systemMinimumLayoutMargins API_AVAILABLE(ios(11.0), tvos(11.0));
+
+/* Default YES. The return value of the view's layoutMargins and directionalLayoutMargins properties will have
+ values no smaller than the systemMinimumLayoutMargins. Set to NO for full customizability of the view's
+ layoutMargins.
+ */
+@property(nonatomic) BOOL viewRespectsSystemMinimumLayoutMargins API_AVAILABLE(ios(11.0), tvos(11.0));
+
+- (void)viewLayoutMarginsDidChange NS_REQUIRES_SUPER API_AVAILABLE(ios(11.0), tvos(11.0));
+- (void)viewSafeAreaInsetsDidChange NS_REQUIRES_SUPER API_AVAILABLE(ios(11.0), tvos(11.0));
 @end
 
 @interface UIViewController (UIKeyCommand)
@@ -550,6 +588,20 @@
 
 @end
 
+@interface UIViewController (UIScreenEdgesDeferringSystemGestures)
+
+// Override to return a child view controller or nil. If non-nil, that view controller's screen edges deferring system gestures will be used. If nil, self is used. Whenever the return value changes, -setNeedsScreenEdgesDeferringSystemGesturesUpdate should be called.
+- (nullable UIViewController *)childViewControllerForScreenEdgesDeferringSystemGestures API_AVAILABLE(ios(11.0));
+
+// Controls the application's preferred screen edges deferring system gestures when this view controller is shown. Default is UIRectEdgeNone.
+- (UIRectEdge)preferredScreenEdgesDeferringSystemGestures API_AVAILABLE(ios(11.0));
+
+// This should be called whenever the return values for the view controller's screen edges deferring system gestures have changed.
+- (void)setNeedsUpdateOfScreenEdgesDeferringSystemGestures API_AVAILABLE(ios(11.0));
+
+@end
+
+
 @protocol UIPreviewActionItem;
 
 @interface UIViewController ()
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewPropertyAnimator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewPropertyAnimator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewPropertyAnimator.h	2016-09-23 21:43:02.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewPropertyAnimator.h	2017-05-30 01:57:43.000000000 -0400
@@ -17,21 +17,27 @@
 
 @property(nonatomic, readonly) NSTimeInterval duration;
 
-// Defaults to 0. This property is set when calling -[UIView startAnimationAfterDelay:].
+/// Defaults to 0. This property is set when calling -[UIView startAnimationAfterDelay:].
 @property(nonatomic, readonly) NSTimeInterval delay;
 
 /// Defaults to YES. Raises if set on an active animator.
 @property(nonatomic, getter=isUserInteractionEnabled) BOOL userInteractionEnabled;
 
-// Defaults to NO. Set if you need to manage the the hittesting of animating view hierarchies
+/// Defaults to NO. Set if you need to manage the the hittesting of animating view hierarchies
 @property(nonatomic, getter=isManualHitTestingEnabled) BOOL manualHitTestingEnabled;
 
 /// Defaults to YES. Raises if set on an active animator.
 @property(nonatomic, getter=isInterruptible) BOOL interruptible;
 
+/// Defaults to YES. Provides the ability for an animator to pause and scrub either linearly or using the animator’s current timing.
+@property(nonatomic) BOOL scrubsLinearly NS_AVAILABLE_IOS(11_0);
+
+/// Defaults to NO. Provides the ability for an animator to pause on completion instead of transitioning to the .inactive state.
+@property(nonatomic) BOOL pausesOnCompletion NS_AVAILABLE_IOS(11_0);
+
 - (instancetype)initWithDuration:(NSTimeInterval)duration timingParameters:(id <UITimingCurveProvider>)parameters NS_DESIGNATED_INITIALIZER;
 
-// All convenience initializers return an animator which is not running.
+/// All convenience initializers return an animator which is not running.
 - (instancetype)initWithDuration:(NSTimeInterval)duration curve:(UIViewAnimationCurve)curve animations:(void (^ __nullable)(void))animations;
 - (instancetype)initWithDuration:(NSTimeInterval)duration controlPoint1:(CGPoint)point1 controlPoint2:(CGPoint)point2 animations:(void (^ __nullable)(void))animations;
 - (instancetype)initWithDuration:(NSTimeInterval)duration dampingRatio:(CGFloat)ratio animations:(void (^ __nullable)(void))animations;
@@ -62,7 +68,12 @@
 - (void)addAnimations:(void (^)(void))animation delayFactor:(CGFloat)delayFactor;
 
 /// Animatable view properties that are set by the animation block will be
-/// animated to their new values.
+/// animated to their new values. Starting an animator that does not contain any animation blocks
+/// will start the animator in a transient paused state. While in this state, submitting an animation
+/// block will automatically start animating any animatable view properties set therein. When the
+/// animator is stopped, either naturally completing or explicitly, any animation blocks and completion
+/// handlers are invalidated. Immediately calling `startAnimation` again on the animator, since there
+/// are no animation blocks, will start the animator in a transient paused state.
 - (void)addAnimations:(void (^)(void))animation;
 
 - (void)addCompletion:(void (^)(UIViewAnimatingPosition finalPosition))completion;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffect.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffect.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffect.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffect.h	2017-05-27 22:37:30.000000000 -0400
@@ -0,0 +1,16 @@
+//
+//  UIVisualEffect.h
+//  UIKit
+//
+//  Copyright © 2016 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE_IOS(8_0) @interface UIVisualEffect : NSObject <NSCopying, NSSecureCoding>
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffectView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffectView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffectView.h	2016-08-12 00:59:13.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIVisualEffectView.h	2017-05-27 22:37:30.000000000 -0400
@@ -6,6 +6,8 @@
 //
 
 #import <UIKit/UIView.h>
+#import <UIKit/UIBlurEffect.h>
+#import <UIKit/UIVibrancyEffect.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -20,33 +22,15 @@
  • Correctly capturing snapshots - Many effects require support from the window that hosts the view. As such, attempting to take a snapshot of just the UIVisualEffectView will result in the snapshot not containing the effect at all or it appearing incorrectly. To properly snapshot a view hierarchy that contains a UIVisualEffectView, you must snapshot the entire UIWindow or UIScreen that contains it.
  */
 
-typedef NS_ENUM(NSInteger, UIBlurEffectStyle) {
-    UIBlurEffectStyleExtraLight,
-    UIBlurEffectStyleLight,
-    UIBlurEffectStyleDark,
-    UIBlurEffectStyleExtraDark __TVOS_AVAILABLE(10_0) __IOS_PROHIBITED __WATCHOS_PROHIBITED,
-    UIBlurEffectStyleRegular NS_ENUM_AVAILABLE_IOS(10_0), // Adapts to user interface style
-    UIBlurEffectStyleProminent NS_ENUM_AVAILABLE_IOS(10_0), // Adapts to user interface style
-} NS_ENUM_AVAILABLE_IOS(8_0);
-
-NS_CLASS_AVAILABLE_IOS(8_0) @interface UIVisualEffect : NSObject <NSCopying, NSSecureCoding> @end
-
-/* UIBlurEffect will provide a blur that appears to have been applied to the content layered behind the UIVisualEffectView. Views added to the contentView of a blur visual effect are not blurred themselves. */
-NS_CLASS_AVAILABLE_IOS(8_0) @interface UIBlurEffect : UIVisualEffect
-+ (UIBlurEffect *)effectWithStyle:(UIBlurEffectStyle)style;
-@end
-
-/* UIVibrancyEffect amplifies and adjusts the color of content layered behind the view, allowing content placed inside the contentView to become more vivid. It is intended to be placed over, or as a subview of, a UIVisualEffectView that has been configured with a UIBlurEffect. This effect only affects content added to the contentView. Because the vibrancy effect is color dependent, subviews added to the contentView need to be tintColorDidChange aware and must be prepared to update themselves accordingly. UIImageView will need its image to have a rendering mode of UIImageRenderingModeAlwaysTemplate to receive the proper effect.
- */
-NS_CLASS_AVAILABLE_IOS(8_0) @interface UIVibrancyEffect : UIVisualEffect
-+ (UIVibrancyEffect *)effectForBlurEffect:(UIBlurEffect *)blurEffect;
-@end
-
 NS_CLASS_AVAILABLE_IOS(8_0) @interface UIVisualEffectView : UIView <NSSecureCoding>
+
 @property (nonatomic, strong, readonly) UIView *contentView; // Do not add subviews directly to UIVisualEffectView, use this view instead.
+
 @property (nonatomic, copy, nullable) UIVisualEffect *effect;
+
 - (instancetype)initWithEffect:(nullable UIVisualEffect *)effect NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
+
 @end
 
 NS_ASSUME_NONNULL_END

```