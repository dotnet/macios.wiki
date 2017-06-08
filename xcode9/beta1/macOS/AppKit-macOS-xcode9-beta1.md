#AppKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKitErrors.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKitErrors.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKitErrors.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKitErrors.h	2017-05-25 22:46:18.000000000 -0400
@@ -17,6 +17,11 @@
     // Inclusive error range definitions, for checking future error codes
     NSTextReadWriteErrorMinimum = 65792,
     NSTextReadWriteErrorMaximum = 66303,
+
+    // Font error codes
+    NSFontAssetDownloadError NS_ENUM_AVAILABLE_MAC(10_13) = 66304,  // Generic code when font asset download error occurs.
+    NSFontErrorMinimum NS_ENUM_AVAILABLE_MAC(10_13) = 66304,
+    NSFontErrorMaximum NS_ENUM_AVAILABLE_MAC(10_13) = 66335,
     
     // Service error codes
     NSServiceApplicationNotFoundError = 66560,			// The service provider could not be found.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSATSTypesetter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSATSTypesetter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSATSTypesetter.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSATSTypesetter.h	2017-05-25 22:46:18.000000000 -0400
@@ -39,7 +39,7 @@
 }
 
 // Factory methods
-+ (NSATSTypesetter *)sharedTypesetter;
+@property (class, readonly, strong) NSATSTypesetter *sharedTypesetter;
 @end
 
 @interface NSATSTypesetter (NSPantherCompatibility)
@@ -113,23 +113,8 @@
 
 /* NSGlyphStorageInterface declares all primitives interfacing to the glyph storage (usually NSLayoutManager). By overriding all the methods, you can implement an NSATSTypesetter subclass that interacts with custom glyph storage. */
 @interface NSATSTypesetter (NSGlyphStorageInterface)
-// Glyph/character range mappings
-- (NSRange)characterRangeForGlyphRange:(NSRange)glyphRange actualGlyphRange:(nullable NSRangePointer)actualGlyphRange;
-- (NSRange)glyphRangeForCharacterRange:(NSRange)charRange actualCharacterRange:(nullable NSRangePointer)actualCharRange;
-
 // Glyph data
-- (NSUInteger)getGlyphsInRange:(NSRange)glyphsRange glyphs:(null_unspecified NSGlyph *)glyphBuffer characterIndexes:(null_unspecified NSUInteger *)charIndexBuffer glyphInscriptions:(null_unspecified NSGlyphInscription *)inscribeBuffer elasticBits:(null_unspecified BOOL *)elasticBuffer;
-
-// Layout storage
-- (void)setLineFragmentRect:(NSRect)fragmentRect forGlyphRange:(NSRange)glyphRange usedRect:(NSRect)usedRect baselineOffset:(CGFloat)baselineOffset;
-- (void)substituteGlyphsInRange:(NSRange)glyphRange withGlyphs:(null_unspecified NSGlyph *)glyphs;
-- (void)insertGlyph:(NSGlyph)glyph atGlyphIndex:(NSUInteger)glyphIndex characterIndex:(NSUInteger)characterIndex;
-- (void)deleteGlyphsInRange:(NSRange)glyphRange;
-- (void)setNotShownAttribute:(BOOL)flag forGlyphRange:(NSRange)glyphRange;
-- (void)setDrawsOutsideLineFragment:(BOOL)flag forGlyphRange:(NSRange)glyphRange;
-- (void)setLocation:(NSPoint)location withAdvancements:(null_unspecified const CGFloat *)advancements forStartOfGlyphRange:(NSRange)glyphRange;
-- (void)setAttachmentSize:(NSSize)attachmentSize forGlyphRange:(NSRange)glyphRange;
-- (void)setBidiLevels:(null_unspecified const uint8_t *)levels forGlyphRange:(NSRange)glyphRange;
+- (NSUInteger)getGlyphsInRange:(NSRange)glyphsRange glyphs:(null_unspecified NSGlyph *)glyphBuffer characterIndexes:(null_unspecified NSUInteger *)charIndexBuffer glyphInscriptions:(null_unspecified NSGlyphInscription *)inscribeBuffer elasticBits:(null_unspecified BOOL *)elasticBuffer NS_DEPRECATED_MAC(10_3, 10_13);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibility.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibility.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibility.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibility.h	2017-05-25 22:46:18.000000000 -0400
-/* Notification posted to the NSWorkspace notification center when any accessibility display options have changed. */
+@interface NSWorkspace (NSWorkspaceAccessibility)
+
+/* Indicates if VoiceOver is currently running. This is observable through KVO. */
+@property (readonly, getter=isVoiceOverEnabled) BOOL voiceOverEnabled NS_AVAILABLE_MAC(10_13);
+
+/* Indicates if Switch Control is currently running. This is observable through KVO. */
+@property (readonly, getter=isSwitchControlEnabled) BOOL switchControlEnabled NS_AVAILABLE_MAC(10_13);
+
+@end
+
+/* Notification posted to the NSWorkspace notification center when accessibility display options have changed. */
 APPKIT_EXTERN NSNotificationName const NSWorkspaceAccessibilityDisplayOptionsDidChangeNotification NS_AVAILABLE_MAC(10_10);
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h	2017-05-25 22:46:18.000000000 -0400
+
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityLanguageTextAttribute NS_AVAILABLE_MAC(10_13); //(NSString *) - BCP-47 langugage code to identify the language of a segment of string
+
+// This key in attributed string allows developers to return an array of localized strings to describe custom text attributes
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityCustomTextAttribute NS_AVAILABLE_MAC(10_13);   //(NSArray *) - NSString per custom text attribute
+/*
+ NSAccessibilityAnnotationTextAttribute allows annotation information to be conveyed.  It returns an array to allow overlapping annotations.  Each annotation attribute dictionary can describe itself via the set of NSAccessibilityAnnotationAttributeKeys.
+    NSAccessibilityAnnotationLabel: Describe the annotation
+    NSAccessibilityAnnotationElement: Annotation UIElement.  Should return this if the element is interactive.
+    NSAccessibilityAnnotationLocation: The position where the annotation applies.  Generally, this is the entire range.  But in the case where the annotation, like a comment arrow, points to a position between two characters, the range is zero.  Since NSAttributedString requires adding an attribute to string of length greater than zero, the string nearest the annotation with at least length of one needs to be returned.  So NSAccessibilityAnnotationLocation is a way to indicate exactly which end of that range the annotation is intended.
+ */
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityAnnotationTextAttribute NS_AVAILABLE_MAC(10_13);   //(NSArray *) - (NSDictionary<NSAccessibilityAnnotationAttributeKey, id> *)
+
+typedef NSString * NSAccessibilityAnnotationAttributeKey NS_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilityAnnotationAttributeKey const NSAccessibilityAnnotationLabel; // required (NSString *)
+APPKIT_EXTERN NSAccessibilityAnnotationAttributeKey const NSAccessibilityAnnotationElement; // optional (id) - UIElement for the annotation object
+APPKIT_EXTERN NSAccessibilityAnnotationAttributeKey const NSAccessibilityAnnotationLocation; // optional (NSNumber *) - (NSAccessibilityAnnotationPosition)
+
+typedef NS_ENUM(NSInteger, NSAccessibilityAnnotationPosition) {
+    NSAccessibilityAnnotationPositionFullRange,
+    NSAccessibilityAnnotationPositionStart,
+    NSAccessibilityAnnotationPositionEnd,
+} NS_ENUM_AVAILABLE_MAC(10_13);
 
 typedef NS_ENUM(NSInteger, NSAccessibilityRulerMarkerType) {
     NSAccessibilityRulerMarkerTypeUnknown = 0,

+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityPageRole NS_AVAILABLE_MAC(10_13);
 
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityTabButtonSubrole NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityCollectionListSubrole NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilitySectionListSubrole NS_AVAILABLE_MAC(10_13);
 
@@ -540,8 +582,11 @@
 } NS_ENUM_AVAILABLE_MAC(10_9);
 
 
+// token type for loading search element
+typedef id<NSSecureCoding, NSObject> NSAccessibilityLoadingToken;
+
 /* Deprecated
  */
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomAction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomAction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomAction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomAction.h	2017-05-25 22:46:18.000000000 -0400
@@ -0,0 +1,50 @@
+/*
+     NSAccessibilityCustomAction.h
+     Application Kit
+     Copyright (c) 2017 Apple Inc. All rights reserved.
+*/
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE_MAC(10_13) @interface NSAccessibilityCustomAction : NSObject
+{
+@private
+    NSString *_name;
+    __weak id<NSObject> _target;
+    BOOL (^_handler)();
+    SEL _selector;
+}
+
+/* Creates a custom action that performs the action via a block handler.
+    The block should return whether the action was executed successfully or not.
+    The return status will help accessibility clients know what to communicate back to the user.
+*/
+- (instancetype)initWithName:(NSString *)name handler:(BOOL(^ _Nullable)())handler;
+
+/* Creates a custom action that performs the action via selector/target.
+    The selector should have a signature that returns a BOOL for the success status of the execution.
+*/
+- (instancetype)initWithName:(NSString *)name target:(id<NSObject>)target selector:(SEL)selector;
+
+// A localized name that describes the action.  This is a string that may be displayed to the user.
+@property (copy) NSString *name;
+
+// The block that handles the execution of the action
+@property (nullable, copy) BOOL (^handler)();
+
+// The object that will perform the action via selector
+@property (nullable, weak) id<NSObject> target;
+
+/*
+ The method that will be called on the target to perform the action.
+ It must conform to one of the following signatures:
+ - (BOOL)myPerformActionMethod;
+ - (BOOL)myPerformActionMethod:(NSAccessibilityCustomAction *)action;
+ */
+@property (nullable) SEL selector;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomRotor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomRotor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomRotor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityCustomRotor.h	2017-05-25 22:46:19.000000000 -0400
@@ -0,0 +1,253 @@
+/*
+	NSAccessibilityCustomRotor.h
+	Application Kit
+	Copyright (c) 2016-2017, Apple Inc.
+	All rights reserved.
+ */
+
+#import <Foundation/Foundation.h>
+#import <AppKit/NSAccessibilityProtocols.h>
+
+/*!
+ * @discussion NSAccessibilityCustomRotor:
+ *
+ * Assistive technologies, such as VoiceOver, provide interfaces to quickly
+ * search applications for content of a given type. For example, in a web
+ * browser, a list of navigational links or buttons can quickly be explored
+ * using VoiceOver's content menus.
+ *
+ * The classes defined here provide a way for applications to vend their own
+ * content menus. For example, Pages can create a "Headings" custom rotor
+ * that allows assistive technologies to search the Pages document for all
+ * headings.
+ */
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class NSAccessibilityCustomRotor;
+@class NSAccessibilityCustomRotorItemResult;
+@class NSAccessibilityCustomRotorSearchParameters;
+
+@protocol NSAccessibilityCustomRotorItemSearchDelegate;
+@protocol NSAccessibilityCustomRotorItemLoadDelegate;
+
+
+/*!
+ * @brief Direction to search for an NSAccessibilityCustomRotorItemResult.
+ */
+typedef NS_ENUM(NSInteger, NSAccessibilityCustomRotorSearchDirection) {
+    NSAccessibilityCustomRotorSearchDirectionPrevious,
+    NSAccessibilityCustomRotorSearchDirectionNext,
+} API_AVAILABLE(macos(10.13));
+
+/*!
+ * @brief Use NSAccessibilityCustomRotorType when providing results for the
+ * following types. This allows assistive technologies to assign keyboard
+ * commands and gestures for these common search types.
+ */
+typedef NS_ENUM(NSInteger, NSAccessibilityCustomRotorType) {
+    // Default if using a custom labeled rotor
+    NSAccessibilityCustomRotorTypeCustom = 0,
+    
+    // This type is used for searching the current
+    // element for any type of item.
+    NSAccessibilityCustomRotorTypeAny = 1,
+    
+    // Common types of rotors
+    NSAccessibilityCustomRotorTypeAnnotation,
+    NSAccessibilityCustomRotorTypeBoldText,
+    NSAccessibilityCustomRotorTypeHeading,
+    NSAccessibilityCustomRotorTypeHeadingLevel1,
+    NSAccessibilityCustomRotorTypeHeadingLevel2,
+    NSAccessibilityCustomRotorTypeHeadingLevel3,
+    NSAccessibilityCustomRotorTypeHeadingLevel4,
+    NSAccessibilityCustomRotorTypeHeadingLevel5,
+    NSAccessibilityCustomRotorTypeHeadingLevel6,
+    NSAccessibilityCustomRotorTypeImage,
+    NSAccessibilityCustomRotorTypeItalicText,
+    NSAccessibilityCustomRotorTypeLandmark,
+    NSAccessibilityCustomRotorTypeLink,
+    NSAccessibilityCustomRotorTypeList,
+    NSAccessibilityCustomRotorTypeMisspelledWord,
+    NSAccessibilityCustomRotorTypeTable,
+    NSAccessibilityCustomRotorTypeTextField,
+    NSAccessibilityCustomRotorTypeUnderlinedText,
+    NSAccessibilityCustomRotorTypeVisitedLink,
+} API_AVAILABLE(macos(10.13));
+
+
+/*!
+ * @brief NSAccessibilityCustomRotors allow assistive technologies, like
+ * VoiceOver, to search applications for content related to the given label.
+ */
+API_AVAILABLE(macos(10.13)) @interface NSAccessibilityCustomRotor : NSObject
+{
+@private
+    NSAccessibilityCustomRotorType _type;
+    NSString *_label;
+    __weak id<NSAccessibilityCustomRotorItemSearchDelegate> _itemSearchDelegate;
+    __weak id<NSAccessibilityElementLoading> _itemLoadingDelegate;
+}
+
+/*!
+ * @brief Convenience initializer that uses
+ * NSAccessibilityCustomRotorTypeCustom as the default rotor type. Use this
+ * initializer for custom rotors that are not one of the common types.
+ */
+- (instancetype)initWithLabel:(NSString *)label
+           itemSearchDelegate:(id<NSAccessibilityCustomRotorItemSearchDelegate>)itemSearchDelegate;
+
+/*!
+ * @brief Convenience initializer for custom rotors that use a common type
+ * such as links, headings, etc. A default label will be provided.
+ */
+- (instancetype)initWithRotorType:(NSAccessibilityCustomRotorType)rotorType
+               itemSearchDelegate:(id<NSAccessibilityCustomRotorItemSearchDelegate>)itemSearchDelegate;
+
+/*!
+ * @brief The rotor type to provide results for.
+ * @remark The default type is NSAccessibilityCustomRotorTypeCustom, unless
+ * the rotor type was specified in the initializer.
+ */
+@property NSAccessibilityCustomRotorType type;
+
+/*!
+ * @brief The localized label assistive technologies will use to describe
+ * the custom rotor.
+ * @remark The label is only used when the rotor type is
+ * NSAccessibilityCustomRotorTypeCustom since a default is provided
+ * for all other types.
+ */
+@property (copy) NSString *label;
+
+/*!
+ * @brief The itemSearchDelegate will be asked to find the next item result
+ * after performing a search with the given search parameters.
+ */
+@property (weak) id<NSAccessibilityCustomRotorItemSearchDelegate> itemSearchDelegate;
+
+/*!
+ * @brief Provide an item load delegate if the rotor vends item results that
+ * do not have a backing UI element yet. The loader will be asked to load an
+ * element via the accessibilityElementWithToken protocol method when the
+ * item result is selected by an assistive client. Applications can use the
+ * item result's token to determine which item to return.
+ */
+@property (nullable, weak) id<NSAccessibilityElementLoading> itemLoadingDelegate;
+
+@end
+
+
+/*!
+ * @brief NSAccessibilityCustomRotorSearchParameters is a container for 
+ * search parameters. It should be examined to determine the next matching
+ * NSAccessibilityCustomRotorItemResult.
+ */
+API_AVAILABLE(macos(10.13)) @interface NSAccessibilityCustomRotorSearchParameters : NSObject
+{
+@private
+    NSAccessibilityCustomRotorItemResult *_currentItem;
+    NSAccessibilityCustomRotorSearchDirection _searchDirection;
+    NSString *_filterString;
+}
+
+/*!
+ * @brief The currentItem determines where the search will start from. If 
+ * it is nil, the search should begin from, and include, the first or last
+ * item, depending on which search direction is used (e.g. search direction
+ * next will return the first item and previous will return the last item).
+ */
+@property (nullable, strong) NSAccessibilityCustomRotorItemResult *currentItem;
+
+/*!
+ * @brief Either NSAccessibilityCustomRotorSearchDirectionPrevious or
+ * NSAccessibilityCustomRotorSearchDirectionNext.
+ */
+@property NSAccessibilityCustomRotorSearchDirection searchDirection;
+
+/*!
+ * @brief A string of text to filter the results against. This is used to get
+ * type-ahead results. For example, given a list of primary colors and filter
+ * text "Re", color item "Red" would be returned as a result.
+ */
+@property (copy) NSString *filterString;
+
+@end
+
+
+/*!
+ * @brief NSAccessibilityCustomRotorItemResults are the objects returned
+ * to assistive technologies that match a search parameter criteria.
+ */
+API_AVAILABLE(macos(10.13)) @interface NSAccessibilityCustomRotorItemResult : NSObject
+{
+@private
+    __weak id<NSAccessibilityElement> _targetElement;
+    
+    NSRange _targetRange;
+    NSString *_customLabel;
+    id<NSSecureCoding, NSObject> _itemLoadingToken;
+}
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*!
+ * @brief Creates an item result with a given target element. Assistive
+ * technologies may try to set accessibility focus on the element.
+ */
+- (instancetype)initWithTargetElement:(id<NSAccessibilityElement>)targetElement NS_DESIGNATED_INITIALIZER;
+
+/*!
+ * @brief Creates an item result with a given item load token and custom label.
+ * Use this initializer if the application has not yet loaded the element
+ * backing the item result.
+ */
+- (instancetype)initWithItemLoadingToken:(NSAccessibilityLoadingToken)itemLoadingToken
+                             customLabel:(NSString *)customLabel NS_DESIGNATED_INITIALIZER;
+
+/*!
+ * @brief A target element references an element that will be messaged for
+ * other accessibility properties. If it is not nil, assistive technologies
+ * may try to set accessibility focus on it.
+ */
+@property (nullable, weak, readonly) id<NSAccessibilityElement> targetElement;
+
+/*!
+ * @brief Provide an item load token if the application has not yet
+ * loaded the element backing the item result. Application can use the token
+ * to determine which item to return.
+ */
+@property (nullable, strong, readonly) NSAccessibilityLoadingToken itemLoadingToken;
+
+/*!
+ * @brief For text-based elements such as an NSTextView, this is an NSRange
+ * that specifies the area of interest. If the target range has NSNotFound
+ * for the location, the search should begin from the first or last character
+ * of the text element, depending on the search direction.
+ */
+@property NSRange targetRange;
+
+/*!
+ * @brief A localized label that can be used instead of the default item 
+ * label to describe the item result.
+ * @remark Required if using the loader-based initializer. Optional otherwise.
+ */
+@property (nullable, copy) NSString *customLabel;
+
+@end
+
+
+API_AVAILABLE(macos(10.13)) @protocol NSAccessibilityCustomRotorItemSearchDelegate <NSObject>
+
+@required
+/*!
+ * @brief Returns the found NSAccessibilityCustomRotorItemResult after
+ * performing a search with the given search parameters.
+ */
+- (nullable NSAccessibilityCustomRotorItemResult *)rotor:(NSAccessibilityCustomRotor *)rotor
+                               resultForSearchParameters:(NSAccessibilityCustomRotorSearchParameters *)searchParameters;
+
+@end
+
+NS_ASSUME_NONNULL_END

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h	2017-05-25 22:46:18.000000000 -0400
@@ -204,6 +209,29 @@
 @end
 
 
+#pragma mark  Element Loading
+
+API_AVAILABLE(macos(10.13)) @protocol NSAccessibilityElementLoading <NSObject>
+@required
+/*!
+ * @brief Loads the target element with the given load token.
+ * @returns An element that will be messaged for other accessibility
+ * properties. Assistive technologies may try to set accessibility
+ * focus on the returned element.
+ */
+- (nullable id<NSAccessibilityElement>)accessibilityElementWithToken:(NSAccessibilityLoadingToken)token;
+
+@optional
+/*!
+ * @brief For text-based elements returned from accessibilityElementWithToken,
+ * such as an NSTextView, the range specifies an area of interest. Assistive
+ * technologies will try to bring focus to the specified text range.
+ * @remark Either do not implement this method or return NSNotFound for the
+ * location if there is no range of interest for a given load token.
+ */
+- (NSRange)accessibilityRangeInTargetElementWithToken:(NSAccessibilityLoadingToken)token;
+@end
+
 // The complete accessibility protocol
 @protocol NSAccessibility <NSObject>
 @required
@@ -356,6 +384,10 @@
 // Invokes when clients request NSAccessibilityChildrenAttribute
 @property (nullable, copy) NSArray *accessibilityChildren NS_AVAILABLE_MAC(10_10);
 
+// Returns an array of children UIElements ordered for linear navigation.
+// This array should match all UIElements found in accessibilityChildren, but in an order that's more suitable for navigation
+@property (nullable, copy) NSArray <id<NSAccessibilityElement>> *accessibilityChildrenInNavigationOrder NS_AVAILABLE_MAC(10_13);
+
 // UIElement for search field clear button
 // Invokes when clients request NSAccessibilityClearButtonAttribute
 @property (nullable, strong) id accessibilityClearButton NS_AVAILABLE_MAC(10_10);
@@ -388,6 +420,13 @@
 // Invokes when clients request NSAccessibilityRequiredAttribute
 @property (getter=isAccessibilityRequired) BOOL accessibilityRequired NS_AVAILABLE_MAC(10_12);
 
+/*
+ * @brief Returns an array of custom rotors. Custom rotors are lists of
+ * items of a specific category. For example, a "Headings" rotor would
+ * return a list of headings a given document.
+ */
+@property (copy) NSArray<NSAccessibilityCustomRotor *> *accessibilityCustomRotors API_AVAILABLE(macos(10.13));
+
 #pragma mark Application
 
 // Returns YES if the element is focused (generally, accessibilityFocused is equivalent to the
@@ -759,6 +798,9 @@
 @property (getter = isAccessibilityMinimized) BOOL accessibilityMinimized NS_AVAILABLE_MAC(10_10);
 
 #pragma mark Actions
+
+@property (nullable, copy) NSArray<NSAccessibilityCustomAction *> *accessibilityCustomActions NS_AVAILABLE_MAC(10_13);
+
 // Invokes when clients perform NSAccessibilityCancelAction
 - (BOOL)accessibilityPerformCancel NS_AVAILABLE_MAC(10_10);
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h	2017-05-25 22:46:18.000000000 -0400
@@ -87,7 +87,7 @@
 
 @property (readonly) float currentValue;
 
-@property (nullable, assign) id<NSAnimationDelegate> delegate;
+@property (nullable, weak) id<NSAnimationDelegate> delegate;
 
 @property (copy) NSArray<NSNumber *> *progressMarks;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimationContext.h	2017-05-25 22:46:19.000000000 -0400
@@ -30,7 +30,7 @@
 + (void)beginGrouping;
 + (void)endGrouping;
 
-+ (NSAnimationContext *)currentContext;
+@property (class, readonly, strong) NSAnimationContext *currentContext;
 
 @property NSTimeInterval duration;
 @property (nullable, strong) CAMediaTimingFunction *timingFunction NS_AVAILABLE_MAC(10_7);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAppearance.h	2017-05-25 22:46:19.000000000 -0400

 // Setting and identifying the current appearance in the thread.
-+ (NSAppearance *)currentAppearance;
-+ (void)setCurrentAppearance:(nullable NSAppearance *)appearance; // nil is valid and indicates the default appearance.
+@property (class, null_resettable, strong) NSAppearance *currentAppearance; // setting to nil indicates the default appearance
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2017-03-03 20:14:11.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2017-05-25 22:46:18.000000000 -0400


@@ -176,14 +175,14 @@
 
 APPKIT_EXTERN __kindof NSApplication * __null_unspecified NSApp;
 
-+ (__kindof NSApplication *)sharedApplication;
-@property (nullable, assign) id<NSApplicationDelegate> delegate;
+@property (class, readonly, strong) __kindof NSApplication *sharedApplication;
+@property (nullable, weak) id<NSApplicationDelegate> delegate;
 - (void)hide:(nullable id)sender;
 - (void)unhide:(nullable id)sender;
 - (void)unhideWithoutActivation;
 - (nullable NSWindow *)windowWithWindowNumber:(NSInteger)windowNum;
-@property (nullable, readonly, assign) NSWindow *mainWindow;
-@property (nullable, readonly, assign) NSWindow *keyWindow;
+@property (nullable, readonly, weak) NSWindow *mainWindow;
+@property (nullable, readonly, weak) NSWindow *keyWindow;
 @property (getter=isActive, readonly) BOOL active;
 @property (getter=isHidden, readonly) BOOL hidden;
 @property (getter=isRunning, readonly) BOOL running;

@@ -337,6 +335,11 @@
             this return value is for delegates who need to provide document modal alerts (sheets) in order to decide whether to quit.
 */
 - (NSApplicationTerminateReply)applicationShouldTerminate:(NSApplication *)sender;
+
+/* This will be called for any URLs your application is asked to open. This includes URL types (CFBundleURLTypes) defined in your Info.plist, and Document types (CFBundleDocumentTypes) that have no associated NSDocument class. Document URLs that have an associated NSDocument class will be opened through NSDocumentController. If this is implemented, application:openFiles: and application:openFile: will not be called.
+ */
+- (void)application:(NSApplication *)application openURLs:(NSArray<NSURL *> *)urls NS_AVAILABLE_MAC(10_13);
+
 - (BOOL)application:(NSApplication *)sender openFile:(NSString *)filename;
 - (void)application:(NSApplication *)sender openFiles:(NSArray<NSString *> *)filenames;
 - (BOOL)application:(NSApplication *)sender openTempFile:(NSString *)filename;
@@ -430,34 +433,22 @@
 @property (nullable, strong) id servicesProvider;
 @end
 
+/* Optional keys in -orderFrontStandardAboutPanelWithOptions: optionsDictionary */
+typedef NSString * NSAboutPanelOptionKey NS_STRING_ENUM;
+/// NSAttributedString displayed in the info area of the panel. If not specified, contents obtained from "Credits.rtf" in [NSBundle mainBundle]; if not available, blank.
+APPKIT_EXTERN NSAboutPanelOptionKey const NSAboutPanelOptionCredits NS_AVAILABLE_MAC(10_13);
+/// NSString displayed in place of the default app name. If not specified, uses the value of CFBundleName (localizable). Fallback is [[NSProcessInfo processInfo] processName].
+APPKIT_EXTERN NSAboutPanelOptionKey const NSAboutPanelOptionApplicationName NS_AVAILABLE_MAC(10_13);
+/// NSImage displayed in place of NSApplicationIcon. If not specified, use [NSImage imageNamed:@"NSApplicationIcon"]; if not available, generic icon.
+APPKIT_EXTERN NSAboutPanelOptionKey const NSAboutPanelOptionApplicationIcon NS_AVAILABLE_MAC(10_13);
+/// NSString containing the build version number of the application ("58.4", "1.2d3"); displayed as "Version 58.4" or "Version 1.0 (58.4) depending on the presence of ApplicationVersion. If not specified, obtain from the CFBundleVersion key in infoDictionary; if not specified or empty string, leave blank.
+APPKIT_EXTERN NSAboutPanelOptionKey const NSAboutPanelOptionVersion NS_AVAILABLE_MAC(10_13);
+/// NSString displayed as the marketing version  ("1.0", "Mac OS X", "3", "WebObjects 3.5", ...), before the build version. If not specified, obtain from CFBundleShortVersionString key in infoDictionary. Prefixed with word "Version" if it looks like a number.
+APPKIT_EXTERN NSAboutPanelOptionKey const NSAboutPanelOptionApplicationVersion NS_AVAILABLE_MAC(10_13);
+
 @interface NSApplication(NSStandardAboutPanel)
 - (void)orderFrontStandardAboutPanel:(nullable id)sender;

