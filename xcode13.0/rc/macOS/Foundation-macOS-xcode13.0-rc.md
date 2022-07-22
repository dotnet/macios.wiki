#Foundation.framework
## chamons
``` diff
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes	2021-08-04 23:00:50.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.apinotes	2021-03-16 04:44:11.000000000 -0400
@@ -1257,8 +1257,6 @@
   SwiftName: URLCredential.Persistence
 - Name: NSURLErrorNetworkUnavailableReason
   Availability: nonswift
-- Name: NSURLRequestAttribution
-  SwiftName: NSURLRequest.Attribution
 - Name: NSURLRequestCachePolicy
   SwiftName: NSURLRequest.CachePolicy
 - Name: NSURLRequestNetworkServiceType
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h	2021-08-05 01:01:04.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h	2021-03-16 04:44:11.000000000 -0400
@@ -43,7 +43,6 @@
 #import <Foundation/NSHTTPCookieStorage.h>
 #import <Foundation/NSIndexPath.h>
 #import <Foundation/NSIndexSet.h>
-#import <Foundation/NSInflectionRule.h>
 #import <Foundation/NSInvocation.h>
 #import <Foundation/NSJSONSerialization.h>
 #import <Foundation/NSKeyValueCoding.h>
@@ -53,7 +52,6 @@
 #import <Foundation/NSLock.h>
 #import <Foundation/NSMapTable.h>
 #import <Foundation/NSMethodSignature.h>
-#import <Foundation/NSMorphology.h>
 #import <Foundation/NSNotification.h>
 #import <Foundation/NSNotificationQueue.h>
 #import <Foundation/NSNull.h>
@@ -139,6 +137,10 @@
 #import <Foundation/NSAppleScript.h>
 #import <Foundation/NSGeometry.h>
 
+#endif /* TARGET_OS_OSX || TARGET_OS_MACCATALYST */
+
+#if TARGET_OS_OSX
+
 #import <Foundation/NSArchiver.h>
 #import <Foundation/NSBackgroundActivityScheduler.h>
 #import <Foundation/NSCalendarDate.h>
@@ -159,6 +161,10 @@
 #import <Foundation/NSURLDownload.h>
 #import <Foundation/NSURLHandle.h>
 
+#endif /* TARGET_OS_OSX */
+
+#if TARGET_OS_OSX
+
 #import <Foundation/NSAppleEventDescriptor.h>
 #import <Foundation/NSAppleEventManager.h>
 #import <Foundation/NSClassDescription.h>
@@ -181,6 +187,6 @@
 #import <Foundation/NSUserNotification.h>
 #import <Foundation/NSUserScriptTask.h>
 
-#endif /* TARGET_OS_OSX || TARGET_OS_MACCATALYST */
+#endif /* TARGET_OS_OSX */
 
 #import <Foundation/FoundationLegacySwiftCompatibility.h>
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h	2021-08-07 05:20:53.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventDescriptor.h	2021-08-03 21:49:47.000000000 -0400
@@ -5,7 +5,9 @@
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSDate.h>
-#import <CoreServices/CoreServices.h>
+#if !TARGET_OS_MACCATALYST
+#import <ApplicationServices/ApplicationServices.h>
+#endif
 
 @class NSData;
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventManager.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventManager.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventManager.h	2021-08-05 00:16:22.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAppleEventManager.h	2021-03-16 04:44:11.000000000 -0400
@@ -4,7 +4,9 @@
 */
 
 #import <Foundation/NSObject.h>
-#import <CoreServices/CoreServices.h>
+#if !TARGET_OS_MACCATALYST
+#import <ApplicationServices/ApplicationServices.h>
+#endif
 #import <Foundation/NSNotification.h>
 
 @class NSAppleEventDescriptor;
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAttributedString.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAttributedString.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAttributedString.h	2021-08-07 08:50:51.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSAttributedString.h	2021-08-03 21:49:52.000000000 -0400
@@ -8,7 +8,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSAttributedStringKey NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSAttributedStringKey NS_EXTENSIBLE_STRING_ENUM;
 
 API_AVAILABLE(macos(10.0), ios(3.2), watchos(2.0), tvos(9.0))
 @interface NSAttributedString : NSObject <NSCopying, NSMutableCopying, NSSecureCoding>
@@ -70,272 +70,4 @@
 
 @end
 
-// Support for Markdown:
-
-// Presentation intents correspond to the Markdown constructs applied to a certain range.
-// The system may supply a default presentation for these intents in certain contexts.
-
-// Inline presentation intents.
-// For use with NSInlinePresentationAttributeName.
-typedef NS_OPTIONS(NSUInteger, NSInlinePresentationIntent) {
-    NSInlinePresentationIntentEmphasized                   = 1 << 0,
-    NSInlinePresentationIntentStronglyEmphasized           = 1 << 1,
-    NSInlinePresentationIntentCode                         = 1 << 2,
-    NSInlinePresentationIntentStrikethrough                = 1 << 5,
-    NSInlinePresentationIntentSoftBreak                    = 1 << 6,
-    NSInlinePresentationIntentLineBreak                    = 1 << 7,
-    NSInlinePresentationIntentInlineHTML                   = 1 << 8,
-    NSInlinePresentationIntentBlockHTML                    = 1 << 9
-} API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) NS_SWIFT_NAME(InlinePresentationIntent);
-
-
-// a NSNumber wrapping a value of type NSInlinePresentationIntent
-FOUNDATION_EXTERN const NSAttributedStringKey NSInlinePresentationIntentAttributeName
- API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) NS_SWIFT_NAME(inlinePresentationIntent);
-
-// a NSString
-FOUNDATION_EXTERN const NSAttributedStringKey NSAlternateDescriptionAttributeName
- API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) NS_SWIFT_NAME(alternateDescription);
-
-// a NSURL
-FOUNDATION_EXTERN const NSAttributedStringKey NSImageURLAttributeName
- API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) NS_SWIFT_NAME(imageURL);
-
-// a NSString
-FOUNDATION_EXTERN const NSAttributedStringKey NSLanguageIdentifierAttributeName
-API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) NS_SWIFT_NAME(languageIdentifier);
-
-
-typedef NS_ENUM(NSInteger, NSAttributedStringMarkdownParsingFailurePolicy) {
-    // If parsing fails, return an error from the appropriate constructor.
-    NSAttributedStringMarkdownParsingFailureReturnError = 0,
-
-    // If parsing fails, and if possible, return a partial string. It may contain unparsed markup.
-    // Note that if it isn't possible, an error may be returned anyway.
-    NSAttributedStringMarkdownParsingFailureReturnPartiallyParsedIfPossible = 1,
-} API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) NS_REFINED_FOR_SWIFT;
-
-typedef NS_ENUM(NSInteger, NSAttributedStringMarkdownInterpretedSyntax) {
-    // Interpret the full Markdown syntax and produce all relevant attributes
-    NSAttributedStringMarkdownInterpretedSyntaxFull = 0,
-    
-    // Parse all Markdown text, but interpret only attributes that apply to inline spans. Attributes that differentiate blocks (e.g. NSPresentationIntentAttributeName) will not be applied. (Extended attributes apply to inline spans, if allowed, and will also be interpreted.)
-    NSAttributedStringMarkdownInterpretedSyntaxInlineOnly = 1,
-    
-    // Like …InlineOnly, but do not interpret multiple consecutive instances of whitespace as a single separator space. All whitespace characters will appear in the result as they are specified in the source.
-    NSAttributedStringMarkdownInterpretedSyntaxInlineOnlyPreservingWhitespace = 2
-} API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) NS_REFINED_FOR_SWIFT;
-
-
-NS_REFINED_FOR_SWIFT
-API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0))
-@interface NSAttributedStringMarkdownParsingOptions : NSObject <NSCopying>
-
-- (instancetype)init;
-
-// Whether to allow parsing extensions to Markdown that specify extended attributes. Defaults to NO (only parse CommonMark syntax).
-@property BOOL allowsExtendedAttributes;
-
-// What subset of Markdown syntax will be interpreted to produce relevant attributes in the final result.
-// Excluded syntax will still be parsed, and the text will be included in the final result. However, it will not have attributes applied to it.
-@property NSAttributedStringMarkdownInterpretedSyntax interpretedSyntax;
-
-// The policy to apply if the Markdown source triggers a parsing error.
-// The default is NSAttributedStringMarkdownParsingFailureReturnError.
-@property NSAttributedStringMarkdownParsingFailurePolicy failurePolicy;
-
-// The BCP-47 language code for this document. If not nil, the NSLanguageAttributeName attribute will be applied to any range in the returned string that doesn't otherwise specify a language attribute.
-// The default is nil, which applies no attributes.
-@property (nullable, copy) NSString *languageCode;
-
-@end
-
-
-@interface NSAttributedString (NSAttributedStringCreateFromMarkdown)
-
-// These constructors have a 'baseURL' parameter. If specified, links in the document will be relative to this URL, and images in the document will be looked for relative to this URL (if the other options allow image loading).
-// Defaults to nil. If set to nil, paths will not be resolved.
-
-- (nullable instancetype)initWithContentsOfMarkdownFileAtURL:(NSURL *)markdownFile
-     options:(nullable NSAttributedStringMarkdownParsingOptions *)options
-     baseURL:(nullable NSURL *)baseURL
-     error:(NSError **)error
-     API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0))
-     NS_REFINED_FOR_SWIFT;
-
-- (nullable instancetype)initWithMarkdown:(NSData *)markdown
-     options:(nullable NSAttributedStringMarkdownParsingOptions *)options
-     baseURL:(nullable NSURL *)baseURL
-     error:(NSError **)error
-     API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0))
-     NS_REFINED_FOR_SWIFT;
-
-- (nullable instancetype)initWithMarkdownString:(NSString *)markdownString
-     options:(nullable NSAttributedStringMarkdownParsingOptions *)options
-     baseURL:(nullable NSURL *)baseURL
-     error:(NSError **)error
-     API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0))
-     NS_REFINED_FOR_SWIFT;
-
-@end
-
-
-// Formatting API:
-
-typedef NS_OPTIONS(NSUInteger, NSAttributedStringFormattingOptions) {
-    NSAttributedStringFormattingInsertArgumentAttributesWithoutMerging
-      API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) = 1 << 0,
-    NSAttributedStringFormattingApplyReplacementIndexAttribute
-      API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) = 1 << 1,
-} NS_REFINED_FOR_SWIFT;
-
-@interface NSAttributedString (NSAttributedStringFormatting)
-
-/// Formats the string using the specified locale (or the canonical one, if nil).
-- (instancetype)initWithFormat:(NSAttributedString *)format
-                       options:(NSAttributedStringFormattingOptions)options
-                        locale:(nullable NSLocale *)locale, ...
-    NS_REFINED_FOR_SWIFT
-    API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-/// Formats the string using the arguments list and the specified locale (or the canonical one, if nil).
-- (instancetype)initWithFormat:(NSAttributedString *)format
-                       options:(NSAttributedStringFormattingOptions)options
-                        locale:(nullable NSLocale *)locale
-                     arguments:(va_list)arguments
-    NS_REFINED_FOR_SWIFT
-    API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-/// Formats the string using the current locale and default options.
-+ (instancetype)localizedAttributedStringWithFormat:(NSAttributedString *)format, ...
-    NS_REFINED_FOR_SWIFT
-    API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-/// Formats the string using the current locale and the specified options.
-+ (instancetype)localizedAttributedStringWithFormat:(NSAttributedString *)format
-                                            options:(NSAttributedStringFormattingOptions)options, ...
-    NS_REFINED_FOR_SWIFT
-    API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-@end
-
-@interface NSMutableAttributedString (NSMutableAttributedStringFormatting)
-
-/// Formats the specified string and arguments with the current locale,
-/// then appends the result to the receiver.
-- (void)appendLocalizedFormat:(NSAttributedString *)format, ...
-    NS_REFINED_FOR_SWIFT
-    API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-@end
-
-FOUNDATION_EXPORT NSAttributedStringKey const NSReplacementIndexAttributeName
-    NS_SWIFT_NAME(replacementIndex)
-    API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-
-// -----
-
-@interface NSAttributedString (NSMorphology)
-
-/// If the string has portions tagged with NSInflectionRuleAttributeName
-/// that have no format specifiers, create a new string with those portions inflected
-/// by following the rule in the attribute.
-- (NSAttributedString *)attributedStringByInflectingString
-    API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-@end
-
-FOUNDATION_EXPORT NSAttributedStringKey const NSMorphologyAttributeName
-    NS_SWIFT_NAME(morphology)
-    API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-FOUNDATION_EXPORT NSAttributedStringKey const NSInflectionRuleAttributeName
-    NS_SWIFT_NAME(inflectionRule)
-    API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-FOUNDATION_EXPORT NSAttributedStringKey const NSInflectionAlternativeAttributeName
-    NS_SWIFT_NAME(inflectionAlternative)
-    API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-FOUNDATION_EXTERN
-const NSAttributedStringKey NSPresentationIntentAttributeName API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-typedef NS_ENUM(NSInteger, NSPresentationIntentKind) {
-    NSPresentationIntentKindParagraph,
-    NSPresentationIntentKindHeader,
-    NSPresentationIntentKindOrderedList,
-    NSPresentationIntentKindUnorderedList,
-    NSPresentationIntentKindListItem,
-    NSPresentationIntentKindCodeBlock,
-    NSPresentationIntentKindBlockQuote,
-    NSPresentationIntentKindThematicBreak,
-    NSPresentationIntentKindTable,
-    NSPresentationIntentKindTableHeaderRow,
-    NSPresentationIntentKindTableRow,
-    NSPresentationIntentKindTableCell,
-} API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) NS_REFINED_FOR_SWIFT;
-
-typedef NS_ENUM(NSInteger, NSPresentationIntentTableColumnAlignment) {
-    NSPresentationIntentTableColumnAlignmentLeft,
-    NSPresentationIntentTableColumnAlignmentCenter,
-    NSPresentationIntentTableColumnAlignmentRight,
-} API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) NS_REFINED_FOR_SWIFT;
-
-NS_REFINED_FOR_SWIFT
-API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0))
-@interface NSPresentationIntent: NSObject <NSCopying, NSSecureCoding>
-
-@property (readonly) NSPresentationIntentKind intentKind;
-
-- (instancetype)init NS_UNAVAILABLE;
-
-@property (readonly, nullable, strong) NSPresentationIntent *parentIntent;
-
-+ (NSPresentationIntent *)paragraphIntentWithIdentity:(NSInteger)identity nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)headerIntentWithIdentity:(NSInteger)identity level:(NSInteger)level nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)codeBlockIntentWithIdentity:(NSInteger)identity languageHint:(nullable NSString *)languageHint nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)thematicBreakIntentWithIdentity:(NSInteger)identity nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)orderedListIntentWithIdentity:(NSInteger)identity nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)unorderedListIntentWithIdentity:(NSInteger)identity nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)listItemIntentWithIdentity:(NSInteger)identity ordinal:(NSInteger)ordinal nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)blockQuoteIntentWithIdentity:(NSInteger)identity nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)tableIntentWithIdentity:(NSInteger)identity columnCount:(NSInteger)columnCount alignments:(NSArray<NSNumber *> *)alignments nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)tableHeaderRowIntentWithIdentity:(NSInteger)identity nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)tableRowIntentWithIdentity:(NSInteger)identity row:(NSInteger)row nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-+ (NSPresentationIntent *)tableCellIntentWithIdentity:(NSInteger)identity column:(NSInteger)column nestedInsideIntent:(nullable NSPresentationIntent *)parent;
-
-/// An integer value which uniquely identifies this intent in the document. Identity disambiguates attributes which apply to contiguous text -- for example, two headers in a row with the same level. It can also be used to track the location in an attributed string of a particular part of a document, even after mutation.
-@property (readonly) NSInteger identity;
-
-/// If the intent is not a list, this value is 0.
-@property (readonly) NSInteger ordinal;
-
-/// If the intent is not a table, this value is `nil`.
-@property (nullable, readonly) NSArray<NSNumber *> *columnAlignments;
-
-/// If the intent is not a table, this value is 0.
-@property (readonly) NSInteger columnCount;
-
-/// If the intent is not a header, this value is 0.
-@property (readonly) NSInteger headerLevel;
-
-/// If the intent is not a code block, this value is `nil`.
-@property (readonly, nullable, copy) NSString *languageHint;
-
-/// The column to which this cell belongs (0-based). If the intent is not a cell, this value is 0.
-@property (readonly) NSInteger column;
-
-/// The row to which this cell belongs (0-based). If the intent is not a row, this value is 0. Header rows are always row 0. If the table has more rows, those start at row 1.
-@property (readonly) NSInteger row;
-
-/// The indentation level of this intent. Each nested list increases the indentation level by one; all elements within the same list (and not then nested into a child list intent) have the same indentation level.
-/// Text outside list intents has an indentation level of 0.
-@property (readonly) NSInteger indentationLevel;
-
-/// Returns `YES` if this intent is equivalent to the other presentation intent. Equivalence is the same as equality except that identity is not taken into account.
-- (BOOL)isEquivalentToPresentationIntent:(NSPresentationIntent *)other;
-
-@end
-
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBackgroundActivityScheduler.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBackgroundActivityScheduler.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBackgroundActivityScheduler.h	2021-08-07 05:20:52.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBackgroundActivityScheduler.h	2021-08-03 21:49:45.000000000 -0400
@@ -17,7 +17,7 @@
     NSBackgroundActivityResultDeferred = 2,
 } API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
-typedef void (^NSBackgroundActivityCompletionHandler)(NSBackgroundActivityResult result) API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
+typedef void (^NSBackgroundActivityCompletionHandler)(NSBackgroundActivityResult result);
 
 /*
  This class provides a Cocoa-level interface to the XPC Activity API (see xpc/activity.h).
@@ -53,12 +53,12 @@
  */
 @property BOOL repeats;
 
-/* If this activity is repeating, then this property describes the average interval of seconds between invocations of this activity.
+/* If this activity is repeating, then this property describes the average interval of time between invocations of this activity.
    If the activity is not repeating, then this property is the suggested interval of time between scheduling the activity and the invocation of the activity.
 */
 @property NSTimeInterval interval;
 
-/* Specifies the number of seconds before or after the nominal fire date when the activity should be invoked. The nominal fire date is calculated by using the interval combined with the previous fire date or the time when the activity is started. These two properties create a window in time during which the activity may be scheduled.
+/* Specifies the amount of time before or after the nominal fire date when the activity should be invoked. The nominal fire date is calculated by using the interval combined with the previous fire date or the time when the activity is started. These two properties create a window in time during which the activity may be scheduled.
  
    The system will more aggresively schedule the activity as it nears the end of the grace period after the nominal fire date.
  
@@ -74,7 +74,7 @@
  
    When invoking the completionHandler, the system will set the schedule the next invocation. If you want to adjust the properties of your scheduler (e.g., the interval or tolerance), do this before invoking the completion block.
  */
-- (void)scheduleWithBlock:(void (^)(NSBackgroundActivityCompletionHandler completionHandler))block NS_SWIFT_DISABLE_ASYNC;
+- (void)scheduleWithBlock:(void (^)(NSBackgroundActivityCompletionHandler completionHandler))block;
 
 /* Stop scheduling the activity. Any currently executing block will still complete.
  */
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBundle.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBundle.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBundle.h	2021-08-06 23:44:45.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSBundle.h	2021-08-03 21:49:50.000000000 -0400
@@ -86,9 +86,8 @@
 - (NSArray<NSString *> *)pathsForResourcesOfType:(nullable NSString *)ext inDirectory:(nullable NSString *)subpath;
 - (NSArray<NSString *> *)pathsForResourcesOfType:(nullable NSString *)ext inDirectory:(nullable NSString *)subpath forLocalization:(nullable NSString *)localizationName;
 
-/* Methods for retrieving localized strings. */
+/* Method for retrieving localized strings. */
 - (NSString *)localizedStringForKey:(NSString *)key value:(nullable NSString *)value table:(nullable NSString *)tableName NS_FORMAT_ARGUMENT(1);
-- (NSAttributedString *)localizedAttributedStringForKey:(NSString *)key value:(nullable NSString *)value table:(nullable NSString *)tableName NS_REFINED_FOR_SWIFT API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
 
 /* Methods for obtaining various information about a bundle. */
 @property (nullable, readonly, copy) NSString *bundleIdentifier;
@@ -129,15 +128,6 @@
 #define NSLocalizedStringWithDefaultValue(key, tbl, bundle, val, comment) \
 	    [bundle localizedStringForKey:(key) value:(val) table:(tbl)]
 
-#define NSLocalizedAttributedString(key, comment) \
-	    [NSBundle.mainBundle localizedAttributedStringForKey:(key) value:@"" table:nil]
-#define NSLocalizedAttributedStringFromTable(key, tbl, comment) \
-	    [NSBundle.mainBundle localizedAttributedStringForKey:(key) value:@"" table:(tbl)]
-#define NSLocalizedAttributedStringFromTableInBundle(key, tbl, bundle, comment) \
-	    [bundle localizedAttributedStringForKey:(key) value:@"" table:(tbl)]
-#define NSLocalizedAttributedStringWithDefaultValue(key, tbl, bundle, val, comment) \
-	    [bundle localizedAttributedStringForKey:(key) value:(val) table:(tbl)]
-
 @interface NSString (NSBundleExtensionMethods)
 
 /* For strings with length variations, such as from a stringsdict file, this method returns the variant at the given width. If there is no variant at the given width, the one for the next smaller width is returned. And if there are none smaller, the smallest available is returned. For strings without variations, this method returns self. The unit that width is expressed in is decided by the application or framework. But it is intended to be some measurement indicative of the context a string would fit best to avoid truncation and wasted space.
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCalendar.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCalendar.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCalendar.h	2021-08-06 23:44:40.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSCalendar.h	2021-08-03 21:49:43.000000000 -0400
@@ -24,7 +24,7 @@
 #endif
 #endif
 
-typedef NSString * NSCalendarIdentifier NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSCalendarIdentifier NS_EXTENSIBLE_STRING_ENUM;
 
 FOUNDATION_EXPORT NSCalendarIdentifier const NSCalendarIdentifierGregorian  API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0)); // the common calendar in Europe, the Western Hemisphere, and elsewhere
 FOUNDATION_EXPORT NSCalendarIdentifier const NSCalendarIdentifierBuddhist            API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDistributedNotificationCenter.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDistributedNotificationCenter.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDistributedNotificationCenter.h	2021-08-05 00:16:22.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSDistributedNotificationCenter.h	2021-03-16 04:44:11.000000000 -0400
@@ -8,7 +8,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * NSDistributedNotificationCenterType NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSDistributedNotificationCenterType NS_EXTENSIBLE_STRING_ENUM;
 
 FOUNDATION_EXPORT NSDistributedNotificationCenterType const NSLocalNotificationCenterType;
 // Distributes notifications to all tasks on the sender's machine.
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionContext.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionContext.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionContext.h	2021-08-07 05:20:56.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSExtensionContext.h	2021-08-03 21:49:51.000000000 -0400
@@ -16,12 +16,12 @@
 @property(readonly, copy, NS_NONATOMIC_IOSONLY) NSArray *inputItems;
 
 // Signals the host to complete the app extension request with the supplied result items. The completion handler optionally contains any work which the extension may need to perform after the request has been completed, as a background-priority task. The `expired` parameter will be YES if the system decides to prematurely terminate a previous non-expiration invocation of the completionHandler. Note: calling this method will eventually dismiss the associated view controller.
-- (void)completeRequestReturningItems:(nullable NSArray *)items completionHandler:(void(^ _Nullable)(BOOL expired))completionHandler NS_SWIFT_DISABLE_ASYNC;
+- (void)completeRequestReturningItems:(nullable NSArray *)items completionHandler:(void(^ _Nullable)(BOOL expired))completionHandler;
 
 // Signals the host to cancel the app extension request, with the supplied error, which should be non-nil. The userInfo of the NSError will contain a key NSExtensionItemsAndErrorsKey which will have as its value a dictionary of NSExtensionItems and associated NSError instances.
 - (void)cancelRequestWithError:(NSError *)error;
 
-// Asks the host to open a URL on the extension's behalf
+// Asks the host to open an URL on the extension's behalf
 - (void)openURL:(NSURL *)URL completionHandler:(void (^ _Nullable)(BOOL success))completionHandler;
 
 @end
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileManager.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileManager.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileManager.h	2021-08-07 08:53:57.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSFileManager.h	2021-08-03 21:49:47.000000000 -0400
@@ -15,11 +15,11 @@
 @class NSArray<ObjectType>, NSData, NSDate, NSDirectoryEnumerator<ObjectType>, NSError, NSNumber, NSFileProviderService, NSXPCConnection, NSLock;
 @protocol NSFileManagerDelegate;
 
-typedef NSString * NSFileAttributeKey NS_TYPED_EXTENSIBLE_ENUM;
-typedef NSString * NSFileAttributeType NS_TYPED_ENUM;
-typedef NSString * NSFileProtectionType NS_TYPED_ENUM;
+typedef NSString * NSFileAttributeKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSFileAttributeType NS_STRING_ENUM;
+typedef NSString * NSFileProtectionType NS_STRING_ENUM;
 
-typedef NSString * NSFileProviderServiceName NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSFileProviderServiceName NS_EXTENSIBLE_STRING_ENUM;
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHTTPCookie.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHTTPCookie.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHTTPCookie.h	2021-08-09 03:24:53.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHTTPCookie.h	2021-08-03 21:49:43.000000000 -0400
@@ -14,7 +14,7 @@
 @class NSString;
 @class NSURL;
 
-typedef NSString * NSHTTPCookiePropertyKey NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSHTTPCookiePropertyKey NS_EXTENSIBLE_STRING_ENUM;
 typedef NSString * NSHTTPCookieStringPolicy NS_TYPED_ENUM;
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHost.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHost.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHost.h	2021-08-07 05:20:58.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSHost.h	2021-08-03 21:49:53.000000000 -0400
@@ -6,18 +6,9 @@
 
 @class NSString, NSArray<ObjectType>, NSMutableArray;
 
-/**
- * DEPRECATION NOTICE
- *
- * If you’re using `NSHost` to resolve DNS names so that you can connect to a
- * service, switch to a connect-by-name API, for example, `nw_connection`.
- *
- * If you have other DNS resolution needs, switch to <dns_sd.h>.
- */
-
 NS_ASSUME_NONNULL_BEGIN
 
-API_DEPRECATED("Use Network framework instead, see deprecation notice in <Foundation/NSHost.h>", macos(10.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(ios, watchos, tvos)
+API_AVAILABLE(macos(10.0)) API_UNAVAILABLE(ios, watchos, tvos)
 @interface NSHost : NSObject {
 @private
     NSArray 	*names;
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSInflectionRule.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSInflectionRule.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSInflectionRule.h	2021-08-07 05:20:55.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSInflectionRule.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,44 +0,0 @@
-/*    NSMorphology.h
-      Copyright (c) 2021, Apple Inc. All rights reserved.
- */
-
-#import <Foundation/NSObject.h>
-
-@class NSMorphology;
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0))
-NS_REFINED_FOR_SWIFT
-@interface NSInflectionRule: NSObject <NSCopying, NSSecureCoding>
-
-- (id)init NS_UNAVAILABLE; // This class is abstract. Use +automaticRule, or instantiate a subclass instead.
-
-@property (class, readonly) NSInflectionRule *automaticRule;
-
-@end
-
-API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0))
-NS_REFINED_FOR_SWIFT
-@interface NSInflectionRuleExplicit: NSInflectionRule
-
-- (instancetype)initWithMorphology:(NSMorphology *)morphology NS_DESIGNATED_INITIALIZER;
-@property (readonly, copy) NSMorphology *morphology;
-
-@end
-
-// -----
-
-@interface NSInflectionRule (NSInflectionAvailability)
-
-// Whether inflection will work in the specified language code.
-+ (BOOL)canInflectLanguage:(NSString *)language
- API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-// Whether inflection will work in the language of the main bundle's first preferred localization.
-@property (class, readonly) BOOL canInflectPreferredLocalization
- API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
- 
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSJSONSerialization.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSJSONSerialization.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSJSONSerialization.h	2021-08-07 05:20:52.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSJSONSerialization.h	2021-08-03 21:49:45.000000000 -0400
@@ -13,10 +13,6 @@
     NSJSONReadingMutableContainers = (1UL << 0),
     NSJSONReadingMutableLeaves = (1UL << 1),
     NSJSONReadingFragmentsAllowed = (1UL << 2),
-
-    NSJSONReadingJSON5Allowed API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) = (1UL << 3),
-    NSJSONReadingTopLevelDictionaryAssumed API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0)) = (1UL << 4),
-
     NSJSONReadingAllowFragments API_DEPRECATED_WITH_REPLACEMENT("NSJSONReadingFragmentsAllowed", macos(10.7, API_TO_BE_DEPRECATED), ios(5.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED)) = NSJSONReadingFragmentsAllowed,
 } API_AVAILABLE(macos(10.7), ios(5.0), watchos(2.0), tvos(9.0));
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueCoding.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueCoding.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueCoding.h	2021-08-07 08:53:59.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueCoding.h	2021-08-03 21:49:50.000000000 -0400
@@ -21,7 +21,7 @@
 */
 FOUNDATION_EXPORT NSExceptionName const NSUndefinedKeyException;
 
-typedef NSString * NSKeyValueOperator NS_TYPED_ENUM;
+typedef NSString * NSKeyValueOperator NS_STRING_ENUM;
 
 /* Strings for the names of array operators supported by key-value coding. Only these string declarations are new in Mac OS 10.4. The actual support for array operators appeared in Mac OS 10.3. The values of these do not include "@" prefixes.
 */
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueObserving.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueObserving.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueObserving.h	2021-08-07 05:20:55.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSKeyValueObserving.h	2021-08-03 21:49:49.000000000 -0400
@@ -52,7 +52,7 @@
     NSKeyValueSetSetMutation = 4
 };
 
-typedef NSString * NSKeyValueChangeKey NS_TYPED_ENUM;
+typedef NSString * NSKeyValueChangeKey NS_STRING_ENUM;
 /* Keys for entries in change dictionaries. See the comments for -observeValueForKeyPath:ofObject:change:context: for more information.
 */
 FOUNDATION_EXPORT NSKeyValueChangeKey const NSKeyValueChangeKindKey;
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLinguisticTagger.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLinguisticTagger.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLinguisticTagger.h	2021-08-07 05:20:54.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLinguisticTagger.h	2021-08-03 21:49:48.000000000 -0400
@@ -13,7 +13,7 @@
 */
 
 /* Tag schemes */
-typedef NSString *NSLinguisticTagScheme NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString *NSLinguisticTagScheme NS_EXTENSIBLE_STRING_ENUM;
 
 FOUNDATION_EXPORT NSLinguisticTagScheme const NSLinguisticTagSchemeTokenType API_DEPRECATED("All NSLinguisticTagger API should be replaced with NaturalLanguage.framework API", macos(10.7, API_TO_BE_DEPRECATED), ios(5.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));              /* This tag scheme classifies tokens according to their broad general type:  word, punctuation, whitespace, etc. */
 FOUNDATION_EXPORT NSLinguisticTagScheme const NSLinguisticTagSchemeLexicalClass API_DEPRECATED("All NSLinguisticTagger API should be replaced with NaturalLanguage.framework API", macos(10.7, API_TO_BE_DEPRECATED), ios(5.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));              /* This tag scheme classifies tokens according to class:  part of speech for words, type of punctuation or whitespace, etc. */
@@ -23,7 +23,7 @@
 FOUNDATION_EXPORT NSLinguisticTagScheme const NSLinguisticTagSchemeLanguage API_DEPRECATED("All NSLinguisticTagger API should be replaced with NaturalLanguage.framework API", macos(10.7, API_TO_BE_DEPRECATED), ios(5.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));              /* This tag scheme tags tokens according to their most likely language (if known). */
 FOUNDATION_EXPORT NSLinguisticTagScheme const NSLinguisticTagSchemeScript API_DEPRECATED("All NSLinguisticTagger API should be replaced with NaturalLanguage.framework API", macos(10.7, API_TO_BE_DEPRECATED), ios(5.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));              /* This tag scheme tags tokens according to their script. */
 
-typedef NSString *NSLinguisticTag NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString *NSLinguisticTag NS_EXTENSIBLE_STRING_ENUM;
 
 /* Tags for NSLinguisticTagSchemeTokenType */
 FOUNDATION_EXPORT NSLinguisticTag const NSLinguisticTagWord API_DEPRECATED("All NSLinguisticTagger API should be replaced with NaturalLanguage.framework API", macos(10.7, API_TO_BE_DEPRECATED), ios(5.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));                                     /* Tokens considered to be words or word-like linguistic items. */
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLocale.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLocale.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLocale.h	2021-08-06 23:44:45.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSLocale.h	2021-08-03 21:49:51.000000000 -0400
@@ -8,7 +8,7 @@
 
 @class NSCalendar;
 
-typedef NSString * NSLocaleKey NS_TYPED_ENUM;
+typedef NSString * NSLocaleKey NS_STRING_ENUM;
 
 @class NSArray<ObjectType>, NSDictionary<KeyType, ObjectType>, NSString;
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMorphology.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMorphology.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMorphology.h	2021-08-07 05:20:57.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSMorphology.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,100 +0,0 @@
-/*    NSMorphology.h
-      Copyright (c) 2021, Apple Inc. All rights reserved.
- */
-
-#import <Foundation/NSObject.h>
-#import <Foundation/NSString.h>
-#import <Foundation/NSArray.h>
-#import <Foundation/NSError.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-typedef NS_ENUM(NSInteger, NSGrammaticalGender) {
-    NSGrammaticalGenderNotSet = 0,
-    NSGrammaticalGenderFeminine,
-    NSGrammaticalGenderMasculine,
-    NSGrammaticalGenderNeuter,
-} API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-typedef NS_ENUM(NSInteger, NSGrammaticalPartOfSpeech) {
-    NSGrammaticalPartOfSpeechNotSet = 0,
-    NSGrammaticalPartOfSpeechDeterminer,
-    NSGrammaticalPartOfSpeechPronoun,
-    NSGrammaticalPartOfSpeechLetter,
-    NSGrammaticalPartOfSpeechAdverb,
-    NSGrammaticalPartOfSpeechParticle,
-    NSGrammaticalPartOfSpeechAdjective,
-    NSGrammaticalPartOfSpeechAdposition,
-    NSGrammaticalPartOfSpeechVerb,
-    NSGrammaticalPartOfSpeechNoun,
-    NSGrammaticalPartOfSpeechConjunction,
-    NSGrammaticalPartOfSpeechNumeral,
-    NSGrammaticalPartOfSpeechInterjection,
-    NSGrammaticalPartOfSpeechPreposition,
-    NSGrammaticalPartOfSpeechAbbreviation,
-} API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-typedef NS_ENUM(NSInteger, NSGrammaticalNumber) {
-    NSGrammaticalNumberNotSet = 0,
-    NSGrammaticalNumberSingular,
-    NSGrammaticalNumberZero,
-    NSGrammaticalNumberPlural,
-    NSGrammaticalNumberPluralTwo,
-    NSGrammaticalNumberPluralFew,
-    NSGrammaticalNumberPluralMany,
-} API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-
-API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0))
-NS_REFINED_FOR_SWIFT
-@interface NSMorphology: NSObject <NSCopying, NSSecureCoding>
-
-@property (nonatomic) NSGrammaticalGender grammaticalGender;
-@property (nonatomic) NSGrammaticalPartOfSpeech partOfSpeech;
-@property (nonatomic) NSGrammaticalNumber number;
-
-@end
-
-
-// Per-language attribute support:
-
-@class NSMorphologyCustomPronoun;
-
-API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0))
-@interface NSMorphology (NSCustomPronouns)
-
-- (nullable NSMorphologyCustomPronoun *)customPronounForLanguage:(NSString *)language;
-- (BOOL)setCustomPronoun:(nullable NSMorphologyCustomPronoun *)features forLanguage:(NSString *)language error:(NSError **)error;
-
-@end
-
-API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0))
-NS_REFINED_FOR_SWIFT
-@interface NSMorphologyCustomPronoun: NSObject <NSCopying, NSSecureCoding>
-
-+ (BOOL)isSupportedForLanguage:(NSString *)language;
-+ (NSArray<NSString *> *)requiredKeysForLanguage:(NSString *)language;
-
-@property(nullable, copy, nonatomic) NSString *subjectForm;
-@property(nullable, copy, nonatomic) NSString *objectForm;
-@property(nullable, copy, nonatomic) NSString *possessiveForm;
-@property(nullable, copy, nonatomic) NSString *possessiveAdjectiveForm;
-@property(nullable, copy, nonatomic) NSString *reflexiveForm;
-
-@end
-
-
-// User settings access:
-
-@interface NSMorphology (NSMorphologyUserSettings)
-
-// Equivalent to the above.
-@property (readonly, getter=isUnspecified) BOOL unspecified
- API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-@property (class, readonly) NSMorphology *userMorphology
- API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNetServices.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNetServices.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNetServices.h	2021-08-06 23:46:36.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNetServices.h	2021-08-03 21:49:49.000000000 -0400
@@ -84,7 +84,7 @@
 
 #pragma mark -
 
-API_DEPRECATED("Use nw_connection_t or nw_listener_t in Network framework instead", macos(10.2, API_TO_BE_DEPRECATED), ios(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(macos(10.2), ios(2.0), tvos(9.0)) API_UNAVAILABLE(watchos)
 @interface NSNetService : NSObject {
 @private
     id _netService;
@@ -197,7 +197,7 @@
 
 #pragma mark -
 
-API_DEPRECATED("Use nw_browser_t in Network framework instead", macos(10.2, API_TO_BE_DEPRECATED), ios(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(macos(10.2), ios(2.0), tvos(9.0)) API_UNAVAILABLE(watchos)
 @interface NSNetServiceBrowser : NSObject {
 @private
     id _netServiceBrowser;
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNotification.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNotification.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNotification.h	2021-08-07 05:20:52.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSNotification.h	2021-08-03 21:49:44.000000000 -0400
@@ -4,7 +4,7 @@
 
 #import <Foundation/NSObject.h>
 
-typedef NSString *NSNotificationName NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString *NSNotificationName NS_EXTENSIBLE_STRING_ENUM;
 
 @class NSString, NSDictionary, NSOperationQueue;
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h	2021-08-06 23:44:43.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSObjCRuntime.h	2021-08-03 21:49:48.000000000 -0400
@@ -231,42 +231,6 @@
 #define instancetype id
 #endif
 
-#if __has_attribute(swift_async)
-#  define NS_SWIFT_DISABLE_ASYNC __attribute__((swift_async(none)))
-#  define NS_SWIFT_ASYNC(COMPLETION_BLOCK_INDEX) __attribute__((swift_async(not_swift_private, COMPLETION_BLOCK_INDEX)))
-#  define NS_REFINED_FOR_SWIFT_ASYNC(COMPLETION_BLOCK_INDEX) __attribute__((swift_async(swift_private, COMPLETION_BLOCK_INDEX)))
-#else
-#  define NS_SWIFT_DISABLE_ASYNC
-#  define NS_SWIFT_ASYNC(COMPLETION_BLOCK_INDEX)
-#  define NS_REFINED_FOR_SWIFT_ASYNC(COMPLETION_BLOCK_INDEX)
-#endif
-#if __has_attribute(swift_async_name)
-#  define NS_SWIFT_ASYNC_NAME(NAME) __attribute__((swift_async_name(#NAME)))
-#else
-#  define NS_SWIFT_ASYNC_NAME(NAME)
-#endif
-
-#if __has_attribute(swift_attr)
-#  define NS_SWIFT_MAIN_ACTOR __attribute__((swift_attr("@MainActor")))
-#  define NS_SWIFT_NONISOLATED __attribute__((swift_attr("nonisolated")))
-#else
-#  define NS_SWIFT_MAIN_ACTOR
-#  define NS_SWIFT_NONISOLATED
-#endif
-
-#define NS_SWIFT_UI_ACTOR NS_SWIFT_MAIN_ACTOR
-#define NS_SWIFT_ACTOR_INDEPENDENT NS_SWIFT_NONISOLATED
-
-#if __has_attribute(swift_async_error)
-#  define NS_SWIFT_ASYNC_NOTHROW __attribute__((swift_async_error(none)))
-#  define NS_SWIFT_ASYNC_THROWS_ON_TRUE(TRUE_PARAMETER_INDEX) __attribute__((swift_async_error(nonzero_argument, TRUE_PARAMETER_INDEX)))
-#  define NS_SWIFT_ASYNC_THROWS_ON_FALSE(FALSE_PARAMETER_INDEX)  __attribute__((swift_async_error(zero_argument, FALSE_PARAMETER_INDEX)))
-#else
-#  define NS_SWIFT_ASYNC_NOTHROW
-#  define NS_SWIFT_ASYNC_THROWS_ON_TRUE(TRUE_PARAMETER_INDEX)
-#  define NS_SWIFT_ASYNC_THROWS_ON_FALSE(FALSE_PARAMETER_INDEX)
-#endif
-
 #if !defined(NS_UNAVAILABLE)
 #define NS_UNAVAILABLE UNAVAILABLE_ATTRIBUTE
 #endif
@@ -324,9 +288,7 @@
 #define _NS_TYPED_ENUM _CF_TYPED_ENUM
 #define _NS_TYPED_EXTENSIBLE_ENUM _CF_TYPED_EXTENSIBLE_ENUM
 
-// Note: NS_TYPED_ENUM is preferred to NS_STRING_ENUM
 #define NS_STRING_ENUM _NS_TYPED_ENUM
-// Note: NS_TYPED_EXTENSIBLE_ENUM is preferred to NS_EXTENSIBLE_STRING_ENUM
 #define NS_EXTENSIBLE_STRING_ENUM _NS_TYPED_EXTENSIBLE_ENUM
 
 #define NS_TYPED_ENUM _NS_TYPED_ENUM
@@ -529,8 +491,8 @@
 
 @class NSString, Protocol;
 
-typedef NSString * NSExceptionName NS_TYPED_EXTENSIBLE_ENUM;
-typedef NSString * NSRunLoopMode NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSExceptionName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSRunLoopMode NS_EXTENSIBLE_STRING_ENUM;
 
 FOUNDATION_EXPORT NSString *NSStringFromSelector(SEL aSelector);
 FOUNDATION_EXPORT SEL NSSelectorFromString(NSString *aSelectorName);
@@ -563,7 +525,9 @@
     NSOrderedDescending
 };
 
+#if NS_BLOCKS_AVAILABLE
 typedef NSComparisonResult (^NSComparator)(id obj1, id obj2);
+#endif
 
 typedef NS_OPTIONS(NSUInteger, NSEnumerationOptions) {
     NSEnumerationConcurrent = (1UL << 0),
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOperation.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOperation.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOperation.h	2021-08-06 23:46:34.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOperation.h	2021-08-03 21:49:45.000000000 -0400
@@ -147,7 +147,7 @@
 
 - (void)addOperation:(NSOperation *)op;
 - (void)addOperations:(NSArray<NSOperation *> *)ops waitUntilFinished:(BOOL)wait API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
-- (void)addOperationWithBlock:(void (^)(void))block API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0)) NS_SWIFT_DISABLE_ASYNC;
+- (void)addOperationWithBlock:(void (^)(void))block API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
 
 /// @method addBarrierBlock:
 /// @param barrier      A block to execute
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrderedSet.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrderedSet.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrderedSet.h	2021-08-06 23:46:37.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSOrderedSet.h	2021-08-03 21:49:50.000000000 -0400
@@ -168,9 +168,11 @@
 - (void)minusSet:(NSSet<ObjectType> *)other;
 - (void)unionSet:(NSSet<ObjectType> *)other;
 
+#if NS_BLOCKS_AVAILABLE
 - (void)sortUsingComparator:(NSComparator NS_NOESCAPE)cmptr;
 - (void)sortWithOptions:(NSSortOptions)opts usingComparator:(NSComparator NS_NOESCAPE)cmptr;
 - (void)sortRange:(NSRange)range options:(NSSortOptions)opts usingComparator:(NSComparator NS_NOESCAPE)cmptr;
+#endif
 
 @end
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPersonNameComponentsFormatter.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPersonNameComponentsFormatter.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPersonNameComponentsFormatter.h	2021-08-07 08:53:56.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSPersonNameComponentsFormatter.h	2021-08-03 21:49:46.000000000 -0400
@@ -47,11 +47,6 @@
  */
 @property (getter=isPhonetic) BOOL phonetic;
 
-
-/* Specifies the locale to format names. Defaults to autoupdatingCurrentLocale. Also resets to autoupdatingCurrentLocale on assignment of nil.
- */
-@property (null_resettable, copy) NSLocale *locale API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
 /* Shortcut for converting an NSPersonNameComponents object into a string without explicitly creating an instance.
     Create an instance for greater customizability.
  */
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProcessInfo.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProcessInfo.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProcessInfo.h	2021-08-07 08:50:52.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProcessInfo.h	2021-08-03 21:49:53.000000000 -0400
@@ -209,7 +209,7 @@
 @interface NSProcessInfo (NSProcessInfoPowerState)
 
 // Retrieve the current setting of the system for the low power mode setting. On systems where the low power mode is unknown or unsupported, the value returned from the lowPowerModeEnabled property is always NO
-@property (readonly, getter=isLowPowerModeEnabled) BOOL lowPowerModeEnabled API_AVAILABLE(macos(12.0), ios(9.0), watchos(2.0), tvos(9.0));
+@property (readonly, getter=isLowPowerModeEnabled) BOOL lowPowerModeEnabled API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
 @end
 
@@ -229,7 +229,7 @@
  
  This notification is posted on the global dispatch queue. Register for it using the default notification center. The object associated with the notification is NSProcessInfo.processInfo.
  */
-FOUNDATION_EXTERN NSNotificationName const NSProcessInfoPowerStateDidChangeNotification API_AVAILABLE(macos(12.0), ios(9.0), watchos(2.0), tvos(9.0));
+FOUNDATION_EXTERN NSNotificationName const NSProcessInfoPowerStateDidChangeNotification API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
 @interface NSProcessInfo (NSProcessInfoPlatform)
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProgress.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProgress.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProgress.h	2021-08-07 08:50:48.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSProgress.h	2021-08-03 21:49:47.000000000 -0400
@@ -9,9 +9,9 @@
 
 @class NSDictionary, NSMutableDictionary, NSMutableSet, NSURL, NSUUID, NSXPCConnection, NSLock;
 
-typedef NSString * NSProgressKind NS_TYPED_EXTENSIBLE_ENUM;
-typedef NSString * NSProgressUserInfoKey NS_TYPED_EXTENSIBLE_ENUM;
-typedef NSString * NSProgressFileOperationKind NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSProgressKind NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSProgressUserInfoKey NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSProgressFileOperationKind NS_EXTENSIBLE_STRING_ENUM;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -275,8 +275,6 @@
 FOUNDATION_EXPORT NSProgressFileOperationKind const NSProgressFileOperationKindReceiving API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 FOUNDATION_EXPORT NSProgressFileOperationKind const NSProgressFileOperationKindCopying API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 FOUNDATION_EXPORT NSProgressFileOperationKind const NSProgressFileOperationKindUploading API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0));
-FOUNDATION_EXPORT NSProgressFileOperationKind const NSProgressFileOperationKindDuplicating API_AVAILABLE(macosx(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
 
 /* A user info dictionary key. The value must be an NSURL identifying the item on which progress is being made. This is required for any NSProgress that is published using -publish to be reported to subscribers registered with +addSubscriberForFileURL:withPublishingHandler:.
 */
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRunLoop.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRunLoop.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRunLoop.h	2021-08-07 05:20:51.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSRunLoop.h	2021-08-03 21:49:43.000000000 -0400
@@ -13,7 +13,15 @@
 FOUNDATION_EXPORT NSRunLoopMode const NSDefaultRunLoopMode;
 FOUNDATION_EXPORT NSRunLoopMode const NSRunLoopCommonModes API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
-@interface NSRunLoop : NSObject
+@interface NSRunLoop : NSObject {
+@private
+    id          _rl;
+    id          _dperf;
+    id          _perft;
+    id          _info;
+    id		_ports;
+    void	*_reserved[6];
+}
 
 @property (class, readonly, strong) NSRunLoop *currentRunLoop;
 @property (class, readonly, strong) NSRunLoop *mainRunLoop API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSStream.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSStream.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSStream.h	2021-08-07 08:50:49.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSStream.h	2021-08-03 21:49:49.000000000 -0400
@@ -8,7 +8,7 @@
 @class NSData, NSDictionary, NSError, NSHost, NSInputStream, NSOutputStream, NSRunLoop, NSString, NSURL;
 @protocol NSStreamDelegate;
 
-typedef NSString * NSStreamPropertyKey NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSStreamPropertyKey NS_EXTENSIBLE_STRING_ENUM;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -86,10 +86,10 @@
 
 @interface NSStream (NSSocketStreamCreationExtensions)
 
-+ (void)getStreamsToHostWithName:(NSString *)hostname port:(NSInteger)port inputStream:(NSInputStream * _Nullable * _Nullable)inputStream outputStream:(NSOutputStream * _Nullable * _Nullable)outputStream API_DEPRECATED("Use nw_connection_t in Network framework instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos);
++ (void)getStreamsToHostWithName:(NSString *)hostname port:(NSInteger)port inputStream:(NSInputStream * _Nullable * _Nullable)inputStream outputStream:(NSOutputStream * _Nullable * _Nullable)outputStream API_AVAILABLE(macos(10.10), ios(8.0), tvos(9.0)) API_UNAVAILABLE(watchos);
 
 #if TARGET_OS_OSX
-+ (void)getStreamsToHost:(NSHost *)host port:(NSInteger)port inputStream:(NSInputStream * _Nullable * _Nullable)inputStream outputStream:(NSOutputStream * _Nullable * _Nullable)outputStream API_DEPRECATED("Use nw_connection_t in Network framework instead", macos(10.3,10.10)) API_UNAVAILABLE(ios, watchos, tvos);
++ (void)getStreamsToHost:(NSHost *)host port:(NSInteger)port inputStream:(NSInputStream * _Nullable * _Nullable)inputStream outputStream:(NSOutputStream * _Nullable * _Nullable)outputStream API_DEPRECATED("Please use getStreamsToHostWithName:port:inputStream:outputStream: instead", macos(10.3,10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 @end
@@ -126,7 +126,7 @@
 // String constants for the setting of the socket security level.
 FOUNDATION_EXPORT NSStreamPropertyKey const NSStreamSocketSecurityLevelKey		API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));	// use this as the key for setting one of the following values for the security level of the target stream.
 
-typedef NSString * NSStreamSocketSecurityLevel NS_TYPED_ENUM;
+typedef NSString * NSStreamSocketSecurityLevel NS_STRING_ENUM;
 
 FOUNDATION_EXPORT NSStreamSocketSecurityLevel const NSStreamSocketSecurityLevelNone		API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
 FOUNDATION_EXPORT NSStreamSocketSecurityLevel const NSStreamSocketSecurityLevelSSLv2		API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
@@ -136,7 +136,7 @@
 
 FOUNDATION_EXPORT NSStreamPropertyKey const NSStreamSOCKSProxyConfigurationKey		API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));	// Value is an NSDictionary containing the key/value pairs below. The dictionary returned from SystemConfiguration for SOCKS proxies will work without alteration.
 
-typedef NSString * NSStreamSOCKSProxyConfiguration NS_TYPED_ENUM;
+typedef NSString * NSStreamSOCKSProxyConfiguration NS_STRING_ENUM;
 
 FOUNDATION_EXPORT NSStreamSOCKSProxyConfiguration const NSStreamSOCKSProxyHostKey			API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
     // Value is an NSString
@@ -149,7 +149,7 @@
 FOUNDATION_EXPORT NSStreamSOCKSProxyConfiguration const NSStreamSOCKSProxyPasswordKey		API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
     // Value is an NSString
 
-typedef NSString * NSStreamSOCKSProxyVersion NS_TYPED_ENUM;
+typedef NSString * NSStreamSOCKSProxyVersion NS_STRING_ENUM;
 
 FOUNDATION_EXPORT NSStreamSOCKSProxyVersion const NSStreamSOCKSProxyVersion4			API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
     // Value for NSStreamSOCKProxyVersionKey
@@ -174,7 +174,7 @@
 // are documented below.
 FOUNDATION_EXPORT NSStreamPropertyKey const NSStreamNetworkServiceType		    API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
 
-typedef NSString * NSStreamNetworkServiceTypeValue NS_TYPED_ENUM;
+typedef NSString * NSStreamNetworkServiceTypeValue NS_STRING_ENUM;
 
 // Supported network service types:
 FOUNDATION_EXPORT NSStreamNetworkServiceTypeValue const NSStreamNetworkServiceTypeVoIP	    API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSString.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSString.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSString.h	2021-08-07 05:20:50.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSString.h	2021-08-03 21:49:42.000000000 -0400
@@ -327,7 +327,7 @@
 */
 - (NSString *)stringByReplacingCharactersInRange:(NSRange)range withString:(NSString *)replacement API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
-typedef NSString *NSStringTransform NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString *NSStringTransform NS_EXTENSIBLE_STRING_ENUM;
 
 /* Perform string transliteration.  The transformation represented by transform is applied to the receiver. reverse indicates that the inverse transform should be used instead, if it exists. Attempting to use an invalid transform identifier or reverse an irreversible transform will return nil; otherwise the transformed string value is returned (even if no characters are actually transformed). You can pass one of the predefined transforms below (NSStringTransformLatinToKatakana, etc), or any valid ICU transform ID as defined in the ICU User Guide. Arbitrary ICU transform rules are not supported.
 */
@@ -405,7 +405,7 @@
 
 @end
 
-typedef NSString * NSStringEncodingDetectionOptionsKey NS_TYPED_ENUM;
+typedef NSString * NSStringEncodingDetectionOptionsKey NS_STRING_ENUM;
 
 @interface NSString (NSStringEncodingDetection)
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTextCheckingResult.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTextCheckingResult.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTextCheckingResult.h	2021-08-09 03:24:57.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSTextCheckingResult.h	2021-08-03 21:49:50.000000000 -0400
@@ -35,7 +35,7 @@
     NSTextCheckingAllTypes          = (NSTextCheckingAllSystemTypes | NSTextCheckingAllCustomTypes)
 };
 
-typedef NSString *NSTextCheckingKey NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString *NSTextCheckingKey NS_EXTENSIBLE_STRING_ENUM;
 
 API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0))
 @interface NSTextCheckingResult : NSObject <NSCopying, NSSecureCoding>
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSThread.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSThread.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSThread.h	2021-08-09 03:21:56.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSThread.h	2021-08-03 21:49:47.000000000 -0400
@@ -10,11 +10,15 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@interface NSThread : NSObject
+@interface NSThread : NSObject  {
+@private
+    id _private;
+    uint8_t _bytes[44];
+}
 
 @property (class, readonly, strong) NSThread *currentThread;
 
-+ (void)detachNewThreadWithBlock:(void (^)(void))block API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.0), tvos(10.0)) NS_SWIFT_DISABLE_ASYNC;
++ (void)detachNewThreadWithBlock:(void (^)(void))block API_AVAILABLE(macosx(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 + (void)detachNewThreadSelector:(SEL)selector toTarget:(id)target withObject:(nullable id)argument;
 
 + (BOOL)isMultiThreaded;
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURL.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURL.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURL.h	2021-08-07 08:50:51.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURL.h	2021-08-03 21:49:52.000000000 -0400
@@ -12,7 +12,7 @@
 
 @class NSArray<ObjectType>, NSNumber, NSData, NSDictionary<KeyType, ObjectType>;
 
-typedef NSString * NSURLResourceKey NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSURLResourceKey NS_EXTENSIBLE_STRING_ENUM;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -244,7 +244,7 @@
 FOUNDATION_EXPORT NSURLResourceKey const NSURLIsPurgeableKey                 API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)); // True if the file can be deleted by the file system when asked to free space. (Read-only, value type NSNumber)
 FOUNDATION_EXPORT NSURLResourceKey const NSURLIsSparseKey                    API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)); // True if the file has sparse regions. (Read-only, value type NSNumber)
 
-typedef NSString * NSURLFileResourceType NS_TYPED_ENUM;
+typedef NSString * NSURLFileResourceType NS_STRING_ENUM;
 
 /* The file system object type values returned for the NSURLFileResourceTypeKey
  */
@@ -257,13 +257,13 @@
 FOUNDATION_EXPORT NSURLFileResourceType const NSURLFileResourceTypeSocket         API_AVAILABLE(macos(10.7), ios(5.0), watchos(2.0), tvos(9.0));
 FOUNDATION_EXPORT NSURLFileResourceType const NSURLFileResourceTypeUnknown        API_AVAILABLE(macos(10.7), ios(5.0), watchos(2.0), tvos(9.0));
 
-FOUNDATION_EXPORT NSURLResourceKey const NSURLThumbnailDictionaryKey         API_DEPRECATED("Use the QuickLookThumbnailing framework and extension point instead", macos(10.10, 12.0), ios(8.0, 15.0), watchos(2.0, 8.0), tvos(9.0, 15.0)); // dictionary of NSImage/UIImage objects keyed by size
-FOUNDATION_EXPORT NSURLResourceKey const NSURLThumbnailKey                   API_DEPRECATED("Use the QuickLookThumbnailing framework and extension point instead", macos(10.10, 12.0)) API_UNAVAILABLE(ios, watchos, tvos); // returns all thumbnails as a single NSImage
+FOUNDATION_EXPORT NSURLResourceKey const NSURLThumbnailDictionaryKey         API_DEPRECATED("Use the QuickLookThumbnailing framework and extension point instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED)); // dictionary of NSImage/UIImage objects keyed by size
+FOUNDATION_EXPORT NSURLResourceKey const NSURLThumbnailKey                   API_DEPRECATED("Use the QuickLookThumbnailing framework and extension point instead", macos(10.10, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(ios, watchos, tvos); // returns all thumbnails as a single NSImage
 
-typedef NSString *NSURLThumbnailDictionaryItem NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString *NSURLThumbnailDictionaryItem NS_EXTENSIBLE_STRING_ENUM;
 /* size keys for the dictionary returned by NSURLThumbnailDictionaryKey
  */
-FOUNDATION_EXPORT NSURLThumbnailDictionaryItem const NSThumbnail1024x1024SizeKey         API_DEPRECATED("Use the QuickLookThumbnailing framework and extension point instead", macos(10.10, 12.0), ios(8.0, 15.0), watchos(2.0, 8.0), tvos(9.0, 15.0)); // size key for a 1024 x 1024 thumbnail image
+FOUNDATION_EXPORT NSURLThumbnailDictionaryItem const NSThumbnail1024x1024SizeKey         API_DEPRECATED("Use the QuickLookThumbnailing framework and extension point instead", macos(10.10, API_TO_BE_DEPRECATED), ios(8.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED)); // size key for a 1024 x 1024 thumbnail image
 
 /* Resource keys applicable only to regular files
  */
@@ -274,7 +274,7 @@
 FOUNDATION_EXPORT NSURLResourceKey const NSURLIsAliasFileKey                 API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0)); // true if the resource is a Finder alias file or a symlink, false otherwise ( Read-only, value type boolean NSNumber)
 FOUNDATION_EXPORT NSURLResourceKey const NSURLFileProtectionKey              API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0)); // The protection level for this file
 
-typedef NSString * NSURLFileProtectionType NS_TYPED_ENUM;
+typedef NSString * NSURLFileProtectionType NS_STRING_ENUM;
 /* The protection level values returned for the NSURLFileProtectionKey
  */
 FOUNDATION_EXPORT NSURLFileProtectionType const NSURLFileProtectionNone API_AVAILABLE(macos(11.0), ios(9.0), watchos(2.0), tvos(9.0)); // The file has no special protections associated with it. It can be read from or written to at any time.
@@ -366,21 +366,21 @@
 FOUNDATION_EXPORT NSURLResourceKey const NSURLUbiquitousSharedItemOwnerNameComponentsKey              API_AVAILABLE(macosx(10.12), ios(10.0)) API_UNAVAILABLE(watchos, tvos); // returns a NSPersonNameComponents, or nil if the current user. (Read-only, value type NSPersonNameComponents)
 FOUNDATION_EXPORT NSURLResourceKey const NSURLUbiquitousSharedItemMostRecentEditorNameComponentsKey   API_AVAILABLE(macosx(10.12), ios(10.0)) API_UNAVAILABLE(watchos, tvos); // returns a NSPersonNameComponents for the most recent editor of the document, or nil if it is the current user. (Read-only, value type NSPersonNameComponents)
 
-typedef NSString * NSURLUbiquitousItemDownloadingStatus NS_TYPED_ENUM;
+typedef NSString * NSURLUbiquitousItemDownloadingStatus NS_STRING_ENUM;
 /* The values returned for the NSURLUbiquitousItemDownloadingStatusKey
  */
 FOUNDATION_EXPORT NSURLUbiquitousItemDownloadingStatus const NSURLUbiquitousItemDownloadingStatusNotDownloaded  API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0)); // this item has not been downloaded yet. Use startDownloadingUbiquitousItemAtURL:error: to download it.
 FOUNDATION_EXPORT NSURLUbiquitousItemDownloadingStatus const NSURLUbiquitousItemDownloadingStatusDownloaded     API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0)); // there is a local version of this item available. The most current version will get downloaded as soon as possible.
 FOUNDATION_EXPORT NSURLUbiquitousItemDownloadingStatus const NSURLUbiquitousItemDownloadingStatusCurrent        API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0)); // there is a local version of this item and it is the most up-to-date version known to this device.
 
-typedef NSString * NSURLUbiquitousSharedItemRole NS_TYPED_ENUM;
+typedef NSString * NSURLUbiquitousSharedItemRole NS_STRING_ENUM;
 
 /* The values returned for the NSURLUbiquitousSharedItemCurrentUserRoleKey
  */
 FOUNDATION_EXPORT NSURLUbiquitousSharedItemRole const NSURLUbiquitousSharedItemRoleOwner       API_AVAILABLE(macosx(10.12), ios(10.0)) API_UNAVAILABLE(watchos, tvos); // the current user is the owner of this shared item.
 FOUNDATION_EXPORT NSURLUbiquitousSharedItemRole const NSURLUbiquitousSharedItemRoleParticipant API_AVAILABLE(macosx(10.12), ios(10.0)) API_UNAVAILABLE(watchos, tvos); // the current user is a participant of this shared item.
 
-typedef NSString * NSURLUbiquitousSharedItemPermissions NS_TYPED_ENUM;
+typedef NSString * NSURLUbiquitousSharedItemPermissions NS_STRING_ENUM;
 
 /* The values returned for the NSURLUbiquitousSharedItemCurrentUserPermissionsKey
  */
@@ -396,14 +396,12 @@
     NSURLBookmarkCreationSuitableForBookmarkFile = ( 1UL << 10 ), /* include the properties required by writeBookmarkData:toURL:options: in the bookmark data created */
     NSURLBookmarkCreationWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1 << 11 ), /* include information in the bookmark data which allows the same sandboxed process to access the resource after being relaunched */
     NSURLBookmarkCreationSecurityScopeAllowOnlyReadAccess API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1 << 12 ), /* if used with kCFURLBookmarkCreationWithSecurityScope, at resolution time only read access to the resource will be granted */
-    NSURLBookmarkCreationWithoutImplicitSecurityScope  API_AVAILABLE(macos(10.7), ios(5.0), watchos(2.0), tvos(9.0)) = (1 << 29) /* Disable automatic embedding of an implicit security scope. The resolving process will not be able gain access to the resource by security scope, either implicitly or explicitly, through the returned URL. Not applicable to security-scoped bookmarks.*/
 } API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
 
 typedef NS_OPTIONS(NSUInteger, NSURLBookmarkResolutionOptions) {
     NSURLBookmarkResolutionWithoutUI = ( 1UL << 8 ), /* don't perform any user interaction during bookmark resolution */
     NSURLBookmarkResolutionWithoutMounting = ( 1UL << 9 ), /* don't mount a volume during bookmark resolution */
-    NSURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1 << 10 ), /* use the secure information included at creation time to provide the ability to access the resource in a sandboxed process */
-    NSURLBookmarkResolutionWithoutImplicitStartAccessing API_AVAILABLE(macos(11.2), ios(14.2), watchos(7.2), tvos(14.2)) = ( 1 << 15 ), /* Disable implicitly starting access of the ephemeral security-scoped resource during resolution. Instead, call `-[NSURL startAccessingSecurityScopedResource]` on the returned URL when ready to use the resource. Not applicable to security-scoped bookmarks. */
+    NSURLBookmarkResolutionWithSecurityScope API_AVAILABLE(macos(10.7), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos) = ( 1 << 10 ) /* use the secure information included at creation time to provide the ability to access the resource in a sandboxed process */
 } API_AVAILABLE(macos(10.6), ios(4.0), watchos(2.0), tvos(9.0));
 
 typedef NSUInteger NSURLBookmarkFileCreationOptions;
@@ -566,22 +564,22 @@
 @interface NSCharacterSet (NSURLUtilities)
 // Predefined character sets for the six URL components and subcomponents which allow percent encoding. These character sets are passed to -stringByAddingPercentEncodingWithAllowedCharacters:.
 
-// Returns a character set containing the characters allowed in a URL's user subcomponent.
+// Returns a character set containing the characters allowed in an URL's user subcomponent.
 @property (class, readonly, copy) NSCharacterSet *URLUserAllowedCharacterSet API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
-// Returns a character set containing the characters allowed in a URL's password subcomponent.
+// Returns a character set containing the characters allowed in an URL's password subcomponent.
 @property (class, readonly, copy) NSCharacterSet *URLPasswordAllowedCharacterSet API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
-// Returns a character set containing the characters allowed in a URL's host subcomponent.
+// Returns a character set containing the characters allowed in an URL's host subcomponent.
 @property (class, readonly, copy) NSCharacterSet *URLHostAllowedCharacterSet API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
-// Returns a character set containing the characters allowed in a URL's path component. ';' is a legal path character, but it is recommended that it be percent-encoded for best compatibility with NSURL (-stringByAddingPercentEncodingWithAllowedCharacters: will percent-encode any ';' characters if you pass the URLPathAllowedCharacterSet).
+// Returns a character set containing the characters allowed in an URL's path component. ';' is a legal path character, but it is recommended that it be percent-encoded for best compatibility with NSURL (-stringByAddingPercentEncodingWithAllowedCharacters: will percent-encode any ';' characters if you pass the URLPathAllowedCharacterSet).
 @property (class, readonly, copy) NSCharacterSet *URLPathAllowedCharacterSet API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
-// Returns a character set containing the characters allowed in a URL's query component.
+// Returns a character set containing the characters allowed in an URL's query component.
 @property (class, readonly, copy) NSCharacterSet *URLQueryAllowedCharacterSet API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
-// Returns a character set containing the characters allowed in a URL's fragment component.
+// Returns a character set containing the characters allowed in an URL's fragment component.
 @property (class, readonly, copy) NSCharacterSet *URLFragmentAllowedCharacterSet API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
 @end
@@ -589,7 +587,7 @@
 
 @interface NSString (NSURLUtilities)
 
-// Returns a new string made from the receiver by replacing all characters not in the allowedCharacters set with percent encoded characters. UTF-8 encoding is used to determine the correct percent encoded characters. Entire URL strings cannot be percent-encoded. This method is intended to percent-encode a URL component or subcomponent string, NOT the entire URL string. Any characters in allowedCharacters outside of the 7-bit ASCII range are ignored.
+// Returns a new string made from the receiver by replacing all characters not in the allowedCharacters set with percent encoded characters. UTF-8 encoding is used to determine the correct percent encoded characters. Entire URL strings cannot be percent-encoded. This method is intended to percent-encode an URL component or subcomponent string, NOT the entire URL string. Any characters in allowedCharacters outside of the 7-bit ASCII range are ignored.
 - (nullable NSString *)stringByAddingPercentEncodingWithAllowedCharacters:(NSCharacterSet *)allowedCharacters API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
 // Returns a new string made from the receiver by replacing all percent encoded sequences with the matching UTF-8 characters.
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCache.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCache.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCache.h	2021-08-07 08:50:46.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCache.h	2021-08-03 21:49:44.000000000 -0400
@@ -163,7 +163,7 @@
     @result an initialized NSURLCache, with the given capacity, backed
     by disk.
 */
-- (instancetype)initWithMemoryCapacity:(NSUInteger)memoryCapacity diskCapacity:(NSUInteger)diskCapacity diskPath:(nullable NSString *)path API_DEPRECATED_WITH_REPLACEMENT("initWithMemoryCapacity:diskCapacity:directoryURL:", macos(10.2, API_TO_BE_DEPRECATED), ios(2.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED));
+- (instancetype)initWithMemoryCapacity:(NSUInteger)memoryCapacity diskCapacity:(NSUInteger)diskCapacity diskPath:(nullable NSString *)path API_DEPRECATED_WITH_REPLACEMENT("initWithMemoryCapacity:diskCapacity:directoryURL:", macos(10.2,API_TO_BE_DEPRECATED), ios(2.0,API_TO_BE_DEPRECATED), watchos(2.0,API_TO_BE_DEPRECATED), tvos(9.0,API_TO_BE_DEPRECATED));
 
 /*!
     @method initWithMemoryCapacity:diskCapacity:directoryURL:
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLConnection.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLConnection.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLConnection.h	2021-08-09 03:22:00.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLConnection.h	2021-08-03 21:49:53.000000000 -0400
@@ -430,7 +430,7 @@
 
     @discussion
                   This is a convenience routine that allows for
-                  asynchronous loading of a url-based resource.  If
+                  asynchronous loading of an url based resource.  If
                   the resource load is successful, the data parameter
                   to the callback will contain the resource data and
                   the error parameter will be nil.  If the resource
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCredentialStorage.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCredentialStorage.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCredentialStorage.h	2021-08-06 23:46:34.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLCredentialStorage.h	2021-08-03 21:49:44.000000000 -0400
@@ -107,7 +107,7 @@
 @end
 
 @interface NSURLCredentialStorage (NSURLSessionTaskAdditions)
-- (void)getCredentialsForProtectionSpace:(NSURLProtectionSpace *)protectionSpace task:(NSURLSessionTask *)task completionHandler:(void (^) (NSDictionary<NSString *, NSURLCredential *> * _Nullable credentials))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0)) NS_SWIFT_ASYNC_NAME(credentials(for:task:));
+- (void)getCredentialsForProtectionSpace:(NSURLProtectionSpace *)protectionSpace task:(NSURLSessionTask *)task completionHandler:(void (^) (NSDictionary<NSString *, NSURLCredential *> * _Nullable credentials))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0));
 - (void)setCredential:(NSURLCredential *)credential forProtectionSpace:(NSURLProtectionSpace *)protectionSpace task:(NSURLSessionTask *)task API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0));
 - (void)removeCredential:(NSURLCredential *)credential forProtectionSpace:(NSURLProtectionSpace *)protectionSpace options:(nullable NSDictionary<NSString *, id> *)options task:(NSURLSessionTask *)task API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0));
 - (void)getDefaultCredentialForProtectionSpace:(NSURLProtectionSpace *)space task:(NSURLSessionTask *)task completionHandler:(void (^) (NSURLCredential * _Nullable credential))completionHandler API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0));
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLRequest.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLRequest.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLRequest.h	2021-08-07 05:20:51.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLRequest.h	2021-08-03 21:49:43.000000000 -0400
@@ -152,24 +152,6 @@
 };
 
 /*!
- @enum NSURLRequestAttribution
-
- @discussion The NSURLRequestAttribution enum is used to indicate whether the
- user or developer specified the URL.
-
- @constant NSURLRequestAttributionDeveloper Indicates that the URL was specified
- by the developer. This is the default value for an NSURLRequest when created.
-
- @constant NSURLRequestAttributionUser Indicates that the URL was specified by
- the user.
-*/
-typedef NS_ENUM(NSUInteger, NSURLRequestAttribution)
-{
-    NSURLRequestAttributionDeveloper = 0,
-    NSURLRequestAttributionUser = 1,
-} API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
-/*!
     @class NSURLRequest
     
     @abstract An NSURLRequest object represents a URL load request in a
@@ -295,9 +277,11 @@
 /*!
     @abstract The main document URL associated with this load.
     @discussion This URL is used for the cookie "same domain as main
-    document" policy, and attributing the request as a sub-resource
-    of a user-specified URL. There may also be other future uses.
+    document" policy. There may also be other future uses.
     See setMainDocumentURL:
+    NOTE: In the current implementation, this value is unused by the
+    framework. A fully functional version of this method will be available 
+    in the future. 
     @result The main document URL.
 */
 @property (nullable, readonly, copy) NSURL *mainDocumentURL;
@@ -342,14 +326,6 @@
  */
 @property (readonly) BOOL assumesHTTP3Capable API_AVAILABLE(macos(11.3), ios(14.5), watchos(7.4), tvos(14.5));
 
-/*!
- @abstract Returns the NSURLRequestAttribution associated with this request.
- @discussion This will return NSURLRequestAttributionDeveloper for requests that
- have not explicitly set an attribution.
- @result The NSURLRequestAttribution associated with this request.
- */
-@property (readonly) NSURLRequestAttribution attribution API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
 @end
 
 
@@ -416,10 +392,12 @@
     @discussion The caller should pass the URL for an appropriate main
     document, if known. For example, when loading a web page, the URL
     of the main html document for the top-level frame should be
-    passed.  This main document is used to implement the cookie "only
-    from same domain as main document" policy, attributing this request
-    as a sub-resource of a user-specified URL, and possibly other things
-    in the future.
+    passed.  This main document will be used to implement the cookie
+    "only from same domain as main document" policy, and possibly
+    other things in the future.
+    NOTE: In the current implementation, the passed-in value is unused by the
+    framework. A fully functional version of this method will be available 
+    in the future. 
 */
 @property (nullable, copy) NSURL *mainDocumentURL;
 
@@ -462,13 +440,6 @@
  */
 @property BOOL assumesHTTP3Capable API_AVAILABLE(macos(11.3), ios(14.5), watchos(7.4), tvos(14.5));
 
-/*!
- @abstract Sets the NSURLRequestAttribution to associate with this request.
- @discussion Set to NSURLRequestAttributionUser if the URL was specified by the
- user. Defaults to NSURLRequestAttributionDeveloper.
- */
-@property NSURLRequestAttribution attribution API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
 @end
 
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLSession.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLSession.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLSession.h	2021-08-07 08:53:55.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSURLSession.h	2021-08-03 21:49:44.000000000 -0400
@@ -105,7 +105,6 @@
 
 @class NSURLSessionConfiguration;
 @protocol NSURLSessionDelegate;
-@protocol NSURLSessionTaskDelegate;
 
 @class NSURLSessionTaskMetrics;
 @class NSDateInterval;
@@ -169,9 +168,9 @@
 - (void)resetWithCompletionHandler:(void (^)(void))completionHandler;    /* empty all cookies, cache and credential stores, removes disk files, issues -flushWithCompletionHandler:. Invokes completionHandler() on the delegate queue if not nil. */
 - (void)flushWithCompletionHandler:(void (^)(void))completionHandler;    /* flush storage to disk and clear transient network caches.  Invokes completionHandler() on the delegate queue if not nil. */
 
-- (void)getTasksWithCompletionHandler:(void (^)(NSArray<NSURLSessionDataTask *> *dataTasks, NSArray<NSURLSessionUploadTask *> *uploadTasks, NSArray<NSURLSessionDownloadTask *> *downloadTasks))completionHandler NS_SWIFT_ASYNC_NAME(getter:tasks()); /* invokes completionHandler with outstanding data, upload and download tasks. */
+- (void)getTasksWithCompletionHandler:(void (^)(NSArray<NSURLSessionDataTask *> *dataTasks, NSArray<NSURLSessionUploadTask *> *uploadTasks, NSArray<NSURLSessionDownloadTask *> *downloadTasks))completionHandler; /* invokes completionHandler with outstanding data, upload and download tasks. */
 
-- (void)getAllTasksWithCompletionHandler:(void (^)(NSArray<__kindof NSURLSessionTask *> *tasks))completionHandler NS_SWIFT_ASYNC_NAME(getter:allTasks()) API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0)); /* invokes completionHandler with all outstanding tasks. */
+- (void)getAllTasksWithCompletionHandler:(void (^)(NSArray<__kindof NSURLSessionTask *> *tasks))completionHandler API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0)); /* invokes completionHandler with all outstanding tasks. */
 
 /* 
  * NSURLSessionTask objects are always created in a suspended state and
@@ -209,7 +208,7 @@
 /* Creates a bidirectional stream task with an NSNetService to identify the endpoint.
  * The NSNetService will be resolved before any IO completes.
  */
-- (NSURLSessionStreamTask *)streamTaskWithNetService:(NSNetService *)service API_DEPRECATED("Use nw_connection_t in Network framework instead", macos(10.11, API_TO_BE_DEPRECATED), ios(9.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos);
+- (NSURLSessionStreamTask *)streamTaskWithNetService:(NSNetService *)service API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0)) API_UNAVAILABLE(watchos);
 
 /* Creates a WebSocket task given the url. The given url must have a ws or wss scheme.
  */
@@ -291,16 +290,6 @@
 @property (nullable, readonly, copy) NSURLRequest  *currentRequest;   /* may differ from originalRequest due to http server redirection */
 @property (nullable, readonly, copy) NSURLResponse *response;         /* may be nil if no response has been received */
 
-/* Sets a task-specific delegate. Methods not implemented on this delegate will
- * still be forwarded to the session delegate.
- *
- * Cannot be modified after task resumes. Not supported on background session.
- *
- * Delegate is strongly referenced until the task completes, after which it is
- * reset to `nil`.
- */
-@property (nullable, retain) id <NSURLSessionTaskDelegate> delegate API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
 /*
  * NSProgress object which represents the task progress.
  * It can be used for task progress tracking.
@@ -330,12 +319,12 @@
  * to know how many bytes will be transferred.
  */
 
-/* number of body bytes already sent */
-@property (readonly) int64_t countOfBytesSent;
-
 /* number of body bytes already received */
 @property (readonly) int64_t countOfBytesReceived;
 
+/* number of body bytes already sent */
+@property (readonly) int64_t countOfBytesSent;
+
 /* number of body bytes we expect to send, derived from the Content-Length of the HTTP request */
 @property (readonly) int64_t countOfBytesExpectedToSend;
 
@@ -497,7 +486,7 @@
  * If an error occurs, any outstanding reads will also fail, and new
  * read requests will error out immediately.
  */
-- (void)readDataOfMinLength:(NSUInteger)minBytes maxLength:(NSUInteger)maxBytes timeout:(NSTimeInterval)timeout completionHandler:(void (^) (NSData * _Nullable_result data, BOOL atEOF, NSError * _Nullable error))completionHandler;
+- (void)readDataOfMinLength:(NSUInteger)minBytes maxLength:(NSUInteger)maxBytes timeout:(NSTimeInterval)timeout completionHandler:(void (^) (NSData * _Nullable data, BOOL atEOF, NSError * _Nullable error))completionHandler;
 
 /* Write the data completely to the underlying socket.  If all the
  * bytes have not been written by the timeout, a timeout error will
@@ -622,19 +611,19 @@
  * If the maximumMessage size is hit while buffering the frames, the receiveMessage call will error out
  * and all outstanding work will also fail resulting in the end of the task.
  */
-- (void)receiveMessageWithCompletionHandler:(void (^)(NSURLSessionWebSocketMessage * _Nullable message, NSError * _Nullable error))completionHandler;
+- (void)receiveMessageWithCompletionHandler:(void (^)(NSURLSessionWebSocketMessage* _Nullable message, NSError * _Nullable error))completionHandler;
 
 /* Sends a ping frame from the client side. The pongReceiveHandler is invoked when the client
  * receives a pong from the server endpoint. If a connection is lost or an error occurs before receiving
  * the pong from the endpoint, the pongReceiveHandler block will be invoked with an error.
  * Note - the pongReceiveHandler will always be called in the order in which the pings were sent.
  */
-- (void)sendPingWithPongReceiveHandler:(void (^)(NSError * _Nullable error))pongReceiveHandler;
+- (void)sendPingWithPongReceiveHandler:(void (^)(NSError* _Nullable error))pongReceiveHandler;
 
 /* Sends a close frame with the given closeCode. An optional reason can be provided while sending the close frame.
  * Simply calling cancel on the task will result in a cancellation frame being sent without any reason.
  */
-- (void)cancelWithCloseCode:(NSURLSessionWebSocketCloseCode)closeCode reason:(nullable NSData *)reason;
+- (void)cancelWithCloseCode:(NSURLSessionWebSocketCloseCode)closeCode reason:(NSData * _Nullable)reason;
 
 @property NSInteger maximumMessageSize; /* The maximum number of bytes to be buffered before erroring out. This includes the sum of all bytes from continuation frames. Recieve calls will error out if this value is reached */
 @property (readonly) NSURLSessionWebSocketCloseCode closeCode; /* A task can be queried for it's close code at any point. When the task is not closed, it will be set to NSURLSessionWebSocketCloseCodeInvalid */
@@ -966,7 +955,7 @@
  * involves a body stream. 
  */
 - (void)URLSession:(NSURLSession *)session task:(NSURLSessionTask *)task
-                              needNewBodyStream:(void (^)(NSInputStream * _Nullable bodyStream))completionHandler NS_SWIFT_ASYNC_NAME(urlSession(_:needNewBodyStreamForTask:));
+                              needNewBodyStream:(void (^)(NSInputStream * _Nullable bodyStream))completionHandler;
 
 /* Sent periodically to notify the delegate of upload progress.  This
  * information is also available as properties of the task.
@@ -1133,13 +1122,13 @@
 /* Indicates that the WebSocket handshake was successful and the connection has been upgraded to webSockets.
  * It will also provide the protocol that is picked in the handshake. If the handshake fails, this delegate will not be invoked.
  */
-- (void)URLSession:(NSURLSession *)session webSocketTask:(NSURLSessionWebSocketTask *)webSocketTask didOpenWithProtocol:(nullable NSString *) protocol;
+- (void)URLSession:(NSURLSession *)session webSocketTask:(NSURLSessionWebSocketTask *)webSocketTask didOpenWithProtocol:(NSString * _Nullable) protocol;
 
 /* Indicates that the WebSocket has received a close frame from the server endpoint.
  * The close code and the close reason may be provided by the delegate if the server elects to send
  * this information in the close frame
  */
-- (void)URLSession:(NSURLSession *)session webSocketTask:(NSURLSessionWebSocketTask *)webSocketTask didCloseWithCode:(NSURLSessionWebSocketCloseCode)closeCode reason:(nullable NSData *)reason;
+- (void)URLSession:(NSURLSession *)session webSocketTask:(NSURLSessionWebSocketTask *)webSocketTask didCloseWithCode:(NSURLSessionWebSocketCloseCode)closeCode reason:(NSData * _Nullable)reason;
 
 @end
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUUID.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUUID.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUUID.h	2021-08-07 05:20:57.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSUUID.h	2021-08-03 21:49:52.000000000 -0400
@@ -28,9 +28,6 @@
 /* Get the individual bytes of the receiver */
 - (void)getUUIDBytes:(uuid_t _Nonnull)uuid;
 
-/* Compare the receiver to another NSUUID in constant time */
-- (NSComparisonResult)compare:(NSUUID *)otherUUID API_AVAILABLE(macos(12.0), ios(15.0), watchos(8.0), tvos(15.0));
-
 /* Return a string description of the UUID, such as "E621E1F8-C36C-495A-93FC-0C247A3E6E5F" */
 @property (readonly, copy) NSString *UUIDString;
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSValueTransformer.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSValueTransformer.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSValueTransformer.h	2021-08-07 05:20:55.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Foundation.framework/Headers/NSValueTransformer.h	2021-08-03 21:49:50.000000000 -0400
@@ -8,7 +8,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString *NSValueTransformerName NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString *NSValueTransformerName NS_EXTENSIBLE_STRING_ENUM;
 
 FOUNDATION_EXPORT NSValueTransformerName const NSNegateBooleanTransformerName	API_AVAILABLE(macos(10.3), ios(3.0), watchos(2.0), tvos(9.0));
 FOUNDATION_EXPORT NSValueTransformerName const NSIsNilTransformerName		API_AVAILABLE(macos(10.3), ios(3.0), watchos(2.0), tvos(9.0));

```