-/*
- ** runModalForWindow:relativeToWindow: was deprecated in Mac OS 10.0.  
- ** Please use -[NSWindow beginSheet:completionHandler:] instead
+/* -runModalForWindow:relativeToWindow: was deprecated in Mac OS X 10.0. Please use -[NSWindow beginSheet:completionHandler:] instead.
  */
-- (NSInteger)runModalForWindow:(null_unspecified NSWindow *)window relativeToWindow:(null_unspecified NSWindow *)docWindow NS_DEPRECATED_MAC(10_0, 10_0);
+- (NSInteger)runModalForWindow:(null_unspecified NSWindow *)window relativeToWindow:(null_unspecified NSWindow *)docWindow NS_DEPRECATED_MAC(10_0, 10_0, "Use -[NSWindow beginSheet:completionHandler:] instead");
 
-/* 
- ** beginModalSessionForWindow:relativeToWindow: was deprecated in Mac OS 10.0.
- ** Please use -[NSWindow beginSheet:completionHandler:] instead
+/* -beginModalSessionForWindow:relativeToWindow: was deprecated in Mac OS X 10.0. Please use -[NSWindow beginSheet:completionHandler:] instead.
  */
-- (NSModalSession)beginModalSessionForWindow:(null_unspecified NSWindow *)window relativeToWindow:(null_unspecified NSWindow *)docWindow NS_RETURNS_INNER_POINTER NS_DEPRECATED_MAC(10_0, 10_0);
+- (NSModalSession)beginModalSessionForWindow:(null_unspecified NSWindow *)window relativeToWindow:(null_unspecified NSWindow *)docWindow NS_RETURNS_INNER_POINTER NS_DEPRECATED_MAC(10_0, 10_0, "Use -[NSWindow beginSheet:completionHandler:] instead");
 
-// -application:printFiles: was deprecated in Mac OS 10.4. Implement application:printFiles:withSettings:showPrintPanels: in your application delegate instead.
+/* -application:printFiles: was deprecated in Mac OS X 10.4. Implement application:printFiles:withSettings:showPrintPanels: in your application delegate instead.
+ */
 - (void)application:(null_unspecified NSApplication *)sender printFiles:(null_unspecified NSArray<NSString *> *)filenames NS_DEPRECATED_MAC(10_3, 10_4);
 
-/* These constants are deprecated in 10.9 and will be formally deprecated in the following release */
+/* These constants were informally deprecated in OS X 10.9. */
 enum {
     NSRunStoppedResponse NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSModalResponseStop instead") = (-1000),
     NSRunAbortedResponse NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSModalResponseAbort instead") = (-1001),
     NSRunContinuesResponse NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSModalResponseContinue instead") = (-1002)
 };
 
-/* These methods are deprecated in 10.9 and will be formally deprecated in the following release.
- NSWindow's -beginSheet:completionHandler: and -endSheet:returnCode: should be used instead.
- NSApplication's -beginSheet:modalForWindow:modalDelegate:didEndSelector:contextInfo: will continue to work as it previously did, leaking contextInfo and failing when there is already an existing sheet.
+/* These methods were informally deprecated in OS X 10.9.  NSWindow's -beginSheet:completionHandler: and -endSheet:returnCode: should be used instead.  NSApplication's -beginSheet:modalForWindow:modalDelegate:didEndSelector:contextInfo: will continue to work as it previously did, leaking contextInfo and failing when there is already an existing sheet.
  */
 - (void)beginSheet:(NSWindow *)sheet modalForWindow:(NSWindow *)docWindow modalDelegate:(nullable id)modalDelegate didEndSelector:(nullable SEL)didEndSelector contextInfo:(null_unspecified void *)contextInfo NS_DEPRECATED_MAC(10_0, 10_10, "Use -[NSWindow beginSheet:completionHandler:] instead");
 - (void)endSheet:(NSWindow *)sheet NS_DEPRECATED_MAC(10_0, 10_10, "Use -[NSWindow endSheet:] instead");
 - (void)endSheet:(NSWindow *)sheet returnCode:(NSInteger)returnCode NS_DEPRECATED_MAC(10_0, 10_10, "Use -[NSWindow endSheet:returnCode:] instead");

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h	2017-05-25 22:46:18.000000000 -0400
@@ -181,10 +175,10 @@

+- (void)appendBezierPathWithCGGlyph:(CGGlyph)glyph inFont:(NSFont *)font NS_AVAILABLE_MAC(10_13);
+- (void)appendBezierPathWithCGGlyphs:(const CGGlyph *)glyphs count:(NSInteger)count inFont:(NSFont *)font NS_AVAILABLE_MAC(10_13);
+

@@ -195,6 +189,11 @@
  
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h	2017-05-25 22:46:18.000000000 -0400

@@ -66,7 +66,7 @@
 
 /* Get and set the content view for the box. Note that subviews added to the NSBox will be really added as subviews of the contentView.
  */
-@property (nullable, assign) __kindof NSView *contentView;
+@property (nullable, strong) __kindof NSView *contentView;
 
 /* Transparent boxes do not draw anything.  Subview drawing is unaffected.  The 'transparent' property corresponds to the binding 'NSTransparentBinding'.
  */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowser.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowser.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowser.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowser.h	2017-05-25 22:46:18.000000000 -0400

@@ -134,7 +137,7 @@
 @property (nullable) SEL doubleAction;
 - (void)setCellClass:(Class)factoryId;
 @property (null_resettable, strong) id /* NSCell * */ cellPrototype;
-@property (nullable, assign) id<NSBrowserDelegate> delegate;
+@property (nullable, weak) id<NSBrowserDelegate> delegate;
 @property BOOL reusesColumns;
 
 @property BOOL hasHorizontalScroller;
@@ -209,7 +212,7 @@
 
 /* Returns the index path of the item selected in the browser, or nil if there is no selection. The setter sets the browser's selection to the item at path. Throws an exception if the path is invalid. This method can only be used if the delegate implements the item data source methods.
  */
-@property (copy) NSIndexPath *selectionIndexPath NS_AVAILABLE_MAC(10_6);
+@property (nullable, copy) NSIndexPath *selectionIndexPath NS_AVAILABLE_MAC(10_6);
 
 /* Returns the index paths of all items selected in the browser. The setter sets the browser's selection to the specified index paths. Throws an exception if any of the paths are invalid. This method can only be used if the delegate implements the item data source methods.
  */
@@ -463,7 +466,7 @@
 
 /* The delegate can support file promise drags by adding NSFilesPromisePboardType to the pasteboard in browser:writeRowsWithIndexes:inColumn:toPasteboard:. NSBrowser implements -namesOfPromisedFilesDroppedAtDestination: to return the results of this data source method.  This method should returns an array of filenames for the created files (filenames only, not full paths).  The URL represents the drop location.  For more information on file promise dragging, see documentation on the NSDraggingSource protocol and -namesOfPromisedFilesDroppedAtDestination:. You do not need to implement this method for your browser to be a drag source.
  */
-- (NSArray<NSString *> *)browser:(NSBrowser *)browser namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedRowsWithIndexes:(NSIndexSet *)rowIndexes inColumn:(NSInteger)column NS_AVAILABLE_MAC(10_5);
+- (NSArray<NSString *> *)browser:(NSBrowser *)browser namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedRowsWithIndexes:(NSIndexSet *)rowIndexes inColumn:(NSInteger)column NS_DEPRECATED_MAC(10_5, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 /* The delegate can control if some particular rows can be dragged or not for a particular event. You do not need to implement this method for your browser to be a drag source. 
  */
@@ -494,7 +497,7 @@
 /* Optional - Type select support
     Implement this method if you want to control the string that is used for type selection. You may want to change what is searched for based on what is displayed, or simply return an empty string for that row and/or column to not be searched. You can also return 'nil' if the cell does not contain any text. By default, all cells with text in them are searched. The default value when this delegate method is not implemented is the stringValue for the cell at that location.
  */
-- (NSString *)browser:(NSBrowser *)browser typeSelectStringForRow:(NSInteger)row inColumn:(NSInteger)column NS_AVAILABLE_MAC(10_5);
+- (nullable NSString *)browser:(NSBrowser *)browser typeSelectStringForRow:(NSInteger)row inColumn:(NSInteger)column NS_AVAILABLE_MAC(10_5);
 
 /* Optional - Type select support
     Implement this method if you would like to prevent a type select from happening based on the current event and current search string. Generally, this will be called from keyDown: and the event will be a key event. The search string will be nil if no type select has began. 

 @interface NSButtonCell(NSDeprecated)
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h	2017-05-25 22:46:18.000000000 -0400

+typedef NSControlStateValue NSCellStateValue /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValue", 10_0, 10_13)*/;
+static const NSControlStateValue NSMixedState /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueMixed", 10_0, 10_13)*/ = NSControlStateValueMixed;
+static const NSControlStateValue NSOffState /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueOff", 10_0, 10_13)*/ = NSControlStateValueOff;
+static const NSControlStateValue NSOnState /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueOn", 10_0, 10_13)*/ = NSControlStateValueOn;
 
@@ -228,7 +231,7 @@
 - (NSRect)drawingRectForBounds:(NSRect)rect;
 @property (readonly) NSSize cellSize;
 - (NSSize)cellSizeForBounds:(NSRect)rect;
-- (NSColor *)highlightColorWithFrame:(NSRect)cellFrame inView:(NSView *)controlView;
+- (nullable NSColor *)highlightColorWithFrame:(NSRect)cellFrame inView:(NSView *)controlView;
 - (void)calcDrawInfo:(NSRect)rect;
 - (NSText *)setUpFieldEditorAttributes:(NSText *)textObj;
 - (void)drawInteriorWithFrame:(NSRect)cellFrame inView:(NSView *)controlView;
@@ -247,7 +250,7 @@
 
 @property (nullable, strong) NSMenu *menu;
 - (nullable NSMenu *)menuForEvent:(NSEvent *)event inRect:(NSRect)cellFrame ofView:(NSView *)view;
-+ (nullable NSMenu *)defaultMenu;
+@property (class, readonly, nullable, strong) NSMenu *defaultMenu;
 
 @property BOOL sendsActionOnEndEditing;
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h	2017-05-25 22:46:18.000000000 -0400
@@ -55,7 +55,7 @@
 
 @property (copy) NSColor *backgroundColor;
 @property BOOL drawsBackground;
-@property (nullable, assign) __kindof NSView *documentView;
+@property (nullable, strong) __kindof NSView *documentView;
 @property (readonly) NSRect documentRect;
 @property (nullable, strong) NSCursor *documentCursor;
 @property (readonly) NSRect documentVisibleRect;

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h	2017-05-25 22:46:19.000000000 -0400

@@ -80,7 +82,7 @@
 
 /* If your header contains a button that's set up to toggle section collapse, wire this outlet to it.  This enables CollectionView to automatically show and hide the button, based on whether the section's items all fit.
 */
-@property (nullable, assign) IBOutlet NSButton *sectionCollapseButton NS_AVAILABLE_MAC(10_12);
+@property (nullable, weak) IBOutlet NSButton *sectionCollapseButton NS_AVAILABLE_MAC(10_12);
 
 @end
 
@@ -110,7 +112,7 @@
 
 /* Non-retained backlink to the containing CollectionView.
 */
-@property (readonly) NSCollectionView *collectionView;
+@property (readonly, nullable, weak) NSCollectionView *collectionView;
 
 /* Whether the item is part of its collectionView's current selection.
 */
@@ -122,11 +124,11 @@
 
 /* Convenience outlet to the item's primary NSImageView (if any).
 */
-@property (nullable, assign) IBOutlet NSImageView *imageView NS_AVAILABLE_MAC(10_7);
+@property (nullable, weak) IBOutlet NSImageView *imageView NS_AVAILABLE_MAC(10_7);
 
 /* Convenience outlet to the item's primary NSTextField (if any).
 */
-@property (nullable, assign) IBOutlet NSTextField *textField NS_AVAILABLE_MAC(10_7);
+@property (nullable, weak) IBOutlet NSTextField *textField NS_AVAILABLE_MAC(10_7);
 
 /* Multi-image drag and drop support. The default implementation will return an array of up to two NSDraggingImageComponent instances -- one for the imageView and another for the textField (if not nil). This methods can be subclassed and overridden to provide a custom set of NSDraggingImageComponents to create the drag image. Note: the component frames are relative to a coordinate system that has its origin at the bottom left, so you need to take into account the flippedness of your view when computing the component frames.
 */

@@ -209,6 +212,10 @@
 */
 @property (nullable, weak) id<NSCollectionViewDataSource> dataSource NS_AVAILABLE_MAC(10_11);
 
+/* An optional assistant to the CollectionView's 'dataSource' (potentially the same object), that receives notifications conducive to managing item data pre-fetching.
+*/
+@property (nullable, weak) id<NSCollectionViewPrefetching> prefetchDataSource NS_AVAILABLE_MAC(10_13);
+


+
+@protocol NSCollectionViewPrefetching <NSObject>
+
+@required
+
+/* Notifies your 'prefetchDataSource' that items at the specified 'indexPaths' are likely to be instantiated and displayed soon.  The CollectionView sends this as early as possible, to give your 'prefetchDataSource' the opportunity to begin acquiring any resources such as thumbnail images or metadata that you might need in order to prepare the item's content for display.  The given 'indexPaths' are sorted by the order in which they are likely to be needed.
+*/
+- (void)collectionView:(NSCollectionView *)collectionView prefetchItemsAtIndexPaths:(NSArray<NSIndexPath *> *)indexPaths;
+
+@optional
+
+/* Notifies your 'prefetchDataSource' that items at the specified 'indexPaths', for which the CollectionView previously sent -collectionView:prefetchItemsAtIndexPaths:, are no longer expected to be displayed.  This is a good opportunity to cancel any pending resource fetches you've initiated for the items, if possible and worthwhile.  This is only sent for items that don't end up being displayed; CollectionView doesn't cancel prefetching for items that it actually instantiates and shows.
+*/
+- (void)collectionView:(NSCollectionView *)collectionView cancelPrefetchingForItemsAtIndexPaths:(NSArray<NSIndexPath *> *)indexPaths;
 
 @end
 
-- (NSArray<NSString *> *)collectionView:(NSCollectionView *)collectionView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropURL forDraggedItemsAtIndexPaths:(NSSet<NSIndexPath *> *)indexPaths NS_AVAILABLE_MAC(10_11);
+- (NSArray<NSString *> *)collectionView:(NSCollectionView *)collectionView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropURL forDraggedItemsAtIndexPaths:(NSSet<NSIndexPath *> *)indexPaths NS_DEPRECATED_MAC(10_11, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 /* Old Form (Single Section Only) */
-- (NSArray<NSString *> *)collectionView:(NSCollectionView *)collectionView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropURL forDraggedItemsAtIndexes:(NSIndexSet *)indexes NS_AVAILABLE_MAC(10_6);
+- (NSArray<NSString *> *)collectionView:(NSCollectionView *)collectionView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropURL forDraggedItemsAtIndexes:(NSIndexSet *)indexes NS_DEPRECATED_MAC(10_6, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 */

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,50 +1,67 @@
+typedef NS_ENUM(NSInteger, NSColorType) {
+    NSColorTypeComponentBased,  // Colors with colorSpace, and floating point color components
+    NSColorTypePattern,         // Colors with patternImage
+    NSColorTypeCatalog          // Colors with catalogNameComponent and colorNameComponent; these colors may have device and appearance specific representations
+};
 

++ (nullable NSColor *)colorNamed:(NSColorName)name bundle:(nullable NSBundle *)bundle NS_AVAILABLE_MAC(10_13);
++ (nullable NSColor *)colorNamed:(NSColorName)name NS_AVAILABLE_MAC(10_13);
 
 
@@ -94,13 +113,39 @@
+/* Return the type of the color, which in turn determines which accessors are valid for this color. It's an exception-raising error to use properties that are not valid for a color; so, before using a given accessor on a color, call colorUsingType: to convert the color to the appropriate type. Or, if wanting to use colorSpace-specific accessors such as redComponent, convert to the desired colorSpace with colorUsingColorSpace:.
+ 
+ Note that as of macOS 10.13, the new APIs type and colorUsingType: replace colorSpaceName and colorUsingColorSpaceName: as the funnel APIs for determining the type of color.  In code destined to run on 10.13 and newer systems, subclassers are encouraged to implement these two rather than the older colorSpaceName based methods.
+ */
+@property (readonly) NSColorType type NS_AVAILABLE_MAC(10_13);
 
+/* Convert the color to a color of different type; return nil if conversion is not possible.
+ */
+- (nullable NSColor *)colorUsingType:(NSColorType)type NS_AVAILABLE_MAC(10_13);

@@ -118,6 +163,11 @@
 @property (class, strong, readonly) NSColor *alternateSelectedControlColor;      // Similar to selectedControlColor; for use in lists and tables
 @property (class, strong, readonly) NSColor *alternateSelectedControlTextColor;  // Similar to selectedControlTextColor; see alternateSelectedControlColor
 
 @property (class, strong, readonly) NSArray<NSColor *> *controlAlternatingRowBackgroundColors;  // Standard colors for alternating colored rows in tables and lists (for instance, light blue/white; don't assume just two colors)
 
 
+/* Some colors that are used by system elements and applications. Like the above dynamic system colors, these return catalog colors whose values may vary between different appearances and releases.  Do not make assumptions about the color spaces or actual colors used.
+ */
+@property (class, strong, readonly) NSColor *systemRedColor NS_AVAILABLE_MAC(10_10);
+@property (class, strong, readonly) NSColor *systemGreenColor NS_AVAILABLE_MAC(10_10);
+@property (class, strong, readonly) NSColor *systemBlueColor NS_AVAILABLE_MAC(10_10);
+@property (class, strong, readonly) NSColor *systemOrangeColor NS_AVAILABLE_MAC(10_10);
+@property (class, strong, readonly) NSColor *systemYellowColor NS_AVAILABLE_MAC(10_10);
+@property (class, strong, readonly) NSColor *systemBrownColor NS_AVAILABLE_MAC(10_10);
+@property (class, strong, readonly) NSColor *systemPinkColor NS_AVAILABLE_MAC(10_10);
+@property (class, strong, readonly) NSColor *systemPurpleColor NS_AVAILABLE_MAC(10_10);
+@property (class, strong, readonly) NSColor *systemGrayColor NS_AVAILABLE_MAC(10_10);
 
+
+@property (class, readonly) NSControlTint currentControlTint;   // returns current system control tint
 
 + (NSColor *)colorForControlTint:(NSControlTint)controlTint;	// pass in valid tint to get rough color matching. returns default if invalid tint
 
@@ -185,26 +249,6 @@
 - (void)setFill;
 - (void)setStroke;
 
-/* Get the color space of the color. Should be implemented by subclassers.
-*/
-@property (readonly, copy) NSString *colorSpaceName;
-
-
-/* Convert the color to another colorspace, using a colorspace name. This may return nil if the specified conversion cannot be done. The abstract implementation of this method returns the receiver if the specified colorspace matches that of the receiver; otherwise it returns nil. Subclassers who can convert themselves to other colorspaces override this method to do something better.
-
-The version of this method which takes a device description allows the color to specialize itself for the given device.  Device descriptions can be obtained from windows, screens, and printers with the "deviceDescription" method.
-
-If device is nil then the current device (as obtained from the currently lockFocus'ed view's window or, if printing, the current printer) is used. The method without the device: argument passes nil for the device.
-
-If colorSpace is nil, then the most appropriate color space is used.
-*/ 
-- (nullable NSColor *)colorUsingColorSpaceName:(NSString *)colorSpace;
-- (nullable NSColor *)colorUsingColorSpaceName:(nullable NSString *)colorSpace device:(nullable NSDictionary<NSString *, id> *)deviceDescription;
-
-
-/* colorUsingColorSpace: will convert existing color to a new colorspace and create a new color, which will likely have different component values but look the same. It will return the same color if the colorspace is already the same as the one specified.  Will return nil if conversion is not possible.
-*/
-- (nullable NSColor *)colorUsingColorSpace:(NSColorSpace *)space;
 
 
 /* Blend using the NSCalibratedRGB color space. Both colors are converted into the calibrated RGB color space, and they are blended by taking fraction of color and 1 - fraction of the receiver. The result is in the calibrated RGB color space. If the colors cannot be converted into the calibrated RGB color space the blending fails and nil is returned.
@@ -277,11 +329,6 @@
 - (void)writeToPasteboard:(NSPasteboard *)pasteBoard;
 
 
-/* Pattern methods. Note that colorWithPatternImage: mistakenly returns a non-autoreleased color in 10.1.x and earlier. This has been fixed in (NSAppKitVersionNumber >= NSAppKitVersionNumberWithPatternColorLeakFix), for apps linked post-10.1.x.
-*/
-+ (NSColor *)colorWithPatternImage:(NSImage*)image;
-
 /* Draws the color and adorns it to indicate the type of color. Used by colorwells, swatches, and other UI objects that need to display colors. Implementation in NSColor simply draws the color (with an indication of transparency if the color isn't fully opaque); subclassers can draw more stuff as they see fit.
 */
 - (void)drawSwatchInRect:(NSRect)rect;

+/* Get the color space name of the color. Note that here "color space name" doesn't refer to the name of an NSColorSpace, but rather an older way to distinguish the color type of different types of colors, as described at the top of this file. Should be implemented by subclassers for code destined to run on 10.12 or earlier. Newer code can choose to implement type instead.  This method will be deprecated in the near future.
+ */
+@property (readonly, copy) NSColorSpaceName colorSpaceName;
+

+- (nullable NSColor *)colorUsingColorSpaceName:(nullable NSColorSpaceName)name device:(nullable NSDictionary<NSDeviceDescriptionKey, id> *)deviceDescription;
+- (nullable NSColor *)colorUsingColorSpaceName:(NSColorSpaceName)name;
+
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h	2016-11-28 23:51:08.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h	2017-05-25 22:46:19.000000000 -0400
@@ -51,6 +51,9 @@
 /// Whether or not the picker should allow picking a color with non-1.0 alpha. Defaults to `!NSColor.ignoresAlpha`.
 @property BOOL showsAlpha;
 
+/// Controls the color spaces that the receiver is able to produce. If a color outside of the allowed spaces are displayed or selected, it will first be converted to the first color space in the array. `nil` signifies any color space is allowed. Empty array is an invalid value and will raise an exception if set. Defaults to `nil`.
+@property (copy, nullable) NSArray<NSColorSpace *> *allowedColorSpaces NS_AVAILABLE_MAC(10_13);
+
 /// The color list displayed in the list color picker. Defaults to the standard system color list. Setting a custom color list will disable the additional tints/shades that appear on long-press.
 @property (strong, null_resettable) NSColorList *colorList;
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h	2017-05-25 22:46:18.000000000 -0400
@@ -65,10 +65,10 @@
 
 @property BOOL completes;
 
-@property (nullable, assign) id<NSComboBoxDelegate> delegate;
+@property (nullable, weak) id<NSComboBoxDelegate> delegate;
 
 /* The dataSource will only be used when usesDataSource is YES */
-@property (nullable, assign) id<NSComboBoxDataSource> dataSource;
+@property (nullable, weak) id<NSComboBoxDataSource> dataSource;
 
 /* These methods can only be used when usesDataSource is NO */
 - (void)addItemWithObjectValue:(id)object;


diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h	2017-05-25 22:46:18.000000000 -0400
@@ -36,26 +37,26 @@
  
  This method returns nil if the currently displayed cursor could not be fetched.
  */
-+ (nullable NSCursor *)currentSystemCursor NS_AVAILABLE_MAC(10_6);
+@property (class, readonly, nullable, strong) NSCursor *currentSystemCursor NS_AVAILABLE_MAC(10_6);
 
@@ -72,12 +73,12 @@
 - (void)push;
 - (void)pop;
 - (void)set;
-- (void)setOnMouseExited:(BOOL)flag;
-- (void)setOnMouseEntered:(BOOL)flag;
-@property (getter=isSetOnMouseExited, readonly) BOOL setOnMouseExited;
-@property (getter=isSetOnMouseEntered, readonly) BOOL setOnMouseEntered;
-- (void)mouseEntered:(NSEvent *)event;
-- (void)mouseExited:(NSEvent *)event;
+- (void)setOnMouseExited:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_13, "setOnMouseExited is unused and should not be called");
+- (void)setOnMouseEntered:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_13, "setOnMouseEntered is unused and should not be called");
+@property (getter=isSetOnMouseExited, readonly) BOOL setOnMouseExited NS_DEPRECATED_MAC(10_0, 10_13, "isSetOnMouseExited is unused");
+@property (getter=isSetOnMouseEntered, readonly) BOOL setOnMouseEntered NS_DEPRECATED_MAC(10_0, 10_13, "isSetOnMouseEntered is unused");
+- (void)mouseEntered:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_13, "mouseEntered: is unused and should not be called");
+- (void)mouseExited:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_13, "mouseExited: is unused and should not be called");
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h	2017-05-25 22:46:18.000000000 -0400
@@ -59,7 +59,7 @@
 
 #pragma mark *** Delegate ***
 
-@property (nullable, assign) id<NSDatePickerCellDelegate> delegate;
+@property (nullable, weak) id<NSDatePickerCellDelegate> delegate;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h	2017-05-25 22:46:18.000000000 -0400

@@ -110,7 +110,7 @@
 
 #pragma mark *** Delegate ***
 
-@property (nullable, assign) id<NSDatePickerCellDelegate> delegate;
+@property (nullable, weak) id<NSDatePickerCellDelegate> delegate;
 
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h	2017-05-25 22:46:19.000000000 -0400
@@ -56,7 +56,7 @@
 
 /* -owner will return NSApp for the application dock tile, or the NSWindow for a mini window dock tile.
 */
-@property (readonly, assign) id owner;
+@property (readonly, weak) id owner;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h	2017-05-25 22:46:18.000000000 -0400
@@ -655,6 +657,28 @@
  */
 @property (readonly, strong) NSPrintOperation *PDFPrintOperation NS_AVAILABLE_MAC(10_9);
 
+#pragma mark *** Sharing ***
+
+/* If YES, allows this instance to be shared via NSDocumentController's standard Share menu. If NO, the standard Share menu will be disabled when this document is targeted.
+ 
+ By default, this returns the same value as [[self class] autosavesInPlace].
+ */
+@property (readonly) BOOL allowsDocumentSharing NS_AVAILABLE_MAC(10_13);
+
+/* Share the document's file using the given NSSharingService. First, ensure the document is in a state where it can be properly shared by the given service by saving or relocating the receiver's file, if necessary. Then perform the given sharing service with 'self.fileURL' as the only item. When sharing is complete or fails, invoke the completion handler indicating whether the operation was successful.
+ 
+ The default implementation of this method first ensures the document is saved by autosaving the document if possible, or else presenting the user with a save panel. If the given sharing service has the name NSSharingServiceNameCloudSharing, then it also ensures that file is located in an appropriate container for sharing (e.g. iCloud Drive). When the sharing service finishes, it displays an errors returned by the NSSharingService, then invokes the completion handler, passing a boolean indicating whether sharing succeeded or not.
+ 
+ If the given sharing service had a delegate already set, the default implementation replaces it with its own delegate in order to get completion notifications. However, all NSSharingServiceDelegate methods will be forwarded to the original delegate as well.
+ 
+ When an NSDocument is the only item being used with NSSharingServicePicker or NSSharingServicePickerTouchBarItem, it will invoke this method instead of calling -[NSSharingService performWithItems:] directly.
+ */
+- (void)shareDocumentWithSharingService:(NSSharingService *)sharingService completionHandler:(void (^ _Nullable)(BOOL success))completionHandler NS_AVAILABLE_MAC(10_13);
+
+/* Given the NSSharingServicePicker used by an NSDocumentController-owned Share menu (either an automatically inserted one, or one returned by +[NSDocumentController standardShareMenuItem]), make any final changes before that menu is presented. Specifically, you may choose to set a custom NSSharingServicePickerDelegate to customize the construction of the resulting menu, or provide a custom NSSharingServiceDelegate for the chosen service.
+ */
+- (void)prepareSharingServicePicker:(NSSharingServicePicker *)sharingServicePicker NS_AVAILABLE_MAC(10_13);
+
 #pragma mark *** Change Management ***
 
 /* Return YES if the document has changes that have not been saved, NO otherwise, primarily determined by the history of previous invocations of -updateChangeCount:. The default implementation of this method returns NO immediately after invocation of -updateChangeCount:NSChangeCleared. It will then return YES if subsequent invocations of -updateChangeCount: have recorded a situation in which the document has changes that have not been saved. Also, it will always return YES after invocation of -updateChangeCount:NSChangeReadOtherContents, until the next invocation of -updateChangeCount:NSChangeCleared. (-updateChangeCount:NSChangeAutosaved has no effect on what the default implementation of this method returns.) Lastly, because NSDocument implements Cocoa Bindings' NSEditorRegistration informal protocol, the default implementation will return YES whenever there are registered key-value binding editors.
@@ -767,11 +791,11 @@
 
 /* Return the names of the types for which this class can be instantiated for the application to play the Editor or Viewer role. The default implementation of this method returns information derived from the application's Info.plist. You must typically override it in document classes that are dynamically loaded from plugins. NSDocumentController uses this method when presenting an open panel and when trying to figure the NSDocument subclass to instantiate when opening a particular type of document.
 */
-+ (NSArray<NSString *> *)readableTypes;
+@property (class, readonly, copy) NSArray<NSString *> *readableTypes;
 
 /* Return the names of the types which this class can save. Typically this includes types for which the application can play the Editor role, plus types than can be merely exported by the application. The default implementation of this method returns information derived from the application's Info.plist. You must typically override it in document classes that are dynamically loaded from plugins.
 */
-+ (NSArray<NSString *> *)writableTypes;
+@property (class, readonly, copy) NSArray<NSString *> *writableTypes;
 
 /* Return YES if instances of this class can be instantiated for the application to play the Editor role, NO otherwise. The default implementation of this method returns information derived from the application's Info.plist. You must typically override it in document classes that are dynamically loaded from plugins. NSDocument uses this method when presenting a save panel; in that situation all types returned by -writableTypes are presented in the standard file format popup, except the ones for which -isNativeType returns NO.
 */
@@ -800,7 +824,7 @@
 #pragma mark *** Ubiquitous Storage ***
 
 /* Return YES if instances of this class should allow the use of ubiquitous document storage. The default implementation of this method returns YES if the application has a valid ubiquity container entitlement. When this method returns YES, NSDocument may do things like add new menu items and other UI for ubiquitous documents and allow documents to be saved or moved into the default ubiquity container. You can override this method to return NO for document classes that should not include these features. */
-+ (BOOL)usesUbiquitousStorage NS_AVAILABLE_MAC(10_8);
+@property (class, readonly) BOOL usesUbiquitousStorage NS_AVAILABLE_MAC(10_8);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentController.h	2017-05-25 22:46:18.000000000 -0400

@@ -29,7 +29,7 @@
     1) Instantiate your NSDocumentController subclass in the application's main nib, or
     2) Allocate and initialize an instance of your subclass in your application delegate's applicationWillFinishLaunching: method.
 */
-+ (__kindof NSDocumentController *)sharedDocumentController;
+@property (class, readonly, strong) __kindof NSDocumentController *sharedDocumentController;
 
 /* The designated initializer. The first instance of NSDocumentController to be allocate and initialized during application launch is used as the shared document controller.
 */

@@ -193,6 +193,20 @@
 */
 - (nullable __kindof NSDocument *)duplicateDocumentWithContentsOfURL:(NSURL *)url copying:(BOOL)duplicateByCopying displayName:(nullable NSString *)displayNameOrNil error:(NSError **)outError NS_AVAILABLE_MAC(10_7);
 
+#pragma mark *** Document Sharing ***
+
+/* If YES, allows automatic insertion of a Share menu in the File menu.
+ 
+ By default, this will be YES if your application has any NSDocument subclasses for which autosavesInPlace is YES. To disable the Share menu entirely, or to enable custom placement or construction of the Share menu, applications can explicitly opt out of automatic share menu insertion by overriding this property to return NO.
+ 
+ Be aware that even if allowsAutomaticShareMenu is YES, NSDocumentController may choose not to insert the Share menu if it detects that the application already has a Share menu.
+ */
+@property (readonly) BOOL allowsAutomaticShareMenu NS_AVAILABLE_MAC(10_13);
+
+/* A menu item that can be used for sharing the current document. You would typically only use this if you make your NSDocument subclass return NO for allowsAutomaticShareMenu to do custom placement of the Share menu.
+ */
+- (NSMenuItem *)standardShareMenuItem NS_AVAILABLE_MAC(10_13);
+
 #pragma mark *** Error Presentation ***
 
 /* Methods that are declared by NSResponder and also implemented by NSDocumentController, even though for historical reasons NSDocumentController is not a subclass of NSResponder. NSDocumentController's default implementations are equivalent to NSResponder's while treating the application object as the "next responder" and forwarding error presentation messages to it.

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h	2017-05-25 22:46:18.000000000 -0400
@@ -77,7 +79,7 @@
 - (nullable id)draggingSource;
 - (NSInteger)draggingSequenceNumber;
 - (void)slideDraggedImageTo:(NSPoint)screenPoint;
-- (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination;
+- (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 /* Controls the dragging formation while the drag is over this destination. The default value is the current drag formation. */
 @property NSDraggingFormation draggingFormation NS_AVAILABLE_MAC(10_7);

@@ -119,7 +121,7 @@
 - (BOOL)performDragOperation:(id <NSDraggingInfo>)sender;
 - (void)concludeDragOperation:(nullable id <NSDraggingInfo>)sender;
 /* draggingEnded: is implemented as of Mac OS 10.5 */
-- (void)draggingEnded:(nullable id <NSDraggingInfo>)sender;
+- (void)draggingEnded:(id<NSDraggingInfo>)sender;
 /* the receiver of -wantsPeriodicDraggingUpdates should return NO if it does not require periodic -draggingUpdated messages (eg. not autoscrolling or otherwise dependent on draggingUpdated: sent while mouse is stationary) */
 - (BOOL)wantsPeriodicDraggingUpdates;
 
@@ -196,11 +198,7 @@
 
 
 @interface NSObject(NSDraggingSourceDeprecated)
-/* The following methods are informally deprecated and are only called if the source does not implement the NSDraggingSource protocol methods. These methods will be formally deprecated in a future OS release
-*/
-- (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination;
-
-// Formally deprecated
+- (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseProvider objects instead");
 - (NSDragOperation)draggingSourceOperationMaskForLocal:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_7, "Use -draggingSession:sourceOperationMaskForDraggingContext: instead");
 - (void)draggedImage:(null_unspecified NSImage *)image beganAt:(NSPoint)screenPoint NS_DEPRECATED_MAC(10_0, 10_7, "Use -draggingSession:willBeginAtPoint: instead");
 - (void)draggedImage:(null_unspecified NSImage *)image endedAt:(NSPoint)screenPoint operation:(NSDragOperation)operation NS_DEPRECATED_MAC(10_0, 10_7, "Use -draggingSession:endedAtPoint:operation: instead");
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h	2017-05-25 22:46:18.000000000 -0400

 typedef NS_ENUM(NSUInteger, NSDrawerState) {
-    NSDrawerClosedState			= 0,
-    NSDrawerOpeningState 		= 1,
-    NSDrawerOpenState 			= 2,
-    NSDrawerClosingState 		= 3
+    NSDrawerClosedState NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController") = 0,
+    NSDrawerOpeningState NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController") = 1,
+    NSDrawerOpenState NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController") = 2,
+    NSDrawerClosingState NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController") = 3
 };
 
+NS_CLASS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController")
 @interface NSDrawer : NSResponder <NSAccessibilityElement, NSAccessibility>
@@ -82,42 +83,29 @@
 
-@property (nullable, readonly, copy) NSArray<NSDrawer *> *drawers;
+@property (nullable, readonly, copy) NSArray<NSDrawer *> *drawers NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
 
 @end
 
 @protocol NSDrawerDelegate <NSObject>
 @optional
-- (BOOL)drawerShouldOpen:(NSDrawer *)sender;
-- (BOOL)drawerShouldClose:(NSDrawer *)sender;
-- (NSSize)drawerWillResizeContents:(NSDrawer *)sender toSize:(NSSize)contentSize;
-
-/* Notifications */
-- (void)drawerWillOpen:(NSNotification *)notification;
-- (void)drawerDidOpen:(NSNotification *)notification;
-- (void)drawerWillClose:(NSNotification *)notification;
-- (void)drawerDidClose:(NSNotification *)notification;
+- (BOOL)drawerShouldOpen:(NSDrawer *)sender NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+- (BOOL)drawerShouldClose:(NSDrawer *)sender NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+- (NSSize)drawerWillResizeContents:(NSDrawer *)sender toSize:(NSSize)contentSize NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+
+- (void)drawerWillOpen:(NSNotification *)notification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+- (void)drawerDidOpen:(NSNotification *)notification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+- (void)drawerWillClose:(NSNotification *)notification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+- (void)drawerDidClose:(NSNotification *)notification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
 
 @end
 
-/* Notifications */
-APPKIT_EXTERN NSNotificationName NSDrawerWillOpenNotification;
-APPKIT_EXTERN NSNotificationName NSDrawerDidOpenNotification;
-APPKIT_EXTERN NSNotificationName NSDrawerWillCloseNotification;
-APPKIT_EXTERN NSNotificationName NSDrawerDidCloseNotification;
+APPKIT_EXTERN NSNotificationName NSDrawerWillOpenNotification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+APPKIT_EXTERN NSNotificationName NSDrawerDidOpenNotification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+APPKIT_EXTERN NSNotificationName NSDrawerWillCloseNotification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
+APPKIT_EXTERN NSNotificationName NSDrawerDidCloseNotification NS_DEPRECATED_MAC(10_0, 10_13, "Drawers are deprecated; consider using NSSplitViewController");
 
 NS_ASSUME_NONNULL_END
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h	2017-05-25 22:46:18.000000000 -0400
@@ -409,7 +409,7 @@
 @property (readonly) NSEventType type;
 @property (readonly) NSEventModifierFlags modifierFlags;
 @property (readonly) NSTimeInterval timestamp;
-@property (nullable, readonly, assign) NSWindow *window;
+@property (readonly, nullable, weak) NSWindow *window;
 @property (readonly) NSInteger windowNumber;
 @property (nullable, readonly, strong) NSGraphicsContext *context NS_DEPRECATED_MAC(10_0, 10_12, "This method always returns nil. If you need access to the current drawing context, use [NSGraphicsContext currentContext] inside of a draw operation.");
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h	2017-05-25 22:46:19.000000000 -0400

@@ -37,7 +37,7 @@
 
 /* A view must register what types it accepts via -registerForDraggedTypes:. Use this class method to get the file promise drag types that NSFilePromiseReceiver can accept, in order to register a view to accept promised files.
  */
-+ (NSArray<NSString *> *)readableDraggedTypes;
+@property (class, readonly, copy) NSArray<NSString *> *readableDraggedTypes;
 
 /* The UTI of the file types promised (Note: The count of fileTypes should tell you the number of promised files, however, that is not guaranteed. Historically, some legacy file promisers only list each unique fileType once and write one or more files per type.
  */


diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2017-05-25 22:46:18.000000000 -0400

@@ -142,24 +117,18 @@
 
+/********* Glyph metrics *********/
+- (NSRect)boundingRectForCGGlyph:(CGGlyph)glyph NS_AVAILABLE_MAC(10_13);
+- (NSSize)advancementForCGGlyph:(CGGlyph)glyph NS_AVAILABLE_MAC(10_13);
 
+- (void)getBoundingRects:(NSRectArray)bounds forCGGlyphs:(const CGGlyph *)glyphs count:(NSUInteger)glyphCount NS_AVAILABLE_MAC(10_13);
+- (void)getAdvancements:(NSSizeArray)advancements forCGGlyphs:(const CGGlyph *)glyphs count:(NSUInteger)glyphCount NS_AVAILABLE_MAC(10_13);
 
  
 /********* Deprecated API *********/
+// NSGlyph and related API are soft deprecated. They will be formally deprecated in a future version. Use CGGlyph-based TextKit API instead
+typedef unsigned int NSGlyph; // Use CGGlyph instead
+
+enum {
+    NSControlGlyph = 0x00FFFFFF, // Deprecated. Use NSGlyphPropertyControlCharacter instead
+    NSNullGlyph = 0x0 // Deprecated. Use NSGlyphPropertyNull instead
+};
+
+// NSFontRenderingMode-related API is now deprecated.
+/********* Screen Font Rendering Mode *********/
+typedef NS_ENUM(NSUInteger, NSFontRenderingMode) {
+    NSFontDefaultRenderingMode = 0, // Determines the actual mode based on the user preference settings
+    NSFontAntialiasedRenderingMode = 1, // Antialiased, floating-point advancements rendering mode (synonym to printerFont)
+    NSFontIntegerAdvancementsRenderingMode = 2, // integer advancements rendering mode
+    NSFontAntialiasedIntegerAdvancementsRenderingMode = 3 // Antialiased, integer advancements rendering mode
+};
+
+typedef NS_ENUM(NSUInteger, NSMultibyteGlyphPacking) {
+    NSNativeShortGlyphPacking NS_ENUM_DEPRECATED_MAC(10_0, 10_13) = 5
+} NS_ENUM_DEPRECATED_MAC(10_0, 10_13);
+
+APPKIT_EXTERN NSInteger NSConvertGlyphsToPackedGlyphs(NSGlyph * __nonnull glBuf, NSInteger count, NSMultibyteGlyphPacking packing, char * __nonnull packedGlyphs) NS_DEPRECATED_MAC(10_0, 10_13);
+
+@interface NSFont (NSFont_Deprecated)
+- (NSGlyph)glyphWithName:(NSString *)name;
+- (NSRect)boundingRectForGlyph:(NSGlyph)glyph; // Deprecated. Use -boundingRectForCGGlyph: instead
+- (NSSize)advancementForGlyph:(NSGlyph)glyph; // Deprecated. Use -advancementForCGGlyph: instead
+
+// bulk query
+- (void)getBoundingRects:(NSRectArray)bounds forGlyphs:(const NSGlyph *)glyphs count:(NSUInteger)glyphCount; // Deprecated. Use -getBoundingRects:forCGGlyphs:count: instead
+- (void)getAdvancements:(NSSizeArray)advancements forGlyphs:(const NSGlyph *)glyphs count:(NSUInteger)glyphCount; // Deprecated. Use -getAdvancements:forCGGlyphs:count: insteda
+- (void)getAdvancements:(NSSizeArray)advancements forPackedGlyphs:(const void *)packedGlyphs length:(NSUInteger)length; // Deprecated. Use -getAdvancements:forCGGlyphs:count: instead
+
+/********* Rendering mode *********/
+@property (readonly, copy) NSFont *printerFont;
+@property (readonly, copy) NSFont *screenFont;
+- (NSFont *)screenFontWithRenderingMode:(NSFontRenderingMode)renderingMode;
+@property (readonly) NSFontRenderingMode renderingMode;
+@end
+
+NS_ASSUME_NONNULL_END
+
 // The remaining portion is deprecated on Mac OS X 10.4 and Later.
 #if !__LP64__
 #if MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_4
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontAssetRequest.h	2017-05-25 22:46:18.000000000 -0400
@@ -0,0 +1,57 @@
+/*
+	NSFontAssetRequest.h
+	Application Kit
+	Copyright (c) 2017, Apple Inc.
+	All rights reserved.
+*/
+
+#import <Foundation/NSObject.h>
+#import <Foundation/NSArray.h>
+#import <Foundation/NSProgress.h>
+#import <AppKit/AppKitDefines.h>
+
+#if __OBJC2__
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_OPTIONS(NSUInteger, NSFontAssetRequestOptions) {
+    NSFontAssetRequestOptionUsesStandardUI = 1 << 0, // Use standard system UI for downloading.
+} NS_ENUM_AVAILABLE_MAC(10_13);
+
+/*
+ The NSFontAssetRequest class is used to interact with the on demand font assets.
+
+ The purpose of the system is to allow an application to download certain font assets on demand, when they are required. This also means that the system can purge any asset from disk when it is no longer required, which will save disk space. This class describes which assets are required, makes the request and reports progress, allows the app to specify how long during its execution that they are required.
+
+ Assets are downloaded into the application container for sandboxed applications, or shared by all applications for non-sandboxed applications, and are made available via the standard NSFont lookup API.
+
+ The request object itself is lightweight. You may create as many as you need, for example to request the same set of font descriptors in different components of your application.
+*/
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface NSFontAssetRequest : NSObject <NSProgressReporting>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/*
+ An array of font descriptors is required argument to the init method. The fontDescriptors argument describes queries for downloadable font assets (list available at https://support.apple.com/en-us/HT206872#download). Any assets downloaded can be found using the standard NSFont lookup API once the request is completed.
+ */
+- (instancetype)initWithFontDescriptors:(NSArray<NSFontDescriptor *> *)fontDescriptors options:(NSFontAssetRequestOptions)options NS_DESIGNATED_INITIALIZER;
+
+/*
+ The downloaded font descriptors up to this point.
+ */
+@property (readonly, copy) NSArray<NSFontDescriptor *> *downloadedFontDescriptors;
+
+/*
+ Progress for the request. The progress object will be valid at initialization and begin updating after the -downloadFontAssetsWithCompletionHandler: method is called.
+ */
+@property (readonly, strong) NSProgress *progress;
+
+/*
+ Start the download process. completionHandler will be called whenever encounters any error, or when all download has been completed without error. completionHandler should return NO if you wish to stop downloading from that point, or YES if you wish to continue trying downloading the next font.
+ */
+- (void)downloadFontAssetsWithCompletionHandler:(BOOL (^)(NSError * _Nullable error))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
+#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontCollection.h	2017-05-25 22:46:19.000000000 -0400

@@ -45,7 +61,7 @@
 + (NSFontCollection *)fontCollectionWithDescriptors:(NSArray<NSFontDescriptor *> *)queryDescriptors;
 
 // Return a font collection matching all registered fonts
-+ (NSFontCollection *)fontCollectionWithAllAvailableDescriptors;
+@property (class, readonly, copy) NSFontCollection *fontCollectionWithAllAvailableDescriptors;
 
 // Return a collection with fonts for the specified locale.
 + (nullable NSFontCollection *)fontCollectionWithLocale:(NSLocale *)locale;
@@ -63,22 +79,22 @@
  */
 
-+ (NSArray<NSString *> *)allFontCollectionNames;
+@property (class, readonly, copy) NSArray<NSFontCollectionName> *allFontCollectionNames;
 

@@ -112,16 +128,16 @@
 + (NSMutableFontCollection *)fontCollectionWithDescriptors:(NSArray<NSFontDescriptor *> *)queryDescriptors;
 
 // Return a font collection matching all registered fonts
-+ (NSMutableFontCollection *)fontCollectionWithAllAvailableDescriptors;
+@property (class, readonly, copy) NSMutableFontCollection *fontCollectionWithAllAvailableDescriptors;
 
 // Return a collection with fonts for the specified locale.
 + (NSMutableFontCollection *)fontCollectionWithLocale:(NSLocale *)locale;
 
 // Return the specified named collection
 
@@ -136,18 +152,6 @@
 @end
 
 /*

  NSFontCollectionDidChangeNotification
  
  This notification is sent to the local notification center when a named, persistent collection is modified.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2017-05-25 22:46:18.000000000 -0400

@@ -21,46 +21,40 
+typedef NS_OPTIONS(uint32_t, NSFontDescriptorSymbolicTraits) {
+    NSFontDescriptorTraitItalic = 1u << 0,
+    NSFontDescriptorTraitBold = 1u << 1,
+    NSFontDescriptorTraitExpanded = 1u << 5,
+    NSFontDescriptorTraitCondensed = 1u << 6,
+    NSFontDescriptorTraitMonoSpace = 1u << 10,
+    NSFontDescriptorTraitVertical = 1u << 11,
+    NSFontDescriptorTraitUIOptimized = 1u << 12,
+    NSFontDescriptorTraitTightLeading = 1u << 15,
+    NSFontDescriptorTraitLooseLeading = 1u << 16,
+    
+    NSFontDescriptorClassMask = 0xF0000000,
+    
+    NSFontDescriptorClassUnknown = 0u << 28,
+    NSFontDescriptorClassOldStyleSerifs = 1u << 28,
+    NSFontDescriptorClassTransitionalSerifs = 2u << 28,
+    NSFontDescriptorClassModernSerifs = 3u << 28,
+    NSFontDescriptorClassClarendonSerifs = 4u << 28,
+    NSFontDescriptorClassSlabSerifs = 5u << 28,
+    NSFontDescriptorClassFreeformSerifs = 7u << 28,
+    NSFontDescriptorClassSansSerif = 8u << 28,
+    NSFontDescriptorClassOrnamentals = 9u << 28,
+    NSFontDescriptorClassScripts = 10u << 28,
+    NSFontDescriptorClassSymbolic = 12u << 28
+} NS_ENUM_AVAILABLE_MAC(10_13);
 
 @class NSAffineTransform;
 
+typedef NSString * NSFontDescriptorAttributeName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSFontDescriptorTraitKey NS_STRING_ENUM;
+typedef NSString * NSFontDescriptorVariationKey NS_STRING_ENUM;
+typedef NSString * NSFontDescriptorFeatureKey NS_EXTENSIBLE_STRING_ENUM;
+typedef CGFloat NSFontWeight _NS_TYPED_EXTENSIBLE_ENUM;
+
 @interface NSFontDescriptor: NSObject <NSCopying, NSSecureCoding> {
 /* All instance variables are private */
     NSMutableDictionary *_attributes;
@@ -75,29 +69,32 @@
 @property (nullable, readonly, copy) NSString *postscriptName;
 @property (readonly) CGFloat pointSize;
 @property (nullable, readonly, copy) NSAffineTransform *matrix;
-@property (readonly) NSFontSymbolicTraits symbolicTraits;
+@property (readonly) NSFontDescriptorSymbolicTraits symbolicTraits;

+/* YES indicates that any fonts matching the descriptor needs to be downloaded prior to instantiating a font. To ensure that the matching fonts are available before use, use NSFontAssetRequest to download. NO indicates that the descriptor is not available for download, has already been downloaded, or is backed by an installed font.
+ */
+@property (readonly) BOOL requiresFontAssetRequest NS_AVAILABLE_MAC(10_13);
 
-- (NSFontDescriptor *)fontDescriptorWithSymbolicTraits:(NSFontSymbolicTraits)symbolicTraits;
+- (NSFontDescriptor *)fontDescriptorWithSymbolicTraits:(NSFontDescriptorSymbolicTraits)symbolicTraits;
 - (NSFontDescriptor *)fontDescriptorWithSize:(CGFloat)newPointSize;
 - (NSFontDescriptor *)fontDescriptorWithMatrix:(NSAffineTransform *)matrix;
 - (NSFontDescriptor *)fontDescriptorWithFace:(NSString *)newFace;
@@ -106,80 +103,113 @@
 
 /* Predefined font attributes not defined in NSAttributedString.h */
 
 /* Font weight trait */
 /* Predefined symbolic weight values used for NSFontWeightTrait and +[NSFont systemFontOfSize:weight:].
  */

+// Deprecated
+typedef uint32_t NSFontSymbolicTraits; // Deprecated. Use NSFontDescriptorSymbolicTraits instead
+typedef uint32_t NSFontFamilyClass; // Deprecated. Use NSFontDescriptorSymbolicTraits instead
+
+// The following enum items are deprecated. Use NSFontDescriptorSymbolicTraits instead
+enum {
+    NSFontUnknownClass = 0 << 28,
+    NSFontOldStyleSerifsClass = 1 << 28,
+    NSFontTransitionalSerifsClass = 2 << 28,
+    NSFontModernSerifsClass = 3 << 28,
+    NSFontClarendonSerifsClass = 4 << 28,
+    NSFontSlabSerifsClass = 5 << 28,
+    NSFontFreeformSerifsClass = 7 << 28,
+    NSFontSansSerifClass = 8 << 28,
+    NSFontOrnamentalsClass = 9 << 28,
+    NSFontScriptsClass = 10 << 28,
+    NSFontSymbolicClass = 12 << 28
+};
+
+enum {
+    NSFontFamilyClassMask = 0xF0000000
+};
+
+enum {
+    NSFontItalicTrait = (1 << 0),
+    NSFontBoldTrait = (1 << 1),
+    NSFontExpandedTrait = (1 << 5),
+    NSFontCondensedTrait = (1 << 6),
+    NSFontMonoSpaceTrait = (1 << 10),
+    NSFontVerticalTrait = (1 << 11),
+    NSFontUIOptimizedTrait = (1 << 12)
+};
+
+APPKIT_EXTERN NSString * NSFontColorAttribute 			NS_DEPRECATED_MAC(10_3, 10_4); // This attribute is obsolete. Use NSForegroundColorAttributeName instead.
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontManager.h	2017-05-25 22:46:18.000000000 -0400

@@ -87,7 +87,7 @@
 
 + (void)setFontPanelFactory:(nullable Class)factoryId;
 + (void)setFontManagerFactory:(nullable Class)factoryId;
-+ (NSFontManager *)sharedFontManager;
+@property (class, readonly, strong) NSFontManager *sharedFontManager;
 
 @property (getter=isMultiple, readonly) BOOL multiple;
 @property (nullable, readonly, strong) NSFont *selectedFont;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontPanel.h	2017-05-25 22:46:18.000000000 -0400

@@ -12,8 +12,22 @@
 @class NSFontPanel, NSMutableDictionary, NSFontManager, NSMutableArray, NSTableView, NSFontDescriptor, NSFont;
 
 
+typedef NS_OPTIONS(NSUInteger, NSFontPanelModeMask) {
+    NSFontPanelModeMaskFace = 1 << 0,
+    NSFontPanelModeMaskSize = 1 << 1,
+    NSFontPanelModeMaskCollection = 1 << 2,
+    NSFontPanelModeMaskUnderlineEffect = 1<<8,
+    NSFontPanelModeMaskStrikethroughEffect = 1<<9,
+    NSFontPanelModeMaskTextColorEffect = 1<< 10,
+    NSFontPanelModeMaskDocumentColorEffect = 1<<11,
+    NSFontPanelModeMaskShadowEffect = 1<<12,
+    NSFontPanelModeMaskAllEffects = 0XFFF00,
+    NSFontPanelModesMaskStandardModes = 0xFFFF,
+    NSFontPanelModesMaskAllModes = 0xFFFFFFFF
+} NS_ENUM_AVAILABLE_MAC(10_13);
+
 @interface NSObject (NSFontPanelValidationAdditions)
-- (NSUInteger) validModesForFontPanel: (NSFontPanel *) fontPanel;
+- (NSFontPanelModeMask)validModesForFontPanel:(NSFontPanel *)fontPanel;
 @end
 
 
@@ -95,8 +109,8 @@
 #endif /* !__LP64__ */
 }
 
-+ (NSFontPanel *)sharedFontPanel;
+@property (class, readonly, strong) NSFontPanel *sharedFontPanel;
 
 @property (nullable, strong) NSView *accessoryView;
 - (void)setPanelFont:(NSFont *)fontObj isMultiple:(BOOL)flag;
@@ -111,6 +125,7 @@
 @end
 
 
+// The following enum items are deprecated. Use NSFontPanelModeMask instead
 enum {
     NSFontPanelFaceModeMask = 1 << 0,
     NSFontPanelSizeModeMask = 1 << 1,


diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h	2017-05-25 22:46:18.000000000 -0400

@@ -57,7 +57,7 @@
      -(void)handleGesture;
      -(void)handleGesture:(NSGestureRecognizer*)gestureRecognizer;
 */
-- (instancetype)initWithTarget:(id)target action:(nullable SEL)action NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithTarget:(nullable id)target action:(nullable SEL)action NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
 @property (nullable, weak) id target;

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphGenerator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphGenerator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphGenerator.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphGenerator.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,13 +1,15 @@
 /*
         NSGlyphGenerator.h
         Application Kit
-        Copyright (c) 1993-2016, Apple Inc.
+        Copyright (c) 1993-2017, Apple Inc.
         All rights reserved.
 */
 
 #import <Foundation/NSAttributedString.h>
 #import <AppKit/NSFont.h> // for NSGlyph
 
+// NSGlyphGenerator is now deprecated. It will be formally deprecated in a future version of macOS. Use -layoutManager:shouldGenerateGlyphs:properties:characterIndexes:forGlyphRange: in order to customize the canonical glyph generation mapping
+
 /* NSGlyphStorage layout options */
 NS_ASSUME_NONNULL_BEGIN
 
@@ -30,7 +32,7 @@
 @interface NSGlyphGenerator : NSObject
 - (void)generateGlyphsForGlyphStorage:(id <NSGlyphStorage>)glyphStorage desiredNumberOfCharacters:(NSUInteger)nChars glyphIndex:(nullable NSUInteger *)glyphIndex characterIndex:(nullable NSUInteger *)charIndex;
 
-+ (NSGlyphGenerator *)sharedGlyphGenerator;
+@property (class, readonly, strong) NSGlyphGenerator *sharedGlyphGenerator;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGlyphInfo.h	2017-05-25 22:46:18.000000000 -0400

@@ -9,6 +9,19 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@interface NSGlyphInfo : NSObject <NSCopying, NSSecureCoding> {
+    @package
+    NSString *_baseString;
+}
+
++ (nullable NSGlyphInfo *)glyphInfoWithCGGlyph:(CGGlyph)glyph forFont:(NSFont *)font baseString:(NSString *)string API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+
+@property (readonly) CGGlyph glyphID API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+@property (readonly, copy) NSString *baseString API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+
+@end
+
+// Non-CGGlyph NSGlyphInfo support is now deprecated. The following API will be formally deprecated in a future version of macOS
 typedef NS_ENUM(NSUInteger, NSCharacterCollection) {
     NSIdentityMappingCharacterCollection = 0, // Identity mapping (CID == NSGlyph)
     NSAdobeCNS1CharacterCollection = 1, // Adobe-CNS1
@@ -16,28 +29,14 @@
     NSAdobeJapan1CharacterCollection = 3, // Adobe-Japan1
     NSAdobeJapan2CharacterCollection = 4, // Adobe-Japan2
     NSAdobeKorea1CharacterCollection = 5, // Adobe-Korea1
-};
+}; // Deprecated.
 
-@interface NSGlyphInfo : NSObject <NSCopying, NSSecureCoding> {
-    NSString *_baseString;
-}
-
-// Returns an NSGlyphInfo object for the glyph name such as "copyright."
+@interface NSGlyphInfo (NSGlyphInfo_Deprecated)
 + (nullable NSGlyphInfo *)glyphInfoWithGlyphName:(NSString *)glyphName forFont:(NSFont *)font baseString:(NSString *)string;
-
-// Returns an NSGlyphInfo object for the NSGlyph glyph
 + (nullable NSGlyphInfo *)glyphInfoWithGlyph:(NSGlyph)glyph forFont:(NSFont *)font baseString:(NSString *)string;
-
-// Returns an NSGlyphInfo object for the CID/RO
-+ (nullable NSGlyphInfo *)glyphInfoWithCharacterIdentifier:(NSUInteger)cid collection:(NSCharacterCollection)characterCollection baseString:(NSString *)string;
-
-// Returns the glyph name.  If the receiver is instantiated without glyph name, returns nil
++ (nullable NSGlyphInfo *)glyphInfoWithCharacterIdentifier:(NSUInteger)cid collection:(NSCharacterCollection)characterCollection baseString:(NSString *)string ;
 @property (nullable, readonly, copy) NSString *glyphName;
-
-// Returns CID
 @property (readonly) NSUInteger characterIdentifier;
-
-// Returns RO (character collection).  Returns NSIdentityMappingCharacterCollection if instantiated with NSGlyph or glyph name
 @property (readonly) NSCharacterCollection characterCollection;
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h	2017-05-25 22:46:18.000000000 -0400

@@ -56,45 +54,48 @@
 };
 
 
 typedef NS_ENUM(NSUInteger, NSBackingStoreType) {
-    NSBackingStoreRetained	 = 0,
-    NSBackingStoreNonretained	 = 1,
-    NSBackingStoreBuffered	 = 2
+    /* NSBackingStoreRetained and NSBackingStoreNonretained have effectively been synonyms of NSBackingStoreBuffered since OS X Mountain Lion.  Please switch to the equivalent NSBackingStoreBuffered.
+     */
+    NSBackingStoreRetained NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBackingStoreBuffered", 10.0, 10.13) = 0,
+    NSBackingStoreNonretained NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBackingStoreBuffered", 10.0, 10.13) = 1,
+    NSBackingStoreBuffered = 2,
 };
 
 /* ways to order windows */
 
@@ -152,20 +154,18 @@
 
 On Mac OS X 10.6 and later, you can pass one of the explicit bit depths below to -[NSWindow setDepthLimit:].  NSWindowDepthTwentyfourBitRGB is the default.
 */
-enum {
+typedef NS_ENUM(int32_t, NSWindowDepth) {
     NSWindowDepthTwentyfourBitRGB = 0x208,
     NSWindowDepthSixtyfourBitRGB = 0x210,
     NSWindowDepthOnehundredtwentyeightBitRGB = 0x220
 } NS_ENUM_AVAILABLE_MAC(10_6);
 
-typedef int NSWindowDepth;
  
 /* Graphics functions
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h	2017-05-25 22:46:18.000000000 -0400

++ (instancetype)groupItemWithIdentifier:(NSTouchBarItemIdentifier)identifier items:(NSArray<NSTouchBarItem *> *)items allowedCompressionOptions:(NSUserInterfaceCompressionOptions *)allowedCompressionOptions NS_AVAILABLE_MAC(10_13);
+
+/*
+    Creates a NSGroupTouchBarItem with the appropriate settings to match system style alerts in NSTouchBar.
+    Spacing between items is under control of the client, but in general NSTouchBarItemIdentifierFixedSpaceLarge is recommended anywhere additional spacing is required.
+    The groupUserInterfaceLayoutDirection will be set to [NSApp userInterfaceLayoutDirection].
+ */
++ (instancetype)alertStyleGroupItemWithIdentifier:(NSTouchBarItemIdentifier)identifier NS_AVAILABLE_MAC(10_13);
+
 @property (strong) NSTouchBar *groupTouchBar;
 
@@ -36,6 +59,38 @@
 */
 @property (readwrite, copy, null_resettable) NSString *customizationLabel;
 
+/*
+    Get and set the user interface layout direction of the groupTouchBar, which defines the order in which the items should be laid out.
+    By default, this value is NSUserInterfaceLayoutDirectionLeftToRight.
+    To flip the layout direction of the group to the user’s preferred layout, this should be set to [NSApp userInterfaceLayoutDirection].
+ */
+@property NSUserInterfaceLayoutDirection groupUserInterfaceLayoutDirection NS_AVAILABLE_MAC(10_13);
+
+/*
+    When set, items in the associated groupTouchBar will be sized to have equal widths when possible.
+    Defaults to NO.
+ */
+@property BOOL prefersEqualWidths NS_AVAILABLE_MAC(10_13);
+
+/*
+    The preferred width for items in the group when prefersEqualWidths is YES. This is the width that items will be set to if they fit, and the item doesn't clip.
+    Optional; ignored if <0. Defaults to -1.
+ */
+@property CGFloat preferredItemWidth NS_AVAILABLE_MAC(10_13);
+
+/*
+    The currently active NSUserInterfaceCompressionOptions on the group.
+ */
+@property (readonly) NSUserInterfaceCompressionOptions *effectiveCompressionOptions NS_AVAILABLE_MAC(10_13);
+
+/*
+    The allowed compression options in the order they will be exercised.
+    Client defined options should be added to specify the order in which they will be exercised.
+    Options not included will be ignored.
+    Defaults to an array containing all standard AppKit options in the order AppKit defines.
+ */
+@property (copy) NSArray<NSUserInterfaceCompressionOptions *> *prioritizedCompressionOptions NS_AVAILABLE_MAC(10_13);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHapticFeedback.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHapticFeedback.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHapticFeedback.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHapticFeedback.h	2017-05-25 22:46:18.000000000 -0400
@@ -33,7 +33,7 @@
 @interface NSHapticFeedbackManager : NSObject
 /* The most appropriate feedback performer for the current input device, accessibility settings and user preferences. Note: This device may change during the life of your application. Always request the defaultPerformer when you need perform feedback.
  */
-+ (id<NSHapticFeedbackPerformer>)defaultPerformer;
+@property (class, readonly, strong) id<NSHapticFeedbackPerformer> defaultPerformer;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2016-11-28 23:51:05.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2017-05-25 22:46:18.000000000 -0400

@@ -141,12 +142,12 @@
 /* These return union of all the types registered with NSImageRep.
 */
-+ (NSArray<NSString *> *)imageTypes NS_AVAILABLE_MAC(10_5);
-+ (NSArray<NSString *> *)imageUnfilteredTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *imageTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *imageUnfilteredTypes NS_AVAILABLE_MAC(10_5);
 
 + (BOOL)canInitWithPasteboard:(NSPasteboard *)pasteboard;
@@ -294,195 +291,198 @@

+/* If you have an NSTouchBarItem with a seekable media control, NSImageNameTouchBarPlayheadTemplate is suitable for use in displaying the playhead.
+ */
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarPlayheadTemplate NS_AVAILABLE_MAC(10_12_2);
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h	2017-05-25 22:46:18.000000000 -0400

@@ -80,9 +83,9 @@
 */
 + (void)registerImageRepClass:(Class)imageRepClass;
 + (void)unregisterImageRepClass:(Class)imageRepClass;
-+ (NSArray<Class> *)registeredImageRepClasses;
+@property (class, readonly, copy) NSArray<Class> *registeredImageRepClasses;
 + (nullable Class)imageRepClassForFileType:(NSString *)type NS_DEPRECATED_MAC(10_0, 10_10, "Use +imageRepClassForType: instead");
 + (nullable Class)imageRepClassForType:(NSString *)type NS_AVAILABLE_MAC(10_5);
 + (nullable Class)imageRepClassForData:(NSData *)data;
 	
@@ -93,21 +96,21 @@
 /* Implemented by subclassers to indicate what data types they can deal with.
 */
 + (NSArray<NSString *> *)imageUnfilteredFileTypes NS_DEPRECATED_MAC(10_0, 10_10, "Use +imageUnfilteredTypes instead");
 
 /* These expand the unfiltered lists returned by imageUnfilteredFileTypes and imageUnfilteredPasteboardTypes.
 */
 + (NSArray<NSString *> *)imageFileTypes NS_DEPRECATED_MAC(10_0, 10_10, "Use +imageTypes instead");
 
 /* Implemented by subclassers to indicate what UTI-identified data types they can deal with.
 */
-+ (NSArray<NSString *> *)imageUnfilteredTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *imageUnfilteredTypes NS_AVAILABLE_MAC(10_5);
 
 /* This expands the unfiltered list returned by imageUnfilteredTypes.
 */
-+ (NSArray<NSString *> *)imageTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *imageTypes NS_AVAILABLE_MAC(10_5);
 
 
 /* Convenience method: Checks to see if any of the types on the pasteboard can be understood by a registered imagerep class after filtering or if the pasteboard contains a filename that can be understood by a registered imagerep class after filtering. If sent to a subclass, does this for just the types understood by the subclass.
@@ -133,7 +136,7 @@
  
  The CGImageRef returned is guaranteed to live as long as the current autorelease pool.  The caller should not release the CGImage.  This is the standard Cocoa convention, but people may not realize that it applies to CFTypes.
  */
-- (nullable CGImageRef)CGImageForProposedRect:(nullable NSRect *)proposedDestRect context:(nullable NSGraphicsContext *)context hints:(nullable NSDictionary<NSString *, id> *)hints NS_AVAILABLE_MAC(10_6) CF_RETURNS_NOT_RETAINED;
+- (nullable CGImageRef)CGImageForProposedRect:(nullable NSRect *)proposedDestRect context:(nullable NSGraphicsContext *)context hints:(nullable NSDictionary<NSImageHintKey, id> *)hints NS_AVAILABLE_MAC(10_6) CF_RETURNS_NOT_RETAINED;
 
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h	2017-05-25 22:46:18.000000000 -0400

@@ -42,16 +42,32 @@
 - (NSLayoutConstraint*)constraintEqualToAnchor:(NSLayoutAnchor<AnchorType>*)anchor constant:(CGFloat)c;
 - (NSLayoutConstraint*)constraintGreaterThanOrEqualToAnchor:(NSLayoutAnchor<AnchorType>*)anchor constant:(CGFloat)c;
 - (NSLayoutConstraint*)constraintLessThanOrEqualToAnchor:(NSLayoutAnchor<AnchorType>*)anchor constant:(CGFloat)c;
+
+
+// These properties are for debugging only:
+@property (readonly, copy) NSString *name NS_AVAILABLE(10_12, 10_0);
+@property (readonly, nullable, weak) id item NS_AVAILABLE(10_12, 10_0);
+@property (readonly) BOOL hasAmbiguousLayout NS_AVAILABLE(10_12, 10_0);
+@property (readonly) NSArray<NSLayoutConstraint *> *constraintsAffectingLayout NS_AVAILABLE(10_12, 10_0);
+
 @end
 
 
 // Axis-specific subclasses for location anchors: top/bottom, leading/trailing, baseline, etc.
 @class NSLayoutXAxisAnchor, NSLayoutYAxisAnchor;
+
 NS_CLASS_AVAILABLE(10_11, 9_0)
 @interface NSLayoutXAxisAnchor : NSLayoutAnchor<NSLayoutXAxisAnchor*>
+
+// Creation of composite anchors:
+- (NSLayoutDimension *)anchorWithOffsetToAnchor:(NSLayoutXAxisAnchor *)otherAnchor NS_AVAILABLE(10_12, 10_0);
 @end
+
 NS_CLASS_AVAILABLE(10_11, 9_0)
 @interface NSLayoutYAxisAnchor : NSLayoutAnchor<NSLayoutYAxisAnchor*>
+
+// Creation of composite anchors:
+- (NSLayoutDimension *)anchorWithOffsetToAnchor:(NSLayoutYAxisAnchor *)otherAnchor NS_AVAILABLE(10_12, 10_0);
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2017-05-25 22:46:19.000000000 -0400
    
@@ -159,9 +160,9 @@
  firstItem.firstAttribute {==,<=,>=} secondItem.secondAttribute * multiplier + constant
  Access to these properties is not recommended. Use the `firstAnchor` and `secondAnchor` properties instead.
  */
-@property (readonly, assign, nullable) id firstItem;
+@property (readonly, nullable, weak) id firstItem;
 @property (readonly) NSLayoutAttribute firstAttribute;
-@property (nullable, readonly, assign) id secondItem;
+@property (readonly, nullable, weak) id secondItem;
 @property (readonly) NSLayoutAttribute secondAttribute;
 
 /* accessors

@@ -383,7 +383,7 @@
 @interface NSWindow (NSConstraintBasedLayoutDebugging)
 /* This draws a visual representation of the given constraints in the receiver window.  It's a nice way to understand exactly what a collection of constraints specifies.  
  */
-- (void)visualizeConstraints:(NSArray<NSLayoutConstraint *> *)constraints NS_AVAILABLE_MAC(10_7);
+- (void)visualizeConstraints:(nullable NSArray<NSLayoutConstraint *> *)constraints NS_AVAILABLE_MAC(10_7);
 @end
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2017-05-25 22:46:18.000000000 -0400

@@ -208,7 +208,7 @@
 
 /**************************** Delegate ****************************/
 
-@property(nullable, assign) id <NSLayoutManagerDelegate> delegate;
+@property (nullable, weak) id <NSLayoutManagerDelegate> delegate;
 
@@ -418,7 +418,7 @@
 - (void)drawGlyphsForGlyphRange:(NSRange)glyphsToShow atPoint:(NSPoint)origin;
 
 // This is the glyph rendering primitive method.  Renders glyphs at positions into the graphicsContext.  The positions are in the user space coordinate system.  graphicsContext that passed in is already configured according to the text attributes arguments: font, textMatrix, and attributes.  The font argument represents the font applied to the graphics state.  The value can be different from the NSFontAttributeName value in the attributes argument because of various font substitutions that the system automatically executes.  The textMatrix is the affine transform mapping the text space coordinate system to the user space coordinate system.  The tx and ty components of textMatrix are ignored since Quartz overrides them with the glyph positions.
-- (void)showCGGlyphs:(const CGGlyph *)glyphs positions:(const NSPoint *)positions count:(NSUInteger)glyphCount font:(NSFont *)font matrix:(NSAffineTransform *)textMatrix attributes:(NSDictionary<NSString *, id> *)attributes inContext:(NSGraphicsContext *)graphicsContext NS_AVAILABLE(10_7, 7_0);
+- (void)showCGGlyphs:(const CGGlyph *)glyphs positions:(const NSPoint *)positions count:(NSUInteger)glyphCount font:(NSFont *)font matrix:(NSAffineTransform *)textMatrix attributes:(NSDictionary<NSAttributedStringKey, id> *)attributes inContext:(NSGraphicsContext *)graphicsContext NS_AVAILABLE(10_7, 7_0);
 
 // This is the primitive used by -drawBackgroundForGlyphRange:atPoint: for actually filling rects with a particular background color, whether due to a background color attribute, a selected or marked range highlight, a block decoration, or any other rect fill needed by that method.  As with -showCGGlyphs:..., the character range and color are merely for informational purposes; the color will already be set in the graphics state.  If for any reason you modify it, you must restore it before returning from this method.  You should never call this method, but you might override it.  The default implementation will simply fill the specified rect array.
 - (void)fillBackgroundRectArray:(const NSRect *)rectArray count:(NSUInteger)rectCount forCharacterRange:(NSRange)charRange color:(NSColor *)color NS_AVAILABLE(10_6, 7_0);
@@ -449,15 +449,15 @@
 
 /************************ Temporary attribute support ************************/
 // Temporary attributes provide a way to override attributes for drawing on a per-layout manager basis, without affecting the underlying stored text.  Clients may set any attributes they wish, but the only attributes that the layout manager will recognize for drawing are those that do not affect layout (color, underline, etc.).
-- (NSDictionary<NSString *, id> *)temporaryAttributesAtCharacterIndex:(NSUInteger)charIndex effectiveRange:(nullable NSRangePointer)effectiveCharRange;
-- (void)setTemporaryAttributes:(NSDictionary<NSString *, id> *)attrs forCharacterRange:(NSRange)charRange;
-- (void)addTemporaryAttributes:(NSDictionary<NSString *, id> *)attrs forCharacterRange:(NSRange)charRange;
-- (void)removeTemporaryAttribute:(NSString *)attrName forCharacterRange:(NSRange)charRange;
-
-- (nullable id)temporaryAttribute:(NSString *)attrName atCharacterIndex:(NSUInteger)location effectiveRange:(nullable NSRangePointer)range NS_AVAILABLE_MAC(10_5);
-- (nullable id)temporaryAttribute:(NSString *)attrName atCharacterIndex:(NSUInteger)location longestEffectiveRange:(nullable NSRangePointer)range inRange:(NSRange)rangeLimit NS_AVAILABLE_MAC(10_5);
-- (NSDictionary<NSString *, id> *)temporaryAttributesAtCharacterIndex:(NSUInteger)location longestEffectiveRange:(nullable NSRangePointer)range inRange:(NSRange)rangeLimit NS_AVAILABLE_MAC(10_5);
-- (void)addTemporaryAttribute:(NSString *)attrName value:(id)value forCharacterRange:(NSRange)charRange NS_AVAILABLE_MAC(10_5);
+- (NSDictionary<NSAttributedStringKey, id> *)temporaryAttributesAtCharacterIndex:(NSUInteger)charIndex effectiveRange:(nullable NSRangePointer)effectiveCharRange;
+- (void)setTemporaryAttributes:(NSDictionary<NSAttributedStringKey, id> *)attrs forCharacterRange:(NSRange)charRange;
+- (void)addTemporaryAttributes:(NSDictionary<NSAttributedStringKey, id> *)attrs forCharacterRange:(NSRange)charRange;
+- (void)removeTemporaryAttribute:(NSAttributedStringKey)attrName forCharacterRange:(NSRange)charRange;
+
+- (nullable id)temporaryAttribute:(NSAttributedStringKey)attrName atCharacterIndex:(NSUInteger)location effectiveRange:(nullable NSRangePointer)range NS_AVAILABLE_MAC(10_5);
+- (nullable id)temporaryAttribute:(NSAttributedStringKey)attrName atCharacterIndex:(NSUInteger)location longestEffectiveRange:(nullable NSRangePointer)range inRange:(NSRange)rangeLimit NS_AVAILABLE_MAC(10_5);
+- (NSDictionary<NSAttributedStringKey, id> *)temporaryAttributesAtCharacterIndex:(NSUInteger)location longestEffectiveRange:(nullable NSRangePointer)range inRange:(NSRange)rangeLimit NS_AVAILABLE_MAC(10_5);
+- (void)addTemporaryAttribute:(NSAttributedStringKey)attrName value:(id)value forCharacterRange:(NSRange)charRange NS_AVAILABLE_MAC(10_5);
 
 
 /******************************* Font metrics ******************************/
@@ -467,10 +467,6 @@
 - (CGFloat)defaultBaselineOffsetForFont:(NSFont *)theFont;
 @end
 
-@interface NSLayoutManager (NSGlyphGeneration) <NSGlyphStorage>
-@property(strong) NSGlyphGenerator *glyphGenerator;
-@end
-
 @interface NSLayoutManager (NSTextViewSupport)
 /***************************** Ruler support *****************************/
 // These return, respectively, an array of text ruler objects for the current selection, and the accessory view that the text system uses for its ruler.  If you have turned off automatic ruler updating through the use of setUsesRulers: so that you can do more complex things, but you still want to display the appropriate text ruler objects and/or accessory view, you can use these methods.
@@ -481,7 +477,7 @@
 // Returns YES if the firstResponder of the given window is one of the NSTextViews attached to this NSLayoutManager.
 - (BOOL)layoutManagerOwnsFirstResponderInWindow:(NSWindow *)window;
 
-@property(nullable, readonly, assign) NSTextView *firstTextView;
+@property (nullable, readonly, assign) NSTextView *firstTextView;
 
 // This method is special in that it won't cause layout if the beginning of the selected range is not yet laid out.  Other than that this method could be done through other API.
 @property (nullable, readonly, assign) NSTextView *textViewForBeginningOfSelection;
@@ -534,24 +530,24 @@
 - (void)layoutManager:(NSLayoutManager *)layoutManager textContainer:(NSTextContainer *)textContainer didChangeGeometryFromSize:(NSSize)oldSize NS_AVAILABLE(10_11, 7_0);
 
 // This is sent when the layout manager is drawing and needs to decide whether to use temporary attributes or not.  The delegate returns a dictionary of temporary attributes to be used, or nil to suppress the use of temporary attributes altogether.  The effectiveCharRange argument is both an in and out by-reference effective range for those attributes.  The default behavior if this method is not implemented is to use temporary attributes only when drawing to the screen, so an implementation to match that behavior would return attrs if toScreen is YES and nil otherwise, without changing effectiveCharRange.
-- (nullable NSDictionary<NSString *, id> *)layoutManager:(NSLayoutManager *)layoutManager shouldUseTemporaryAttributes:(NSDictionary<NSString *, id> *)attrs forDrawingToScreen:(BOOL)toScreen atCharacterIndex:(NSUInteger)charIndex effectiveRange:(nullable NSRangePointer)effectiveCharRange NS_AVAILABLE_MAC(10_5);
+- (nullable NSDictionary<NSAttributedStringKey, id> *)layoutManager:(NSLayoutManager *)layoutManager shouldUseTemporaryAttributes:(NSDictionary<NSAttributedStringKey, id> *)attrs forDrawingToScreen:(BOOL)toScreen atCharacterIndex:(NSUInteger)charIndex effectiveRange:(nullable NSRangePointer)effectiveCharRange NS_AVAILABLE_MAC(10_5);
 @end
 
 
 /************************ Deprecated ************************/
 enum {
-    NSGlyphAttributeSoft        = 0,
-    NSGlyphAttributeElastic     = 1,
-    NSGlyphAttributeBidiLevel   = 2,
-    NSGlyphAttributeInscribe    = 5
+    NSGlyphAttributeSoft NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 0,
+    NSGlyphAttributeElastic NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 1,
+    NSGlyphAttributeBidiLevel NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 2,
+    NSGlyphAttributeInscribe NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 5
 } NS_DEPRECATED_MAC(10_0, 10_11, "Use NSGlyphProperty instead");
 
 typedef NS_ENUM(NSUInteger, NSGlyphInscription) {
-    NSGlyphInscribeBase         = 0,
-    NSGlyphInscribeBelow        = 1,
-    NSGlyphInscribeAbove        = 2,
-    NSGlyphInscribeOverstrike   = 3,
-    NSGlyphInscribeOverBelow    = 4
+    NSGlyphInscribeBase NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 0,
+    NSGlyphInscribeBelow NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 1,
+    NSGlyphInscribeAbove NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 2,
+    NSGlyphInscribeOverstrike NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 3,
+    NSGlyphInscribeOverBelow NS_ENUM_DEPRECATED_MAC(10_0, 10_11) = 4
 } NS_DEPRECATED_MAC(10_0, 10_11, "Use NSGlyphProperty instead");
 
 @interface NSLayoutManager (NSLayoutManagerDeprecated)
@@ -589,4 +585,9 @@
 
 @end
 
+// NSGlyph-based API is now deprecated. Use -layoutManager:shouldGenerateGlyphs:properties:characterIndexes:forGlyphRange: instead
+@interface NSLayoutManager (NSGlyphGeneration) <NSGlyphStorage>
+@property (strong) NSGlyphGenerator *glyphGenerator;
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicator.h	2017-05-25 22:46:18.000000000 -0400

+typedef NS_ENUM(NSInteger, NSLevelIndicatorPlaceholderVisibility) {
+    /* Placeholders are always displayed for standalone indicators. For level indicators inside a table view, placeholders draw only in the selected row and while the control is being edited. */
+    NSLevelIndicatorPlaceholderVisibilityAutomatic = 0,
+    
+    /* Always display placeholders */
+    NSLevelIndicatorPlaceholderVisibilityAlways = 1,
+    
+    /* Only display placeholders while the control is being edited */
+    NSLevelIndicatorPlaceholderVisibilityWhileEditing = 2
+};
 
+#pragma mark Custom Colors
+
+/*! Sets the fill color used by Continuous and Discrete Capacity indicators when drawing the "normal" state, and by the Rating indicator when drawing stars. The default value is a system-defined color which may vary between level indicator styles and OS releases. */
+@property (copy, null_resettable) NSColor *fillColor NS_AVAILABLE_MAC(10_13);
+
+/*! Sets the fill color used by Continuous and Discrete Capacity indicators when drawing values above the "warning" threshold. The default value is a system-defined color which may vary between level indicator styles and OS releases. */
+@property (copy, null_resettable) NSColor *warningFillColor NS_AVAILABLE_MAC(10_13);
+
+/*! Sets the fill color used by Continuous and Discrete Capacity indicators when drawing values above the "critical" threshold. The default value is a system-defined color which may vary between level indicator styles and OS releases. */
+@property (copy, null_resettable) NSColor *criticalFillColor NS_AVAILABLE_MAC(10_13);
+
+#pragma mark Capacity Indicator Options
 
+@property BOOL drawsTieredCapacityLevels NS_AVAILABLE_MAC(10_13);
+
+#pragma mark Rating Indicator Options
+
+/*! For a Rating-style indicator, sets the conditions under which Rating placeholders are displayed. This property currently has no effect for other indicator styles. The default value is \c NSLevelIndicatorPlaceholderVisibilityAutomatic. */
+@property NSLevelIndicatorPlaceholderVisibility placeholderVisibility NS_AVAILABLE_MAC(10_13);
+
+/*! If non-nil, sets the image used by the Rating indicator style in place of the default star image. The default value is nil. */
+@property (strong, nullable) NSImage *ratingImage NS_AVAILABLE_MAC(10_13);
+
+/*! If non-nil, sets the image used by the Rating indicator style in place of the default faded placeholder image. The default value is nil.
+ 
+ If the custom placeholder is a template image, its fill opacity can be adjusted by modifying the opacity of the template image.
+ 
+ If both a ratingImage and ratingPlaceholderImage are set, each rating position is sized such that either image will fit without scaling (i.e. sized to the maximum width and height of both images). */
+@property (strong, nullable) NSImage *ratingPlaceholderImage NS_AVAILABLE_MAC(10_13);
+
+@end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLevelIndicatorCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,25 +1,24 @@
 NS_ASSUME_NONNULL_BEGIN
 
 typedef NS_ENUM(NSUInteger, NSLevelIndicatorStyle) {
-    NSRelevancyLevelIndicatorStyle,
-    NSContinuousCapacityLevelIndicatorStyle,
-    NSDiscreteCapacityLevelIndicatorStyle,
-    NSRatingLevelIndicatorStyle
+    NSLevelIndicatorStyleRelevancy,
+    NSLevelIndicatorStyleContinuousCapacity,
+    NSLevelIndicatorStyleDiscreteCapacity,
+    NSLevelIndicatorStyleRating
 };
 
@@ -62,9 +63,13 @@
 - (NSRect)rectOfTickMarkAtIndex:(NSInteger)index;
 - (double)tickMarkValueAtIndex:(NSInteger)index;
 
-- (void)setImage:(nullable NSImage*)image;
-
 @end
 
+/* Legacy style names. These constants will be deprecated in a future release. */
+static const NSLevelIndicatorStyle NSRelevancyLevelIndicatorStyle = NSLevelIndicatorStyleRelevancy;
+static const NSLevelIndicatorStyle NSContinuousCapacityLevelIndicatorStyle = NSLevelIndicatorStyleContinuousCapacity;
+static const NSLevelIndicatorStyle NSDiscreteCapacityLevelIndicatorStyle = NSLevelIndicatorStyleDiscreteCapacity;
+static const NSLevelIndicatorStyle NSRatingLevelIndicatorStyle = NSLevelIndicatorStyleRating;
+
 NS_ASSUME_NONNULL_END

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h	2017-05-25 22:46:18.000000000 -0400

@@ -186,7 +182,7 @@
 - (BOOL)performKeyEquivalent:(NSEvent *)event;
 - (BOOL)sendAction;
 - (void)sendDoubleAction;
-@property (nullable, assign) id<NSMatrixDelegate> delegate;
+@property (nullable, weak) id<NSMatrixDelegate> delegate;
 - (BOOL)textShouldBeginEditing:(NSText *)textObject;
 - (BOOL)textShouldEndEditing:(NSText *)textObject;
 - (void)textDidBeginEditing:(NSNotification *)notification;
@@ -209,7 +205,7 @@
 
 @interface NSMatrix(NSKeyboardUI)
 @property BOOL tabKeyTraversesCells;
-@property (nullable, assign) __kindof NSCell *keyCell;
+@property (nullable, strong) __kindof NSCell *keyCell;
 @end
 
 @protocol NSMatrixDelegate <NSControlTextEditingDelegate> @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMediaLibraryBrowserController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMediaLibraryBrowserController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMediaLibraryBrowserController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMediaLibraryBrowserController.h	2017-05-25 22:46:19.000000000 -0400

@@ -48,7 +48,7 @@
 @property NSRect frame;
 @property NSMediaLibrary mediaLibraries;
 
-+ (NSMediaLibraryBrowserController*)sharedMediaLibraryBrowserController;
+@property (class, readonly, strong) NSMediaLibraryBrowserController *sharedMediaLibraryBrowserController;
 - (IBAction)togglePanel:(nullable id)sender;
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenu.h	2017-05-25 22:46:18.000000000 -0400

@@ -122,7 +122,7 @@
 /* Returns the first item in the menu that matches the given property, or -1 if no item in the menu matches. */
 - (NSInteger)indexOfItemWithTitle:(NSString *)title;
 - (NSInteger)indexOfItemWithTag:(NSInteger)tag;
-- (NSInteger)indexOfItemWithRepresentedObject:(id)object;
+- (NSInteger)indexOfItemWithRepresentedObject:(nullable id)object;
 - (NSInteger)indexOfItemWithSubmenu:(nullable NSMenu *)submenu;
 - (NSInteger)indexOfItemWithTarget:(nullable id)target andAction:(nullable SEL)actionSelector;
 
@@ -203,7 +203,7 @@
 - (NSInteger)numberOfItemsInMenu:(NSMenu*)menu;
 - (BOOL)menu:(NSMenu*)menu updateItem:(NSMenuItem*)item atIndex:(NSInteger)index shouldCancel:(BOOL)shouldCancel;
     // implement either the first one or the next two to populate the menu
-- (BOOL)menuHasKeyEquivalent:(NSMenu*)menu forEvent:(NSEvent*)event target:(__nullable id* __nullable)target action:(__nullable SEL* __nullable)action;
+- (BOOL)menuHasKeyEquivalent:(NSMenu*)menu forEvent:(NSEvent*)event target:(__nullable id* __nonnull)target action:(__nullable SEL* __nonnull)action;
     // bypasses populating the menu for checking for key equivalents. set target and action on return
 
 /* indicates that the menu is being opened (displayed) or closed (hidden).  Do not modify the structure of the menu or the menu items from within these callbacks. */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItem.h	2017-05-25 22:46:18.000000000 -0400

@@ -99,11 +98,12 @@
 
 @property (readonly, copy) NSString *userKeyEquivalent;
 
+@property BOOL allowsKeyEquivalentWhenHidden NS_AVAILABLE_MAC(10_13);
 
 @property (nullable, strong) NSImage *image;
 
 @property (null_resettable, strong) NSImage *onStateImage; // checkmark by default
 @property (nullable, strong) NSImage *offStateImage; // none by default
 @property (null_resettable, strong) NSImage *mixedStateImage; // horizontal line by default?
@@ -159,6 +159,7 @@
 - (void)setMnemonicLocation:(NSUInteger)location NS_DEPRECATED_MAC(10_0, 10_6);
 - (NSUInteger)mnemonicLocation NS_DEPRECATED_MAC(10_0, 10_6);
 - (null_unspecified NSString *)mnemonic NS_DEPRECATED_MAC(10_0, 10_6);
+- (void)setTitleWithMnemonic:(NSString *)stringWithAmpersand NS_DEPRECATED_WITH_REPLACEMENT_MAC("setTitle:", 10_0, 10_13);
 
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h	2017-05-25 22:46:18.000000000 -0400

@@ -57,7 +59,7 @@
 // objects should be strong (retain) to demonstrate ownership and prevent deallocation.
 // Alternatively, one may hold a strong reference to the top level objects array.
 //
-- (BOOL)instantiateWithOwner:(nullable id)owner topLevelObjects:(NSArray * __nonnull * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
+- (BOOL)instantiateWithOwner:(nullable id)owner topLevelObjects:(NSArray * __nullable * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
 
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h	2017-05-25 22:46:18.000000000 -0400

@@ -14,7 +15,7 @@
 
 @interface NSBundle(NSNibLoading)
 
-- (BOOL)loadNibNamed:(NSString *)nibName owner:(nullable id)owner topLevelObjects:(NSArray * __nonnull * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
+- (BOOL)loadNibNamed:(NSNibName)nibName owner:(nullable id)owner topLevelObjects:(NSArray * __nullable * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
     /* Load a nib from this bundle with the specified file name and owner. Upon success, the method returns YES and the optional out-parameter topLevelObjects is populated with the top level objects of the nib. The objects adhere to the standard Cocoa memory management rules and are autoreleased. IBOutlet properties to top level objects should be strong (retain) to demonstrate ownership and prevent deallocation. Alternatively, one may hold a strong reference to the top level objects array. */
 
 @end

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2017-05-25 22:46:18.000000000 -0400

@@ -213,7 +204,7 @@
 @property (readonly, strong) NSOpenGLPixelFormat *pixelFormat NS_AVAILABLE_MAC(10_10);
 
 /* Drawable management */
-@property (nullable, assign) NSView *view;
+@property (nullable, weak) NSView *view;
 - (void)setFullScreen NS_DEPRECATED_MAC(10_0, 10_7, "Use a fullscreen NSOpenGLView instead");
 
 /* Deprecated in 10.7.  The -setOffScreen:width:height:rowbytes: API forces use of the software rasterizer, which is much slower than GPU rendering.  It is generally much better nowadays to use a normal pixel format with either an off-screen window or an FBO (GL_EXT_framebuffer_object), and then call glReadPixels() to read the rendered result back to CPU memory (if that's where it is needed).
@@ -229,7 +220,7 @@
 /* Current context control */
 - (void)makeCurrentContext;
 + (void)clearCurrentContext;
-+ (nullable NSOpenGLContext *)currentContext;
+@property (class, readonly, nullable, strong) NSOpenGLContext *currentContext;
 
 /* Copy attributes from another context */
 - (void)copyAttributesFromContext:(NSOpenGLContext *)context withMask:(GLbitfield)mask NS_DEPRECATED_MAC(10_0, 10_8);
@@ -277,21 +268,21 @@
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h	2017-05-25 22:46:19.000000000 -0400

 /* Provides access to the layer's associated view.  Subclasses shouldn't invoke -setView:, but can override it if desired to intercept the layer's association to, or dissociation from, a view.
 */
-@property (nullable, assign) NSView *view;
+@property (nullable, weak) NSView *view;
 
 /* Provides access to the layer's associated NSOpenGLPixelFormat.  Subclasses shouldn't invoke -setOpenGLPixelFormat:, but can override it if desired to intercept assignment of the layer's pixel format.
 */


diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h	2017-05-25 22:46:18.000000000 -0400

-- (NSArray<NSString *> *)outlineView:(NSOutlineView *)outlineView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedItems:(NSArray *)items;
+- (NSArray<NSString *> *)outlineView:(NSOutlineView *)outlineView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedItems:(NSArray *)items NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h	2017-05-25 22:46:18.000000000 -0400

-@property (nullable, assign) IBOutlet id<NSPageControllerDelegate> delegate;
+@property (nullable, weak) IBOutlet id<NSPageControllerDelegate> delegate;
 
 /* The viewController associated with the selected arrangedObject. May be nil if delegate is not supplying viewControllers.
  */


diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2017-05-25 22:46:18.000000000 -0400
 
@@ -82,40 +83,40 @@
 
-+ (NSParagraphStyle *)defaultParagraphStyle; // This class method returns a shared and cached NSParagraphStyle instance with the default style settings, with same value as the result of [[NSParagraphStyle alloc] init].
+@property (class, readonly, copy) NSParagraphStyle *defaultParagraphStyle; // This class property returns a shared and cached NSParagraphStyle instance with the default style settings, with same value as the result of [[NSParagraphStyle alloc] init].
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h	2017-05-25 22:46:18.000000000 -0400

@@ -70,11 +83,11 @@
     void *		_reserved[3] __unused;
 }
 
-+ (NSPasteboard *)generalPasteboard;
-+ (NSPasteboard *)pasteboardWithName:(NSString *)name;
+@property (class, readonly, strong) NSPasteboard *generalPasteboard;
++ (NSPasteboard *)pasteboardWithName:(NSPasteboardName)name;
 + (NSPasteboard *)pasteboardWithUniqueName;
 

 @optional
 /* Returns options for writing data of a type to a pasteboard.  Use the pasteboard argument to provide different options based on the pasteboard name, if desired.  Do not perform other pasteboard operations in the method implementation.
  */
    -/* Pasteboard Reading Options
+- (NSPasteboardWritingOptions)writingOptionsForType:(NSPasteboardType)type pasteboard:(NSPasteboard *)pasteboard;
 
 
@@ -318,32 +319,38 @@

+APPKIT_EXTERN NSPasteboardName NSGeneralPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameGeneral", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSFontPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameFont", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSRulerPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameRuler", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSFindPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameFind", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSDragPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameDrag", 10.0, 10.13);
+

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h	2017-05-25 22:46:19.000000000 -0400

-- (BOOL)setData:(nullable NSData *)data forType:(NSString *)type;
-- (BOOL)setString:(nullable NSString *)string forType:(NSString *)type;
-- (BOOL)setPropertyList:(nullable id)propertyList forType:(NSString *)type;
+- (BOOL)setData:(NSData *)data forType:(NSPasteboardType)type;
+- (BOOL)setString:(NSString *)string forType:(NSPasteboardType)type;
+- (BOOL)setPropertyList:(id)propertyList forType:(NSPasteboardType)type;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h	2017-05-25 22:46:19.000000000 -0400

 @property (nullable, copy) NSArray<NSString *> *allowedTypes;
 
-@property (nullable, assign) id<NSPathCellDelegate> delegate;
+@property (nullable, weak) id<NSPathCellDelegate> delegate;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h	2017-05-25 22:46:19.000000000 -0400

-@property (nullable, copy) NSImage *image;
+@property (nullable, strong) NSImage *image;
 
 @property (nullable, copy) NSURL *URL;


diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h	2017-05-25 22:46:18.000000000 -0400

@ -86,22 +96,21 @@
 
 /* Set or get the "shared" instance of NSPrintInfo. The shared print info object is the one that is used automatically by -[NSPageLayout runModal] and +[NSPrintOperation printOperationWithView:].
 */
-+ (void)setSharedPrintInfo:(NSPrintInfo *)printInfo;
 
@@ -143,12 +152,12 @@
 
 /* Return the default printer, if one has been selected by the user, nil otherwise.
 */
-+ (nullable NSPrinter *)defaultPrinter;
+@property (class, readonly, nullable, strong) NSPrinter *defaultPrinter;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h	2017-05-25 22:46:18.000000000 -0400

 /* The current print operation for this thread. If this is nil, there is no current operation for the current thread.
 */
-+ (nullable NSPrintOperation *)currentOperation;
-+ (void)setCurrentOperation:(nullable NSPrintOperation *)operation;
+@property (class, nullable, strong) NSPrintOperation *currentOperation;
 

 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h	2017-05-25 22:46:18.000000000 -0400

 @interface NSPrinter: NSObject<NSCopying, NSCoding> {
     @private
     NSString *_printerName;
@@ -39,11 +43,11 @@
 
 /* Return an array of strings that contain the human-readable names of all available printers.
 */
-+ (NSArray<NSString *> *)printerNames;
+@property (class, readonly, copy) NSArray<NSString *> *printerNames;
 
 /* Return an array of strings that contain the human-readable descriptions of the makes and models of all available printers. The array may contain fewer entries than the array that would be returned by an invocation of +printerNames.
 */
-+ (NSArray<NSString *> *)printerTypes;
+@property (class, readonly, copy) NSArray<NSPrinterTypeName> *printerTypes;
 
 /* Given a human-readable printer name of the sort that appears in a Print panel's "Printer:" popup menu, return an instance of NSPrinter if the named printer is available, nil otherwise.
 */

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h	2017-05-25 22:46:18.000000000 -0400

@@ -11,59 +11,26 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-struct __NSProgressIndicatorThreadInfo;
-typedef struct __NSProgressIndicatorThreadInfo _NSProgressIndicatorThreadInfo;
-
-//================================================================================
-//	NSprogressIndicator can support any size (for both determinate and indeterminate).
-//	But to get the best result the height of a progress indicator should be as follow:
-//
-//           	    with bezel    without bezel
-//	small		10		8	
-//	regular		14		12	
-//	large		18		16
-//	Aqua		12		12
-
-typedef NS_ENUM(NSUInteger, NSProgressIndicatorThickness) {
-    NSProgressIndicatorPreferredThickness 	= 14,
-    NSProgressIndicatorPreferredSmallThickness 	= 10,
-    NSProgressIndicatorPreferredLargeThickness	= 18,
-    NSProgressIndicatorPreferredAquaThickness	= 12
-};
-
 typedef NS_ENUM(NSUInteger, NSProgressIndicatorStyle) {
-    NSProgressIndicatorBarStyle = 0,
-    NSProgressIndicatorSpinningStyle = 1
+    NSProgressIndicatorStyleBar = 0,
+    NSProgressIndicatorStyleSpinning = 1
 };
 
+#pragma mark Deprecated declarations
+
+/* These constants do not accurately represent the geometry of NSProgressIndicator.  Use `controlSize` and `sizeToFit` instead.  These declarations will be formally marked deprecated in a future release.
+ */
+typedef NS_ENUM(NSUInteger, NSProgressIndicatorThickness) {
+    NSProgressIndicatorPreferredThickness      = 14,
+    NSProgressIndicatorPreferredSmallThickness = 10,
+    NSProgressIndicatorPreferredLargeThickness = 18,
+    NSProgressIndicatorPreferredAquaThickness  = 12
+};
+
+/* These declarations will be formally marked deprecated in a future release.
+ */
+static const NSProgressIndicatorStyle NSProgressIndicatorBarStyle = NSProgressIndicatorStyleBar;
+static const NSProgressIndicatorStyle NSProgressIndicatorSpinningStyle = NSProgressIndicatorStyleSpinning;
+
 @interface NSProgressIndicator (NSProgressIndicatorDeprecated)
 - (NSTimeInterval)animationDelay NS_DEPRECATED_MAC(10_0, 10_6);
 - (void)setAnimationDelay:(NSTimeInterval)delay NS_DEPRECATED_MAC(10_0, 10_6);

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h	2017-05-25 22:46:19.000000000 -0400

 
+/* The following strings are to be used as keys to the dictionary returned from the optional method ruleEditor: predicatePartsForCriterion: withDisplayValue: inRow: .  In order to construct a valid predicate, the union of the dictionaries for each item in the row must contain the required parts as described below: */
+typedef NSString * NSRuleEditorPredicatePartKey NS_STRING_ENUM;
+APPKIT_EXTERN NSRuleEditorPredicatePartKey const NSRuleEditorPredicateLeftExpression; /* The value of this key should be an NSExpression representing the left expression in the predicate; this value is required for a non-nil comparison predicate */
+APPKIT_EXTERN NSRuleEditorPredicatePartKey const NSRuleEditorPredicateRightExpression; /* The value of this key should be an NSExpression representing the right expression in the predicate; this value is required for a non-nil comparison predicate */
+APPKIT_EXTERN NSRuleEditorPredicatePartKey const NSRuleEditorPredicateComparisonModifier; /* NSNumber representing the NSComparisonPredicateModifier of the predicate; this value is optional and, if not specified, NSDirectPredicateModifier is assumed */
+APPKIT_EXTERN NSRuleEditorPredicatePartKey const NSRuleEditorPredicateOptions; /* NSNumber representing NSComparisonPredicateOptions; these are bitwise ORed together when constructing a predicate.  If none is specified, 0 (no options) is assumed. */
+APPKIT_EXTERN NSRuleEditorPredicatePartKey const NSRuleEditorPredicateOperatorType; /* NSNumber representing NSPredicateOperatorType; this value is required for a non-nil comparison predicate */
+APPKIT_EXTERN NSRuleEditorPredicatePartKey const NSRuleEditorPredicateCustomSelector; /* NSString representing a custom selector; if specified, this will override the operator type, options, and comparison modifier */
+APPKIT_EXTERN NSRuleEditorPredicatePartKey const NSRuleEditorPredicateCompoundType; /* NSNumber representing a NSCompoundPredicateType; if specified, the other keys are ignored and the predicate for the row will be an NSCompoundPredicate predicate, whose subpredicates are the predicates of the subrows of the given row. */
+
 typedef NS_ENUM(NSUInteger, NSRuleEditorNestingMode) {
     NSRuleEditorNestingModeSingle,	    /* Only a single row is allowed.  Plus/minus buttons will not be shown */
     NSRuleEditorNestingModeList,	    /* Allows a single list, with no nesting and no compound rows */
@@ -58,7 +68,7 @@
 @interface NSRuleEditor : NSControl {
     @private
     id _ruleDataSource;
-    id _ruleDelegate;
+    __weak id _ruleDelegate;
     NSIndexSet *_draggingRows;
     NSMutableArray *_rowCache;
     NSView *_slicesHolder;
@@ -104,7 +114,7 @@
 /* -- Configuring NSRuleEditor -- */
 
 /* Clients can call this method to set and get the delegate for the NSRuleEditor.  NSRuleEditor requires a delegate that implements the required NSRuleEditorDelegateMethods methods to function. */
-@property (nullable, assign) id<NSRuleEditorDelegate> delegate;
+@property (nullable, weak) id<NSRuleEditorDelegate> delegate;
 
 /* Clients can call this to automatically set a formatting dictionary based on the strings file with the given name.  Setting a formatting strings file searches the main bundle, and the bundle containing this nib, for a (possibly localized) strings file resource with the given name, loads it, and sets it as the formatting dictionary.  The resulting dictionary can be obtained with -[NSRuleEditor formattingDictionary].  If you set the formatting dictionary explicitly with -[NSRuleEditor setFormattingDictionary:], then it sets the current formattingStringsFilename to nil */
 @property (nullable, copy) NSString *formattingStringsFilename;
@@ -225,24 +235,13 @@
 
 
 /* When called, you should return an NSDictionary representing the parts of the predicate determined by the given criterion and value.  The keys of the dictionary should be the strings shown above that begin with NSRuleEditorPredicate..., and the values should be as described in the comments adjacent to the keys.  Implementation of this method is optional. */
-- (nullable NSDictionary<NSString *, id> *)ruleEditor:(NSRuleEditor *)editor predicatePartsForCriterion:(id)criterion withDisplayValue:(id)value inRow:(NSInteger)row;
+- (nullable NSDictionary<NSRuleEditorPredicatePartKey, id> *)ruleEditor:(NSRuleEditor *)editor predicatePartsForCriterion:(id)criterion withDisplayValue:(id)value inRow:(NSInteger)row;
 
 /* If ruleEditorRowsDidChange: is implemented, NSRuleEditor will automatically register its delegate to receive NSRuleEditorRowsDidChangeNotification notifications to this method. Implementation of this method is optional. */
 - (void)ruleEditorRowsDidChange:(NSNotification *)notification;
 
 @end
 
-/* The following strings are to be used as keys to the dictionary returned from the optional method ruleEditor: predicatePartsForCriterion: withDisplayValue: inRow: .  In order to construct a valid predicate, the union of the dictionaries for each item in the row must contain the required parts as described below: */
-
-APPKIT_EXTERN NSString * const NSRuleEditorPredicateLeftExpression; /* The value of this key should be an NSExpression representing the left expression in the predicate; this value is required for a non-nil comparison predicate */
-APPKIT_EXTERN NSString * const NSRuleEditorPredicateRightExpression; /* The value of this key should be an NSExpression representing the right expression in the predicate; this value is required for a non-nil comparison predicate */
-APPKIT_EXTERN NSString * const NSRuleEditorPredicateComparisonModifier; /* NSNumber representing the NSComparisonPredicateModifier of the predicate; this value is optional and, if not specified, NSDirectPredicateModifier is assumed */
-APPKIT_EXTERN NSString * const NSRuleEditorPredicateOptions; /* NSNumber representing NSComparisonPredicateOptions; these are bitwise ORed together when constructing a predicate.  If none is specified, 0 (no options) is assumed. */
-APPKIT_EXTERN NSString * const NSRuleEditorPredicateOperatorType; /* NSNumber representing NSPredicateOperatorType; this value is required for a non-nil comparison predicate */
-APPKIT_EXTERN NSString * const NSRuleEditorPredicateCustomSelector; /* NSString representing a custom selector; if specified, this will override the operator type, options, and comparison modifier */
-
-APPKIT_EXTERN NSString * const NSRuleEditorPredicateCompoundType; /* NSNumber representing a NSCompoundPredicateType; if specified, the other keys are ignored and the predicate for the row will be an NSCompoundPredicate predicate, whose subpredicates are the predicates of the subrows of the given row. */
-
 
 /* Posted to the default notification center whenever the view's rows change.
  * The object is the NSRuleEditor; there is no userInfo */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerMarker.h	2017-05-25 22:46:18.000000000 -0400
 /* Returns the ruler.
  */
-@property (readonly, assign) NSRulerView *ruler;
+@property (readonly, weak) NSRulerView *ruler;
 
 
 /* The location is set by the -init... method and the -setLocation: method.  Location is an x position for horizontal rulers or a y position for vertical rulers.  It is expressed in the client view's coordinate system.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h	2017-03-03 20:14:11.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h	2017-05-25 22:46:18.000000000 -0400

@@ -12,15 +12,20 @@
 
 @class NSScrollView, NSRulerMarker;
 
 typedef NS_ENUM(NSUInteger, NSRulerOrientation) {
     NSHorizontalRuler,
     NSVerticalRuler
 };
 
+typedef NSString * NSRulerViewUnitName NS_EXTENSIBLE_STRING_ENUM;
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitInches NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitCentimeters NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitPoints NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitPicas NS_AVAILABLE_MAC(10_13);

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h	2017-05-25 22:46:19.000000000 -0400

@@ -149,7 +149,7 @@
 + (nullable instancetype)runningApplicationWithProcessIdentifier:(pid_t)pid;
 
 /* Returns an NSRunningApplication representing this application. */
-+ (instancetype)currentApplication;
+@property (class, readonly, strong) __kindof NSRunningApplication *currentApplication;
 
 /*
  *  Cause any applications that are invisibly still running (see NSProcessInfo.h automatic termination methods and docs) to terminate as if triggered by system memory pressure
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSavePanel.h	2017-05-25 22:46:18.000000000 -0400

@@ -17,8 +17,8 @@
 /* Return codes from the open/save panel.
 */
 enum {
-    NSFileHandlingPanelCancelButton	= NSModalResponseCancel,
-    NSFileHandlingPanelOKButton	= NSModalResponseOK,
+    NSFileHandlingPanelCancelButton NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSModalResponseCancel", 10_0, 10_13) = NSModalResponseCancel,
+    NSFileHandlingPanelOKButton	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSModalResponseOK", 10_0, 10_13) = NSModalResponseOK,
 };
 
 typedef struct __SPFlags {

-@property (nullable, assign) id<NSOpenSavePanelDelegate> delegate;
+@property (nullable, weak) id<NSOpenSavePanelDelegate> delegate;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h	2017-05-25 22:46:18.000000000 -0400
@@ -27,18 +27,18 @@
     id _auxiliaryStorage;
 }
 
-+ (nullable NSArray<NSScreen *> *)screens;		/* All screens; first one is "zero" screen */
-+ (nullable NSScreen *)mainScreen;	/* Screen with key window */
-+ (nullable NSScreen *)deepestScreen;
+@property (class, readonly, copy) NSArray<NSScreen *> *screens;	/* All screens; first one is "zero" screen */
+@property (class, readonly, nullable, strong) NSScreen *mainScreen;	/* Screen with key window */
+@property (class, readonly, nullable, strong) NSScreen *deepestScreen;

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h	2017-05-25 22:46:18.000000000 -0400

@@ -119,7 +119,7 @@
 
 @property (readonly) NSRect documentVisibleRect;
 @property (readonly) NSSize contentSize;
-@property (nullable, assign) __kindof NSView *documentView;
+@property (nullable, strong) __kindof NSView *documentView;
 @property (strong) NSClipView *contentView;
 @property (nullable, strong) NSCursor *documentCursor;
 @property NSBorderType borderType;
@@ -234,8 +234,7 @@
 
 @interface NSScrollView(NSRulerSupport)
 
-+ (void)setRulerViewClass:(nullable Class)rulerViewClass;
-+ (Class)rulerViewClass;
+@property (class, null_resettable) Class rulerViewClass;
 
 @property BOOL rulersVisible;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScroller.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScroller.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScroller.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScroller.h	2017-05-25 22:46:18.000000000 -0400

@@ -123,7 +123,7 @@
 
 /* Returns the style of scrollers that applications should use wherever possible.  This value is determined by the Appearance preference panel's "Show scroll bars" setting for the current user, and -- when the user's prefernce is set to "Automatically based on input device" -- by the set of built-in and connected pointing devices and the user's scroll capability preference settings for them.  The preferredScrollerStyle will therefore change over time, and applications should be prepared to adapt their user interfaces to the new scroller style if needed.  In most cases, the updating is automatic: When the preferredScrollerStyle changes, AppKit notifies all NSScrollView instances, sending -setScrollerStyle: to each with the new style, which causees each NSScrollView to automatically re-tile (update its layout) to adapt to the new scroller style.  Some NSScrollView instances may refuse the new scroller style setting if they cannot accommodate it for compatibility reasons (presence of accessory views or legacy scroller subclasses prevent use of Overlay scrollers), but most instances will switch to the specified new preferredScrollerStyle.  Clients that wish to be notified of changes to +preferredScrollerStyle's return value can subscribe to NSPreferredScrollerStyleDidChangeNotification (declared below).
 */
-+ (NSScrollerStyle)preferredScrollerStyle NS_AVAILABLE_MAC(10_7);
+@property (class, readonly) NSScrollerStyle preferredScrollerStyle NS_AVAILABLE_MAC(10_7);
 
 /* Accessors for scroller's style.  For a scroller that's managed by an NSScrollView, the setter is automatically invoked by the ScrollView with the appropriate setting, according to the user's Appearance preference settings and possibly what pointing device(s) are present.
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubber.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubber.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubber.h	2016-11-28 23:51:05.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubber.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  NSScrubber.h
  Application Kit
- Copyright (c) 2016, Apple Inc.
+ Copyright (c) 2016-2017, Apple Inc.
  All rights reserved.
  */
 
@@ -86,7 +86,7 @@
 
 /*!
  * @class NSScrubber
- * @abstract @c NSScrubber is a control designed for the Touch Bar environment. 
+ * @abstract @c NSScrubber is a control designed for the NSTouchBar environment. 
  *
  * @c NSScrubber arranges a finite number of "items" (represented by views of type @c NSScrubberItemView ) according to a layout object (see @c NSScrubberLayout ), and provides several methods for navigating and selecting those items.
  *
@@ -96,8 +96,8 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubber : NSView {
 @private
-    id _delegate;
-    id _dataSource;
+    __weak id _delegate;
+    __weak id _dataSource;
     id _tx;
 
     NSScrollView *_scrollView;
@@ -126,8 +126,7 @@
     unsigned int _continuous:1;
     unsigned int _ignoresTouches:1;
     unsigned int _trackingChangedItem:1;
-    unsigned int _setFloating:1;
-    unsigned int _reservedFlags:26 __unused;
+    unsigned int _reservedFlags:27 __unused;
     
 #ifndef __OBJC2__
     id _reserved __unused;
@@ -215,13 +214,13 @@
 #pragma mark Item Reuse Queue
 
 /// Registers a @c NSScrubberItemView class to be instantiated for the given @c itemIdentifier. Raises an exception if @c itemViewClass is not a subclass of @c NSScrubberItemView. Passing @c nil for @c itemViewClass removes a previous registration. Registrations made through this method do not persist through NSCoding.
-- (void)registerClass:(nullable Class)itemViewClass forItemIdentifier:(NSString *)itemIdentifier;
+- (void)registerClass:(nullable Class)itemViewClass forItemIdentifier:(NSUserInterfaceItemIdentifier)itemIdentifier;
 
 /// Register a nib to be instantiated for the given @c itemIdentifier. The nib must contain a top-level object which is a subclass of NSScrubberItemView; otherwise, @c -makeItemWithIdentifier: may return @c nil for this identifier. Passing @c nil for @c nib removes a previous registration.
-- (void)registerNib:(nullable NSNib *)nib forItemIdentifier:(NSString *)itemIdentifier;
+- (void)registerNib:(nullable NSNib *)nib forItemIdentifier:(NSUserInterfaceItemIdentifier)itemIdentifier;
 
 /// Creates or reuses a @c NSScrubberItemView corresponding to the provided @c itemIdentifier. @c NSScrubber searches, in order: the reuse queue, the list of registered classes, and then the list of registered nibs. If the reuse queue is empty, and there is no Class or Interface Builder archive registered for the @c itemIdentifier, this method returns @c nil.
-- (nullable __kindof NSScrubberItemView *)makeItemWithIdentifier:(NSString *)itemIdentifier owner:(nullable id)owner;
+- (nullable __kindof NSScrubberItemView *)makeItemWithIdentifier:(NSUserInterfaceItemIdentifier)itemIdentifier owner:(nullable id)owner;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h	2016-11-28 23:51:05.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberItemView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  NSScrubberItemView.h
  Application Kit
- Copyright (c) 2016, Apple Inc.
+ Copyright (c) 2016-2017, Apple Inc.
  All rights reserved.
  */
 
@@ -18,12 +18,13 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberArrangedView : NSView {
 @private
+    id _cache;
     os_unfair_lock _flagLock;
     unsigned int _selected:1;
     unsigned int _highlighted:1;
 #if !__OBJC2__
     unsigned int _reservedArrangedViewFlags:30 __unused;
-    void *_arrangedViewReserved[3] __unused;
+    id _arrangedViewReserved[2] __unused;
 #endif
 }
 
@@ -43,7 +44,7 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberSelectionView : NSScrubberArrangedView {
 #if !__OBJC2__
-    void *_selectionViewReserved[4] __unused;
+    id _selectionViewReserved[4] __unused;
 #endif
 }
 @end
@@ -64,7 +65,7 @@
     unsigned int _edge:2;
 #if !__OBJC2__
     unsigned int _scrubberItemViewReservedFlags:30 __unused;
-    void *_scrubberItemViewReserved[3] __unused;
+    id _scrubberItemViewReserved[3] __unused;
 #endif
 }
 
@@ -81,7 +82,7 @@
 @private
     NSTextField *_textField;
 #if !__OBJC2__
-    void *_scrubberTextItemViewReserved[4] __unused;
+    id _scrubberTextItemViewReserved[4] __unused;
 #endif
 }
 
@@ -103,7 +104,7 @@
     NSImageView *_imageView;
     NSImageAlignment _alignment;
 #if !__OBJC2__
-    void *_scrubberImageItemViewReserved[4] __unused;
+    id _scrubberImageItemViewReserved[4] __unused;
 #endif
 }
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h	2016-11-28 23:51:08.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  NSScrubberLayout.h
  Application Kit
- Copyright (c) 2016, Apple Inc.
+ Copyright (c) 2016-2017, Apple Inc.
  All rights reserved.
  */
 
@@ -25,8 +25,10 @@
     NSInteger _itemIndex;
     NSRect _frame;
     CGFloat _alpha;
+    unsigned int _escapes:1;
+    unsigned int _reservedLayoutAttributeFlags:31;
 #ifndef __OBJC2__
-    id _reserved[3] __unused;
+    id _reserved[2] __unused;
 #endif
 }
 
@@ -47,10 +49,9 @@
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSScrubberLayout : NSObject <NSCoding> {
 @private
-    id _private;
+    __weak id _private;
     unsigned int _dirty:1;
-    unsigned int _unprepared:1;
-    unsigned int _reservedFlags:30 __unused;
+    unsigned int _reservedFlags:31 __unused;
 }
 
 #pragma mark Base Implementation
@@ -59,7 +60,7 @@
  */
 
 /// Specifies a class for describing layout attributes. By default, this is @c NSScrubberLayoutAttributes, but subclasses may override this method to use a custom subclass of @c NSScrubberLayoutAttributes.
-+ (Class)layoutAttributesClass;
+@property (class, readonly) Class layoutAttributesClass;
 
 /// The NSScrubber control that this layout is assigned to, or @c nil if the receiver is not assigned to a scrubber.
 @property (weak, nullable, readonly) NSScrubber *scrubber;
@@ -75,14 +76,14 @@
 
 #pragma mark Subclassing Hooks
 /* 
- The following methods should be implemented by subclasses.
+ The following methods and properties should be implemented by subclasses.
  */
 
 /// Following any invalidation in layout, @c NSScrubber will call @c prepareLayout on its layout object prior to requesting any other layout information. Subclasses should use this method to perform upfront calculations and caching. The base implementation of this method does nothing.
 - (void)prepareLayout;
 
 /// Returns the content size for all elements within the scrubber. The base implementation returns @c NSZeroSize.
-- (NSSize)scrubberContentSize;
+@property (readonly) NSSize scrubberContentSize;
 
 /// Returns the layout attributes for a single item within the scrubber. The base implementation returns @c nil.
 - (nullable __kindof NSScrubberLayoutAttributes *)layoutAttributesForItemAtIndex:(NSInteger)index;
@@ -91,16 +92,16 @@
 - (NSSet<__kindof NSScrubberLayoutAttributes *> *)layoutAttributesForItemsInRect:(NSRect)rect;
 
 /// If @c YES, the scrubber will invalidate its layout when the selection changes. The default value is @c NO. Subclasses should return @c YES if the selection index affects the item layout.
-- (BOOL)shouldInvalidateLayoutForSelectionChange;
+@property (readonly) BOOL shouldInvalidateLayoutForSelectionChange;
 
 /// If @c YES, the scrubber will invalidate its layout when an item is highlighted. The default value is @c NO. Subclasses should return @c YES if the highlight state affects the item layout.
-- (BOOL)shouldInvalidateLayoutForHighlightChange;
+@property (readonly) BOOL shouldInvalidateLayoutForHighlightChange;
 
 /// If @c YES, the scrubber will invalidate its layout in response to a change in the visible region. The default value is @c NO. Subclasses which rely on the size or origin of the visible region should return @c YES.
 - (BOOL)shouldInvalidateLayoutForChangeFromVisibleRect:(NSRect)fromVisibleRect toVisibleRect:(NSRect)toVisibleRect;
 
 /// If @c YES, the layout object will automatically have its inputs and outputs mirrored in right-to-left interfaces. The default value is @c YES. Subclasses that wish to handle RTL layout manually should return @c NO.
-- (BOOL)automaticallyMirrorsInRightToLeftLayout;
+@property (readonly) BOOL automaticallyMirrorsInRightToLeftLayout;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchField.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSSearchField.h
     Application Kit
-    Copyright (c) 2003-2016, Apple Inc.
+    Copyright (c) 2003-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -10,6 +10,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * NSSearchFieldRecentsAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+
 @class NSSearchField;
 
 @protocol NSSearchFieldDelegate <NSTextFieldDelegate>
@@ -47,7 +49,7 @@
 @property (copy) NSArray<NSString *> *recentSearches;
 
 /* must be set to use. default is nil which means no autosave. */
-@property (nullable, copy) NSString *recentsAutosaveName;
+@property (nullable, copy) NSSearchFieldRecentsAutosaveName recentsAutosaveName;
 
 /* set/get search menu template. Menu can use custom tagged items to indicate special items. this menu isn't actually set but used to construct the dynamic search menu. if cleared, then we don't track recents. */
 @property (nullable, strong) NSMenu *searchMenuTemplate NS_AVAILABLE_MAC(10_10);
@@ -60,7 +62,7 @@
 
 @property BOOL sendsSearchStringImmediately NS_AVAILABLE_MAC(10_10);
 
-@property (nullable, assign) id<NSSearchFieldDelegate> delegate NS_AVAILABLE_MAC(10_11);
+@property (nullable, weak) id<NSSearchFieldDelegate> delegate NS_AVAILABLE_MAC(10_11);
 
 /* Defaults to YES. When set, the search field's components are centered within the control if the field is empty and does not have focus. When receiving focus, given the field is empty, the centered objects will animate to the edges of the control. When this property is set to NO, the components are always at the edge. When set ot YES, wantsLayer is also set to YES.
 */

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2016-11-28 23:51:07.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2017-05-25 22:46:18.000000000 -0400
@@ -27,12 +28,27 @@
     NSSegmentStyleSmallSquare = 6,
     NSSegmentStyleSeparated NS_ENUM_AVAILABLE_MAC(10_10) = 8,
     
     NSSegmentStyleTexturedRounded NS_ENUM_AVAILABLE_MAC(10_5) = 2,
     NSSegmentStyleCapsule NS_ENUM_AVAILABLE_MAC(10_5) = 5
 } NS_ENUM_AVAILABLE_MAC(10_5);
 
-@interface NSSegmentedControl : NSControl {
+typedef NS_ENUM(NSInteger, NSSegmentDistribution) {
+    /// Dynamically sized segments will be sized to fit their contents, any remaining space will be left blank. Default value.
+    NSSegmentDistributionFit = 0,
+    
+    /// Dynamically sized segments will be sized to fill the available space, with extra space being distributed equally among them
+    NSSegmentDistributionFill,
+    
+    /// Dynamically sized segments will be sized to fill the available space, and kept the same size as each other
+    NSSegmentDistributionFillEqually,
+    
+    /// Dynamically sized segments will be sized to fill the available space, and kept proportional to their fitting size
+    NSSegmentDistributionFillProportionally,
+    
+} NS_ENUM_AVAILABLE_MAC(10_13);
+
+@interface NSSegmentedControl : NSControl <NSUserInterfaceCompression> {
   @private
     NSInteger _reserved1;
     NSInteger _reserved2;

@@ -69,6 +83,15 @@
 - (void)setEnabled:(BOOL)enabled forSegment:(NSInteger)segment;
 - (BOOL)isEnabledForSegment:(NSInteger)segment;
 
+- (void)setToolTip:(nullable NSString *)toolTip forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+- (nullable NSString *)toolTipForSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+
+- (void)setTag:(NSInteger)tag forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+- (NSInteger)tagForSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+
+- (void)setShowsMenuIndicator:(BOOL)showsMenuIndicator forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+- (BOOL)showsMenuIndicatorForSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+
 @property NSSegmentStyle segmentStyle NS_AVAILABLE_MAC(10_5);
 
 @property (getter=isSpringLoaded) BOOL springLoaded NS_AVAILABLE_MAC(10_10_3); // sends action on deep-press or extended hover while dragging. Defaults to NO.
@@ -81,6 +104,13 @@
 
 @property (nullable, copy) NSColor *selectedSegmentBezelColor NS_AVAILABLE_MAC(10_12_2); // The color of the selected segment's bevel, in appearances that support it
 
+@property (readonly) NSInteger indexOfSelectedItem NS_AVAILABLE_MAC(10_4); // same as selectedSegment, but useful for connecting a segmented control to -[NSTabView takeSelectedTabViewItemFromSender:]
+
+- (void)setAlignment:(NSTextAlignment)alignment forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13); // Controls the content alignment of the specified segment. Defaults to NSTextAlignmentNatural and results in the standard centered cluster of content
+- (NSTextAlignment)alignmentForSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_13);
+
+@property NSSegmentDistribution segmentDistribution NS_AVAILABLE_MAC(10_13); // Defaults to NSSegmentDistributionFill
+
 @end
 
 @interface NSSegmentedControl (NSSegmentedControlConvenience)
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h	2017-05-25 22:46:19.000000000 -0400
@@ -59,7 +59,7 @@
 @private
     id _reserved;
 }
-@property (nullable, assign) id <NSSharingServiceDelegate> delegate;
+@property (nullable, weak) id <NSSharingServiceDelegate> delegate;
@@ -223,9 +219,9 @@
     id _reserved;
 }
 
-@property (nullable, assign) id <NSSharingServicePickerDelegate> delegate;
+@property (nullable, weak) id <NSSharingServicePickerDelegate> delegate;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2017-05-25 22:46:18.000000000 -0400

@@ -213,8 +213,6 @@
 - (void)breakLineAtIndex:(NSUInteger)location;
 - (NSUInteger)glyphIndexToBreakLineByHyphenatingWordAtIndex:(NSUInteger)charIndex;
 - (NSUInteger)glyphIndexToBreakLineByWordWrappingAtIndex:(NSUInteger)charIndex;
-- (void)layoutTab;
-- (NSLayoutStatus)layoutControlGlyphForLineFragment:(NSRect)lineFrag;
 
 - (void)fullJustifyLineAtGlyphIndex:(NSUInteger)glyphIndexForLineBreak;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2017-05-25 22:46:18.000000000 -0400

@@ -42,12 +45,12 @@
 */
 - (nullable instancetype)initWithData:(NSData *)data;
 
 // Pasteboard support
 + (BOOL)canInitWithPasteboard:(NSPasteboard *)pasteboard;
-+ (NSArray<NSString *> *)soundUnfilteredTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *soundUnfilteredTypes NS_AVAILABLE_MAC(10_5);
 - (nullable instancetype)initWithPasteboard:(NSPasteboard *)pasteboard;
 - (void)writeToPasteboard:(NSPasteboard *)pasteboard;
 
@@ -58,7 +61,7 @@
 - (BOOL)stop;
 @property (getter=isPlaying, readonly) BOOL playing;
 
-@property (nullable, assign) id<NSSoundDelegate> delegate;
+@property (nullable, weak) id<NSSoundDelegate> delegate;
 
 
 /* Returns the duration of the sound in seconds.

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h	2017-05-25 22:46:18.000000000 -0400

@@ -25,7 +25,7 @@
 - (void)startListening;
 - (void)stopListening;
 
-@property (nullable, assign) id<NSSpeechRecognizerDelegate> delegate;
+@property (nullable, weak) id<NSSpeechRecognizerDelegate> delegate;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h	2016-11-28 23:51:07.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h	2017-05-25 22:46:18.000000000 -0400

@@ -17,6 +17,20 @@
 
 @class NSString, NSOrthography, NSPanel, NSView, NSViewController, NSMenu;
 
+/* Optional keys that may be used in the options dictionary with checkString:range:types:options:inSpellDocumentWithTag:orthography:wordCount:, requestCheckingOfString:range:types:options:inSpellDocumentWithTag:completionHandler:, and menuForResult:string:options:atLocation:inView:. */
+typedef NSString * NSTextCheckingOptionKey NS_STRING_ENUM;
+APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingOrthographyKey        NS_AVAILABLE_MAC(10_6);  // NSOrthography indicating an orthography to be used as a starting point for orthography checking, or as the orthography if orthography checking is not enabled
+APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingQuotesKey             NS_AVAILABLE_MAC(10_6);  // NSArray containing four strings to be used with NSTextCheckingTypeQuote (opening double quote, closing double quote, opening single quote, and closing single quote in that order); if not specified, values will be taken from user's preferences
+APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingReplacementsKey       NS_AVAILABLE_MAC(10_6);  // NSDictionary containing replacements to be used with NSTextCheckingTypeReplacement; if not specified, values will be taken from user's preferences
+APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingReferenceDateKey      NS_AVAILABLE_MAC(10_6);  // NSDate to be associated with the document, used as a referent for relative dates; if not specified, the current date will be used
+APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingReferenceTimeZoneKey  NS_AVAILABLE_MAC(10_6);  // NSTimeZone to be associated with the document, used as a referent for dates without time zones; if not specified, the current time zone will be used
+APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingDocumentURLKey        NS_AVAILABLE_MAC(10_6);  // NSURL to be associated with the document
+APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingDocumentTitleKey      NS_AVAILABLE_MAC(10_6);  // NSString, a title to be associated with the document
+APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingDocumentAuthorKey     NS_AVAILABLE_MAC(10_6);  // NSString, name of an author to be associated with the document
+APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingRegularExpressionsKey NS_AVAILABLE_MAC(10_7);  // NSArray of NSRegularExpressions to be matched in the text of the document
+APPKIT_EXTERN NSTextCheckingOptionKey NSTextCheckingSelectedRangeKey      NS_AVAILABLE_MAC(10_12); // NSValue containing NSRange, should be the portion of the selected range intersecting the string being checked, or a zero-length range if there is an insertion point in or adjacent to the string being checked, or NSMakeRange(NSNotFound, 0) if the selection is entirely outside of the string being checked.
+
+
 /* The NSSpellChecker object is used by a client (e.g. a document in an application) to spell-check a given NSString.  There is only one NSSpellChecker instance per application (since spell-checking is interactive and you only have one mouse and one keyboard).
 
 The string being spell-checked need only be valid for the duration of the call to checkSpellingOfString:... or countWordsInString:.
@@ -76,8 +90,8 @@
 }
 
 /* Only one per application. */
-+ (NSSpellChecker *)sharedSpellChecker;
+@property (class, readonly, strong) NSSpellChecker *sharedSpellChecker;
 
-- (nullable NSMenu *)menuForResult:(NSTextCheckingResult *)result string:(NSString *)checkedString options:(nullable NSDictionary<NSString *, id> *)options atLocation:(NSPoint)location inView:(NSView *)view NS_AVAILABLE_MAC(10_6);
-
-/* Optional keys that may be used in the options dictionary with checkString:range:types:options:inSpellDocumentWithTag:orthography:wordCount:, requestCheckingOfString:range:types:options:inSpellDocumentWithTag:completionHandler:, and menuForResult:string:options:atLocation:inView:. */
-APPKIT_EXTERN NSString * NSTextCheckingOrthographyKey        NS_AVAILABLE_MAC(10_6);  // NSOrthography indicating an orthography to be used as a starting point for orthography checking, or as the orthography if orthography checking is not enabled
-APPKIT_EXTERN NSString * NSTextCheckingQuotesKey             NS_AVAILABLE_MAC(10_6);  // NSArray containing four strings to be used with NSTextCheckingTypeQuote (opening double quote, closing double quote, opening single quote, and closing single quote in that order); if not specified, values will be taken from user's preferences
-APPKIT_EXTERN NSString * NSTextCheckingReplacementsKey       NS_AVAILABLE_MAC(10_6);  // NSDictionary containing replacements to be used with NSTextCheckingTypeReplacement; if not specified, values will be taken from user's preferences
-APPKIT_EXTERN NSString * NSTextCheckingReferenceDateKey      NS_AVAILABLE_MAC(10_6);  // NSDate to be associated with the document, used as a referent for relative dates; if not specified, the current date will be used
-APPKIT_EXTERN NSString * NSTextCheckingReferenceTimeZoneKey  NS_AVAILABLE_MAC(10_6);  // NSTimeZone to be associated with the document, used as a referent for dates without time zones; if not specified, the current time zone will be used
-APPKIT_EXTERN NSString * NSTextCheckingDocumentURLKey        NS_AVAILABLE_MAC(10_6);  // NSURL to be associated with the document
-APPKIT_EXTERN NSString * NSTextCheckingDocumentTitleKey      NS_AVAILABLE_MAC(10_6);  // NSString, a title to be associated with the document
-APPKIT_EXTERN NSString * NSTextCheckingDocumentAuthorKey     NS_AVAILABLE_MAC(10_6);  // NSString, name of an author to be associated with the document
-APPKIT_EXTERN NSString * NSTextCheckingRegularExpressionsKey NS_AVAILABLE_MAC(10_7);  // NSArray of NSRegularExpressions to be matched in the text of the document
-APPKIT_EXTERN NSString * NSTextCheckingSelectedRangeKey      NS_AVAILABLE_MAC(10_12); // NSValue containing NSRange, should be the portion of the selected range intersecting the string being checked, or a zero-length range if there is an insertion point in or adjacent to the string being checked, or NSMakeRange(NSNotFound, 0) if the selection is entirely outside of the string being checked.
-
+- (nullable NSMenu *)menuForResult:(NSTextCheckingResult *)result string:(NSString *)checkedString options:(nullable NSDictionary<NSTextCheckingOptionKey, id> *)options atLocation:(NSPoint)location inView:(NSView *)view NS_AVAILABLE_MAC(10_6);
 
 /* Methods for obtaining the default values for NSTextCheckingQuotesKey and NSTextCheckingReplacementsKey. */
 - (NSArray<NSString *> *)userQuotesArrayForLanguage:(NSString *)language NS_AVAILABLE_MAC(10_6);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h	2017-05-25 22:46:18.000000000 -0400
@@ -26,7 +26,7 @@
  * NSViewController's methods \c -addChildViewController:, \c -insertViewController:atIndex:, and \c -removeChildViewControllerAtIndex: can all be used as convience methods to add children; default SplitViewItems will be appropriately created or destroyed.
  */
 NS_CLASS_AVAILABLE_MAC(10_10)
-@interface NSSplitViewController : NSViewController <NSSplitViewDelegate> {
+@interface NSSplitViewController : NSViewController <NSSplitViewDelegate, NSUserInterfaceValidations> {
 @private
     NSSplitView *_splitView;
     id _splitViewControllerPrivateData;
@@ -76,6 +76,9 @@
  */
 @property CGFloat minimumThicknessForInlineSidebars NS_AVAILABLE_MAC(10_11);
 
+/// Validates items with an action of `toggleSidebar:` to reflect the status of the sidebar item contained within the receiver.
+- (BOOL)validateUserInterfaceItem:(id<NSValidatedUserInterfaceItem>)item NS_AVAILABLE_MAC(10_11);
+
 /* Overridden methods from NSViewController. These require a call to super if overriden by a subclass */
 - (void)viewDidLoad NS_REQUIRES_SUPER;

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStatusItem.h	2017-05-25 22:46:19.000000000 -0400

@@ -44,7 +46,7 @@
 
 /*  The status bar that the receiver is displayed in.
  */
-@property (readonly, assign) NSStatusBar *statusBar;
+@property (readonly, weak) NSStatusBar *statusBar;
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h	2017-05-25 22:46:18.000000000 -0400

@@ -18,14 +21,17 @@
     };
 }
 
+/* The main UI storyboard for the application, specified by the "NSMainStoryboardFile" key in its Info.plist */
+@property (class, readonly, strong, nullable) NSStoryboard *mainStoryboard NS_AVAILABLE_MAC(10_13);
+

 @interface NSAttributedString(NSStringDrawing)
@@ -135,7 +136,7 @@
 
 	/* Delegate */
 
-@property (nullable, assign) id<NSTabViewDelegate> delegate;
+@property (nullable, weak) id<NSTabViewDelegate> delegate;
 
 	/* Hit testing */
 
@@ -71,13 +72,10 @@
  */
 @property (nullable, strong) NSViewController *viewController NS_AVAILABLE_MAC(10_10);
 
 @property (readonly) NSTabState tabState;
 @property (nullable, readonly) NSTabView *tabView;
 
-@property (nullable, assign) NSView *initialFirstResponder;
+@property (nullable, weak) NSView *initialFirstResponder;
 
 /* The following methods provide support for tooltips on the tabs a tab view.  The default behavior is to use the label as a tooltip if the label is truncated due to insufficient space; this automatic tooltip is never returned by the toolTip method.  If you explicitly set a non-nil tooltip, this default behavior is suppressed, and the given tooltip will be used whether or not the label is truncated.
 */

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableColumn.h	2017-05-25 22:46:19.000000000 -0400
-@property (copy) NSString *identifier;
+@property (copy) NSUserInterfaceItemIdentifier identifier;
 
-@property (nullable, assign) NSTableView *tableView;
+@property (nullable, weak) NSTableView *tableView;
 
 /* Gets and sets the current width of the NSTableColumn. The default for is 100.0. Calling setWidth: with a width that is less than the minWidth or larger than the maxWidth will automatically be constrained to minWidth or maxWidth as appropriate.
  */

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableHeaderView.h	2017-05-25 22:46:19.000000000 -0400

@@ -35,7 +35,7 @@
     id _viewDataX;
 }
 
-@property (nullable, assign) NSTableView *tableView;
+@property (nullable, weak) NSTableView *tableView;

@@ -340,7 +342,7 @@
 
 /* Support for highlightable column header, for use with row selection.
 */
-@property (nullable, assign) NSTableColumn *highlightedTableColumn;
+@property (nullable, weak) NSTableColumn *highlightedTableColumn;
 
 #pragma mark -
 #pragma mark ***** Drag and Drop *****
@@ -609,6 +611,11 @@
  */
 @property NSUserInterfaceLayoutDirection userInterfaceLayoutDirection; // NS_AVAILABLE_MAC(10_12);
 
+/* View Based TableViews: When set to YES, the table will utilize autolayout for the row heights. Set the rowHeight property to provide an estimated row height for views that are not yet loaded. This is not required, but it is recommended in order to provide a proper estimate for the scroll bars. The delegate method -tableView:heightOfRow: can still be used to provide a more specific estimated row height. Note that a rowView's height is set to the rowHeight plus intercellSpacing.height, so an estimated rowHeight should have the intercellSpacing.height subtracted from it. The default value is NO. This value is encoded.
+ */
+@property BOOL usesAutomaticRowHeights NS_AVAILABLE_MAC(10_13);
+
+
 @end
 
 #pragma mark -

@@ -813,7 +820,7 @@
 
 /* Dragging Destination Support - NSTableView data source objects can support file promised drags by adding NSFilesPromisePboardType to the pasteboard in tableView:writeRowsWithIndexes:toPasteboard:.  NSTableView implements -namesOfPromisedFilesDroppedAtDestination: to return the results of this data source method.  This method should returns an array of filenames for the created files (filenames only, not full paths).  The URL represents the drop location.  For more information on file promise dragging, see documentation on the NSDraggingSource protocol and -namesOfPromisedFilesDroppedAtDestination:.
 */
-- (NSArray<NSString *> *)tableView:(NSTableView *)tableView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedRowsWithIndexes:(NSIndexSet *)indexSet;
+- (NSArray<NSString *> *)tableView:(NSTableView *)tableView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedRowsWithIndexes:(NSIndexSet *)indexSet NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseReceiver objects instead");
 
@@ -50,18 +50,17 @@
 
 /* Movement codes for movement between fields; these codes are the integer values of the NSTextMovement key in NSTextDidEndEditing notifications, and are used when completions change in the NSTextView method insertCompletion:forPartialWordRange:movement:isFinal:.  Note that the value 0 is used for movements that do not fall under any of the other values, hence NSOtherTextMovement is a more appropriate name than the previous NSIllegalTextMovement.
 */
-enum {
-    NSIllegalTextMovement		= 0,
-    NSReturnTextMovement		= 0x10,
-    NSTabTextMovement			= 0x11,
-    NSBacktabTextMovement		= 0x12,
-    NSLeftTextMovement			= 0x13,
-    NSRightTextMovement			= 0x14,
-    NSUpTextMovement			= 0x15,
-    NSDownTextMovement			= 0x16,
-    NSCancelTextMovement		= 0x17,
-    NSOtherTextMovement			= 0
-};
+typedef NS_ENUM(NSInteger, NSTextMovement) {
+    NSTextMovementReturn        = 0x10,
+    NSTextMovementTab           = 0x11,
+    NSTextMovementBacktab       = 0x12,
+    NSTextMovementLeft          = 0x13,
+    NSTextMovementRight         = 0x14,
+    NSTextMovementUp            = 0x15,
+    NSTextMovementDown          = 0x16,
+    NSTextMovementCancel        = 0x17,
+    NSTextMovementOther         = 0
+} NS_ENUM_AVAILABLE_MAC(10_13);
 
 @interface NSText : NSView <NSChangeSpelling, NSIgnoreMisspelledWords> {
     /*All instance variables are private*/
@@ -71,7 +70,7 @@
 - (instancetype)initWithFrame:(NSRect)frameRect NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
-@property (nullable, copy) NSString *string;
+@property (copy) NSString *string;
 
 - (void)replaceCharactersInRange:(NSRange)range withString:(NSString *)string;
 - (void)replaceCharactersInRange:(NSRange)range withRTF:(NSData *)rtfData;
@@ -150,21 +149,37 @@
 
 /* Notifications */
 APPKIT_EXTERN NSNotificationName NSTextDidBeginEditingNotification;
-APPKIT_EXTERN NSNotificationName NSTextDidEndEditingNotification;    // userInfo key:  @"NSTextMovement"
+APPKIT_EXTERN NSNotificationName NSTextDidEndEditingNotification;    // userInfo key:  NSTextMovementUserInfoKey
 APPKIT_EXTERN NSNotificationName NSTextDidChangeNotification;
 
+// The user info dictionary key for NSTextDidEndEditingNotification
+APPKIT_EXTERN NSString * const NSTextMovementUserInfoKey NS_AVAILABLE_MAC(10_13);
 
 /* Deprecated */
+// The following enum items are deprecated. Use NSTextMovement instead
+enum {
+    NSIllegalTextMovement = 0,
+    NSReturnTextMovement = 0x10,
+    NSTabTextMovement = 0x11,
+    NSBacktabTextMovement = 0x12,
+    NSLeftTextMovement = 0x13,
+    NSRightTextMovement = 0x14,
+    NSUpTextMovement = 0x15,
+    NSDownTextMovement = 0x16,
+    NSCancelTextMovement = 0x17,
+    NSOtherTextMovement = 0
+};
+

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h	2016-11-28 23:51:07.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h	2017-05-25 22:46:19.000000000 -0400
@@ -31,7 +31,7 @@
 @property (getter=isEditable) BOOL editable;
 @property (getter=isSelectable) BOOL selectable;
 - (void)selectText:(nullable id)sender;
-@property (nullable, assign) id<NSTextFieldDelegate> delegate;
+@property (nullable, weak) id<NSTextFieldDelegate> delegate;
 - (BOOL)textShouldBeginEditing:(NSText *)textObject;
 - (BOOL)textShouldEndEditing:(NSText *)textObject;
 - (void)textDidBeginEditing:(NSNotification *)notification;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputClient.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputClient.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputClient.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextInputClient.h	2017-05-25 22:46:19.000000000 -0400

@@ -59,7 +61,7 @@
 
 /* The current activated text input context object. The Cocoa Text Input system communicates primarily with the client of the activated input context via the NSTextInputClient protocol.
  */
-+ (nullable NSTextInputContext *)currentInputContext;
+@property (class, readonly, nullable, strong) NSTextInputContext *currentInputContext;
 
 /**** Notifications ****/
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextList.h	2017-05-25 22:46:19.000000000 -0400

 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * NSTextListMarkerFormat NS_EXTENSIBLE_STRING_ENUM;
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerBox NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerCheck NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerCircle NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerDiamond NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerDisc NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerHyphen NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerSquare NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerLowercaseHexadecimal NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerUppercaseHexadecimal NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerOctal NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerLowercaseAlpha NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerUppercaseAlpha NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerLowercaseLatin NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerUppercaseLatin NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerLowercaseRoman NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerUppercaseRoman NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSTextListMarkerFormat const NSTextListMarkerDecimal NS_AVAILABLE_MAC(10_13);
+
-@property(nullable, assign) id <NSTextStorageDelegate> delegate;
+@property (nullable, weak) id <NSTextStorageDelegate> delegate;

@@ -253,7 +255,7 @@
 + (void)registerForServices;
 
 // This method is part of the services protocol and is implemented in such a way that if you extend the type support correctly you should not need to override it.  You should never need to call it either.
-- (nullable id)validRequestorForSendType:(NSString *)sendType returnType:(NSString *)returnType;
+- (nullable id)validRequestorForSendType:(nullable NSPasteboardType)sendType returnType:(nullable NSPasteboardType)returnType;
 
@@ -370,7 +372,7 @@
 
 /*************************** NSText methods ***************************/
 
-@property (nullable, assign) id<NSTextViewDelegate> delegate;
+@property (nullable, weak) id<NSTextViewDelegate> delegate;
 @property (getter=isEditable) BOOL editable;
 @property (getter=isSelectable) BOOL selectable;
 @property (getter=isRichText) BOOL richText;

@@ -460,27 +462,27 @@
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenField.h	2017-05-25 22:46:19.000000000 -0400
@@ -34,7 +34,7 @@
 // editing string = display string = represented object
 - (nullable NSString *)tokenField:(NSTokenField *)tokenField displayStringForRepresentedObject:(id)representedObject;
 - (nullable NSString *)tokenField:(NSTokenField *)tokenField editingStringForRepresentedObject:(id)representedObject;
-- (id)tokenField:(NSTokenField *)tokenField representedObjectForEditingString: (NSString *)editingString;
+- (nullable id)tokenField:(NSTokenField *)tokenField representedObjectForEditingString:(NSString *)editingString;
 
 // We put the string on the pasteboard before calling this delegate method.
 // By default, we write the NSStringPboardType as well as an array of NSStrings.
@@ -67,17 +67,17 @@
 }
 
 /* For apps linked against 10.12, this property has zeroing weak memory semantics. When linked against an older SDK, or with objects that do not support zeroing weak references this falls back to having `assign` semantics. */
-@property (nullable, assign) id<NSTokenFieldDelegate> delegate;
+@property (nullable, weak) id<NSTokenFieldDelegate> delegate;
 
 /* Sets the default token style used for each new token.  However, if the delegate implements tokenField:styleForRepresentedObject:, that return value will be used instead.
 */
 @property NSTokenStyle tokenStyle;
 
 @property NSTimeInterval completionDelay;
-+ (NSTimeInterval)defaultCompletionDelay;
+@property (class, readonly) NSTimeInterval defaultCompletionDelay;
 
 @property (null_resettable, copy) NSCharacterSet *tokenizingCharacterSet;
-+ (NSCharacterSet *)defaultTokenizingCharacterSet;
+@property (class, readonly, copy) NSCharacterSet *defaultTokenizingCharacterSet;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTokenFieldCell.h	2017-05-25 22:46:19.000000000 -0400

@@ -62,12 +62,12 @@
 /* Sets the auto-completion delay before the list of possible completions automatically pops up.  Completions are only offered if the delegate implements the completion delegate API.  A negative delay will disable completion while a delay of 0.0 will make completion UI presentation immediate.
 */
 @property NSTimeInterval completionDelay;
-@property (nullable, assign) id<NSTokenFieldCellDelegate> delegate;
+@property (nullable, weak) id<NSTokenFieldCellDelegate> delegate;
 
 @end
 
@@ -90,7 +90,7 @@
 // editing string = display string = represented object
 - (nullable NSString *)tokenFieldCell:(NSTokenFieldCell *)tokenFieldCell displayStringForRepresentedObject:(id)representedObject;
 - (nullable NSString *)tokenFieldCell:(NSTokenFieldCell *)tokenFieldCell editingStringForRepresentedObject:(id)representedObject;
-- (id)tokenFieldCell:(NSTokenFieldCell *)tokenFieldCell representedObjectForEditingString: (NSString *)editingString;
+- (nullable id)tokenFieldCell:(NSTokenFieldCell *)tokenFieldCell representedObjectForEditingString: (NSString *)editingString;
 
 // We put the string on the pasteboard before calling this delegate method. 
 // By default, we write the NSStringPboardType as well as an array of NSStrings.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbar.h	2017-05-25 22:46:19.000000000 -0400
@@ -87,14 +90,17 @@
 }
 
 /* The identifier is used to form the toolbar's autosave name.  Also, toolbars with the same identifier are implicitly synchronized so that they maintain the same state. */
+/* Calls through to -initWithIdentifier: with an empty string identifier.  Customizable toolbars should use -initWithIdentifier: with a unique identifier instead. */
+- (instancetype)init NS_AVAILABLE_MAC(10_13);
 
-@property (nullable, assign) id<NSToolbarDelegate> delegate;
+@property (nullable, weak) id<NSToolbarDelegate> delegate;
 
 /* 
- NOTE: this is deprecated in 10.10, and instead NSTitlebarAccessoryViewController should be used with NSWindow.
+ NOTE: this is soft deprecated in 10.10 and hard deprecated in 10.13. Instead NSTitlebarAccessoryViewController should be used with NSWindow.
  
  Sets the toolbar full screen accessory view.  When entering full screen, the accessory view is removed from the window if necessary, and attaches underneath the toolbar.  When leaving full screen, the accessory view is returned to the window, if it was in the window previously. To customize this latter behavior, you can implement the NSWindow delegate method windowWillExitFullScreen:.
  */
-@property (nullable, strong) NSView *fullScreenAccessoryView NS_AVAILABLE_MAC(10_7);
+@property (nullable, strong) NSView *fullScreenAccessoryView NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController on NSWindow instead");
 
 /* 
- NOTE: this is deprecated in 10.10, and instead NSTitlebarAccessoryViewController should be used with NSWindow. NSTitlebarAccessoryViewController has a fullScreenMinHeight property. The fullScreenMaxHeight is implied by the view's height.
+ NOTE: this is soft deprecated in 10.10 and hard deprecated in 10.13. Instead NSTitlebarAccessoryViewController should be used with NSWindow. NSTitlebarAccessoryViewController has a fullScreenMinHeight property. The fullScreenMaxHeight is implied by the view's height.
 
  
  The following properties control the minimum and maximum height of the accessory view. The minimum height is used when the menu bar is hidden, and the max height to a fully revealed menu bar. During the reveal, the accessory view's frame is interpolated between its minimum and maximum height.
@@ -211,8 +217,8 @@
  
  By default, the min height is 0 and the max height gets set to the height of the accessory view's frame when it is set.
  */
-@property CGFloat fullScreenAccessoryViewMinHeight NS_AVAILABLE_MAC(10_7);
-@property CGFloat fullScreenAccessoryViewMaxHeight NS_AVAILABLE_MAC(10_7);
+@property CGFloat fullScreenAccessoryViewMinHeight NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController on NSWindow instead");
+@property CGFloat fullScreenAccessoryViewMaxHeight NS_DEPRECATED_MAC(10_7, 10_13, "Use NSTitlebarAccessoryViewController on NSWindow instead");
 
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h	2017-05-25 22:46:19.000000000 -0400
@@ -69,11 +75,11 @@

 /* Use this to determine the toolbar in which an item is currently displayed. */
-@property (nullable, readonly, assign) NSToolbar *toolbar;
+@property (readonly, nullable, weak) NSToolbar *toolbar;
 
 // ----- Setters and Getters -----
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTrackingArea.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTrackingArea.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTrackingArea.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTrackingArea.h	2017-05-25 22:46:19.000000000 -0400

@@ -50,7 +50,7 @@
 - (instancetype)initWithRect:(NSRect)rect options:(NSTrackingAreaOptions)options owner:(nullable id)owner userInfo:(nullable NSDictionary<id, id> *)userInfo;
 @property (readonly) NSRect rect;
 @property (readonly) NSTrackingAreaOptions options;
-@property (nullable, readonly, assign) id owner;
+@property (nullable, readonly, weak) id owner;
 @property (nullable, readonly, copy) NSDictionary<id, id> *userInfo;
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h	2017-05-25 22:46:19.000000000 -0400
@@ -45,8 +45,7 @@
 
 - (void)rearrangeObjects; // triggers rearranging the content objects for the user interface, including sorting (and filtering if provided by subclasses); subclasses can invoke this method if any parameter that affects the arranged objects changes
 
-// proxy for the root tree node responds to -childNodes and -descendantNodeAtIndexPath:(NSIndexPath *)indexPath
-@property (readonly, strong) id arrangedObjects; 
+@property (readonly, strong) NSTreeNode *arrangedObjects; // proxy for the root tree node
 @property (nullable, copy) NSString *childrenKeyPath; // key used to find the children of a model object.
 @property (nullable, copy) NSString *countKeyPath; // optional for performance
 @property (nullable, copy) NSString *leafKeyPath; // optional. inserting/adding children disabled for leaf nodes

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeNode.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeNode.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeNode.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeNode.h	2017-05-25 22:46:19.000000000 -0400
@@ -39,7 +39,7 @@
 @property (readonly, strong) NSMutableArray<NSTreeNode *> *mutableChildNodes; // returns a mutable proxy - parentNode of inserted/removed child nodes is automatically updated
 - (nullable NSTreeNode *)descendantNodeAtIndexPath:(NSIndexPath *)indexPath; // traversal begins with receiver
 
-@property (nullable, readonly, assign) NSTreeNode *parentNode;
+@property (nullable, readonly, weak) NSTreeNode *parentNode;
 
     // sorts the entire subtree
 - (void)sortWithSortDescriptors:(NSArray<NSSortDescriptor *> *)sortDescriptors recursively:(BOOL)recursively;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h	2017-05-25 22:46:19.000000000 -0400
@@ -14,15 +14,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
 @interface NSTypesetter : NSObject {
 #if __LP64__
     void *_reserved;
@@ -95,13 +86,9 @@
 /* Extra line fragment handling */
 /* This method returns the attributes used to layout the extra line fragment. The default implementation tries to use -[NSTextView typingAttributes] if possible; otherwise, uses attributes for the last character.
 */
-@property (nullable, readonly, copy) NSDictionary<NSString *, id> *attributesForExtraLineFragment;
+@property (readonly, copy) NSDictionary<NSAttributedStringKey, id> *attributesForExtraLineFragment;
 
 /* Control/format character handling */
-/* This method returns the action associated with a control character.
-*/
-- (NSTypesetterControlCharacterAction)actionForControlCharacterAtIndex:(NSUInteger)charIndex;
-
 /* Cocoa Text System specific interface methods */
 /* Friend class accessors */
 @property (nullable, readonly, assign) NSLayoutManager *layoutManager;
@@ -129,9 +116,9 @@
 
 
 /* Factory methods */
-+ (id)sharedSystemTypesetter;
+@property (class, readonly, strong) __kindof NSTypesetter *sharedSystemTypesetter
@@ -155,7 +142,6 @@
 - (NSRange)glyphRangeForCharacterRange:(NSRange)charRange actualCharacterRange:(nullable NSRangePointer)actualCharRange;
 
 // Glyph data
-- (NSUInteger)getGlyphsInRange:(NSRange)glyphsRange glyphs:(null_unspecified NSGlyph *)glyphBuffer characterIndexes:(null_unspecified NSUInteger *)charIndexBuffer glyphInscriptions:(null_unspecified NSGlyphInscription *)inscribeBuffer elasticBits:(null_unspecified BOOL *)elasticBuffer bidiLevels:(null_unspecified unsigned char *)bidiLevelBuffer;
 
 // NSTextContainer attribute
 /* Calculates line fragment rect, line fragment used rect, and remaining rect for a line fragment starting at glyph index startingGlyphIndex with proposedRect. The height is determined using lineSpacing, paragraphSpacingBefore, and paragraphSpacingAfter as well as proposedRect. The width for lineFragmentUsedRect is set to the lineFragmentRect width. In the standard implementation, paragraph spacing is included in the line fragment rect but not the line fragment used rect; line spacing is included in both.
@@ -164,9 +150,6 @@
 
 // Layout storage
 - (void)setLineFragmentRect:(NSRect)fragmentRect forGlyphRange:(NSRange)glyphRange usedRect:(NSRect)usedRect baselineOffset:(CGFloat)baselineOffset;
-- (void)substituteGlyphsInRange:(NSRange)glyphRange withGlyphs:(null_unspecified NSGlyph *)glyphs;
-- (void)insertGlyph:(NSGlyph)glyph atGlyphIndex:(NSUInteger)glyphIndex characterIndex:(NSUInteger)characterIndex;
-- (void)deleteGlyphsInRange:(NSRange)glyphRange;
 - (void)setNotShownAttribute:(BOOL)flag forGlyphRange:(NSRange)glyphRange;
 - (void)setDrawsOutsideLineFragment:(BOOL)flag forGlyphRange:(NSRange)glyphRange;
 - (void)setLocation:(NSPoint)location withAdvancements:(null_unspecified const CGFloat *)advancements forStartOfGlyphRange:(NSRange)glyphRange;
@@ -174,6 +157,25 @@
 - (void)setBidiLevels:(null_unspecified const uint8_t *)levels forGlyphRange:(NSRange)glyphRange;
 @end
 
+@interface NSTypesetter (NSTypesetter_Deprecated)
+- (NSTypesetterControlCharacterAction)actionForControlCharacterAtIndex:(NSUInteger)charIndex; // Deprecated. Use -layoutManager:shouldUseAction:forControlCharacterAtIndex: instead
+- (NSUInteger)getGlyphsInRange:(NSRange)glyphsRange glyphs:(null_unspecified NSGlyph *)glyphBuffer characterIndexes:(null_unspecified NSUInteger *)charIndexBuffer glyphInscriptions:(null_unspecified NSGlyphInscription *)inscribeBuffer elasticBits:(null_unspecified BOOL *)elasticBuffer bidiLevels:(null_unspecified unsigned char *)bidiLevelBuffer NS_DEPRECATED_MAC(10_3, 10_13);
+
+- (void)substituteGlyphsInRange:(NSRange)glyphRange withGlyphs:(null_unspecified NSGlyph *)glyphs  NS_DEPRECATED_MAC(10_3, 10_13);
+- (void)insertGlyph:(NSGlyph)glyph atGlyphIndex:(NSUInteger)glyphIndex characterIndex:(NSUInteger)characterIndex NS_DEPRECATED_MAC(10_3, 10_13);
+- (void)deleteGlyphsInRange:(NSRange)glyphRange NS_DEPRECATED_MAC(10_3, 10_13);
+@end
+
 NS_ASSUME_NONNULL_END
 
 #if !__LP64__ && MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_4

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h	2017-05-25 22:46:18.000000000 -0400
@@ -0,0 +1,120 @@
+/*
+ NSUserInterfaceCompression.h
+ Application Kit
+ Copyright (c) 2015-2016, Apple Inc.
+ All rights reserved.
+ */
+
+#import <Foundation/NSObjCRuntime.h>
+#import <Foundation/NSGeometry.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface NSUserInterfaceCompressionOptions : NSObject <NSCopying, NSCoding> {
+    NSSet *_identifiers;
+}
+
+/*
+ Returns an option with an empty set of identifiers. This represents the absence of any options.
+ */
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+/*
+ -initWithCoder: is a designated initializer
+ */
+- (instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
+/*
+ Returns a singleton option with the given identifier.
+*/
+- (instancetype)initWithIdentifier:(NSString *)identifier NS_DESIGNATED_INITIALIZER;
+
+/*
+ Returns a singleton option which is the union of the given set of options.
+ */
+- (instancetype)initWithCompressionOptions:(NSSet<NSUserInterfaceCompressionOptions *> *)options NS_DESIGNATED_INITIALIZER;
+
+/*
+ Returns YES if the all the given options are present in the receiver's options.
+ */
+- (BOOL)containsOptions:(NSUserInterfaceCompressionOptions *)options;
+
+/*
+ Returns YES if at least one of the given options are present in the receiver's options.
+ */
+- (BOOL)intersectsOptions:(NSUserInterfaceCompressionOptions *)options;
+
+/*
+ Returns YES if the option is equivalent to the empty set option.
+ */
+@property (readonly, getter=isEmpty) BOOL empty;
+
+/*
+ Returns a new NSCompressibleUserInterfaceOptions object which is the union of the caller and the provided options.
+ */
+- (NSUserInterfaceCompressionOptions *)optionsByAddingOptions:(NSUserInterfaceCompressionOptions *)options;
+
+/*
+ Returns a new NSCompressibleUserInterfaceOptions object with the given options removed from the receiver's set of options.
+ */
+- (NSUserInterfaceCompressionOptions *)optionsByRemovingOptions:(NSUserInterfaceCompressionOptions *)options;
+
+/*
+ Option specifying views should hide their images if applicable.
+ */
+@property (class, readonly, copy) NSUserInterfaceCompressionOptions *hideImagesOption;
+
+/*
+ Option specifying views should hide their text if applicable.
+ */
+@property (class, readonly, copy) NSUserInterfaceCompressionOptions *hideTextOption;
+
+/*
+ Option specifying views should reduce their internal metrics when possible to reduce padding around contents. The system will handle this for system controls when available.
+ */
+@property (class, readonly, copy) NSUserInterfaceCompressionOptions *reduceMetricsOption;
+
+/*
+ Option specifying views will no longer maintain equal widths. This is handled by the system and no action is required by the views.
+ */
+@property (class, readonly, copy) NSUserInterfaceCompressionOptions *breakEqualWidthsOption;
+
+/*
+ Option which is the composite of all standard options provided by AppKit.
+ */
+@property (class, readonly, copy) NSUserInterfaceCompressionOptions *standardOptions;
+
+@end
+
+/*
+ NSButton, NSSegmentedControl, NSSliderTouchBarItem currently conform to this protocol
+ */
+@protocol NSUserInterfaceCompression
+@required
+/*
+ Called when the view should apply the provided compression options, if applicable.
+ Options handled by the system are not included.
+ Subclasses that do not recognize a provided option should provide that option in a call to super.
+ In case of conflict where one or more options are mutually exclusive, they should be satisfied in the order given.
+ Options that are not supported by the client can be left unhandled.
+ */
+- (void)compressWithPrioritizedCompressionOptions:(NSArray<NSUserInterfaceCompressionOptions *> *)prioritizedOptions;
+
+/*
+ Returns the minimum size alignment rect a view can achieve by applying the provided compression options.
+ Options handled by the system are not included.
+ Subclasses that do not recognize a provided option should provide that option in a call to super.
+ In case of conflict where one or more options are mutually exclusive, they should be satisfied in the order given.
+ */
+- (NSSize)minimumSizeWithPrioritizedCompressionOptions:(NSArray<NSUserInterfaceCompressionOptions *> *)prioritizedOptions;
+
+/*
+ Returns the NSCompressibleUserInterfaceOptions currently applied to the view.
+ Only options that have been applied and are actively being respected are included.
+ */
+@property (readonly, copy) NSUserInterfaceCompressionOptions *activeCompressionOptions;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h	2016-11-28 23:51:08.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h	2017-05-25 22:46:19.000000000 -0400

@@ -258,8 +235,8 @@
 - (void)lockFocus;
 - (void)unlockFocus;
 - (BOOL)lockFocusIfCanDraw;
-- (BOOL)lockFocusIfCanDrawInContext:(NSGraphicsContext *)context;
-+ (nullable NSView *)focusView;
+- (BOOL)lockFocusIfCanDrawInContext:(NSGraphicsContext *)context NS_DEPRECATED_MAC(10_4, 10_13, "Use -[NSView displayRectIgnoringOpacity:inContext:] to draw a view subtree into a graphics context.");
+@property (class, readonly, nullable, strong) NSView *focusView;
 @property (readonly) NSRect visibleRect;
@@ -365,7 +342,7 @@
 @property (nullable, readonly, strong) NSScrollView *enclosingScrollView;
 
 - (nullable NSMenu *)menuForEvent:(NSEvent *)event;
-+ (nullable NSMenu *)defaultMenu;
+@property (class, readonly, nullable, strong) NSMenu *defaultMenu;
 
 /*!
  * A contextual menu is being opened from the receiving view.
@@ -525,25 +501,33 @@
 */
 - (NSDraggingSession *)beginDraggingSessionWithItems:(NSArray<NSDraggingItem *> *)items event:(NSEvent *)event source:(id<NSDraggingSource>)source NS_AVAILABLE_MAC(10_7);
 
-@property (readonly, copy) NSArray<NSString *> *registeredDraggedTypes;
-- (void)registerForDraggedTypes:(NSArray<NSString *> *)newTypes;
+@property (readonly, copy) NSArray<NSPasteboardType> *registeredDraggedTypes;
+- (void)registerForDraggedTypes:(NSArray<NSPasteboardType> *)newTypes;
 - (void)unregisterDraggedTypes;
-
-- (BOOL)dragFile:(NSString *)filename fromRect:(NSRect)rect slideBack:(BOOL)flag event:(NSEvent *)event;
-- (BOOL)dragPromisedFilesOfTypes:(NSArray<NSString *> *)typeArray fromRect:(NSRect)rect source:(id)sourceObject slideBack:(BOOL)flag event:(NSEvent *)event;
 
@@ -600,6 +578,9 @@
  */
 - (void)dragImage:(NSImage *)image at:(NSPoint)viewLocation offset:(NSSize)initialOffset event:(NSEvent *)event pasteboard:(NSPasteboard *)pboard source:(id)sourceObj slideBack:(BOOL)slideFlag NS_DEPRECATED_MAC(10_0, 10_7, "Use -beginDraggingSessionWithItems:event:source: instead");
 
+- (BOOL)dragFile:(NSString *)filename fromRect:(NSRect)rect slideBack:(BOOL)flag event:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_13, "Use -beginDraggingSessionWithItems:event:source: instead");
+- (BOOL)dragPromisedFilesOfTypes:(NSArray<NSString *> *)typeArray fromRect:(NSRect)rect source:(id)sourceObject slideBack:(BOOL)flag event:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_13, "Use -beginDraggingSessionWithItems:event:source: with an NSFilePromiseProvider instead");
+
 /* These methods are deprecated on 10.7 and later. */
 - (NSPoint)convertPointToBase:(NSPoint)point NS_DEPRECATED_MAC(10_5, 10_7);
 - (NSPoint)convertPointFromBase:(NSPoint)point NS_DEPRECATED_MAC(10_5, 10_7);

@@ -632,7 +613,7 @@
 /* Sent when the frame changes for a view. This is only sent if postsFrameChangedNotifications is set to YES.
  */
 APPKIT_EXTERN NSNotificationName NSViewFrameDidChangeNotification;
-APPKIT_EXTERN NSNotificationName NSViewFocusDidChangeNotification;
+APPKIT_EXTERN NSNotificationName NSViewFocusDidChangeNotification NS_DEPRECATED_MAC(10_0, 10_4);
 
 /* This notification is sent whenever the views bounds change and the frame does not.  That is, it is sent whenever the view's bounds are translated, scaled or rotated, but NOT when the bounds change as a result of, for example, setFrameSize:.
  */

@@ -126,7 +124,7 @@
 
 
 /* Options used in +windowNumbersWithOptions:.  If no options are specified, the returned list contains window numbers for visible windows on the active space belonging to the calling application. */
-enum {
+typedef NS_OPTIONS(NSUInteger, NSWindowNumberListOptions) {
     NSWindowNumberListAllApplications = 1 << 0,
     NSWindowNumberListAllSpaces = 1 << 4
 } NS_ENUM_AVAILABLE_MAC(10_6);

 + (NSRect)frameRectForContentRect:(NSRect)cRect styleMask:(NSWindowStyleMask)style;
 + (NSRect)contentRectForFrameRect:(NSRect)fRect styleMask:(NSWindowStyleMask)style;
 + (CGFloat)minFrameWidthWithTitle:(NSString *)title styleMask:(NSWindowStyleMask)style;
-+ (NSWindowDepth)defaultDepthLimit;
+@property (class, readonly) NSWindowDepth defaultDepthLimit;
 
 - (NSRect)frameRectForContentRect:(NSRect)contentRect;
 - (NSRect)contentRectForFrameRect:(NSRect)frameRect;
 
-- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)bufferingType defer:(BOOL)flag NS_DESIGNATED_INITIALIZER;
-- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)bufferingType defer:(BOOL)flag screen:(nullable NSScreen *)screen;
+- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)backingStoreType defer:(BOOL)flag NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)backingStoreType defer:(BOOL)flag screen:(nullable NSScreen *)screen;
 - (instancetype)initWithCoder:(NSCoder *)coder NS_UNAVAILABLE; // Use initWithContentRect:. This method will throw an exception for coders that support allowsKeyedCoding, and is only available for compatability with non keyed coding.
 
 @property (copy) NSString *title;
@@ -333,7 +330,7 @@
 - (void)setTitleWithRepresentedFilename:(NSString *)filename;
 @property (getter=isExcludedFromWindowsMenu) BOOL excludedFromWindowsMenu;
 @property (nullable, strong) __kindof NSView *contentView;
-@property (nullable, assign) id<NSWindowDelegate> delegate;
+@property (nullable, weak) id<NSWindowDelegate> delegate;
 @property (readonly) NSInteger windowNumber;
 
 /* NOTE: The styleMask can only be set on OS 10.6 and later. Valid styleMask settings have the same restrictions as the styleMask passed to -initWithContentRect:styleMask:backing:defer:.  Some styleMask changes will cause the view hierarchy to be rebuilt, since there is a different subclass for the top level view of a borderless window than for the top level view of a titled window. */
@@ -387,9 +384,9 @@
 
 - (BOOL)makeFirstResponder:(nullable NSResponder *)responder;
 /* firstResponder is Key Value Observing (KVO) compliant. */
-@property (readonly, assign) NSResponder *firstResponder;
+@property (readonly, weak) NSResponder *firstResponder;
 
-@property (readonly) NSInteger resizeFlags;
+@property (readonly) NSEventModifierFlags resizeFlags;
 - (void)keyDown:(NSEvent *)event;
 - (void)close;
 @property (getter=isReleasedWhenClosed) BOOL releasedWhenClosed;
@@ -399,7 +396,7 @@
 - (void)zoom:(nullable id)sender;
 @property (getter=isMiniaturized, readonly) BOOL miniaturized;
 - (BOOL)tryToPerform:(SEL)action with:(nullable id)object;
-- (nullable id)validRequestorForSendType:(NSString *)sendType returnType:(NSString *)returnType;
+- (nullable id)validRequestorForSendType:(nullable NSPasteboardType)sendType returnType:(nullable NSPasteboardType)returnType;
 @property (null_resettable, copy) NSColor *backgroundColor;
 
 /* Indicates the thickness of a given border of the window. NSMinYEdge is the bottom edge of the window, while NSMaxYEdge is the top edge of the window. This method may throw an exception for values that don't apply to the current window styleMask; specifically, passing NSMaxYEdge for a non-textured window will always raise. The contentBorder does not include the titlebar or toolbar.
@@ -410,7 +407,7 @@
 - (void)setAutorecalculatesContentBorderThickness:(BOOL)flag forEdge:(NSRectEdge)edge NS_AVAILABLE_MAC(10_5);
 - (BOOL)autorecalculatesContentBorderThicknessForEdge:(NSRectEdge)edge NS_AVAILABLE_MAC(10_5);
 
-/* Calling -setMovable with a flag of NO will disable server-side dragging of the window via titlebar or background.  -setMovableByWindowBackground:YES is ignored on a window that returns NO from -isMovable.  When a window returns NO for -isMovable, it can be dragged between spaces only in spaces F8 mode, and its relative screen position is preserved.  Note that the a resizable window may still be resized, and the window frame may be changed programmatically.  Applications may choose to enable application-controlled window dragging after disabling server-side dragging (perhaps to achieve snapping or pinnning) by handling the mouseDown/mouseDragged/mouseUp sequence in -sendEvent: in an NSWindow subclass.  Note that a non movable window will also not be moved (or resized) by the system in response to a display reconfiguration. */
+/* Calling -setMovable with a flag of NO will disable server-side dragging of the window via titlebar or background.  -setMovableByWindowBackground:YES is ignored on a window that returns NO from -isMovable.  When a window returns NO for -isMovable, it can be assigned to a different space with its relative screen position preserved.  Note that a resizable window may still be resized, and the window frame may be changed programmatically.  Applications may choose to enable application-controlled window dragging after disabling server-side dragging (perhaps to achieve snapping or pinnning) by handling the mouseDown/mouseDragged/mouseUp sequence in -sendEvent: in an NSWindow subclass.  Note that a non movable window will also not be moved (or resized) by the system in response to a display reconfiguration. */
 @property (getter=isMovable) BOOL movable NS_AVAILABLE_MAC(10_6);
 
 @property (getter=isMovableByWindowBackground) BOOL movableByWindowBackground;
@@ -480,7 +477,7 @@
 @property BOOL allowsToolTipsWhenApplicationIsInactive;
 
 @property NSBackingStoreType backingType;
-@property NSInteger level;
+@property NSWindowLevel level;
 @property NSWindowDepth depthLimit;
 - (void)setDynamicDepthLimit:(BOOL)flag;
 @property (readonly) BOOL hasDynamicDepthLimit;
@@ -517,6 +514,9 @@
 
 @property BOOL displaysWhenScreenProfileChanges;
 
+/*
+ In recent macOS versions this method does not do anything and should not be called. 
+ */
 - (void)disableScreenUpdatesUntilFlush;
 
 /* This API controls whether the receiver is permitted onscreen before the user has logged in.  This property is off by default.  Alert panels and windows presented by input managers are examples of windows which should have this property set.
@@ -535,24 +535,19 @@
 /* Returns YES if this window is associated with the active space.  For visible windows, this API indicates whether the window is currently visible on the active space.  For offscreen windows, it indicates whether ordering the window onscreen would make it bring it onto the active space */
 @property (getter=isOnActiveSpace, readonly) BOOL onActiveSpace NS_AVAILABLE_MAC(10_6);
 
-/* toggleFullScreen: enters or exits for full screeen. A window must have NSWindowCollectionBehaviorFullScreenAuxiliary or NSWindowCollectionBehaviorFullScreenPrimary included in the collectionBehavior property; if it does not, this method may simply do nothing.
+/* toggleFullScreen: enters or exits for full screen. A window must have NSWindowCollectionBehaviorFullScreenAuxiliary or NSWindowCollectionBehaviorFullScreenPrimary included in the collectionBehavior property; if it does not, this method may simply do nothing.
  */
 - (void)toggleFullScreen:(nullable id)sender NS_AVAILABLE_MAC(10_7);
 
 @property (readonly, copy) NSString *stringWithSavedFrame;
 - (void)setFrameFromString:(NSString *)string;
 // Set force=YES to use setFrameUsingName on a non-resizable window
-- (void)cacheImageInRect:(NSRect)rect;
-- (void)restoreCachedImage;
-- (void)discardCachedImage;
 
 /* NOTE: minSize/contentMinSize and maxSize/contentMaxSize are ignored when using autolayout.
  */
@@ -568,9 +563,9 @@
 @property NSSize minFullScreenContentSize NS_AVAILABLE_MAC(10_11);
 @property NSSize maxFullScreenContentSize NS_AVAILABLE_MAC(10_11);
 
-@property (readonly, copy) NSDictionary<NSString *, id> *deviceDescription;
+@property (readonly, copy) NSDictionary<NSDeviceDescriptionKey, id> *deviceDescription;
 
-@property (nullable, assign) __kindof NSWindowController *windowController;
+@property (nullable, weak) __kindof NSWindowController *windowController;
 
 /*
  This API presents modal-sheets on this window. It replaces NSApp's -beginSheet:modalForWindow:modalDelegate:didEndSelector:contextInfo:.
@@ -602,7 +597,7 @@
 - (void)removeChildWindow:(NSWindow *)childWin;
 @property (nullable, readonly, copy) NSArray<__kindof NSWindow *> *childWindows;
 
-@property (nullable, assign) NSWindow *parentWindow;
+@property (nullable, weak) NSWindow *parentWindow;
 
 /* Returns NSGraphicsContext used to render the receiver's content on the screen for the calling thread.
 */
@@ -650,7 +645,7 @@
 
 #pragma mark - Keyboard UI support (Key View Loop)
 
-@property (nullable, assign) NSView *initialFirstResponder;
+@property (nullable, weak) NSView *initialFirstResponder;
 - (void)selectNextKeyView:(nullable id)sender;
 - (void)selectPreviousKeyView:(nullable id)sender;
 - (void)selectKeyViewFollowingView:(NSView *)view;
@@ -671,7 +666,7 @@
 
 #pragma mark - Automatic Window Tabbing
 
-/* Allows automatic window tabbing when the value is YES. By default, this will be set to YES, but applications can explicitly opt out of all automatic tabbing by setting it to NO, and can still adoped explicit window tabbing, if desired. 
+/* Allows automatic window tabbing when the value is YES. By default, this will be set to YES, but applications can explicitly opt out of all automatic tabbing by setting it to NO, and can still adopted explicit window tabbing, if desired.
  */
 @property (class) BOOL allowsAutomaticWindowTabbing NS_AVAILABLE_MAC(10_12);
 
@@ -683,9 +678,9 @@
  */
 @property NSWindowTabbingMode tabbingMode NS_AVAILABLE_MAC(10_12);
 
-/* Windows with the same tabbingIdentifier will have the ability to be tabbed together when a window is being shown. This allows aggregation of similiar windows. By default, the tabbingIdentifier will be generated based on inherit window properties, such as the window class name, the delegate class name, the window controller class name, and some additional state. Windows can be explicilty made to group together by using the same tabbingIdentifier. 
+/* Windows with the same tabbingIdentifier will have the ability to be tabbed together when a window is being shown. This allows aggregation of similar windows. By default, the tabbingIdentifier will be generated based on inherit window properties, such as the window class name, the delegate class name, the window controller class name, and some additional state. Windows can be explicitly made to group together by using the same tabbingIdentifier.
  */
 
 /* Actions that can be called to perform various tabbed window behaviors. UI that is hooked up to these items can be automatically validated by calling NSWindow's validateUserInterfaceItem.
  */
@@ -694,15 +689,26 @@
 - (IBAction)moveTabToNewWindow:(nullable id)sender NS_AVAILABLE_MAC(10_12);
 - (IBAction)mergeAllWindows:(nullable id)sender NS_AVAILABLE_MAC(10_12);
 - (IBAction)toggleTabBar:(nullable id)sender NS_AVAILABLE_MAC(10_12);
+/* Toggle the Tab Picker / Tab Overview UI which is invoked via "Show All Tabs". Performs the toggle in an animated fashion. Use tabOverviewVisible to find out if it is visible or not at a given time.
+ */
+- (IBAction)toggleTabOverview:(nullable id)sender NS_AVAILABLE_MAC(10_13);
 
-/* Returns the entire group (stack) of windows that are all visually shown together in one virtual tabbed window and associated with this particular window. Operations can then be done on each window, as necessary. For instance, iterating over each window in the group and calling performClose: will close the entire stack. The result will be nil when the window is not tabbed at all (not showing a tab bar), and non-nil with at least one object when the tab bar is shown. The order of items in the array is the same order as the tabs visually shown (leading to trailing).
+/* This is now a cover for self.tabGroup.windows, but will return nil if the window is not showing a tab bar.
  */
 @property (readonly, copy, nullable) NSArray<NSWindow *> *tabbedWindows NS_AVAILABLE_MAC(10_12);
 
-/* Allows creating a group of tabbed windows, or adding a new window to an existing tabbed window group. The 'window' will be added to the receiver's tabbed window group, or create a group if needed. The tabbingIdentifier for the entire group should be the same for all the windows, otherwise an exception will be thrown. Use the ordered parameter with "NSWindowAbove" and "NSWindowBelow" to place the new window before or after the receiver's tab. Passing "NSWindowOut" will thrown an exception. Currently this method is not animatable, but that may change in the future.
+/* This is now a cover for [self.tabGroup addWindow:], which allows more precise placement.
  */
 - (void)addTabbedWindow:(NSWindow *)window ordered:(NSWindowOrderingMode)ordered NS_AVAILABLE_MAC(10_12);
 
+/* Access the properties for this window when it is a tabbed window environment. See the NSWindowTab header and comments for more information.
+ */
+@property (strong, readonly) NSWindowTab *tab NS_AVAILABLE_MAC(10_13);
+
+/* Represents a tab group of windows. This tabGroup is lazily created on demand.
+ */
+@property (readonly, weak) NSWindowTabGroup *tabGroup NS_AVAILABLE_MAC(10_13);
+
 #pragma mark - Other
 
 /* Retrieve the layout direction of the window titlebar: this includes the standard window buttons (close/minimize/maximize buttons) and the title for this window. In general, this will return "right to left" (RTL) if the primary system language is RTL. The layout direction may be RTL even in applications that do not have a RTL language localization. This value should be utilized if an application uses titlebarAppearsTransparent and places controls underneath the titlebar.
@@ -716,9 +722,7 @@
 @interface NSWindow(NSEvent)
 /* Tracks events matching the supplied mask with the supplied tracking handler until the tracking handler explicitly terminates tracking. Each event is removed from the event queue then passed to the tracking handler. If a matching event does not exist in the event queue, then the main thread blocks in the specified runloop mode until an event of the requested type is received or the timeout expires. If the timeout expires, the tracking handler is called with a nil event. A negative timeout is interpreted as 0. Use NSEventDurationForever to never timeout. Tracking continues until *stop is set to YES. Calls to -nextEventMatchingMask:… are allowed inside the trackingHandler block. This method returns once tracking is terminated.
  */
-#if NSWINDOW_TRACK_EVENTS_DECLARES_NULLABILITY
-- (void)trackEventsMatchingMask:(NSEventMask)mask timeout:(NSTimeInterval)timeout mode:(NSString *)mode handler:(void(NS_NOESCAPE ^)(NSEvent *__nullable event, BOOL *stop))trackingHandler NS_AVAILABLE_MAC(10_10);
-#endif
+- (void)trackEventsMatchingMask:(NSEventMask)mask timeout:(NSTimeInterval)timeout mode:(NSRunLoopMode)mode handler:(void(NS_NOESCAPE ^)(NSEvent *__nullable event, BOOL *stop))trackingHandler NS_AVAILABLE_MAC(10_10);
 #if __LP64__
 - (nullable NSEvent *)nextEventMatchingMask:(NSEventMask)mask;
 - (nullable NSEvent *)nextEventMatchingMask:(NSEventMask)mask untilDate:(nullable NSDate *)expiration inMode:(NSRunLoopMode)mode dequeue:(BOOL)deqFlag;
@@ -749,7 +753,7 @@
 @interface NSWindow(NSDrag)
 - (void)dragImage:(NSImage *)image at:(NSPoint)baseLocation offset:(NSSize)initialOffset event:(NSEvent *)event pasteboard:(NSPasteboard *)pboard source:(id)sourceObj slideBack:(BOOL)slideFlag;
 
-- (void)registerForDraggedTypes:(NSArray<NSString *> *)newTypes;
+- (void)registerForDraggedTypes:(NSArray<NSPasteboardType> *)newTypes;
 - (void)unregisterDraggedTypes;
 @end
 
@@ -767,7 +771,7 @@
 
 @protocol NSWindowDelegate <NSObject>
 @optional
-- (BOOL)windowShouldClose:(id)sender;
+- (BOOL)windowShouldClose:(NSWindow *)sender;
 - (nullable id)windowWillReturnFieldEditor:(NSWindow *)sender toObject:(nullable id)client;
 - (NSSize)windowWillResize:(NSWindow *)sender toSize:(NSSize)frameSize;
 - (NSRect)windowWillUseStandardFrame:(NSWindow *)window defaultFrame:(NSRect)newFrame;
@@ -819,12 +823,10 @@
+- (void)cacheImageInRect:(NSRect)rect NS_DEPRECATED_MAC(10_0, 10_13, "This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior");
+- (void)restoreCachedImage NS_DEPRECATED_MAC(10_0, 10_13, "This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior");
+- (void)discardCachedImage NS_DEPRECATED_MAC(10_0, 10_13, "This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior");
+
 + (void)menuChanged:(NSMenu *)menu NS_DEPRECATED_MAC(10_0, 10_11, "This method does not do anything and should not be called.");
 
 /* gState is unused and should not be called.
@@ -930,38 +936,33 @@
 - (NSPoint)convertBaseToScreen:(NSPoint)point NS_DEPRECATED_MAC(10_0, 10_7, "Use -convertRectToScreen: instead");
 - (NSPoint)convertScreenToBase:(NSPoint)point NS_DEPRECATED_MAC(10_0, 10_7, "Use -convertRectFromScreen: instead");
 
-/* -setCanBeVisibleOnAllSpaces: controls whether a window can be visible on all spaces (YES) or is associated with one space at a time (NO).  The default setting is NO.
- */
--(BOOL)canBeVisibleOnAllSpaces NS_DEPRECATED_MAC(10_5, 10_5);
--(void)setCanBeVisibleOnAllSpaces:(BOOL)flag NS_DEPRECATED_MAC(10_5, 10_5);
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2017-05-25 22:46:18.000000000 -0400

@@ -52,19 +54,19 @@
 /* The full path of the nib.  If -initWithWindowNibPath:owner: was used to initialize the instance, the path is just returned.  If -initWithWindowNibName:[owner:] was used this locates the nib in the file's owner's class' bundle or in the app's mainBundle and returns the full path (or nil if it cannot be located).  Subclasses can override this to augment the search behavior, but probably ought to call super first.
 */
 @property(nullable, copy, readonly) NSString *windowNibPath;
 
-/* The file's owner for this window controller's nib file.  Usually this is either the controller itself or the controller's document, but, in general, it is specified by the -init... methods. The owner is not retained.
+/* The file's owner for this window controller's nib file.  Usually this is either the controller itself or the controller's document, but, in general, it is specified by the -init... methods. The owner is weakly referenced.
 */
-@property(assign, readonly) id owner;
+@property(weak, readonly) id owner;
 
 /* This allows setting and accessing the autosave name for the controller's window.  If the controller has a window frame autosave name, it will automatically make sure its window gets it set appropriately whenever it gets its window set.
 */
-@property(nullable, copy) NSString *windowFrameAutosaveName;
+@property(copy) NSWindowFrameAutosaveName windowFrameAutosaveName;
 
 /* If this is set to YES then new windows loaded from nibs (only windows from nibs) will be cascaded based on the original frame of the window from the nib.
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowRestoration.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowRestoration.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowRestoration.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowRestoration.h	2017-05-25 22:46:19.000000000 -0400

@@ -69,10 +69,15 @@
 
 @interface NSResponder (NSRestorableState)
 
-/* Method called to save the restorable state.  The receiver is passed an NSCoder that supports keyed encoding (but not decoding), and should encode its restorable state. If you override this method, you should call through to super.  You should not otherwise invoke this method.  If you encode an object that implements the NSUserInterfaceItemIdentification protocol, the object itself is not archived; only its identifier is stored.  Thus, for example, a window may efficiently store its firstResponder as restorable state.
+/* Method called on the main thread to save the receiver's restorable state.  The receiver is passed an NSCoder that supports keyed encoding (but not decoding), and should encode its restorable state. If you override this method, you should call through to super.  You should not otherwise invoke this method.  If you encode an object that implements the NSUserInterfaceItemIdentification protocol, the object itself is not archived; only its identifier is stored.  Thus, for example, a window may efficiently store its firstResponder as restorable state. If you have objects which may take a long time to fetch or encode, consider implementing encodeRestorableStateWithCoder:backgroundQueue: instead of this method.
  */
 - (void)encodeRestorableStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
 
+/* A variant of encodeRestorableStateWithCoder:. This method is also called on the main thread, and the receiver may use the provided thread-safe NSCoder to encode restorable state synchronously. In addition, the receiver may enqueue asynchronous work that will encode additional restorable state using the provided serial background NSOperationQueue, if that state is safe to be accessed and encoded in such a fashion. Encoding will be considered finished once the enqueued operations are finished. If you override this method, you should call through to super. You should not otherwise invoke this method.
+ */
+- (void)encodeRestorableStateWithCoder:(NSCoder *)coder backgroundQueue:(NSOperationQueue *)queue NS_AVAILABLE_MAC(10_13);
+
+
 /* Method called to restore state.  The receiver is passed an NSCoder that supports keyed decoding (but not encoding).  The receiver should decode any previously stored state.  If you override this method, you should call through to super.  You should not otherwise invoke this method.
 */
 - (void)restoreStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
@@ -85,7 +90,7 @@
 
 /* Returns a set of key paths, representing paths of properties that should be persistent.  The frameworks will observe these key paths via KVO and automatically persist their values as part of the persistent state, and restore them on relaunch.  The values of the key paths should implement keyed archiving.  The base implementation returns an empty array.
 */
-+ (NSArray<NSString *> *)restorableStateKeyPaths NS_AVAILABLE_MAC(10_7);
+@property (class, readonly, copy) NSArray<NSString *> *restorableStateKeyPaths NS_AVAILABLE_MAC(10_7);
 
 @end
 
@@ -113,13 +118,14 @@
 
 If your document has variable or optional windows, you may override this to create the requested window, and then call the completion handler with it.  This allows you to use the default document reopening behavior, but intervene at the point of creating the windows.  The parameters are the same as in the class method +restoreWindowWithIdentifier:state:completionHandler:. 
 */
 
 /* NSDocument implements the NSRestorableState methods, even though it itself is not an NSResponder. */
 - (void)encodeRestorableStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
+- (void)encodeRestorableStateWithCoder:(NSCoder *)coder backgroundQueue:(NSOperationQueue *)queue NS_AVAILABLE_MAC(10_13);
 - (void)restoreStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
 - (void)invalidateRestorableState NS_AVAILABLE_MAC(10_7);
-+ (NSArray<NSString *> *)restorableStateKeyPaths NS_AVAILABLE_MAC(10_7);
+@property (class, readonly, copy) NSArray<NSString *> *restorableStateKeyPaths NS_AVAILABLE_MAC(10_7);
 
 @end
 

diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h	2017-05-25 22:46:19.000000000 -0400
@@ -0,0 +1,49 @@
+/*
+    NSWindowTab.h
+    Application Kit
+    Copyright (c) 2016-2017, Apple Inc.
+    All rights reserved.
+*/
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class NSWindow, NSView, NSTabBarItem, NSImage;
+
+/* This class encapsulates all the state and properties for a window when it exists in a tabbed window environment. See [NSWindow allowsAutomaticWindowTabbing] and [NSWindow tabbingIdentifier]. These properties can be set at anytime, but will only take effect when the window is shown in a tab.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface NSWindowTab : NSObject {
+@private
+    NSString *_title;
+    NSAttributedString *_attributedTitle;
+    NSString *_toolTip;
+    NSImage *_image;
+    NSView *_accessoryView;
+    NSTabBarItem *_tabBarItem;
+    __weak NSWindow *_window;
+    
+#if !__OBJC2__
+    void *_extraReserved[2] __unused;
+#endif
+}
+
+/* The tab title for this window when in a tab. By default it follows the window.title. You can override this by explicitly setting it to something custom. Setting it to nil will make it follow the window.title again. */
+@property (copy, null_resettable) NSString *title;
+
+/* The attributed string tab title for this window when in a tab. This value is only used when non-nil; otherwise the title is used. The attributedTitle will use the provided attributes that are explicitly given. Attributes not given, such as the font type, color and size, will default to the correct values for the window tab. */
+@property (copy, nullable) NSAttributedString *attributedTitle;
+
+/* The tool tip for this window when in a tab. By default, it is self.title but can be set to something custom. Setting it back to nil will make it follow self.title again.
+ */
+@property (copy, null_resettable) NSString *toolTip;
+
+/* Get and set the accessory view for this window when it is in a tabbed window. translatesAutoresizingMaskIntoConstraints will automatically be set to NO on the view. Constraints can be created and activated to specify the view's width and height values. A constraint will automatically be added to y-center the view, and to right align the view.
+ */
+@property (strong, nullable) NSView *accessoryView;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h	2017-05-25 22:46:18.000000000 -0400
@@ -0,0 +1,51 @@
+/*
+    NSWindowTabGroup.h
+    Application Kit
+    Copyright (c) 2017, Apple Inc.
+    All rights reserved.
+*/
+
+#import <Foundation/Foundation.h>
+#import <AppKit/NSWindow.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/* NSWindowTabGroup represents a group of windows that are shown together in one tab group. See NSWindow's tabGroup property.
+ */
+NS_CLASS_AVAILABLE_MAC(10_13)
+@interface NSWindowTabGroup : NSObject {
+@private
+    NSWindowTabbingIdentifier _identifier;
+}
+
+/* The identifier for this group; all windows in the group will have the same identifier.
+ */
+@property (readonly, copy) NSWindowTabbingIdentifier identifier;
+
+/* Returns the entire group (stack) of windows that are all visually shown together in one virtual tabbed window and associated with this particular window tab group. Operations can then be done on each window, as necessary. For instance, iterating over each window in the group and calling performClose: will close the entire stack. The order of items in the array is the same order as the tabs visually shown (leading to trailing). This property is KVO compliant
+ */
+@property (readonly, copy) NSArray<NSWindow *> *windows;
+
+/* Determines if the Tab Picker / Tab Overview UI is visible, and can be set to make it explicitly visible or hidden. KVO compliant and can be observed so that UI can be updated or disabled when the tab overview is visible.
+ */
+@property (getter=isOverviewVisible) BOOL overviewVisible;
+
+/* Returns YES when the tab bar is visible.
+ */
+@property (readonly, getter=isTabBarVisible) BOOL tabBarVisible;
+
+/* Returns the current window that is selected. This is KVO compliant. Assignments can only work for a window in the tab group, otherwise an exception will be thrown.
+ */
+@property (weak) NSWindow *selectedWindow;
+
+/* Allows adding a new window to this tab group. Adding a window will first remove it from its existing tab window group.
+ A window can implicitly be removed by ordering it out, or it can be explicitly be removed by calling removeWindow.
+ */
+- (void)addWindow:(NSWindow *)window;
+- (void)insertWindow:(NSWindow *)window atIndex:(NSInteger)index;
+- (void)removeWindow:(NSWindow *)window;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h	2017-05-25 22:46:19.000000000 -0400

 }
 
 /* Get the shared instance of NSWorkspace.  This method will create an instance of NSWorkspace if it has not been created yet.  You should not attempt to instantiate instances of NSWorkspace yourself, and you should not attempt to subclass NSWorkspace. */
-+ (NSWorkspace *)sharedWorkspace;
+@property (class, readonly, strong) NSWorkspace *sharedWorkspace;
 
 /* Returns the NSNotificationCenter for this NSWorkspace.  All notifications in this header file must be registered on this notification center.  If you register on other notification centers, you will not receive the notifications. */
 @property (readonly, strong) NSNotificationCenter *notificationCenter;

```
