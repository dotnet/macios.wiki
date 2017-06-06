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
@@ -24,21 +25,21 @@
 
 /* Attribute methods
 */
-- (NSArray *)accessibilityAttributeNames NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
-- (nullable id)accessibilityAttributeValue:(NSString *)attribute NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
-- (BOOL)accessibilityIsAttributeSettable:(NSString *)attribute NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
-- (void)accessibilitySetValue:(nullable id)value forAttribute:(NSString *)attribute NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
+- (NSArray<NSAccessibilityAttributeName> *)accessibilityAttributeNames NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
+- (nullable id)accessibilityAttributeValue:(NSAccessibilityAttributeName)attribute NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
+- (BOOL)accessibilityIsAttributeSettable:(NSAccessibilityAttributeName)attribute NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
+- (void)accessibilitySetValue:(nullable id)value forAttribute:(NSAccessibilityAttributeName)attribute NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
 
 /* Parameterized Attribute methods
 */
-- (NSArray *)accessibilityParameterizedAttributeNames NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
-- (nullable id)accessibilityAttributeValue:(NSString *)attribute forParameter:(nullable id)parameter NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");;
+- (NSArray<NSAccessibilityParameterizedAttributeName> *)accessibilityParameterizedAttributeNames NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
+- (nullable id)accessibilityAttributeValue:(NSAccessibilityParameterizedAttributeName)attribute forParameter:(nullable id)parameter NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
 
 /* Accessibility action methods
 */
-- (NSArray *)accessibilityActionNames NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
-- (nullable NSString *)accessibilityActionDescription:(NSString *)action NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
-- (void)accessibilityPerformAction:(NSString *)action NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
+- (NSArray<NSAccessibilityActionName> *)accessibilityActionNames NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
+- (nullable NSString *)accessibilityActionDescription:(NSAccessibilityActionName)action NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
+- (void)accessibilityPerformAction:(NSAccessibilityActionName)action NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
 
 /* Return YES if the UIElement doesn't show up to the outside world - i.e. its parent should return the UIElement's children as its own - cutting the UIElement out. E.g. NSControls are ignored when they are single-celled.
 */
@@ -62,11 +63,11 @@
 
 /* Return the count of an accessibility array attribute.
 */
-- (NSUInteger)accessibilityArrayAttributeCount:(NSString *)attribute;
+- (NSUInteger)accessibilityArrayAttributeCount:(NSAccessibilityAttributeName)attribute;
 
 /* Return a subarray of values of an accessibility array attribute.  Note this method does not take a range.  The max count is the maximum desired number of items requested by an accessibility client.  This number may be beyond the bounds of your array.
 */
-- (NSArray *)accessibilityArrayAttributeValues:(NSString *)attribute index:(NSUInteger)index maxCount:(NSUInteger)maxCount;
+- (NSArray *)accessibilityArrayAttributeValues:(NSAccessibilityAttributeName)attribute index:(NSUInteger)index maxCount:(NSUInteger)maxCount;
 
 /*
  Prior to OS X 10.9, the only accessible objects that could post accessibility notifications were those that inherited from NSView, NSWindow, or NSCell. An application's custom accessible object, subclassed from NSObject, could not post notifications.
@@ -103,7 +104,17 @@
 
 @end
 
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
 
 
@@ -113,7 +124,7 @@
 
 /* For changing the set of attributes on an instance - as an alternative to sub-classing.
 */
-- (BOOL)accessibilitySetOverrideValue:(nullable id)value forAttribute:(NSString *)attribute NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
+- (BOOL)accessibilitySetOverrideValue:(nullable id)value forAttribute:(NSAccessibilityAttributeName)attribute NS_DEPRECATED_MAC(10_1, 10_10, "Use the NSAccessibility protocol methods instead (see NSAccessibilityProtocols.h)");
 
 @end
 
@@ -132,14 +143,14 @@
 
 /* Getting descriptions for standard roles and actions.
 */
-APPKIT_EXTERN NSString * __nullable NSAccessibilityRoleDescription(NSString *role, NSString * __nullable subrole);
+APPKIT_EXTERN NSString * __nullable NSAccessibilityRoleDescription(NSAccessibilityRole role, NSAccessibilitySubrole __nullable subrole);
 APPKIT_EXTERN NSString * __nullable NSAccessibilityRoleDescriptionForUIElement(id element);
-APPKIT_EXTERN NSString * __nullable NSAccessibilityActionDescription(NSString *action);
+APPKIT_EXTERN NSString * __nullable NSAccessibilityActionDescription(NSAccessibilityActionName action);
 
 
 /* Error signaling for bad setter value or bad parameter.
 */
-APPKIT_EXTERN void NSAccessibilityRaiseBadArgumentException(__null_unspecified id element, NSString * __null_unspecified attribute, __null_unspecified id value) NS_DEPRECATED_MAC(10_1, 10_11, "Exceptions are no longer appropriate for indicating errors in accessibility API. Unexpected values should be handled through appropriate type checking.");
+APPKIT_EXTERN void NSAccessibilityRaiseBadArgumentException(__null_unspecified id element, NSAccessibilityAttributeName __null_unspecified attribute, __null_unspecified id value) NS_DEPRECATED_MAC(10_1, 10_11, "Exceptions are no longer appropriate for indicating errors in accessibility API. Unexpected values should be handled through appropriate type checking.");
 
 
 /*** Ignored UIElements Utilities ***/
@@ -169,7 +180,7 @@
 The rule of thumb is that the affected element should be passed into the function (the newly created element, the newly focused element, the row that was expanded, etc.), and the function will check for observer registrations on the correct element.
 
 */
-APPKIT_EXTERN void NSAccessibilityPostNotification(id element, NSString *notification);
+APPKIT_EXTERN void NSAccessibilityPostNotification(id element, NSAccessibilityNotificationName notification);
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityConstants.h	2017-05-25 22:46:18.000000000 -0400
@@ -23,126 +23,128 @@
 
 /* Standard attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityRoleAttribute;		//(NSString *) - type, non-localized (e.g. radioButton)
-APPKIT_EXTERN NSString *const NSAccessibilityRoleDescriptionAttribute;	//(NSString *) - user readable role (e.g. "radio button")
-APPKIT_EXTERN NSString *const NSAccessibilitySubroleAttribute;		//(NSString *) - type, non-localized (e.g. closeButton)
-APPKIT_EXTERN NSString *const NSAccessibilityHelpAttribute;		//(NSString *) - instance description (e.g. a tool tip)
-APPKIT_EXTERN NSString *const NSAccessibilityValueAttribute;		//(id)         - element's value
-APPKIT_EXTERN NSString *const NSAccessibilityMinValueAttribute;		//(id)         - element's min value
-APPKIT_EXTERN NSString *const NSAccessibilityMaxValueAttribute;		//(id)         - element's max value
-APPKIT_EXTERN NSString *const NSAccessibilityEnabledAttribute;		//(NSNumber *) - (boolValue) responds to user?
-APPKIT_EXTERN NSString *const NSAccessibilityFocusedAttribute;		//(NSNumber *) - (boolValue) has keyboard focus?
-APPKIT_EXTERN NSString *const NSAccessibilityParentAttribute;		//(id)         - element containing you
-APPKIT_EXTERN NSString *const NSAccessibilityChildrenAttribute;		//(NSArray *)  - elements you contain
-APPKIT_EXTERN NSString *const NSAccessibilityWindowAttribute;		//(id)         - UIElement for the containing window
-APPKIT_EXTERN NSString *const NSAccessibilityTopLevelUIElementAttribute;	//(id)         - UIElement for the containing top level element
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedChildrenAttribute;	//(NSArray *)  - child elements which are selected
-APPKIT_EXTERN NSString *const NSAccessibilityVisibleChildrenAttribute;	//(NSArray *)  - child elements which are visible
-APPKIT_EXTERN NSString *const NSAccessibilityPositionAttribute;		//(NSValue *)  - (pointValue) position in screen coords
-APPKIT_EXTERN NSString *const NSAccessibilitySizeAttribute;		//(NSValue *)  - (sizeValue) size
-APPKIT_EXTERN NSString *const NSAccessibilityContentsAttribute;		//(NSArray *)  - main elements
-APPKIT_EXTERN NSString *const NSAccessibilityTitleAttribute;		//(NSString *) - visible text (e.g. of a push button)
-APPKIT_EXTERN NSString *const NSAccessibilityDescriptionAttribute;	//(NSString *) - instance description
-APPKIT_EXTERN NSString *const NSAccessibilityShownMenuAttribute;		//(id)         - menu being displayed
-APPKIT_EXTERN NSString *const NSAccessibilityValueDescriptionAttribute	//(NSString *)  - text description of value
+typedef NSString * NSAccessibilityAttributeName NS_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityRoleAttribute;		//(NSAccessibilityRole) - type, non-localized (e.g. radioButton)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityRoleDescriptionAttribute;	//(NSString *) - user readable role (e.g. "radio button")
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySubroleAttribute;		//(NSAccessibilitySubrole) - type, non-localized (e.g. closeButton)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityHelpAttribute;		//(NSString *) - instance description (e.g. a tool tip)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityValueAttribute;		//(id)         - element's value
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMinValueAttribute;		//(id)         - element's min value
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMaxValueAttribute;		//(id)         - element's max value
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityEnabledAttribute;		//(NSNumber *) - (boolValue) responds to user?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityFocusedAttribute;		//(NSNumber *) - (boolValue) has keyboard focus?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityParentAttribute;		//(id)         - element containing you
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityChildrenAttribute;		//(NSArray *)  - elements you contain
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityWindowAttribute;		//(id)         - UIElement for the containing window
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityTopLevelUIElementAttribute;	//(id)         - UIElement for the containing top level element
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySelectedChildrenAttribute;	//(NSArray *)  - child elements which are selected
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityVisibleChildrenAttribute;	//(NSArray *)  - child elements which are visible
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityPositionAttribute;		//(NSValue *)  - (pointValue) position in screen coords
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySizeAttribute;		//(NSValue *)  - (sizeValue) size
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityContentsAttribute;		//(NSArray *)  - main elements
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityTitleAttribute;		//(NSString *) - visible text (e.g. of a push button)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityDescriptionAttribute;	//(NSString *) - instance description
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityShownMenuAttribute;		//(id)         - menu being displayed
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityValueDescriptionAttribute	//(NSString *)  - text description of value
 NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString *const NSAccessibilitySharedFocusElementsAttribute NS_AVAILABLE_MAC(10_10);  //(NSArray *)  - elements that share focus
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySharedFocusElementsAttribute NS_AVAILABLE_MAC(10_10);  //(NSArray *)  - elements that share focus
 
 
 /* Misc attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityPreviousContentsAttribute;	//(NSArray *)  - main elements
-APPKIT_EXTERN NSString *const NSAccessibilityNextContentsAttribute;	//(NSArray *)  - main elements
-APPKIT_EXTERN NSString *const NSAccessibilityHeaderAttribute;		//(id)         - UIElement for header.
-APPKIT_EXTERN NSString *const NSAccessibilityEditedAttribute;		//(NSNumber *) - (boolValue) is it dirty?
-APPKIT_EXTERN NSString *const NSAccessibilityTabsAttribute;		//(NSArray *)  - UIElements for tabs
-APPKIT_EXTERN NSString *const NSAccessibilityHorizontalScrollBarAttribute;//(id)       - UIElement for the horizontal scroller
-APPKIT_EXTERN NSString *const NSAccessibilityVerticalScrollBarAttribute;//(id)         - UIElement for the vertical scroller
-APPKIT_EXTERN NSString *const NSAccessibilityOverflowButtonAttribute;	//(id)         - UIElement for overflow
-APPKIT_EXTERN NSString *const NSAccessibilityIncrementButtonAttribute;	//(id)         - UIElement for increment
-APPKIT_EXTERN NSString *const NSAccessibilityDecrementButtonAttribute;	//(id)         - UIElement for decrement
-APPKIT_EXTERN NSString *const NSAccessibilityFilenameAttribute;		//(NSString *) - filename
-APPKIT_EXTERN NSString *const NSAccessibilityExpandedAttribute;		//(NSNumber *) - (boolValue) is expanded?
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedAttribute;		//(NSNumber *) - (boolValue) is selected?
-APPKIT_EXTERN NSString *const NSAccessibilitySplittersAttribute;	//(NSArray *)  - UIElements for splitters
-APPKIT_EXTERN NSString *const NSAccessibilityDocumentAttribute;		//(NSString *) - url as string - for open document
-APPKIT_EXTERN NSString *const NSAccessibilityActivationPointAttribute;           //(NSValue *)  - (pointValue)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityPreviousContentsAttribute;	//(NSArray *)  - main elements
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityNextContentsAttribute;	//(NSArray *)  - main elements
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityHeaderAttribute;		//(id)         - UIElement for header.
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityEditedAttribute;		//(NSNumber *) - (boolValue) is it dirty?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityTabsAttribute;		//(NSArray *)  - UIElements for tabs
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityHorizontalScrollBarAttribute;//(id)       - UIElement for the horizontal scroller
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityVerticalScrollBarAttribute;//(id)         - UIElement for the vertical scroller
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityOverflowButtonAttribute;	//(id)         - UIElement for overflow
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityIncrementButtonAttribute;	//(id)         - UIElement for increment
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityDecrementButtonAttribute;	//(id)         - UIElement for decrement
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityFilenameAttribute;		//(NSString *) - filename
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityExpandedAttribute;		//(NSNumber *) - (boolValue) is expanded?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySelectedAttribute;		//(NSNumber *) - (boolValue) is selected?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySplittersAttribute;	//(NSArray *)  - UIElements for splitters
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityDocumentAttribute;		//(NSString *) - url as string - for open document
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityActivationPointAttribute;           //(NSValue *)  - (pointValue)
 
-APPKIT_EXTERN NSString *const NSAccessibilityURLAttribute;		//(NSURL *)    - url
-APPKIT_EXTERN NSString *const NSAccessibilityIndexAttribute;		//(NSNumber *)  - (intValue)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityURLAttribute;		//(NSURL *)    - url
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityIndexAttribute;		//(NSNumber *)  - (intValue)
 
-APPKIT_EXTERN NSString *const NSAccessibilityRowCountAttribute		//(NSNumber *)  - (intValue) number of rows
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityRowCountAttribute		//(NSNumber *)  - (intValue) number of rows
 NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString *const NSAccessibilityColumnCountAttribute	//(NSNumber *)  - (intValue) number of columns
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityColumnCountAttribute	//(NSNumber *)  - (intValue) number of columns
 NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString *const NSAccessibilityOrderedByRowAttribute	//(NSNumber *)  - (boolValue) is ordered by row?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityOrderedByRowAttribute	//(NSNumber *)  - (boolValue) is ordered by row?
 NS_AVAILABLE_MAC(10_5);
 
-APPKIT_EXTERN NSString *const NSAccessibilityWarningValueAttribute	//(id)  - warning value of a level indicator, typically a number
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityWarningValueAttribute	//(id)  - warning value of a level indicator, typically a number
 NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityCriticalValueAttribute	//(id)  - critical value of a level indicator, typically a number
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityCriticalValueAttribute	//(id)  - critical value of a level indicator, typically a number
 NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityPlaceholderValueAttribute	//(NSString *)  - placeholder value of a control such as a text field
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityPlaceholderValueAttribute	//(NSString *)  - placeholder value of a control such as a text field
 NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityContainsProtectedContentAttribute NS_AVAILABLE_MAC(10_9);   // (NSNumber *) - (boolValue) contains protected content?
-APPKIT_EXTERN NSString *const NSAccessibilityAlternateUIVisibleAttribute NS_AVAILABLE_MAC(10_10);  //(NSNumber *) - (boolValue)
-APPKIT_EXTERN NSString *const NSAccessibilityRequiredAttribute NS_AVAILABLE_MAC(10_12);  //(NSNumber *) - (boolValue) whether a form field is required to have content for successful submission of the form
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityContainsProtectedContentAttribute NS_AVAILABLE_MAC(10_9);   // (NSNumber *) - (boolValue) contains protected content?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityAlternateUIVisibleAttribute NS_AVAILABLE_MAC(10_10);  //(NSNumber *) - (boolValue)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityRequiredAttribute NS_AVAILABLE_MAC(10_12);  //(NSNumber *) - (boolValue) whether a form field is required to have content for successful submission of the form
 
 
 /* Linkage attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityTitleUIElementAttribute;		//(id)	      - UIElement for the title
-APPKIT_EXTERN NSString *const NSAccessibilityServesAsTitleForUIElementsAttribute; //(NSArray *) - UIElements this titles
-APPKIT_EXTERN NSString *const NSAccessibilityLinkedUIElementsAttribute;		//(NSArray *) - corresponding UIElements
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityTitleUIElementAttribute;		//(id)	      - UIElement for the title
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityServesAsTitleForUIElementsAttribute; //(NSArray *) - UIElements this titles
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityLinkedUIElementsAttribute;		//(NSArray *) - corresponding UIElements
 
 
 /* Text-specific attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedTextAttribute;		//(NSString *) - selected text
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedTextRangeAttribute;	//(NSValue *)  - (rangeValue) range of selected text
-APPKIT_EXTERN NSString *const NSAccessibilityNumberOfCharactersAttribute;	//(NSNumber *) - number of characters
-APPKIT_EXTERN NSString *const NSAccessibilityVisibleCharacterRangeAttribute;	//(NSValue *)  - (rangeValue) range of visible text
-APPKIT_EXTERN NSString *const NSAccessibilitySharedTextUIElementsAttribute;	//(NSArray *)  - text views sharing text
-APPKIT_EXTERN NSString *const NSAccessibilitySharedCharacterRangeAttribute;	//(NSValue *)  - (rangeValue) part of shared text in this view
-APPKIT_EXTERN NSString *const NSAccessibilityInsertionPointLineNumberAttribute;	//(NSNumber *) - line# containing caret
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedTextRangesAttribute	//(NSArray<NSValue *> *) - array of NSValue (rangeValue) ranges of selected text
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySelectedTextAttribute;		//(NSString *) - selected text
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySelectedTextRangeAttribute;	//(NSValue *)  - (rangeValue) range of selected text
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityNumberOfCharactersAttribute;	//(NSNumber *) - number of characters
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityVisibleCharacterRangeAttribute;	//(NSValue *)  - (rangeValue) range of visible text
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySharedTextUIElementsAttribute;	//(NSArray *)  - text views sharing text
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySharedCharacterRangeAttribute;	//(NSValue *)  - (rangeValue) part of shared text in this view
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityInsertionPointLineNumberAttribute;	//(NSNumber *) - line# containing caret
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySelectedTextRangesAttribute	//(NSArray<NSValue *> *) - array of NSValue (rangeValue) ranges of selected text
 NS_AVAILABLE_MAC(10_5);
 
 
 /* Parameterized text-specific attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityLineForIndexParameterizedAttribute;		//(NSNumber *) - line# for char index; param:(NSNumber *)
-APPKIT_EXTERN NSString *const NSAccessibilityRangeForLineParameterizedAttribute;		//(NSValue *)  - (rangeValue) range of line; param:(NSNumber *)
-APPKIT_EXTERN NSString *const NSAccessibilityStringForRangeParameterizedAttribute;	//(NSString *) - substring; param:(NSValue * - rangeValue)
-APPKIT_EXTERN NSString *const NSAccessibilityRangeForPositionParameterizedAttribute;	//(NSValue *)  - (rangeValue) composed char range; param:(NSValue * - pointValue)
-APPKIT_EXTERN NSString *const NSAccessibilityRangeForIndexParameterizedAttribute;	//(NSValue *)  - (rangeValue) composed char range; param:(NSNumber *)
-APPKIT_EXTERN NSString *const NSAccessibilityBoundsForRangeParameterizedAttribute;	//(NSValue *)  - (rectValue) bounds of text; param:(NSValue * - rangeValue)
-APPKIT_EXTERN NSString *const NSAccessibilityRTFForRangeParameterizedAttribute;		//(NSData *)   - rtf for text; param:(NSValue * - rangeValue)
-APPKIT_EXTERN NSString *const NSAccessibilityStyleRangeForIndexParameterizedAttribute;	//(NSValue *)  - (rangeValue) extent of style run; param:(NSNumber *)
-APPKIT_EXTERN NSString *const NSAccessibilityAttributedStringForRangeParameterizedAttribute; //(NSAttributedString *) - does _not_ use attributes from Appkit/AttributedString.h
+typedef NSString * NSAccessibilityParameterizedAttributeName NS_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityLineForIndexParameterizedAttribute;		//(NSNumber *) - line# for char index; param:(NSNumber *)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityRangeForLineParameterizedAttribute;		//(NSValue *)  - (rangeValue) range of line; param:(NSNumber *)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityStringForRangeParameterizedAttribute;	//(NSString *) - substring; param:(NSValue * - rangeValue)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityRangeForPositionParameterizedAttribute;	//(NSValue *)  - (rangeValue) composed char range; param:(NSValue * - pointValue)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityRangeForIndexParameterizedAttribute;	//(NSValue *)  - (rangeValue) composed char range; param:(NSNumber *)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityBoundsForRangeParameterizedAttribute;	//(NSValue *)  - (rectValue) bounds of text; param:(NSValue * - rangeValue)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityRTFForRangeParameterizedAttribute;		//(NSData *)   - rtf for text; param:(NSValue * - rangeValue)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityStyleRangeForIndexParameterizedAttribute;	//(NSValue *)  - (rangeValue) extent of style run; param:(NSNumber *)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityAttributedStringForRangeParameterizedAttribute; //(NSAttributedString *) - does _not_ use attributes from Appkit/AttributedString.h
 
 
 /* Text attributed string attributes and constants
  */
-APPKIT_EXTERN NSString *const NSAccessibilityFontTextAttribute;			//(NSDictionary *)  - NSAccessibilityFontXXXKey's
-APPKIT_EXTERN NSString *const NSAccessibilityForegroundColorTextAttribute;	//CGColorRef
-APPKIT_EXTERN NSString *const NSAccessibilityBackgroundColorTextAttribute;	//CGColorRef
-APPKIT_EXTERN NSString *const NSAccessibilityUnderlineColorTextAttribute;	//CGColorRef
-APPKIT_EXTERN NSString *const NSAccessibilityStrikethroughColorTextAttribute;	//CGColorRef
-APPKIT_EXTERN NSString *const NSAccessibilityUnderlineTextAttribute;		//(NSNumber *)	    - underline style
-APPKIT_EXTERN NSString *const NSAccessibilitySuperscriptTextAttribute;		//(NSNumber *)	    - superscript>0, subscript<0
-APPKIT_EXTERN NSString *const NSAccessibilityStrikethroughTextAttribute;		//(NSNumber *)	    - (boolValue)
-APPKIT_EXTERN NSString *const NSAccessibilityShadowTextAttribute;		//(NSNumber *)	    - (boolValue)
-APPKIT_EXTERN NSString *const NSAccessibilityAttachmentTextAttribute;		//id - corresponding element
-APPKIT_EXTERN NSString *const NSAccessibilityLinkTextAttribute;			//id - corresponding element
-APPKIT_EXTERN NSString *const NSAccessibilityAutocorrectedTextAttribute NS_AVAILABLE_MAC(10_7);		//(NSNumber *)	    - (boolValue)
-APPKIT_EXTERN NSString *const NSAccessibilityTextAlignmentAttribute NS_AVAILABLE_MAC(10_12);		//(NSNumber *) - (NSTextAlignment)
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityFontTextAttribute;			//(NSDictionary<NSAccessibilityFontAttributeKey, id> *)
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityForegroundColorTextAttribute;	//CGColorRef
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityBackgroundColorTextAttribute;	//CGColorRef
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityUnderlineColorTextAttribute;	//CGColorRef
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityStrikethroughColorTextAttribute;	//CGColorRef
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityUnderlineTextAttribute;		//(NSNumber *)	    - underline style
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilitySuperscriptTextAttribute;		//(NSNumber *)	    - superscript>0, subscript<0
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityStrikethroughTextAttribute;		//(NSNumber *)	    - (boolValue)
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityShadowTextAttribute;		//(NSNumber *)	    - (boolValue)
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityAttachmentTextAttribute;		//id - corresponding element
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityLinkTextAttribute;			//id - corresponding element
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityAutocorrectedTextAttribute NS_AVAILABLE_MAC(10_7);		//(NSNumber *)	    - (boolValue)
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityTextAlignmentAttribute NS_AVAILABLE_MAC(10_12);		//(NSNumber *) - (NSTextAlignment)
 
 /* Textual list attributes and constants. Examples: unordered or ordered lists in a document.
  */
-APPKIT_EXTERN NSString *const NSAccessibilityListItemPrefixTextAttribute    NS_AVAILABLE_MAC(10_11);    // NSAttributedString, the prepended string of the list item. If the string is a common unicode character (e.g. a bullet •), return that unicode character. For lists with images before the text, return a reasonable label of the image.
-APPKIT_EXTERN NSString *const NSAccessibilityListItemIndexTextAttribute     NS_AVAILABLE_MAC(10_11);    // NSNumber, integerValue of the line index. Each list item increments the index, even for unordered lists. The first item should have index 0.
-APPKIT_EXTERN NSString *const NSAccessibilityListItemLevelTextAttribute     NS_AVAILABLE_MAC(10_11);    // NSNumber, integerValue of the indent level. Each sublist increments the level. The first item should have level 0.
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityListItemPrefixTextAttribute    NS_AVAILABLE_MAC(10_11);    // NSAttributedString, the prepended string of the list item. If the string is a common unicode character (e.g. a bullet •), return that unicode character. For lists with images before the text, return a reasonable label of the image.
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityListItemIndexTextAttribute     NS_AVAILABLE_MAC(10_11);    // NSNumber, integerValue of the line index. Each list item increments the index, even for unordered lists. The first item should have index 0.
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityListItemLevelTextAttribute     NS_AVAILABLE_MAC(10_11);    // NSNumber, integerValue of the indent level. Each sublist increments the level. The first item should have level 0.
 
 /*
  About MisspelledText attributes for attribute strings:
@@ -153,40 +155,65 @@
  
  When implementing accessibility for a custom text-editing engine, you should generally provide the MarkedMisspelledText attribute in order to support VoiceOver, especially in OS X 10.9 and later. You may optionally also support the MisspelledText attribute for compatibility with other accessibility clients.
  */
-APPKIT_EXTERN NSString *const NSAccessibilityMisspelledTextAttribute;		//(NSNumber *)	    - (boolValue)
-APPKIT_EXTERN NSString *const NSAccessibilityMarkedMisspelledTextAttribute NS_AVAILABLE_MAC(10_4);	//(NSNumber *) - (boolValue)
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityMisspelledTextAttribute;		//(NSNumber *)	    - (boolValue)
+APPKIT_EXTERN NSAttributedStringKey const NSAccessibilityMarkedMisspelledTextAttribute NS_AVAILABLE_MAC(10_4);	//(NSNumber *) - (boolValue)
 
-APPKIT_EXTERN NSString *const NSAccessibilityFontNameKey;	// required
-APPKIT_EXTERN NSString *const NSAccessibilityFontFamilyKey;	// optional
-APPKIT_EXTERN NSString *const NSAccessibilityVisibleNameKey;	// optional
-APPKIT_EXTERN NSString *const NSAccessibilityFontSizeKey;	// required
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
+
+typedef NSString * NSAccessibilityFontAttributeKey NS_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilityFontAttributeKey const NSAccessibilityFontNameKey;	// required
+APPKIT_EXTERN NSAccessibilityFontAttributeKey const NSAccessibilityFontFamilyKey;	// optional
+APPKIT_EXTERN NSAccessibilityFontAttributeKey const NSAccessibilityVisibleNameKey;	// optional
+APPKIT_EXTERN NSAccessibilityFontAttributeKey const NSAccessibilityFontSizeKey;	// required
 
 
 /* Window-specific attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityMainAttribute;		//(NSNumber *) - (boolValue) is it the main window?
-APPKIT_EXTERN NSString *const NSAccessibilityMinimizedAttribute;	//(NSNumber *) - (boolValue) is window minimized?
-APPKIT_EXTERN NSString *const NSAccessibilityCloseButtonAttribute;	//(id) - UIElement for close box (or nil)
-APPKIT_EXTERN NSString *const NSAccessibilityZoomButtonAttribute;	//(id) - UIElement for zoom box (or nil)
-APPKIT_EXTERN NSString *const NSAccessibilityMinimizeButtonAttribute;	//(id) - UIElement for miniaturize box (or nil)
-APPKIT_EXTERN NSString *const NSAccessibilityToolbarButtonAttribute;	//(id) - UIElement for toolbar box (or nil)
-APPKIT_EXTERN NSString *const NSAccessibilityProxyAttribute;		//(id) - UIElement for title's icon (or nil)
-APPKIT_EXTERN NSString *const NSAccessibilityGrowAreaAttribute;		//(id) - UIElement for grow box (or nil)
-APPKIT_EXTERN NSString *const NSAccessibilityModalAttribute;		//(NSNumber *) - (boolValue) is the window modal
-APPKIT_EXTERN NSString *const NSAccessibilityDefaultButtonAttribute;	//(id) - UIElement for default button
-APPKIT_EXTERN NSString *const NSAccessibilityCancelButtonAttribute;	//(id) - UIElement for cancel button
-APPKIT_EXTERN NSString *const NSAccessibilityFullScreenButtonAttribute NS_AVAILABLE_MAC(10_7); //(id) - UIElement for full screen button (or nil)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMainAttribute;		//(NSNumber *) - (boolValue) is it the main window?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMinimizedAttribute;	//(NSNumber *) - (boolValue) is window minimized?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityCloseButtonAttribute;	//(id) - UIElement for close box (or nil)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityZoomButtonAttribute;	//(id) - UIElement for zoom box (or nil)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMinimizeButtonAttribute;	//(id) - UIElement for miniaturize box (or nil)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityToolbarButtonAttribute;	//(id) - UIElement for toolbar box (or nil)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityProxyAttribute;		//(id) - UIElement for title's icon (or nil)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityGrowAreaAttribute;		//(id) - UIElement for grow box (or nil)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityModalAttribute;		//(NSNumber *) - (boolValue) is the window modal
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityDefaultButtonAttribute;	//(id) - UIElement for default button
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityCancelButtonAttribute;	//(id) - UIElement for cancel button
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityFullScreenButtonAttribute NS_AVAILABLE_MAC(10_7); //(id) - UIElement for full screen button (or nil)
 
 /* Application-specific attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityMenuBarAttribute;		//(id)         - UIElement for the menu bar
-APPKIT_EXTERN NSString *const NSAccessibilityWindowsAttribute;		//(NSArray *)  - UIElements for the windows
-APPKIT_EXTERN NSString *const NSAccessibilityFrontmostAttribute;	//(NSNumber *) - (boolValue) is the app active?
-APPKIT_EXTERN NSString *const NSAccessibilityHiddenAttribute;		//(NSNumber *) - (boolValue) is the app hidden?
-APPKIT_EXTERN NSString *const NSAccessibilityMainWindowAttribute;	//(id)         - UIElement for the main window.
-APPKIT_EXTERN NSString *const NSAccessibilityFocusedWindowAttribute;	//(id)         - UIElement for the key window.
-APPKIT_EXTERN NSString *const NSAccessibilityFocusedUIElementAttribute;	//(id)         - Currently focused UIElement.
-APPKIT_EXTERN NSString *const NSAccessibilityExtrasMenuBarAttribute NS_AVAILABLE_MAC(10_8);    //(id)         - UIElement for the application extras menu bar.
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMenuBarAttribute;		//(id)         - UIElement for the menu bar
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityWindowsAttribute;		//(NSArray *)  - UIElements for the windows
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityFrontmostAttribute;	//(NSNumber *) - (boolValue) is the app active?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityHiddenAttribute;		//(NSNumber *) - (boolValue) is the app hidden?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMainWindowAttribute;	//(id)         - UIElement for the main window.
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityFocusedWindowAttribute;	//(id)         - UIElement for the key window.
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityFocusedUIElementAttribute;	//(id)         - Currently focused UIElement.
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityExtrasMenuBarAttribute NS_AVAILABLE_MAC(10_8);    //(id)         - UIElement for the application extras menu bar.
 
 typedef NS_ENUM(NSInteger, NSAccessibilityOrientation) {
     NSAccessibilityOrientationUnknown = 0,
@@ -194,68 +221,70 @@
     NSAccessibilityOrientationHorizontal = 2,
 } NS_ENUM_AVAILABLE_MAC(10_10);
 
-APPKIT_EXTERN NSString *const NSAccessibilityOrientationAttribute;	//(NSString *) - NSAccessibilityXXXOrientationValue
-APPKIT_EXTERN NSString *const NSAccessibilityVerticalOrientationValue;
-APPKIT_EXTERN NSString *const NSAccessibilityHorizontalOrientationValue;
-APPKIT_EXTERN NSString *const NSAccessibilityUnknownOrientationValue;
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityOrientationAttribute;	//(NSAccessibilityOrientationValue)
+typedef NSString * NSAccessibilityOrientationValue NS_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilityOrientationValue const NSAccessibilityVerticalOrientationValue;
+APPKIT_EXTERN NSAccessibilityOrientationValue const NSAccessibilityHorizontalOrientationValue;
+APPKIT_EXTERN NSAccessibilityOrientationValue const NSAccessibilityUnknownOrientationValue;
 
 
-APPKIT_EXTERN NSString *const NSAccessibilityColumnTitlesAttribute;	//(NSArray *)  - UIElements for titles
-
-APPKIT_EXTERN NSString *const NSAccessibilitySearchButtonAttribute;	//(id)         - UIElement for search field search btn
-APPKIT_EXTERN NSString *const NSAccessibilitySearchMenuAttribute;	//(id)         - UIElement for search field menu
-APPKIT_EXTERN NSString *const NSAccessibilityClearButtonAttribute;	//(id)         - UIElement for search field clear btn
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityColumnTitlesAttribute;	//(NSArray *)  - UIElements for titles
+
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySearchButtonAttribute;	//(id)         - UIElement for search field search btn
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySearchMenuAttribute;	//(id)         - UIElement for search field menu
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityClearButtonAttribute;	//(id)         - UIElement for search field clear btn
 
 
 /* Table/outline view attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityRowsAttribute;		//(NSArray *)  - UIElements for rows
-APPKIT_EXTERN NSString *const NSAccessibilityVisibleRowsAttribute;	//(NSArray *)  - UIElements for visible rows
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedRowsAttribute;	//(NSArray *)  - UIElements for selected rows
-APPKIT_EXTERN NSString *const NSAccessibilityColumnsAttribute;		//(NSArray *)  - UIElements for columns
-APPKIT_EXTERN NSString *const NSAccessibilityVisibleColumnsAttribute;	//(NSArray *)  - UIElements for visible columns
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedColumnsAttribute;	//(NSArray *)  - UIElements for selected columns
-APPKIT_EXTERN NSString *const NSAccessibilitySortDirectionAttribute;	//(NSString *) - see sort direction values below
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityRowsAttribute;		//(NSArray *)  - UIElements for rows
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityVisibleRowsAttribute;	//(NSArray *)  - UIElements for visible rows
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySelectedRowsAttribute;	//(NSArray *)  - UIElements for selected rows
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityColumnsAttribute;		//(NSArray *)  - UIElements for columns
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityVisibleColumnsAttribute;	//(NSArray *)  - UIElements for visible columns
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySelectedColumnsAttribute;	//(NSArray *)  - UIElements for selected columns
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySortDirectionAttribute;	//(NSAccessibilitySortDirectionValue)
 
 /* Cell-based table attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedCellsAttribute NS_AVAILABLE_MAC(10_6);	//(NSArray *)  - UIElements for selected cells
-APPKIT_EXTERN NSString *const NSAccessibilityVisibleCellsAttribute NS_AVAILABLE_MAC(10_6);	//(NSArray *)  - UIElements for visible cells
-APPKIT_EXTERN NSString *const NSAccessibilityRowHeaderUIElementsAttribute NS_AVAILABLE_MAC(10_6);	//(NSArray *)  - UIElements for row headers
-APPKIT_EXTERN NSString *const NSAccessibilityColumnHeaderUIElementsAttribute NS_AVAILABLE_MAC(10_6);	//(NSArray *)  - UIElements for column headers
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilitySelectedCellsAttribute NS_AVAILABLE_MAC(10_6);	//(NSArray *)  - UIElements for selected cells
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityVisibleCellsAttribute NS_AVAILABLE_MAC(10_6);	//(NSArray *)  - UIElements for visible cells
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityRowHeaderUIElementsAttribute NS_AVAILABLE_MAC(10_6);	//(NSArray *)  - UIElements for row headers
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityColumnHeaderUIElementsAttribute NS_AVAILABLE_MAC(10_6);	//(NSArray *)  - UIElements for column headers
 
 /* Cell-based table parameterized attributes.  The parameter for this attribute is an NSArray containing two NSNumbers, the first NSNumber specifies the column index, the second NSNumber specifies the row index.
  */
-APPKIT_EXTERN NSString *const NSAccessibilityCellForColumnAndRowParameterizedAttribute NS_AVAILABLE_MAC(10_6);  // (id) - UIElement for cell at specified row and column
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityCellForColumnAndRowParameterizedAttribute NS_AVAILABLE_MAC(10_6);  // (id) - UIElement for cell at specified row and column
 
 /* Cell attributes.  The index range contains both the starting index, and the index span in a table.
  */
-APPKIT_EXTERN NSString *const NSAccessibilityRowIndexRangeAttribute NS_AVAILABLE_MAC(10_6);	//(NSValue *)  - (rangeValue) location and row span
-APPKIT_EXTERN NSString *const NSAccessibilityColumnIndexRangeAttribute NS_AVAILABLE_MAC(10_6);   //(NSValue *)  - (rangeValue) location and column span
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityRowIndexRangeAttribute NS_AVAILABLE_MAC(10_6);	//(NSValue *)  - (rangeValue) location and row span
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityColumnIndexRangeAttribute NS_AVAILABLE_MAC(10_6);   //(NSValue *)  - (rangeValue) location and column span
 
 /* Layout area attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityHorizontalUnitsAttribute NS_AVAILABLE_MAC(10_6);   //(NSString *) - see ruler unit values below
-APPKIT_EXTERN NSString *const NSAccessibilityVerticalUnitsAttribute NS_AVAILABLE_MAC(10_6);	    //(NSString *) - see ruler unit values below
-APPKIT_EXTERN NSString *const NSAccessibilityHorizontalUnitDescriptionAttribute NS_AVAILABLE_MAC(10_6); //(NSString *)
-APPKIT_EXTERN NSString *const NSAccessibilityVerticalUnitDescriptionAttribute NS_AVAILABLE_MAC(10_6);    //(NSString *)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityHorizontalUnitsAttribute NS_AVAILABLE_MAC(10_6);   //(NSAccessibilityRulerUnitValue)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityVerticalUnitsAttribute NS_AVAILABLE_MAC(10_6);	    //(NSAccessibilityRulerUnitValue)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityHorizontalUnitDescriptionAttribute NS_AVAILABLE_MAC(10_6); //(NSString *)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityVerticalUnitDescriptionAttribute NS_AVAILABLE_MAC(10_6);    //(NSString *)
 
 /* Layout area parameterized attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityLayoutPointForScreenPointParameterizedAttribute NS_AVAILABLE_MAC(10_6); //(NSValue *)  - (pointValue); param:(NSValue * - pointValue)
-APPKIT_EXTERN NSString *const NSAccessibilityLayoutSizeForScreenSizeParameterizedAttribute NS_AVAILABLE_MAC(10_6); //(NSValue *)  - (sizeValue); param:(NSValue * - sizeValue)
-APPKIT_EXTERN NSString *const NSAccessibilityScreenPointForLayoutPointParameterizedAttribute NS_AVAILABLE_MAC(10_6); //(NSValue *)  - (pointValue); param:(NSValue * - pointValue)
-APPKIT_EXTERN NSString *const NSAccessibilityScreenSizeForLayoutSizeParameterizedAttribute NS_AVAILABLE_MAC(10_6); //(NSValue *)  - (sizeValue); param:(NSValue * - sizeValue)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityLayoutPointForScreenPointParameterizedAttribute NS_AVAILABLE_MAC(10_6); //(NSValue *)  - (pointValue); param:(NSValue * - pointValue)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityLayoutSizeForScreenSizeParameterizedAttribute NS_AVAILABLE_MAC(10_6); //(NSValue *)  - (sizeValue); param:(NSValue * - sizeValue)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityScreenPointForLayoutPointParameterizedAttribute NS_AVAILABLE_MAC(10_6); //(NSValue *)  - (pointValue); param:(NSValue * - pointValue)
+APPKIT_EXTERN NSAccessibilityParameterizedAttributeName const NSAccessibilityScreenSizeForLayoutSizeParameterizedAttribute NS_AVAILABLE_MAC(10_6); //(NSValue *)  - (sizeValue); param:(NSValue * - sizeValue)
 
 /* Layout item attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityHandlesAttribute NS_AVAILABLE_MAC(10_6); //(NSArray *)  - UIElements for handles
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityHandlesAttribute NS_AVAILABLE_MAC(10_6); //(NSArray *)  - UIElements for handles
 
 /* Sort direction values
  */
-APPKIT_EXTERN NSString *const NSAccessibilityAscendingSortDirectionValue;
-APPKIT_EXTERN NSString *const NSAccessibilityDescendingSortDirectionValue;
-APPKIT_EXTERN NSString *const NSAccessibilityUnknownSortDirectionValue;
+typedef NSString * NSAccessibilitySortDirectionValue NS_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilitySortDirectionValue const NSAccessibilityAscendingSortDirectionValue;
+APPKIT_EXTERN NSAccessibilitySortDirectionValue const NSAccessibilityDescendingSortDirectionValue;
+APPKIT_EXTERN NSAccessibilitySortDirectionValue const NSAccessibilityUnknownSortDirectionValue;
 
 typedef NS_ENUM(NSInteger, NSAccessibilitySortDirection) {
     NSAccessibilitySortDirectionUnknown = 0,
@@ -265,48 +294,49 @@
 
 /* Outline attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityDisclosingAttribute;	//(NSNumber *) - (boolValue) is disclosing rows?
-APPKIT_EXTERN NSString *const NSAccessibilityDisclosedRowsAttribute;	//(NSArray *)  - UIElements for disclosed rows
-APPKIT_EXTERN NSString *const NSAccessibilityDisclosedByRowAttribute;	//(id)         - UIElement for disclosing row
-APPKIT_EXTERN NSString *const NSAccessibilityDisclosureLevelAttribute;	//(NSNumber *) - indentation level
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityDisclosingAttribute;	//(NSNumber *) - (boolValue) is disclosing rows?
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityDisclosedRowsAttribute;	//(NSArray *)  - UIElements for disclosed rows
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityDisclosedByRowAttribute;	//(id)         - UIElement for disclosing row
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityDisclosureLevelAttribute;	//(NSNumber *) - indentation level
 
 /* Slider attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityAllowedValuesAttribute;	//(NSArray<NSNumber *> *) - array of allowed values
-APPKIT_EXTERN NSString *const NSAccessibilityLabelUIElementsAttribute;	//(NSArray *) - array of label UIElements
-APPKIT_EXTERN NSString *const NSAccessibilityLabelValueAttribute;	//(NSNumber *) - value of a label UIElement
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityAllowedValuesAttribute;	//(NSArray<NSNumber *> *) - array of allowed values
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityLabelUIElementsAttribute;	//(NSArray *) - array of label UIElements
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityLabelValueAttribute;	//(NSNumber *) - value of a label UIElement
 
 /* Matte attributes
  */
 // Attributes no longer supported
-APPKIT_EXTERN NSString *const NSAccessibilityMatteHoleAttribute NS_DEPRECATED_MAC(10_1, 10_10);		//(NSValue *) - (rect value) bounds of matte hole in screen coords
-APPKIT_EXTERN NSString *const NSAccessibilityMatteContentUIElementAttribute NS_DEPRECATED_MAC(10_1, 10_10); //(id) - UIElement clipped by the matte
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMatteHoleAttribute NS_DEPRECATED_MAC(10_1, 10_10);		//(NSValue *) - (rect value) bounds of matte hole in screen coords
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMatteContentUIElementAttribute NS_DEPRECATED_MAC(10_1, 10_10); //(id) - UIElement clipped by the matte
 
 /* Ruler view attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityMarkerUIElementsAttribute;		//(NSArray *)
-APPKIT_EXTERN NSString *const NSAccessibilityMarkerValuesAttribute;		//
-APPKIT_EXTERN NSString *const NSAccessibilityMarkerGroupUIElementAttribute;	//(id)
-APPKIT_EXTERN NSString *const NSAccessibilityUnitsAttribute;			//(NSString *) - see ruler unit values below
-APPKIT_EXTERN NSString *const NSAccessibilityUnitDescriptionAttribute;		//(NSString *)
-APPKIT_EXTERN NSString *const NSAccessibilityMarkerTypeAttribute;		//(NSString *) - see ruler marker type values below
-APPKIT_EXTERN NSString *const NSAccessibilityMarkerTypeDescriptionAttribute;	//(NSString *)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMarkerUIElementsAttribute;	//(NSArray *)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMarkerValuesAttribute;		//
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMarkerGroupUIElementAttribute;	//(id)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityUnitsAttribute;			//(NSAccessibilityRulerUnitValue)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityUnitDescriptionAttribute;	//(NSString *)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMarkerTypeAttribute;		//(NSAccessibilityRulerMarkerTypeValue)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityMarkerTypeDescriptionAttribute;	//(NSString *)
 
 /* UI element identification attributes
  */
-APPKIT_EXTERN NSString *const NSAccessibilityIdentifierAttribute		//(NSString *)
+APPKIT_EXTERN NSAccessibilityAttributeName const NSAccessibilityIdentifierAttribute		//(NSString *)
 NS_AVAILABLE_MAC(10_7);
 
 /* Ruler marker type values
  */
-APPKIT_EXTERN NSString *const NSAccessibilityLeftTabStopMarkerTypeValue;
-APPKIT_EXTERN NSString *const NSAccessibilityRightTabStopMarkerTypeValue;
-APPKIT_EXTERN NSString *const NSAccessibilityCenterTabStopMarkerTypeValue;
-APPKIT_EXTERN NSString *const NSAccessibilityDecimalTabStopMarkerTypeValue;
-APPKIT_EXTERN NSString *const NSAccessibilityHeadIndentMarkerTypeValue;
-APPKIT_EXTERN NSString *const NSAccessibilityTailIndentMarkerTypeValue;
-APPKIT_EXTERN NSString *const NSAccessibilityFirstLineIndentMarkerTypeValue;
-APPKIT_EXTERN NSString *const NSAccessibilityUnknownMarkerTypeValue;
+typedef NSString * NSAccessibilityRulerMarkerTypeValue NS_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityLeftTabStopMarkerTypeValue;
+APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityRightTabStopMarkerTypeValue;
+APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityCenterTabStopMarkerTypeValue;
+APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityDecimalTabStopMarkerTypeValue;
+APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityHeadIndentMarkerTypeValue;
+APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityTailIndentMarkerTypeValue;
+APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityFirstLineIndentMarkerTypeValue;
+APPKIT_EXTERN NSAccessibilityRulerMarkerTypeValue const NSAccessibilityUnknownMarkerTypeValue;
 
 typedef NS_ENUM(NSInteger, NSAccessibilityRulerMarkerType) {
     NSAccessibilityRulerMarkerTypeUnknown = 0,
@@ -321,11 +351,12 @@
 
 /* Ruler unit values
  */
-APPKIT_EXTERN NSString *const NSAccessibilityInchesUnitValue;
-APPKIT_EXTERN NSString *const NSAccessibilityCentimetersUnitValue;
-APPKIT_EXTERN NSString *const NSAccessibilityPointsUnitValue;
-APPKIT_EXTERN NSString *const NSAccessibilityPicasUnitValue;
-APPKIT_EXTERN NSString *const NSAccessibilityUnknownUnitValue;
+typedef NSString * NSAccessibilityRulerUnitValue NS_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilityRulerUnitValue const NSAccessibilityInchesUnitValue;
+APPKIT_EXTERN NSAccessibilityRulerUnitValue const NSAccessibilityCentimetersUnitValue;
+APPKIT_EXTERN NSAccessibilityRulerUnitValue const NSAccessibilityPointsUnitValue;
+APPKIT_EXTERN NSAccessibilityRulerUnitValue const NSAccessibilityPicasUnitValue;
+APPKIT_EXTERN NSAccessibilityRulerUnitValue const NSAccessibilityUnknownUnitValue;
 
 typedef NS_ENUM(NSInteger, NSAccessibilityUnits) {
     NSAccessibilityUnitsUnknown = 0,
@@ -337,198 +368,209 @@
 
 /* Actions
  */
-APPKIT_EXTERN NSString *const NSAccessibilityPressAction;
-APPKIT_EXTERN NSString *const NSAccessibilityIncrementAction;
-APPKIT_EXTERN NSString *const NSAccessibilityDecrementAction;
-APPKIT_EXTERN NSString *const NSAccessibilityConfirmAction;
-APPKIT_EXTERN NSString *const NSAccessibilityPickAction;
-APPKIT_EXTERN NSString *const NSAccessibilityCancelAction;
-APPKIT_EXTERN NSString *const NSAccessibilityRaiseAction;
-APPKIT_EXTERN NSString *const NSAccessibilityShowMenuAction;
-APPKIT_EXTERN NSString *const NSAccessibilityDeleteAction;
+typedef NSString * NSAccessibilityActionName NS_EXTENSIBLE_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityPressAction;
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityIncrementAction;
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityDecrementAction;
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityConfirmAction;
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityPickAction;
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityCancelAction;
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityRaiseAction;
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityShowMenuAction;
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityDeleteAction;
 
 /* Actions that allow the developer to present either alternative or original UI. There may be new UI elements that appear. There may be UI elements that disappear. There may be changes to existing UI elements. Or a combination of them. Currently this is typically seen during a mouse hovering event.
  */
-APPKIT_EXTERN NSString *const NSAccessibilityShowAlternateUIAction	NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSString *const NSAccessibilityShowDefaultUIAction	NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityShowAlternateUIAction NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSAccessibilityActionName const NSAccessibilityShowDefaultUIAction NS_AVAILABLE_MAC(10_9);
+
+/* Notifications
+ */
+typedef NSString * NSAccessibilityNotificationName NS_STRING_ENUM;
 
 /* Focus notifications
  */
-APPKIT_EXTERN NSString *const NSAccessibilityMainWindowChangedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityFocusedWindowChangedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityFocusedUIElementChangedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityMainWindowChangedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityFocusedWindowChangedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityFocusedUIElementChangedNotification;
 
 /* Application notifications
  */
-APPKIT_EXTERN NSString *const NSAccessibilityApplicationActivatedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityApplicationDeactivatedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityApplicationHiddenNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityApplicationShownNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityApplicationActivatedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityApplicationDeactivatedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityApplicationHiddenNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityApplicationShownNotification;
 
 /* Window notifications
  */
-APPKIT_EXTERN NSString *const NSAccessibilityWindowCreatedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityWindowMovedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityWindowResizedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityWindowMiniaturizedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityWindowDeminiaturizedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityWindowCreatedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityWindowMovedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityWindowResizedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityWindowMiniaturizedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityWindowDeminiaturizedNotification;
 
 /* Drawer & sheet notifications
  */
-APPKIT_EXTERN NSString *const NSAccessibilityDrawerCreatedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilitySheetCreatedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityDrawerCreatedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilitySheetCreatedNotification;
 
 /* Element notifications
  */
-APPKIT_EXTERN NSString *const NSAccessibilityUIElementDestroyedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityValueChangedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityTitleChangedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityResizedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityMovedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityCreatedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityUIElementDestroyedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityValueChangedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityTitleChangedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityResizedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityMovedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityCreatedNotification;
 
 /* Used when UI changes require the attention of assistive application.  Pass along a user info dictionary with the key NSAccessibilityUIElementsKey and an array of elements that have been added or changed as a result of this layout change.
  */
-APPKIT_EXTERN NSString *const NSAccessibilityLayoutChangedNotification	NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityLayoutChangedNotification NS_AVAILABLE_MAC(10_9);
 
 /* Misc notifications
  */
-APPKIT_EXTERN NSString *const NSAccessibilityHelpTagCreatedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedTextChangedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilityRowCountChangedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedChildrenChangedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedRowsChangedNotification;
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedColumnsChangedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityHelpTagCreatedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilitySelectedTextChangedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityRowCountChangedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilitySelectedChildrenChangedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilitySelectedRowsChangedNotification;
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilitySelectedColumnsChangedNotification;
 
-APPKIT_EXTERN NSString *const NSAccessibilityRowExpandedNotification		NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityRowCollapsedNotification		NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityRowExpandedNotification NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityRowCollapsedNotification NS_AVAILABLE_MAC(10_6);
 
 /* Cell-table notifications
  */
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedCellsChangedNotification NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilitySelectedCellsChangedNotification NS_AVAILABLE_MAC(10_6);
 
 /* Layout area notifications
  */
-APPKIT_EXTERN NSString *const NSAccessibilityUnitsChangedNotification NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilitySelectedChildrenMovedNotification NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityUnitsChangedNotification NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilitySelectedChildrenMovedNotification NS_AVAILABLE_MAC(10_6);
 
 /* This notification allows an application to request that an announcement be made to the user by an assistive application such as VoiceOver.  The notification requires a user info dictionary with the key NSAccessibilityAnnouncementKey and the announcement as a localized string.  In addition, the key NSAccessibilityAnnouncementPriorityKey should also be used to help an assistive application determine the importance of this announcement.  This notification should be posted for the application element.
  */
-APPKIT_EXTERN NSString *const NSAccessibilityAnnouncementRequestedNotification NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN NSAccessibilityNotificationName const NSAccessibilityAnnouncementRequestedNotification NS_AVAILABLE_MAC(10_7);
 
 
 /* Roles
  */
-APPKIT_EXTERN NSString *const NSAccessibilityUnknownRole;
-APPKIT_EXTERN NSString *const NSAccessibilityButtonRole;
-APPKIT_EXTERN NSString *const NSAccessibilityRadioButtonRole;
-APPKIT_EXTERN NSString *const NSAccessibilityCheckBoxRole;
-APPKIT_EXTERN NSString *const NSAccessibilitySliderRole;
-APPKIT_EXTERN NSString *const NSAccessibilityTabGroupRole;
-APPKIT_EXTERN NSString *const NSAccessibilityTextFieldRole;
-APPKIT_EXTERN NSString *const NSAccessibilityStaticTextRole;
-APPKIT_EXTERN NSString *const NSAccessibilityTextAreaRole;
-APPKIT_EXTERN NSString *const NSAccessibilityScrollAreaRole;
-APPKIT_EXTERN NSString *const NSAccessibilityPopUpButtonRole;
-APPKIT_EXTERN NSString *const NSAccessibilityMenuButtonRole;
-APPKIT_EXTERN NSString *const NSAccessibilityTableRole;
-APPKIT_EXTERN NSString *const NSAccessibilityApplicationRole;
-APPKIT_EXTERN NSString *const NSAccessibilityGroupRole;
-APPKIT_EXTERN NSString *const NSAccessibilityRadioGroupRole;
-APPKIT_EXTERN NSString *const NSAccessibilityListRole;
-APPKIT_EXTERN NSString *const NSAccessibilityScrollBarRole;
-APPKIT_EXTERN NSString *const NSAccessibilityValueIndicatorRole;
-APPKIT_EXTERN NSString *const NSAccessibilityImageRole;
-APPKIT_EXTERN NSString *const NSAccessibilityMenuBarRole;
-APPKIT_EXTERN NSString *const NSAccessibilityMenuBarItemRole NS_AVAILABLE_MAC(10_12);
-APPKIT_EXTERN NSString *const NSAccessibilityMenuRole;
-APPKIT_EXTERN NSString *const NSAccessibilityMenuItemRole;
-APPKIT_EXTERN NSString *const NSAccessibilityColumnRole;
-APPKIT_EXTERN NSString *const NSAccessibilityRowRole;
-APPKIT_EXTERN NSString *const NSAccessibilityToolbarRole;
-APPKIT_EXTERN NSString *const NSAccessibilityBusyIndicatorRole;
-APPKIT_EXTERN NSString *const NSAccessibilityProgressIndicatorRole;
-APPKIT_EXTERN NSString *const NSAccessibilityWindowRole;
-APPKIT_EXTERN NSString *const NSAccessibilityDrawerRole;
-APPKIT_EXTERN NSString *const NSAccessibilitySystemWideRole;
-APPKIT_EXTERN NSString *const NSAccessibilityOutlineRole;
-APPKIT_EXTERN NSString *const NSAccessibilityIncrementorRole;
-APPKIT_EXTERN NSString *const NSAccessibilityBrowserRole;
-APPKIT_EXTERN NSString *const NSAccessibilityComboBoxRole;
-APPKIT_EXTERN NSString *const NSAccessibilitySplitGroupRole;
-APPKIT_EXTERN NSString *const NSAccessibilitySplitterRole;
-APPKIT_EXTERN NSString *const NSAccessibilityColorWellRole;
-APPKIT_EXTERN NSString *const NSAccessibilityGrowAreaRole;
-APPKIT_EXTERN NSString *const NSAccessibilitySheetRole;
-APPKIT_EXTERN NSString *const NSAccessibilityHelpTagRole;
-APPKIT_EXTERN NSString *const NSAccessibilityMatteRole;
-APPKIT_EXTERN NSString *const NSAccessibilityRulerRole;
-APPKIT_EXTERN NSString *const NSAccessibilityRulerMarkerRole;
-APPKIT_EXTERN NSString *const NSAccessibilityLinkRole;
-APPKIT_EXTERN NSString *const NSAccessibilityDisclosureTriangleRole NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString *const NSAccessibilityGridRole		NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString *const NSAccessibilityRelevanceIndicatorRole;
-APPKIT_EXTERN NSString *const NSAccessibilityLevelIndicatorRole NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityCellRole NS_AVAILABLE_MAC(10_6); // As found in a cell-based table
-APPKIT_EXTERN NSString *const NSAccessibilityPopoverRole NS_AVAILABLE_MAC(10_7);
+typedef NSString * NSAccessibilityRole NS_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityUnknownRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityButtonRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityRadioButtonRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityCheckBoxRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilitySliderRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityTabGroupRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityTextFieldRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityStaticTextRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityTextAreaRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityScrollAreaRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityPopUpButtonRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityMenuButtonRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityTableRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityApplicationRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityGroupRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityRadioGroupRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityListRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityScrollBarRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityValueIndicatorRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityImageRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityMenuBarRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityMenuBarItemRole NS_AVAILABLE_MAC(10_12);
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityMenuRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityMenuItemRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityColumnRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityRowRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityToolbarRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityBusyIndicatorRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityProgressIndicatorRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityWindowRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityDrawerRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilitySystemWideRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityOutlineRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityIncrementorRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityBrowserRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityComboBoxRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilitySplitGroupRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilitySplitterRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityColorWellRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityGrowAreaRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilitySheetRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityHelpTagRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityMatteRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityRulerRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityRulerMarkerRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityLinkRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityDisclosureTriangleRole NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityGridRole NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityRelevanceIndicatorRole;
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityLevelIndicatorRole NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityCellRole NS_AVAILABLE_MAC(10_6); // As found in a cell-based table
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityPopoverRole NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityPageRole NS_AVAILABLE_MAC(10_13);
 
 /* Layout-area roles
  */
-APPKIT_EXTERN NSString *const NSAccessibilityLayoutAreaRole NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityLayoutItemRole NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityHandleRole NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityLayoutAreaRole NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityLayoutItemRole NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilityHandleRole NS_AVAILABLE_MAC(10_6);
 
 /* Subroles
  */
-APPKIT_EXTERN NSString *const NSAccessibilityUnknownSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityCloseButtonSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityZoomButtonSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityMinimizeButtonSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityToolbarButtonSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityTableRowSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityOutlineRowSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilitySecureTextFieldSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityStandardWindowSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityDialogSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilitySystemDialogSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityFloatingWindowSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilitySystemFloatingWindowSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityIncrementArrowSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityDecrementArrowSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityIncrementPageSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityDecrementPageSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilitySearchFieldSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityTextAttachmentSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityTextLinkSubrole;
-APPKIT_EXTERN NSString *const NSAccessibilityTimelineSubrole			NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString *const NSAccessibilitySortButtonSubrole			NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityRatingIndicatorSubrole		NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityContentListSubrole			NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityDefinitionListSubrole		NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString *const NSAccessibilityFullScreenButtonSubrole		NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSString *const NSAccessibilityToggleSubrole                      NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSString *const NSAccessibilitySwitchSubrole                      NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSString *const NSAccessibilityDescriptionListSubrole		NS_AVAILABLE_MAC(10_9);
-
-
-/* This function allows an accessibility notification to be posted with a user info dictionary.  The user info dictionary can be nil.  Valid contents of the user info dictionary are limited to classes which can be returned to an accessibility client.  That list currently includes NSString, NSNumber, NSArray, NSValues of points, ranges, sizes, rects, and valid NSAccessibility objects.  Most accessibility notifications do not require a user info dictionary.
- */
-APPKIT_EXTERN void NSAccessibilityPostNotificationWithUserInfo(id element, NSString *notification, NSDictionary *userInfo) NS_AVAILABLE_MAC(10_7);
-
+typedef NSString * NSAccessibilitySubrole NS_STRING_ENUM;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityUnknownSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityCloseButtonSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityZoomButtonSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityMinimizeButtonSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityToolbarButtonSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityTableRowSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityOutlineRowSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilitySecureTextFieldSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityStandardWindowSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityDialogSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilitySystemDialogSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityFloatingWindowSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilitySystemFloatingWindowSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityIncrementArrowSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityDecrementArrowSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityIncrementPageSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityDecrementPageSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilitySearchFieldSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityTextAttachmentSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityTextLinkSubrole;
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityTimelineSubrole NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilitySortButtonSubrole NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityRatingIndicatorSubrole NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityContentListSubrole NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityDefinitionListSubrole NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityFullScreenButtonSubrole NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityToggleSubrole NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilitySwitchSubrole NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityDescriptionListSubrole NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityTabButtonSubrole NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilityCollectionListSubrole NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSAccessibilitySubrole const NSAccessibilitySectionListSubrole NS_AVAILABLE_MAC(10_13);
 
 /* Below are keys used for the user info dictionary of the NSAccessibilityPostNotificationWithUserInfo API */
-
+typedef NSString * NSAccessibilityNotificationUserInfoKey NS_STRING_ENUM;
 /* Key used in the user info dictionary for notifications.  The value is an array of elements that is associated with the notification.  For example, a NSAccessibilityLayoutChangedNotification should include an array of elements that have been added/changed using this key.
  */
-APPKIT_EXTERN NSString *const NSAccessibilityUIElementsKey		NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSAccessibilityNotificationUserInfoKey const NSAccessibilityUIElementsKey NS_AVAILABLE_MAC(10_9);
 
 /* Key used in the user info dictionary for any relevant notification.  This gives the assistive application client an opportunity to determine how to handle the corresponding notification based on the priority.  For example, a developer should pass the priority key for NSAccessibilityAnnouncementRequestedNotification.  Then clients such as VoiceOver can decide to speak the announcement immediately or after the current speech is completed based on the priority level.  This key is required for NSAccessibilityAnnouncementRequestedNotification.  The NSAccessibilityLayoutChangedNotification is another example where priority can help assistive applications determine how to handle the UI change.
  */
-APPKIT_EXTERN NSString *const NSAccessibilityPriorityKey		NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSAccessibilityNotificationUserInfoKey const NSAccessibilityPriorityKey NS_AVAILABLE_MAC(10_9);
 
 /* Key used in the user info dictionary sent with the NSAccessibilityAnnouncementRequestedNotification.  The value for the announcement should be a localized string.  This should generally be used in conjunction with the NSAccessibilityPriorityKey to help assistive applications determine the importance of this announcement.
  */
-APPKIT_EXTERN NSString *const NSAccessibilityAnnouncementKey            NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN NSAccessibilityNotificationUserInfoKey const NSAccessibilityAnnouncementKey NS_AVAILABLE_MAC(10_7);
+
+
+/* This function allows an accessibility notification to be posted with a user info dictionary.  The user info dictionary can be nil.  Valid contents of the user info dictionary are limited to classes which can be returned to an accessibility client.  That list currently includes NSString, NSNumber, NSArray, NSValues of points, ranges, sizes, rects, and valid NSAccessibility objects.  Most accessibility notifications do not require a user info dictionary.
+ */
+APPKIT_EXTERN void NSAccessibilityPostNotificationWithUserInfo(id element, NSAccessibilityNotificationName notification, NSDictionary<NSAccessibilityNotificationUserInfoKey, id> *userInfo) NS_AVAILABLE_MAC(10_7);
+
 
 
 /* System defined priority levels.  This priority level should be included for every NSAccessibilityAnnouncementRequestedNotification.
@@ -540,8 +582,11 @@
 } NS_ENUM_AVAILABLE_MAC(10_9);
 
 
+// token type for loading search element
+typedef id<NSSecureCoding, NSObject> NSAccessibilityLoadingToken;
+
 /* Deprecated
  */
-APPKIT_EXTERN NSString *const NSAccessibilitySortButtonRole	NS_DEPRECATED_MAC(10_4, 10_6);
+APPKIT_EXTERN NSAccessibilityRole const NSAccessibilitySortButtonRole NS_DEPRECATED_MAC(10_4, 10_6);
 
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityElement.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityElement.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityElement.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityElement.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSAccessibilityElement.h
 	Application Kit
-	Copyright (c) 2013-2016, Apple Inc.
+	Copyright (c) 2013-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -18,7 +18,7 @@
     id _private;
 }
 
-+ (id)accessibilityElementWithRole:(NSString *)role frame:(NSRect)frame label:(nullable NSString *)label parent:(nullable id)parent;
++ (id)accessibilityElementWithRole:(NSAccessibilityRole)role frame:(NSRect)frame label:(nullable NSString *)label parent:(nullable id)parent;
 - (void)accessibilityAddChildElement:(NSAccessibilityElement *)childElement;
 
 // Accessibility frame in the cordinate system of the accessibility parent
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAccessibilityProtocols.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,13 +1,15 @@
 /*
  NSAccessibilityProtocols.h
  Application Kit
- Copyright (c) 2013-2016, Apple Inc.
+ Copyright (c) 2013-2017, Apple Inc.
  All rights reserved.
  */
 
 #import <Foundation/Foundation.h>
 #import <AppKit/NSAccessibilityConstants.h>
+#import <AppKit/NSAccessibilityCustomAction.h>
 
+@class NSAccessibilityCustomRotor;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -152,7 +154,10 @@
 - (nullable NSArray *)accessibilityColumns;
 - (nullable NSArray *)accessibilityVisibleColumns;
 - (nullable NSArray *)accessibilitySelectedColumns;
+
+// Using this API is discouraged.  This API will be deprecated in the next release.  Instead, use accessibilityHeader.
 - (nullable NSString *)accessibilityHeaderGroup;
+
 - (nullable NSArray *)accessibilitySelectedCells;
 - (nullable NSArray *)accessibilityVisibleCells;
 - (nullable NSArray *)accessibilityRowHeaderUIElements;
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
@@ -246,7 +274,7 @@
 
 // Sub-role, non - localized (e.g. NSAccessibilityCloseButtonSubrole)
 // Invokes when clients request NSAccessibilitySubroleAttribute
-@property (nullable, copy) NSString *accessibilitySubrole NS_AVAILABLE_MAC(10_10);
+@property (nullable, copy) NSAccessibilitySubrole accessibilitySubrole NS_AVAILABLE_MAC(10_10);
 
 // Visible text on the UIElement
 // Invokes when clients request NSAccessibilityTitleAttribute
@@ -282,7 +310,7 @@
 
 // Role, non - localized (e.g. NSAccessibilityRadioButtonRole)
 // Invokes when clients request NSAccessibilityRoleAttribute
-@property (nullable, copy) NSString *accessibilityRole NS_AVAILABLE_MAC(10_10);
+@property (nullable, copy) NSAccessibilityRole accessibilityRole NS_AVAILABLE_MAC(10_10);
 
 // Human readable role description (e.g. "radio button");
 // Invokes when clients request NSAccessibilityRoleDescriptionAttribute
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
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h	2017-05-25 22:46:18.000000000 -0400
@@ -112,7 +112,7 @@
 */
 @property BOOL showsHelp;
 
-@property (nullable, copy) NSString *helpAnchor;
+@property (nullable, copy) NSHelpAnchorName helpAnchor;
 
 @property NSAlertStyle alertStyle;
 
@@ -177,9 +177,9 @@
 
 @end
 
-static const NSAlertStyle NSWarningAlertStyle API_DEPRECATED_WITH_REPLACEMENT("NSAlertStyleWarning", macosx(10.3, 10.12)) = NSAlertStyleWarning;
-static const NSAlertStyle NSInformationalAlertStyle API_DEPRECATED_WITH_REPLACEMENT("NSAlertStyleInformational", macosx(10.3, 10.12)) = NSAlertStyleInformational;
-static const NSAlertStyle NSCriticalAlertStyle API_DEPRECATED_WITH_REPLACEMENT("NSAlertStyleCritical", macosx(10.3, 10.12)) = NSAlertStyleCritical;
+static const NSAlertStyle NSWarningAlertStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSAlertStyleWarning", 10.3, 10.12) = NSAlertStyleWarning;
+static const NSAlertStyle NSInformationalAlertStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSAlertStyleInformational", 10.3, 10.12) = NSAlertStyleInformational;
+static const NSAlertStyle NSCriticalAlertStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSAlertStyleCritical", 10.3, 10.12) = NSAlertStyleCritical;
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlignmentFeedbackFilter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlignmentFeedbackFilter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlignmentFeedbackFilter.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlignmentFeedbackFilter.h	2017-05-25 22:46:19.000000000 -0400
@@ -22,7 +22,7 @@
 
 /*  The event mask indicating which event types the filter accepts. Suitable for use in tracking loops.
  */
-+ (NSEventMask)inputEventMask;
+@property (class, readonly) NSEventMask inputEventMask;
 
 /*  Input a new event matching +inputEventMask.
  */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAnimation.h	2017-05-25 22:46:18.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class NSGraphicsContext, NSString, NSDisplayLink;
+@class NSGraphicsContext, NSString, NSDisplayLink1;
 @protocol NSAnimationDelegate;
 
 typedef NS_ENUM(NSUInteger, NSAnimationCurve) {
@@ -87,7 +87,7 @@
 
 @property (readonly) float currentValue;
 
-@property (nullable, assign) id<NSAnimationDelegate> delegate;
+@property (nullable, weak) id<NSAnimationDelegate> delegate;
 
 @property (copy) NSArray<NSNumber *> *progressMarks;
 
@@ -115,12 +115,15 @@
 
 /*-----------------------------------------------------------------------------------------*/
 
-APPKIT_EXTERN NSString * NSViewAnimationTargetKey;       // NSWindow* or NSView* (required)
-APPKIT_EXTERN NSString * NSViewAnimationStartFrameKey;   // NSValue*(NSRect) (optional)
-APPKIT_EXTERN NSString * NSViewAnimationEndFrameKey;     // NSValue*(NSRect) (optional)
-APPKIT_EXTERN NSString * NSViewAnimationEffectKey;       // NSString*(effect strings) (optional)
-APPKIT_EXTERN NSString * NSViewAnimationFadeInEffect;
-APPKIT_EXTERN NSString * NSViewAnimationFadeOutEffect;
+typedef NSString * NSViewAnimationKey NS_STRING_ENUM;
+APPKIT_EXTERN NSViewAnimationKey NSViewAnimationTargetKey;       // NSWindow* or NSView* (required)
+APPKIT_EXTERN NSViewAnimationKey NSViewAnimationStartFrameKey;   // NSValue*(NSRect) (optional)
+APPKIT_EXTERN NSViewAnimationKey NSViewAnimationEndFrameKey;     // NSValue*(NSRect) (optional)
+APPKIT_EXTERN NSViewAnimationKey NSViewAnimationEffectKey;       // NSViewAnimationEffectName (optional)
+
+typedef NSString * NSViewAnimationEffectName NS_STRING_ENUM;
+APPKIT_EXTERN NSViewAnimationEffectName NSViewAnimationFadeInEffect;
+APPKIT_EXTERN NSViewAnimationEffectName NSViewAnimationFadeOutEffect;
 
 @interface NSViewAnimation : NSAnimation {
   @private
@@ -141,12 +144,13 @@
 #endif
 }
 
-- (instancetype)initWithViewAnimations:(NSArray<NSDictionary<NSString *, id> *> *)viewAnimations;
+- (instancetype)initWithViewAnimations:(NSArray<NSDictionary<NSViewAnimationKey, id> *> *)viewAnimations;
 
-@property (copy) NSArray<NSDictionary<NSString *, id> *> *viewAnimations;
+@property (copy) NSArray<NSDictionary<NSViewAnimationKey, id> *> *viewAnimations;
 
 @end
 
+typedef NSString * NSAnimatablePropertyKey NS_EXTENSIBLE_STRING_ENUM;
 
 @protocol NSAnimatablePropertyContainer
 
@@ -158,11 +162,11 @@
 
 /* An animatable property container's optional "animations" dictionary maps NSString keys to CAAnimation values. When an occurrence matching the key fires for the view, -animationForKey: first looks in this dictionary for an animation to execute in response. Typically, the key will name a property of the object whose value has just changed, but it may instead specify a special event trigger (NSAnimationTriggerOrderIn or NSAnimationTriggerOrderOut).
 */
-@property (readwrite, copy) NSDictionary<NSString *, id> *animations NS_AVAILABLE_MAC(10_5);
+@property (readwrite, copy) NSDictionary<NSAnimatablePropertyKey, id> *animations NS_AVAILABLE_MAC(10_5);
 
 /* When the occurrence specified by "key" fires for an object, this method is consulted to find the animation, if any, that should be performed in response. Like its counterpart, -[CALayer actionForKey:], this method is a funnel point that defines the order in which the search for an animation proceeds, and is not one that clients would typically need to override. It first checks the receiver's "animations" dictionary, then falls back to  +defaultAnimationForKey: for the receiver's class.
 */
-- (nullable id)animationForKey:(NSString *)key NS_AVAILABLE_MAC(10_5);
+- (nullable id)animationForKey:(NSAnimatablePropertyKey)key NS_AVAILABLE_MAC(10_5);
 
 /* As described above, -animationForKey: consults this class method when its search of an instance's "animations" dictionary doesn't turn up an animation to use for a given property change.
 
@@ -184,12 +188,12 @@
 }
 @end
 */
-+ (nullable id)defaultAnimationForKey:(NSString *)key NS_AVAILABLE_MAC(10_5);
++ (nullable id)defaultAnimationForKey:(NSAnimatablePropertyKey)key NS_AVAILABLE_MAC(10_5);
 
 @end /* @protocol NSAnimatablePropertyContainer */
 
-APPKIT_EXTERN NSString * NSAnimationTriggerOrderIn NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * NSAnimationTriggerOrderOut NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSAnimatablePropertyKey NSAnimationTriggerOrderIn NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSAnimatablePropertyKey NSAnimationTriggerOrderOut NS_AVAILABLE_MAC(10_5);
 
 NS_ASSUME_NONNULL_END
 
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
@@ -1,23 +1,23 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSString, NSBundle;
 
+typedef NSString * NSAppearanceName NS_EXTENSIBLE_STRING_ENUM;
+
 NS_CLASS_AVAILABLE_MAC(10_9)
 @interface NSAppearance : NSObject <NSCoding> {
 @private
-    NSString *_name;
+    NSAppearanceName _name;
     NSBundle *_bundle;
     void *_private;
     id _reserved;
@@ -27,25 +27,22 @@
 #endif
 }
 
-@property (readonly, copy) NSString *name NS_AVAILABLE_MAC(10_9);
+@property (readonly, copy) NSAppearanceName name NS_AVAILABLE_MAC(10_9);
 
 // Setting and identifying the current appearance in the thread.
-+ (NSAppearance *)currentAppearance;
-+ (void)setCurrentAppearance:(nullable NSAppearance *)appearance; // nil is valid and indicates the default appearance.
+@property (class, null_resettable, strong) NSAppearance *currentAppearance; // setting to nil indicates the default appearance
 
 /* Finds and returns an NSAppearance based on the name. 
  For standard appearances such as NSAppearanceNameAqua, a built-in appearance is returned.
  For other names, the main bundle is searched.
  */
-+ (nullable NSAppearance *)appearanceNamed:(NSString *)name;
++ (nullable NSAppearance *)appearanceNamed:(NSAppearanceName)name;
 
 /* Creates an NSAppearance by searching the specified bundle for a file with the specified name (without path extension).
     If bundle is nil, the main bundle is assumed.
  */
-#if NS_APPEARANCE_DECLARES_DESIGNATED_INITIALIZERS
-- (nullable instancetype)initWithAppearanceNamed:(NSString *)name bundle:(nullable NSBundle *)bundle NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithAppearanceNamed:(NSAppearanceName)name bundle:(nullable NSBundle *)bundle NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
-#endif
 
 /* Query allowsVibrancy to see if the given appearance actually needs vibrant drawing. You may want to draw differently if the current apperance is vibrant.
  */
@@ -56,13 +53,13 @@
 #pragma mark -
 #pragma mark Standard Appearances
 
-APPKIT_EXTERN NSString * const NSAppearanceNameAqua NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSString * const NSAppearanceNameLightContent NS_DEPRECATED_MAC(10_9, 10_10, "Light content should use the default Aqua apppearance.");
+APPKIT_EXTERN NSAppearanceName const NSAppearanceNameAqua NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSAppearanceName const NSAppearanceNameLightContent NS_DEPRECATED_MAC(10_9, 10_10, "Light content should use the default Aqua apppearance.");
 
 /* The following two Vibrant appearances should only be set on an NSVisualEffectView, or one of its container subviews.
  */
-APPKIT_EXTERN NSString * const NSAppearanceNameVibrantDark NS_AVAILABLE_MAC(10_10);
-APPKIT_EXTERN NSString * const NSAppearanceNameVibrantLight NS_AVAILABLE_MAC(10_10);
+APPKIT_EXTERN NSAppearanceName const NSAppearanceNameVibrantDark NS_AVAILABLE_MAC(10_10);
+APPKIT_EXTERN NSAppearanceName const NSAppearanceNameVibrantLight NS_AVAILABLE_MAC(10_10);
 
 #pragma mark -
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2017-03-03 20:14:11.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSApplication.h
     Application Kit
-    Copyright (c) 1994-2016, Apple Inc.
+    Copyright (c) 1994-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -12,6 +12,8 @@
 #import <AppKit/NSUserInterfaceValidation.h>
 #import <AppKit/NSRunningApplication.h>
 #import <AppKit/NSUserInterfaceLayout.h>
+#import <AppKit/NSPrintInfo.h>
+#import <AppKit/NSPasteboard.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -22,48 +24,47 @@
 @class CKShareMetadata;
 @protocol NSApplicationDelegate;
 
+typedef double NSAppKitVersion NS_TYPED_EXTENSIBLE_ENUM;
 /* The version of the AppKit framework */
-APPKIT_EXTERN const double NSAppKitVersionNumber;
-
-#define NSAppKitVersionNumber10_0 577
-#define NSAppKitVersionNumber10_1 620
-#define NSAppKitVersionNumber10_2 663
-#define NSAppKitVersionNumber10_2_3 663.6
-#define NSAppKitVersionNumber10_3 743
-#define NSAppKitVersionNumber10_3_2 743.14
-#define NSAppKitVersionNumber10_3_3 743.2
-#define NSAppKitVersionNumber10_3_5 743.24
-#define NSAppKitVersionNumber10_3_7 743.33
-#define NSAppKitVersionNumber10_3_9 743.36
-#define NSAppKitVersionNumber10_4 824
-#define NSAppKitVersionNumber10_4_1 824.1
-#define NSAppKitVersionNumber10_4_3 824.23
-#define NSAppKitVersionNumber10_4_4 824.33
-#define NSAppKitVersionNumber10_4_7 824.41
-#define NSAppKitVersionNumber10_5 949
-#define NSAppKitVersionNumber10_5_2 949.27
-#define NSAppKitVersionNumber10_5_3 949.33
-#define NSAppKitVersionNumber10_6 1038
-#define NSAppKitVersionNumber10_7 1138
-#define NSAppKitVersionNumber10_7_2 1138.23
-#define NSAppKitVersionNumber10_7_3 1138.32
-#define NSAppKitVersionNumber10_7_4 1138.47
-#define NSAppKitVersionNumber10_8 1187
-#define NSAppKitVersionNumber10_9 1265
-#define NSAppKitVersionNumber10_10 1343
-#define NSAppKitVersionNumber10_10_2 1344
-#define NSAppKitVersionNumber10_10_3 1347
-#define NSAppKitVersionNumber10_10_4 1348
-#define NSAppKitVersionNumber10_10_5 1348
-#define NSAppKitVersionNumber10_10_Max 1349
-#define NSAppKitVersionNumber10_11 1404
-#define NSAppKitVersionNumber10_11_1 1404.13
-#define NSAppKitVersionNumber10_11_2 1404.34
-#define NSAppKitVersionNumber10_11_3 1404.34
-#define NSAppKitVersionNumber10_12 1504
-#define NSAppKitVersionNumber10_12_1 1504.60
-#define NSAppKitVersionNumber10_12_2 1504.76
-
+APPKIT_EXTERN const NSAppKitVersion NSAppKitVersionNumber;
+static const NSAppKitVersion NSAppKitVersionNumber10_0 = 577;
+static const NSAppKitVersion NSAppKitVersionNumber10_1 = 620;
+static const NSAppKitVersion NSAppKitVersionNumber10_2 = 663;
+static const NSAppKitVersion NSAppKitVersionNumber10_2_3 = 663.6;
+static const NSAppKitVersion NSAppKitVersionNumber10_3 = 743;
+static const NSAppKitVersion NSAppKitVersionNumber10_3_2 = 743.14;
+static const NSAppKitVersion NSAppKitVersionNumber10_3_3 = 743.2;
+static const NSAppKitVersion NSAppKitVersionNumber10_3_5 = 743.24;
+static const NSAppKitVersion NSAppKitVersionNumber10_3_7 = 743.33;
+static const NSAppKitVersion NSAppKitVersionNumber10_3_9 = 743.36;
+static const NSAppKitVersion NSAppKitVersionNumber10_4 = 824;
+static const NSAppKitVersion NSAppKitVersionNumber10_4_1 = 824.1;
+static const NSAppKitVersion NSAppKitVersionNumber10_4_3 = 824.23;
+static const NSAppKitVersion NSAppKitVersionNumber10_4_4 = 824.33;
+static const NSAppKitVersion NSAppKitVersionNumber10_4_7 = 824.41;
+static const NSAppKitVersion NSAppKitVersionNumber10_5 = 949;
+static const NSAppKitVersion NSAppKitVersionNumber10_5_2 = 949.27;
+static const NSAppKitVersion NSAppKitVersionNumber10_5_3 = 949.33;
+static const NSAppKitVersion NSAppKitVersionNumber10_6 = 1038;
+static const NSAppKitVersion NSAppKitVersionNumber10_7 = 1138;
+static const NSAppKitVersion NSAppKitVersionNumber10_7_2 = 1138.23;
+static const NSAppKitVersion NSAppKitVersionNumber10_7_3 = 1138.32;
+static const NSAppKitVersion NSAppKitVersionNumber10_7_4 = 1138.47;
+static const NSAppKitVersion NSAppKitVersionNumber10_8 = 1187;
+static const NSAppKitVersion NSAppKitVersionNumber10_9 = 1265;
+static const NSAppKitVersion NSAppKitVersionNumber10_10 = 1343;
+static const NSAppKitVersion NSAppKitVersionNumber10_10_2 = 1344;
+static const NSAppKitVersion NSAppKitVersionNumber10_10_3 = 1347;
+static const NSAppKitVersion NSAppKitVersionNumber10_10_4 = 1348;
+static const NSAppKitVersion NSAppKitVersionNumber10_10_5 = 1348;
+static const NSAppKitVersion NSAppKitVersionNumber10_10_Max = 1349;
+static const NSAppKitVersion NSAppKitVersionNumber10_11 = 1404;
+static const NSAppKitVersion NSAppKitVersionNumber10_11_1 = 1404.13;
+static const NSAppKitVersion NSAppKitVersionNumber10_11_2 = 1404.34;
+static const NSAppKitVersion NSAppKitVersionNumber10_11_3 = 1404.34;
+static const NSAppKitVersion NSAppKitVersionNumber10_12 = 1504;
+static const NSAppKitVersion NSAppKitVersionNumber10_12_1 = 1504.60;
+static const NSAppKitVersion NSAppKitVersionNumber10_12_2 = 1504.76;
 
 /* Modes passed to NSRunLoop */
 APPKIT_EXTERN NSRunLoopMode NSModalPanelRunLoopMode;
@@ -71,13 +72,11 @@
 
 
 /* Pre-defined return values for -runModalFor: and -runModalSession:. The system also reserves all values below these. Other values can be used. */
-enum {
-    NSModalResponseStop                 = (-1000), // Also used as the default response for sheets
-    NSModalResponseAbort                = (-1001),
-    NSModalResponseContinue             = (-1002),
-} NS_ENUM_AVAILABLE_MAC(10_9);
-typedef NSInteger NSModalResponse NS_AVAILABLE_MAC(10_9);
-
+typedef NSInteger NSModalResponse _NS_TYPED_EXTENSIBLE_ENUM;
+/// Also used as the default response for sheets
+static const NSModalResponse NSModalResponseStop NS_AVAILABLE_MAC(10_9) = (-1000);
+static const NSModalResponse NSModalResponseAbort NS_AVAILABLE_MAC(10_9) = (-1001);
+static const NSModalResponse NSModalResponseContinue NS_AVAILABLE_MAC(10_9) = (-1002);
 
 /* used with NSRunLoop's performSelector:target:argument:order:modes: */
 enum {
@@ -125,14 +124,14 @@
     /*All instance variables are private*/
     NSEvent            *_currentEvent;
     id     		_windowList;
-    id                  _keyWindow;
-    id                  _mainWindow;
-    id                  _delegate;
+    __weak id           _keyWindow;
+    __weak id           _mainWindow;
+    __weak id           _delegate;
     id            	_hiddenList;
     int                 _hiddenCount __unused;
     NSInteger               _context;
     void		*_appleEventSuspensionID;
-    NSWindow            *_previousKeyWindowX;
+    __weak NSWindow            *_previousKeyWindowX;
     short               _unusedApp;
     short               _running;
     struct __appFlags {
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
@@ -195,14 +194,14 @@
 
 - (void)finishLaunching;
 - (void)run;
-- (NSInteger)runModalForWindow:(NSWindow *)window;
+- (NSModalResponse)runModalForWindow:(NSWindow *)window;
 - (void)stop:(nullable id)sender;
 - (void)stopModal;
-- (void)stopModalWithCode:(NSInteger)returnCode;
+- (void)stopModalWithCode:(NSModalResponse)returnCode;
 - (void)abortModal;
 @property (nullable, readonly, strong) NSWindow *modalWindow;
 - (NSModalSession)beginModalSessionForWindow:(NSWindow *)window NS_RETURNS_INNER_POINTER;
-- (NSInteger)runModalSession:(NSModalSession)session;
+- (NSModalResponse)runModalSession:(NSModalSession)session;
 - (void)endModalSession:(NSModalSession)session;
 - (void)terminate:(nullable id)sender;
 
@@ -211,7 +210,7 @@
       NSInformationalRequest = 10
 };
 
-// inform the user that this application needs attention - call this method only if your application is not already active
+/* inform the user that this application needs attention - call this method only if your application is not already active */
 - (NSInteger)requestUserAttention:(NSRequestUserAttentionType)requestType;
 - (void)cancelUserAttentionRequest:(NSInteger)request;
 
@@ -227,7 +226,6 @@
 @property (nullable, strong) NSMenu *mainMenu;
 
 /* Set or get the Help menu for the app.  If a non-nil menu is set as the Help menu, Spotlight for Help will be installed in it; otherwise AppKit will install Spotlight for Help into a menu of its choosing (and that menu is not returned from -helpMenu).  If you wish to completely suppress Spotlight for Help, you can set a menu that does not appear in the menu bar.  NSApplication retains its Help menu and releases it when a different menu is set.
- 
  */
 @property (nullable, strong) NSMenu *helpMenu NS_AVAILABLE_MAC(10_6);
 
@@ -247,7 +245,7 @@
 - (void)reportException:(NSException *)exception;
 + (void)detachDrawingThread:(SEL)selector toTarget:(id)target withObject:(nullable id)argument;
 
-/*  If an application delegate returns NSTerminateLater from -applicationShouldTerminate:, -replyToApplicationShouldTerminate: must be called with YES or NO once the application decides if it can terminate */
+/* If an application delegate returns NSTerminateLater from -applicationShouldTerminate:, -replyToApplicationShouldTerminate: must be called with YES or NO once the application decides if it can terminate */
 - (void)replyToApplicationShouldTerminate:(BOOL)shouldTerminate;
 
 typedef NS_ENUM(NSUInteger, NSApplicationDelegateReply) {
@@ -293,7 +291,7 @@
 - (nullable id)targetForAction:(SEL)action;
 - (nullable id)targetForAction:(SEL)action to:(nullable id)target from:(nullable id)sender;
 - (BOOL)tryToPerform:(SEL)action with:(nullable id)object;
-- (nullable id)validRequestorForSendType:(NSString *)sendType returnType:(NSString *)returnType;
+- (nullable id)validRequestorForSendType:(nullable NSPasteboardType)sendType returnType:(nullable NSPasteboardType)returnType;
 @end
 
 @interface NSApplication(NSWindowsMenu)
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
@@ -344,7 +347,7 @@
 - (BOOL)applicationOpenUntitledFile:(NSApplication *)sender;
 - (BOOL)application:(id)sender openFileWithoutUI:(NSString *)filename;
 - (BOOL)application:(NSApplication *)sender printFile:(NSString *)filename;
-- (NSApplicationPrintReply)application:(NSApplication *)application printFiles:(NSArray<NSString *> *)fileNames withSettings:(NSDictionary<NSString *, id> *)printSettings showPrintPanels:(BOOL)showPrintPanels;
+- (NSApplicationPrintReply)application:(NSApplication *)application printFiles:(NSArray<NSString *> *)fileNames withSettings:(NSDictionary<NSPrintInfoAttributeKey, id> *)printSettings showPrintPanels:(BOOL)showPrintPanels;
 - (BOOL)applicationShouldTerminateAfterLastWindowClosed:(NSApplication *)sender;
 - (BOOL)applicationShouldHandleReopen:(NSApplication *)sender hasVisibleWindows:(BOOL)flag;
 - (nullable NSMenu *)applicationDockMenu:(NSApplication *)sender;
@@ -417,12 +420,12 @@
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
-- (void)orderFrontStandardAboutPanelWithOptions:(NSDictionary<NSString *, id> *)optionsDictionary;
-
-
-/* Optional keys in optionsDictionary:
-
-@"Credits": NSAttributedString displayed in the info area of the panel. If
-not specified, contents obtained from "Credits.rtf" in [NSBundle mainBundle];
-if not available, blank.
-
-@"ApplicationName": NSString displayed in place of the default app name. If
-not specified, uses the value of CFBundleName (localizable). Fallback is [[NSProcessInfo processInfo] processName].
-
-@"ApplicationIcon": NSImage displayed in place of NSApplicationIcon. If not
-specified, use [NSImage imageNamed:@"NSApplicationIcon"]; if not available, generic icon.
-
-@"Copyright": NSString containing the copyright string. If not specified,
-obtain from the value of NSHumanReadableCopyright (localizable) in infoDictionary; if not available, leave blank.
-
-@"Version": NSString containing the build version number of the application
-("58.4", "1.2d3"); displayed as "Version 58.4" or "Version 1.0 (58.4) depending on the presence of ApplicationVersion. 
-If not specified, obtain from the CFBundleVersion key in infoDictionary; if not specified or empty string, leave blank.
-
-@"ApplicationVersion": NSString displayed as the marketing version  ("1.0", "Mac OS X", "3", "WebObjects 3.5", ...), before the build version.
-If not specified, obtain from CFBundleShortVersionString key in infoDictionary. Prefixed with word "Version" if it looks like a number.
-*/
-
+- (void)orderFrontStandardAboutPanelWithOptions:(NSDictionary<NSAboutPanelOptionKey, id> *)optionsDictionary;
 @end
 
 /* Bi-directional User Interface
@@ -499,7 +490,7 @@
 
 /* An Application's startup function */
 
-APPKIT_EXTERN int NSApplicationMain(int argc, const char *argv[]);
+APPKIT_EXTERN int NSApplicationMain(int argc, const char *__nonnull argv[__nonnull]);
 
 /* NSApplicationLoad should be called when loading a Cocoa bundle in a Carbon app in order to initialize NSApplication and other Cocoa objects.  Redundant calls are ignored.
 */  
@@ -516,8 +507,9 @@
 APPKIT_EXTERN void NSUpdateDynamicServices(void);
 APPKIT_EXTERN BOOL NSPerformService(NSString *itemName, NSPasteboard * __nullable pboard);
 
-APPKIT_EXTERN void NSRegisterServicesProvider(id __nullable provider, NSString *name); // apps should use -setServicesProvider
-APPKIT_EXTERN void NSUnregisterServicesProvider(NSString *name);
+typedef NSString * NSServiceProviderName NS_EXTENSIBLE_STRING_ENUM;
+APPKIT_EXTERN void NSRegisterServicesProvider(id __nullable provider, NSServiceProviderName name); // apps should use -setServicesProvider
+APPKIT_EXTERN void NSUnregisterServicesProvider(NSServiceProviderName name);
 
 /* Notifications */
 APPKIT_EXTERN NSNotificationName NSApplicationDidBecomeActiveNotification;
@@ -549,47 +541,42 @@
 APPKIT_EXTERN NSString * const NSApplicationLaunchRemoteNotificationKey NS_DEPRECATED_MAC(10_7, 10_8);
 
 /* Upon receiving this notification, you can query the NSApplication for its occlusion state. Note that this only notifies about changes in the state of the occlusion, not when the occlusion region changes. You can use this notification to increase responsiveness and save power, by halting any expensive calculations that the user can not see. */
-APPKIT_EXTERN NSString * const NSApplicationDidChangeOcclusionStateNotification NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSNotificationName const NSApplicationDidChangeOcclusionStateNotification NS_AVAILABLE_MAC(10_9);
 
 
 /* Deprecated Methods */
 @interface NSApplication (NSDeprecated)
 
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
 
-/* This method is soft deprecated starting with OS X 10.12. It will be officially deprecated in a future release. Use -enumerateWindowsWithOptions:usingBlock: instead.
+/* This method is soft deprecated starting with macOS 10.12. It will be officially deprecated in a future release. Use -enumerateWindowsWithOptions:usingBlock: instead.
  */
 - (nullable NSWindow *)makeWindowsPerform:(SEL)selector inOrder:(BOOL)flag;
 
-/* This method is deprecated as of OS X 10.12. Beginning in OS X 10.11 it would always return nil. Prior to this it would return an undefined graphics context that was not generally suitable for drawing.
+/* This method is deprecated as of macOS 10.12. Beginning in OS X 10.11 it would always return nil. Prior to this it would return an undefined graphics context that was not generally suitable for drawing.
  */
 @property (nullable, readonly, strong) NSGraphicsContext *context NS_DEPRECATED_MAC(10_0, 10_12, "This method always returns nil. If you need access to the current drawing context, use [NSGraphicsContext currentContext] inside of a draw operation.");
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplicationScripting.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplicationScripting.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplicationScripting.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplicationScripting.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSApplicationScripting.h
         AppKit Framework
-        Copyright (c) 1997-2016, Apple Inc.
+        Copyright (c) 1997-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSArrayController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSArrayController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSArrayController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSArrayController.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSArrayController.h
 	Application Kit
-	Copyright (c) 2002-2016, Apple Inc.
+	Copyright (c) 2002-2017, Apple Inc.
 	All rights reserved.
  */
 
@@ -87,12 +87,12 @@
 - (BOOL)addSelectedObjects:(NSArray *)objects;
 - (BOOL)removeSelectedObjects:(NSArray *)objects;
 
-- (void)add:(nullable id)sender;    // overridden to add a new object to the content objects and to the arranged objects
-- (void)remove:(nullable id)sender;    // overridden to remove the selected objects
-- (void)insert:(nullable id)sender;
+- (IBAction)add:(nullable id)sender;    // overridden to add a new object to the content objects and to the arranged objects
+- (IBAction)remove:(nullable id)sender;    // overridden to remove the selected objects
+- (IBAction)insert:(nullable id)sender;
 @property (readonly) BOOL canInsert;    // can be used in bindings controlling the enabling of buttons, for example
-- (void)selectNext:(nullable id)sender;
-- (void)selectPrevious:(nullable id)sender;
+- (IBAction)selectNext:(nullable id)sender;
+- (IBAction)selectPrevious:(nullable id)sender;
 @property (readonly) BOOL canSelectNext;
 @property (readonly) BOOL canSelectPrevious;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,6 +1,6 @@
 /*
         NSAttributedString.h
-        Copyright (c) 1994-2015, Apple Inc.
+        Copyright (c) 1994-2017, Apple Inc.
         All rights reserved.
  
         This file defines Application Kit extensions to NSAttributedString and NSMutableAttributedString.
@@ -18,44 +18,44 @@
 NS_ASSUME_NONNULL_BEGIN
 /************************ Attributes ************************/
 
-// Predefined character attributes for text. If the key is not in the dictionary, then use the default values as described below.
-APPKIT_EXTERN NSString *  NSFontAttributeName NS_AVAILABLE(10_0, 6_0);                // NSFont, default Helvetica(Neue) 12
-APPKIT_EXTERN NSString *  NSParagraphStyleAttributeName NS_AVAILABLE(10_0, 6_0);      // NSParagraphStyle, default defaultParagraphStyle
-APPKIT_EXTERN NSString *  NSForegroundColorAttributeName NS_AVAILABLE(10_0, 6_0);     // NSColor, default blackColor
-APPKIT_EXTERN NSString *  NSBackgroundColorAttributeName NS_AVAILABLE(10_0, 6_0);     // NSColor, default nil: no background
-APPKIT_EXTERN NSString *  NSLigatureAttributeName NS_AVAILABLE(10_0, 6_0);            // NSNumber containing integer, default 1: default ligatures, 0: no ligatures
-APPKIT_EXTERN NSString *  NSKernAttributeName NS_AVAILABLE(10_0, 6_0);                // NSNumber containing floating point value, in points; amount to modify default kerning. 0 means kerning is disabled.
-APPKIT_EXTERN NSString *  NSStrikethroughStyleAttributeName NS_AVAILABLE(10_0, 6_0);  // NSNumber containing integer, default 0: no strikethrough
-APPKIT_EXTERN NSString *  NSUnderlineStyleAttributeName NS_AVAILABLE(10_0, 6_0);      // NSNumber containing integer, default 0: no underline
-APPKIT_EXTERN NSString *  NSStrokeColorAttributeName NS_AVAILABLE(10_0, 6_0);         // NSColor, default nil: same as foreground color
-APPKIT_EXTERN NSString *  NSStrokeWidthAttributeName NS_AVAILABLE(10_0, 6_0);         // NSNumber containing floating point value, in percent of font point size, default 0: no stroke; positive for stroke alone, negative for stroke and fill (a typical value for outlined text would be 3.0)
-APPKIT_EXTERN NSString *  NSShadowAttributeName NS_AVAILABLE(10_0, 6_0);              // NSShadow, default nil: no shadow
-APPKIT_EXTERN NSString *const NSTextEffectAttributeName NS_AVAILABLE(10_10, 7_0);          // NSString, default nil: no text effect
-
-APPKIT_EXTERN NSString *  NSAttachmentAttributeName NS_AVAILABLE(10_0, 7_0);          // NSTextAttachment, default nil
-APPKIT_EXTERN NSString *  NSLinkAttributeName NS_AVAILABLE(10_0, 7_0);                // NSURL (preferred) or NSString
-APPKIT_EXTERN NSString *  NSBaselineOffsetAttributeName NS_AVAILABLE(10_0, 7_0);      // NSNumber containing floating point value, in points; offset from baseline, default 0
-APPKIT_EXTERN NSString *  NSUnderlineColorAttributeName NS_AVAILABLE(10_0, 7_0);      // NSColor, default nil: same as foreground color
-APPKIT_EXTERN NSString *  NSStrikethroughColorAttributeName NS_AVAILABLE(10_0, 7_0);  // NSColor, default nil: same as foreground color
-APPKIT_EXTERN NSString *  NSObliquenessAttributeName NS_AVAILABLE(10_0, 7_0);         // NSNumber containing floating point value; skew to be applied to glyphs, default 0: no skew
-APPKIT_EXTERN NSString *  NSExpansionAttributeName NS_AVAILABLE(10_0, 7_0);           // NSNumber containing floating point value; log of expansion factor to be applied to glyphs, default 0: no expansion
-
-APPKIT_EXTERN NSString *  NSWritingDirectionAttributeName NS_AVAILABLE(10_6, 7_0);    // NSArray of NSNumbers representing the nested levels of writing direction overrides as defined by Unicode LRE, RLE, LRO, and RLO characters.  The control characters can be obtained by masking NSWritingDirection and NSWritingDirectionFormatType values.  LRE: NSWritingDirectionLeftToRight|NSWritingDirectionEmbedding, RLE: NSWritingDirectionRightToLeft|NSWritingDirectionEmbedding, LRO: NSWritingDirectionLeftToRight|NSWritingDirectionOverride, RLO: NSWritingDirectionRightToLeft|NSWritingDirectionOverride,
-
-APPKIT_EXTERN NSString *  NSVerticalGlyphFormAttributeName NS_AVAILABLE(10_7, 6_0);   // An NSNumber containing an integer value.  0 means horizontal text.  1 indicates vertical text.  If not specified, it could follow higher-level vertical orientation settings.  Currently on iOS, it's always horizontal.  The behavior for any other value is undefined.
-
-APPKIT_EXTERN NSString *NSCursorAttributeName; // NSCursor, default IBeamCursor
-APPKIT_EXTERN NSString *NSToolTipAttributeName; // NSString, default nil: no tooltip
-
-APPKIT_EXTERN NSString *NSMarkedClauseSegmentAttributeName; // Clause segment index NSNumber (intValue). This attribute is used in marked text indicating clause segments
+// Predefined character attributes for text. If the key is not present in the dictionary, it indicates the default value described below.
+APPKIT_EXTERN NSAttributedStringKey  NSFontAttributeName NS_AVAILABLE(10_0, 6_0);                // NSFont, default Helvetica(Neue) 12
+APPKIT_EXTERN NSAttributedStringKey  NSParagraphStyleAttributeName NS_AVAILABLE(10_0, 6_0);      // NSParagraphStyle, default defaultParagraphStyle
+APPKIT_EXTERN NSAttributedStringKey  NSForegroundColorAttributeName NS_AVAILABLE(10_0, 6_0);     // NSColor, default blackColor
+APPKIT_EXTERN NSAttributedStringKey  NSBackgroundColorAttributeName NS_AVAILABLE(10_0, 6_0);     // NSColor, default nil: no background
+APPKIT_EXTERN NSAttributedStringKey  NSLigatureAttributeName NS_AVAILABLE(10_0, 6_0);            // NSNumber containing integer, default 1: default ligatures, 0: no ligatures
+APPKIT_EXTERN NSAttributedStringKey  NSKernAttributeName NS_AVAILABLE(10_0, 6_0);                // NSNumber containing floating point value, in points; amount to modify default kerning. 0 means kerning is disabled.
+APPKIT_EXTERN NSAttributedStringKey  NSStrikethroughStyleAttributeName NS_AVAILABLE(10_0, 6_0);  // NSNumber containing integer, default 0: no strikethrough
+APPKIT_EXTERN NSAttributedStringKey  NSUnderlineStyleAttributeName NS_AVAILABLE(10_0, 6_0);      // NSNumber containing integer, default 0: no underline
+APPKIT_EXTERN NSAttributedStringKey  NSStrokeColorAttributeName NS_AVAILABLE(10_0, 6_0);         // NSColor, default nil: same as foreground color
+APPKIT_EXTERN NSAttributedStringKey  NSStrokeWidthAttributeName NS_AVAILABLE(10_0, 6_0);         // NSNumber containing floating point value, in percent of font point size, default 0: no stroke; positive for stroke alone, negative for stroke and fill (a typical value for outlined text would be 3.0)
+APPKIT_EXTERN NSAttributedStringKey  NSShadowAttributeName NS_AVAILABLE(10_0, 6_0);              // NSShadow, default nil: no shadow
+APPKIT_EXTERN NSAttributedStringKey const NSTextEffectAttributeName NS_AVAILABLE(10_10, 7_0);          // NSString, default nil: no text effect
+
+APPKIT_EXTERN NSAttributedStringKey  NSAttachmentAttributeName NS_AVAILABLE(10_0, 7_0);          // NSTextAttachment, default nil
+APPKIT_EXTERN NSAttributedStringKey  NSLinkAttributeName NS_AVAILABLE(10_0, 7_0);                // NSURL (preferred) or NSString
+APPKIT_EXTERN NSAttributedStringKey  NSBaselineOffsetAttributeName NS_AVAILABLE(10_0, 7_0);      // NSNumber containing floating point value, in points; offset from baseline, default 0
+APPKIT_EXTERN NSAttributedStringKey  NSUnderlineColorAttributeName NS_AVAILABLE(10_0, 7_0);      // NSColor, default nil: same as foreground color
+APPKIT_EXTERN NSAttributedStringKey  NSStrikethroughColorAttributeName NS_AVAILABLE(10_0, 7_0);  // NSColor, default nil: same as foreground color
+APPKIT_EXTERN NSAttributedStringKey  NSObliquenessAttributeName NS_AVAILABLE(10_0, 7_0);         // NSNumber containing floating point value; skew to be applied to glyphs, default 0: no skew
+APPKIT_EXTERN NSAttributedStringKey  NSExpansionAttributeName NS_AVAILABLE(10_0, 7_0);           // NSNumber containing floating point value; log of expansion factor to be applied to glyphs, default 0: no expansion
+
+APPKIT_EXTERN NSAttributedStringKey  NSWritingDirectionAttributeName NS_AVAILABLE(10_6, 7_0);    // NSArray of NSNumbers representing the nested levels of writing direction overrides as defined by Unicode LRE, RLE, LRO, and RLO characters.  The control characters can be obtained by masking NSWritingDirection and NSWritingDirectionFormatType values.  LRE: NSWritingDirectionLeftToRight|NSWritingDirectionEmbedding, RLE: NSWritingDirectionRightToLeft|NSWritingDirectionEmbedding, LRO: NSWritingDirectionLeftToRight|NSWritingDirectionOverride, RLO: NSWritingDirectionRightToLeft|NSWritingDirectionOverride,
+
+APPKIT_EXTERN NSAttributedStringKey  NSVerticalGlyphFormAttributeName NS_AVAILABLE(10_7, 6_0);   // An NSNumber containing an integer value.  0 means horizontal text.  1 indicates vertical text.  If not specified, it could follow higher-level vertical orientation settings.  Currently on iOS, it's always horizontal.  The behavior for any other value is undefined.
+
+APPKIT_EXTERN NSAttributedStringKey NSCursorAttributeName; // NSCursor, default IBeamCursor
+APPKIT_EXTERN NSAttributedStringKey NSToolTipAttributeName; // NSString, default nil: no tooltip
+
+APPKIT_EXTERN NSAttributedStringKey NSMarkedClauseSegmentAttributeName; // Clause segment index NSNumber (intValue). This attribute is used in marked text indicating clause segments
 
-APPKIT_EXTERN NSString *NSTextAlternativesAttributeName NS_AVAILABLE_MAC(10_8); // An NSTextAlternatives object.  Used primarily as a temporary attribute, with primaryString equal to the substring for the range to which it is attached, and alternativeStrings representing alternatives for that string that may be presented to the user.
+APPKIT_EXTERN NSAttributedStringKey NSTextAlternativesAttributeName NS_AVAILABLE_MAC(10_8); // An NSTextAlternatives object.  Used primarily as a temporary attribute, with primaryString equal to the substring for the range to which it is attached, and alternativeStrings representing alternatives for that string that may be presented to the user.
 
-APPKIT_EXTERN NSString *NSSpellingStateAttributeName;  // NSSpellingStateAttributeName is used and recognized only as a temporary attribute (see NSLayoutManager.h).  It indicates that spelling and/or grammar indicators should be shown for the specified characters, default 0: no spelling or grammar indicator
+APPKIT_EXTERN NSAttributedStringKey NSSpellingStateAttributeName;  // NSSpellingStateAttributeName is used and recognized only as a temporary attribute (see NSLayoutManager.h).  It indicates that spelling and/or grammar indicators should be shown for the specified characters, default 0: no spelling or grammar indicat
 
 
-APPKIT_EXTERN NSString *NSSuperscriptAttributeName; // NSNumber containing integer, default 0
-APPKIT_EXTERN NSString *NSGlyphInfoAttributeName;  // NSGlyphInfo specifying glyph for the associated attribute range
+APPKIT_EXTERN NSAttributedStringKey NSSuperscriptAttributeName; // NSNumber containing integer, default 0
+APPKIT_EXTERN NSAttributedStringKey NSGlyphInfoAttributeName;  // NSGlyphInfo specifying glyph for the associated attribute range
 
 
 /************************ Attribute values ************************/
@@ -82,13 +82,14 @@
 } NS_ENUM_AVAILABLE(10_11, 9_0);
 
 // NSTextEffectAttributeName values
-APPKIT_EXTERN NSString *const NSTextEffectLetterpressStyle NS_AVAILABLE(10_10, 7_0);
+typedef NSString * NSTextEffectStyle NS_STRING_ENUM;
+APPKIT_EXTERN NSTextEffectStyle const NSTextEffectLetterpressStyle NS_AVAILABLE(10_10, 7_0);
 
 // Flag values supported for NSSpellingStateAttributeName as of Mac OS X version 10.5.  Prior to 10.5, any non-zero value caused the spelling indicator to be shown.
-enum {
+typedef NS_ENUM(NSInteger, NSSpellingState) {
     NSSpellingStateSpellingFlag NS_ENUM_AVAILABLE_MAC(10_5) = (1 << 0),
     NSSpellingStateGrammarFlag NS_ENUM_AVAILABLE_MAC(10_5)  = (1 << 1)
-};
+} NS_ENUM_AVAILABLE_MAC(10_13);
 
 /************************ Attribute fixing ************************/
 
@@ -104,129 +105,138 @@
 
 /************************ Document formats ************************/
 
+typedef NSString * NSAttributedStringDocumentType NS_EXTENSIBLE_STRING_ENUM;
+
 // Supported document types for the NSDocumentTypeDocumentAttribute key in the document attributes dictionary.
-APPKIT_EXTERN NSString *  NSPlainTextDocumentType NS_AVAILABLE(10_0, 7_0);
-APPKIT_EXTERN NSString *  NSRTFTextDocumentType NS_AVAILABLE(10_0, 7_0);
-APPKIT_EXTERN NSString *  NSRTFDTextDocumentType NS_AVAILABLE(10_0, 7_0);
-APPKIT_EXTERN NSString *  NSHTMLTextDocumentType NS_AVAILABLE(10_0, 7_0);
-APPKIT_EXTERN NSString * NSMacSimpleTextDocumentType;
-APPKIT_EXTERN NSString * NSDocFormatTextDocumentType;
-APPKIT_EXTERN NSString * NSWordMLTextDocumentType;
-APPKIT_EXTERN NSString * NSWebArchiveTextDocumentType;
-APPKIT_EXTERN NSString * NSOfficeOpenXMLTextDocumentType NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * NSOpenDocumentTextDocumentType  NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSAttributedStringDocumentType  NSPlainTextDocumentType NS_AVAILABLE(10_0, 7_0);
+APPKIT_EXTERN NSAttributedStringDocumentType  NSRTFTextDocumentType  NS_AVAILABLE(10_0, 7_0);
+APPKIT_EXTERN NSAttributedStringDocumentType  NSRTFDTextDocumentType NS_AVAILABLE(10_0, 7_0);
+APPKIT_EXTERN NSAttributedStringDocumentType  NSHTMLTextDocumentType  NS_AVAILABLE(10_0, 7_0);
+APPKIT_EXTERN NSAttributedStringDocumentType NSMacSimpleTextDocumentType;
+APPKIT_EXTERN NSAttributedStringDocumentType NSDocFormatTextDocumentType;
+APPKIT_EXTERN NSAttributedStringDocumentType NSWordMLTextDocumentType;
+APPKIT_EXTERN NSAttributedStringDocumentType NSWebArchiveTextDocumentType;
+APPKIT_EXTERN NSAttributedStringDocumentType NSOfficeOpenXMLTextDocumentType NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSAttributedStringDocumentType NSOpenDocumentTextDocumentType NS_AVAILABLE_MAC(10_5);
+
+typedef NSString * NSTextLayoutSectionKey NS_STRING_ENUM;
 
 // Keys for NSLayoutOrientationSectionsAttribute.
-APPKIT_EXTERN NSString *  NSTextLayoutSectionOrientation NS_AVAILABLE(10_7, 7_0); // NSNumber containing NSTextLayoutOrientation value. default: NSTextLayoutOrientationHorizontal
-APPKIT_EXTERN NSString *  NSTextLayoutSectionRange NS_AVAILABLE(10_7, 7_0); // NSValue containing NSRange representing a character range. default: a range covering the whole document
+APPKIT_EXTERN NSTextLayoutSectionKey  NSTextLayoutSectionOrientation NS_AVAILABLE(10_7, 7_0); // NSNumber containing NSTextLayoutOrientation value. default: NSTextLayoutOrientationHorizontal
+APPKIT_EXTERN NSTextLayoutSectionKey  NSTextLayoutSectionRange NS_AVAILABLE(10_7, 7_0); // NSValue containing NSRange representing a character range. default: a range covering the whole document
 
+typedef NSString * NSAttributedStringDocumentAttributeKey NS_EXTENSIBLE_STRING_ENUM;
 
 // Keys for options and document attributes dictionaries.  They are in and out document properties used by both read/write methods.
 
-APPKIT_EXTERN NSString *  NSDocumentTypeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"DocumentType", one of the document types declared above.  For reader methods, this key in options can specify the document type for interpreting the contents.  Upon return, the document attributes can contain this key for indicating the actual format used to read the contents.  For write methods, this key specifies the format for generating the data.
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSDocumentTypeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"DocumentType", one of the document types declared above.  For reader methods, this key in options can specify the document type for interpreting the contents.  Upon return, the document attributes can contain this key for indicating the actual format used to read the contents.  For write methods, this key specifies the format for generating the data.
 
-APPKIT_EXTERN NSString *NSConvertedDocumentAttribute;  // @"Converted", NSNumber containing integer; if missing, or 0, the file was originally in the format specified by document type; if negative, the file was originally in the format specified by document type, but the conversion to NSAttributedString may have been lossy; if 1 or more, it was converted to the specified type by a filter service
-APPKIT_EXTERN NSString *NSCocoaVersionDocumentAttribute;  // @"CocoaRTFVersion", NSNumber containing integer.  Stores the version of Cocoa the file was created with.  NSNumber containing float.  Absence of this value indicates file not labelled as being created by Cocoa or its predecessors.  Values less than 100 are pre-Mac OS X; 100 is Mac OS X 10.0 and 10.1; 102 is Mac OS X 10.2 and 10.3; values greater than 102 correspond to values of NSAppKitVersionNumber on 10.4 and later systems.
-APPKIT_EXTERN NSString *NSFileTypeDocumentAttribute     NS_AVAILABLE_MAC(10_6);  // NSString indicating which document type was used to interpret the document, specified as a UTI; for reading, this is available along with NSDocumentTypeDocumentAttribute, but for writing the two are mutually exclusive
-
-APPKIT_EXTERN NSString *NSTitleDocumentAttribute;  // NSString containing document title
-APPKIT_EXTERN NSString *NSCompanyDocumentAttribute;  // NSString containing company or organization name
-APPKIT_EXTERN NSString *NSCopyrightDocumentAttribute;  // NSString containing document copyright info
-APPKIT_EXTERN NSString *NSSubjectDocumentAttribute;  // NSString containing subject of document
-APPKIT_EXTERN NSString *NSAuthorDocumentAttribute;  // NSString containing author name (not necessarily same as "last editor," see below)
-APPKIT_EXTERN NSString *NSKeywordsDocumentAttribute;  // NSArray of NSString, containing keywords
-APPKIT_EXTERN NSString *NSCommentDocumentAttribute;  // NSString containing document comments
-APPKIT_EXTERN NSString *NSEditorDocumentAttribute;  // NSString containing name of person who last edited the document
-APPKIT_EXTERN NSString *NSCreationTimeDocumentAttribute;  // NSDate containing the creation date of the document; note that this is not the file system creation date of the file, but of the document, as stored in the document
-APPKIT_EXTERN NSString *NSModificationTimeDocumentAttribute;  // NSDate containing the modification date of the document contents
-APPKIT_EXTERN NSString *NSManagerDocumentAttribute      NS_AVAILABLE_MAC(10_5);  // NSString containing name of the author's manager
-APPKIT_EXTERN NSString *NSCategoryDocumentAttribute     NS_AVAILABLE_MAC(10_6);  // NSString containing the document category
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSConvertedDocumentAttribute;  // @"Converted", NSNumber containing integer; if missing, or 0, the file was originally in the format specified by document type; if negative, the file was originally in the format specified by document type, but the conversion to NSAttributedString may have been lossy; if 1 or more, it was converted to the specified type by a filter service
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSCocoaVersionDocumentAttribute;  // @"CocoaRTFVersion", NSNumber containing integer.  Stores the version of Cocoa the file was created with.  NSNumber containing float.  Absence of this value indicates file not labelled as being created by Cocoa or its predecessors.  Values less than 100 are pre-Mac OS X; 100 is Mac OS X 10.0 and 10.1; 102 is Mac OS X 10.2 and 10.3; values greater than 102 correspond to values of NSAppKitVersionNumber on 10.4 and later systems.
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSFileTypeDocumentAttribute NS_AVAILABLE_MAC(10_6);  // NSString indicating which document type was used to interpret the document, specified as a UTI; for reading, this is available along with NSDocumentTypeDocumentAttribute, but for writing the two are mutually exclusive
+
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSTitleDocumentAttribute;  // NSString containing document title
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSCompanyDocumentAttribute;  // NSString containing company or organization name
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSCopyrightDocumentAttribute;  // NSString containing document copyright info
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSSubjectDocumentAttribute;  // NSString containing subject of document
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSAuthorDocumentAttribute;  // NSString containing author name (not necessarily same as "last editor," see below)
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSKeywordsDocumentAttribute;  // NSArray of NSString, containing keywords
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSCommentDocumentAttribute;  // NSString containing document comments
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSEditorDocumentAttribute;  // NSString containing name of person who last edited the document
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSCreationTimeDocumentAttribute;  // NSDate containing the creation date of the document; note that this is not the file system creation date of the file, but of the document, as stored in the document
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSModificationTimeDocumentAttribute;  // NSDate containing the modification date of the document contents
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSManagerDocumentAttribute NS_AVAILABLE_MAC(10_5);  // NSString containing name of the author's manager
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSCategoryDocumentAttribute NS_AVAILABLE_MAC(10_6);  // NSString containing the document category
 
 // NSPlainTextDocumentType document attributes
-APPKIT_EXTERN NSString *  NSCharacterEncodingDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"CharacterEncoding", NSNumber containing integer specifying NSStringEncoding for the file; default for plain text is the default encoding.  This key in options can specify the string encoding for reading the data.  Upon return, the document attributes can contain the actual encoding used.  For writing methods, this value is used for generating the plain text data.
-APPKIT_EXTERN NSString *  NSDefaultAttributesDocumentAttribute NS_AVAILABLE(10_11, 7_0);  // @"DefaultAttributes", NSDictionary containing attributes to be applied to plain files.  Used by reader methods.  This key in options can specify the default attributes applied to the entire document contents.  The document attributes can contain this key indicating the actual attributes used.
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSCharacterEncodingDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"CharacterEncoding", NSNumber containing integer specifying NSStringEncoding for the file; default for plain text is the default encoding.  This key in options can specify the string encoding for reading the data.  Upon return, the document attributes can contain the actual encoding used.  For writing methods, this value is used for generating the plain text data.
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSDefaultAttributesDocumentAttribute NS_AVAILABLE(10_11, 7_0);  // @"DefaultAttributes", NSDictionary containing attributes to be applied to plain files.  Used by reader methods.  This key in options can specify the default attributes applied to the entire document contents.  The document attributes can contain this key indicating the actual attributes used.
 
 
 // NSRTFTextDocumentType and NSRTFDTextDocumentType document attributes
 // Document dimension
 // They are document attributes used by read/write methods.
-APPKIT_EXTERN NSString *  NSPaperSizeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"PaperSize", NSValue containing NSSize (in points)
-APPKIT_EXTERN NSString *NSLeftMarginDocumentAttribute;  // @"LeftMargin", NSNumber containing floating point value (in points)
-APPKIT_EXTERN NSString *NSRightMarginDocumentAttribute;  // @"RightMargin", NSNumber containing floating point value (in points)
-APPKIT_EXTERN NSString *NSTopMarginDocumentAttribute;  // @"TopMargin", NSNumber containing floating point value (in points)
-APPKIT_EXTERN NSString *NSBottomMarginDocumentAttribute;  // @"BottomMargin", NSNumber containing floating point value (in points)
-
-APPKIT_EXTERN NSString *  NSViewSizeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewSize", NSValue containing NSSize (in points)
-APPKIT_EXTERN NSString *  NSViewZoomDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewZoom", NSNumber containing floating point value (100 == 100% zoom)
-APPKIT_EXTERN NSString *  NSViewModeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewMode", NSNumber containing integer; 0 = normal; 1 = page layout
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSPaperSizeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"PaperSize", NSValue containing NSSize (in points)
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSLeftMarginDocumentAttribute;  // @"LeftMargin", NSNumber containing floating point value (in points)
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSRightMarginDocumentAttribute;  // @"RightMargin", NSNumber containing floating point value (in points)
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSTopMarginDocumentAttribute;  // @"TopMargin", NSNumber containing floating point value (in points)
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSBottomMarginDocumentAttribute;  // @"BottomMargin", NSNumber containing floating point value (in points)
+
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSViewSizeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewSize", NSValue containing NSSize (in points)
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSViewZoomDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewZoom", NSNumber containing floating point value (100 == 100% zoom)
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSViewModeDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ViewMode", NSNumber containing integer; 0 = normal; 1 = page layout
 
 // Document settings
 // They are document attributes used by read/write methods.
-APPKIT_EXTERN NSString *  NSReadOnlyDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ReadOnly", NSNumber containing integer; if missing, or 0 or negative, not readonly; 1 or more, readonly. Note that this has nothing to do with the file system protection on the file, but instead, on how the file should be displayed to the user
-APPKIT_EXTERN NSString *  NSBackgroundColorDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"BackgroundColor", NSColor, representing the document-wide page background color
-APPKIT_EXTERN NSString *  NSHyphenationFactorDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"HyphenationFactor", NSNumber containing floating point value (0=off, 1=full hyphenation)
-APPKIT_EXTERN NSString *  NSDefaultTabIntervalDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"DefaultTabInterval", NSNumber containing floating point value, representing the document-wide default tab stop interval, in points
-APPKIT_EXTERN NSString *  NSTextLayoutSectionsAttribute NS_AVAILABLE(10_7, 7_0);  // NSArray of dictionaries.  Each dictionary describing a layout orientation section.  The dictionary can have two attributes: NSTextLayoutSectionOrientation and NSTextLayoutSectionRange.  When there is a gap between sections, it's assumed to have NSTextLayoutOrientationHorizontal.
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSReadOnlyDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"ReadOnly", NSNumber containing integer; if missing, or 0 or negative, not readonly; 1 or more, readonly. Note that this has nothing to do with the file system protection on the file, but instead, on how the file should be displayed to the user
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSBackgroundColorDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"BackgroundColor", NSColor, representing the document-wide page background color
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSHyphenationFactorDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"HyphenationFactor", NSNumber containing floating point value (0=off, 1=full hyphenation)
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSDefaultTabIntervalDocumentAttribute NS_AVAILABLE(10_0, 7_0);  // @"DefaultTabInterval", NSNumber containing floating point value, representing the document-wide default tab stop interval, in points
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey  NSTextLayoutSectionsAttribute NS_AVAILABLE(10_7, 7_0);  // NSArray of dictionaries.  Each dictionary describing a layout orientation section.  The dictionary can have two attributes: NSTextLayoutSectionOrientation and NSTextLayoutSectionRange.  When there is a gap between sections, it's assumed to have NSTextLayoutOrientationHorizontal.
 
 // NSHTMLTextDocumentType document attributes
 // Additional document attributes added in 10.4, for HTML writing only.  These provide control over the form of generated HTML.  NSExcludedElementsDocumentAttribute allows control over the tags used.  The recognized values in the NSExcludedElementsDocumentAttribute array are (case-insensitive) HTML tags, plus DOCTYPE (representing a doctype declaration) and XML (representing an XML declaration).  By default, if this attribute is not present, the excluded elements will be those deprecated in HTML 4 (APPLET, BASEFONT, CENTER, DIR, FONT, ISINDEX, MENU, S, STRIKE, and U) plus XML.  If XML is on the list, HTML forms will be used; if XML is not on the list, XHTML forms will be used where there is a distinction.  Either NSCharacterEncodingDocumentAttribute or NSTextEncodingNameDocumentAttribute may be used to control the encoding used for generated HTML; character entities will be used for characters not representable in the specified encoding.  Finally, NSPrefixSpacesDocumentAttribute allows some control over formatting.
-APPKIT_EXTERN NSString *NSExcludedElementsDocumentAttribute;  // for HTML writing only; NSArray containing NSStrings, representing HTML elements not to be used in generated HTML
-APPKIT_EXTERN NSString *NSTextEncodingNameDocumentAttribute;  // for HTML writing only; NSString containing the name, IANA or otherwise, of a text encoding to be used; mutually exclusive with NSCharacterEncodingDocumentAttribute
-APPKIT_EXTERN NSString *NSPrefixSpacesDocumentAttribute;  // for HTML writing only; NSNumber containing integer, default 0, representing the number of spaces per level by which to indent certain nested HTML elements
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSExcludedElementsDocumentAttribute;  // for HTML writing only; NSArray containing NSStrings, representing HTML elements not to be used in generated HTML
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSTextEncodingNameDocumentAttribute;  // for HTML writing only; NSString containing the name, IANA or otherwise, of a text encoding to be used; mutually exclusive with NSCharacterEncodingDocumentAttribute
+APPKIT_EXTERN NSAttributedStringDocumentAttributeKey NSPrefixSpacesDocumentAttribute;  // for HTML writing only; NSNumber containing integer, default 0, representing the number of spaces per level by which to indent certain nested HTML elements
 
 // The following are keys for various options that can be specified in the options dictionaries for the text import APIs below.  Except for NSTextSizeMultiplierDocumentOption and NSFileTypeDocumentOption, the values have been recognized for some time, but the actual identifier shown below was added in 10.4. If you want your app to run on earlier systems, you need to continue using the actual string value that these identifiers represent. The actual string value is specified in the comments below.
-APPKIT_EXTERN NSString *NSDocumentTypeDocumentOption           ;  // @"DocumentType", NSString indicating a document type to be forced when loading the document, specified as one of the NSDocumentTypeDocumentAttribute constants listed above
-APPKIT_EXTERN NSString *NSDefaultAttributesDocumentOption      ;  // @"DefaultAttributes", for plain text only; NSDictionary containing attributes to be applied to plain files
-APPKIT_EXTERN NSString *NSCharacterEncodingDocumentOption      ;  // @"CharacterEncoding", for plain text and HTML; NSNumber containing integer specifying NSStringEncoding to be used to interpret the file
-APPKIT_EXTERN NSString *NSTextEncodingNameDocumentOption       ;  // @"TextEncodingName", for HTML only; NSString containing a name, IANA or otherwise, specifying an encoding to be used to interpret the file; mutually exclusive with NSCharacterEncodingDocumentOption
-APPKIT_EXTERN NSString *NSBaseURLDocumentOption                ;  // @"BaseURL", for HTML only; NSURL containing a URL to be treated as the base URL for the document
-APPKIT_EXTERN NSString *NSTimeoutDocumentOption                ;  // @"Timeout", for HTML only; NSNumber containing floating point value; time in seconds to wait for a document to finish loading; if not present or not positive, a default timeout will be used
-APPKIT_EXTERN NSString *NSWebPreferencesDocumentOption         ;  // @"WebPreferences", for HTML only; WebPreferences; specifies a WebPreferences object describing a set of preferences; if not present, a default set of preferences will be used
-APPKIT_EXTERN NSString *NSWebResourceLoadDelegateDocumentOption;  // @"WebResourceLoadDelegate", for HTML only; NSObject; specifies an object to serve as the WebResourceLoadDelegate; if not present, a default delegate will be used that will permit the loading of subsidiary resources but will not respond to authentication challenges
-APPKIT_EXTERN NSString *NSTextSizeMultiplierDocumentOption     ;  // for HTML only; NSNumber containing floating point value, default 1.0; specifies a scale factor for font sizes, corresponding to WebView's textSizeMultiplier
-APPKIT_EXTERN NSString *NSFileTypeDocumentOption                NS_AVAILABLE_MAC(10_6);  // NSString indicating a document type to be forced when loading the document, specified as a UTI string; mutually exclusive with NSDocumentTypeDocumentOption
+
+typedef NSString * NSAttributedStringDocumentReadingOptionKey NS_EXTENSIBLE_STRING_ENUM;
+
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSDocumentTypeDocumentOption;  // @"DocumentType", NSString indicating a document type to be forced when loading the document, specified as one of the NSDocumentTypeDocumentAttribute constants listed above
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSDefaultAttributesDocumentOption;  // @"DefaultAttributes", for plain text only; NSDictionary containing attributes to be applied to plain files
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSCharacterEncodingDocumentOption;  // @"CharacterEncoding", for plain text and HTML; NSNumber containing integer specifying NSStringEncoding to be used to interpret the file
+
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSTextEncodingNameDocumentOption;  // @"TextEncodingName", for HTML only; NSString containing a name, IANA or otherwise, specifying an encoding to be used to interpret the file; mutually exclusive with NSCharacterEncodingDocumentOption
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSBaseURLDocumentOption;  // @"BaseURL", for HTML only; NSURL containing a URL to be treated as the base URL for the document
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSTimeoutDocumentOption;  // @"Timeout", for HTML only; NSNumber containing floating point value; time in seconds to wait for a document to finish loading; if not present or not positive, a default timeout will be used
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSWebPreferencesDocumentOption;  // @"WebPreferences", for HTML only; WebPreferences; specifies a WebPreferences object describing a set of preferences; if not present, a default set of preferences will be used
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSWebResourceLoadDelegateDocumentOption;  // @"WebResourceLoadDelegate", for HTML only; NSObject; specifies an object to serve as the WebResourceLoadDelegate; if not present, a default delegate will be used that will permit the loading of subsidiary resources but will not respond to authentication challenges
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSTextSizeMultiplierDocumentOption;  // for HTML only; NSNumber containing floating point value, default 1.0; specifies a scale factor for font sizes, corresponding to WebView's textSizeMultiplier
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey NSFileTypeDocumentOption NS_AVAILABLE_MAC(10_6);  // NSString indicating a document type to be forced when loading the document, specified as a UTI string; mutually exclusive with NSDocumentTypeDocumentOption
 
 // In Mac OS X 10.4 and later, WebKit is always used for HTML documents, and all of the above options are recognized.  In Mac OS X 10.3, there is an additional options key, @"UseWebKit" (NSNumber containing integer; if present and positive, specifies that WebKit-based HTML importing is to be used).  In Mac OS X 10.3, the Timeout, WebPreferences, and WebResourceLoadDelegate options are recognized only when WebKit-based HTML importing is used.
 
 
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
 
-- (nullable instancetype)initWithRTF:(NSData *)data documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict;
-- (nullable instancetype)initWithRTFD:(NSData *)data documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict;
-- (nullable instancetype)initWithHTML:(NSData *)data documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict;
-- (nullable instancetype)initWithHTML:(NSData *)data baseURL:(NSURL *)base documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict;
-- (nullable instancetype)initWithDocFormat:(NSData *)data documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict;
-- (nullable instancetype)initWithHTML:(NSData *)data options:(NSDictionary *)options documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict;
-- (nullable instancetype)initWithRTFDFileWrapper:(NSFileWrapper *)wrapper documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict;
-- (nullable NSData *)RTFFromRange:(NSRange)range documentAttributes:(NSDictionary<NSString *, id> *)dict;
-- (nullable NSData *)RTFDFromRange:(NSRange)range documentAttributes:(NSDictionary<NSString *, id> *)dict;
-- (nullable NSFileWrapper *)RTFDFileWrapperFromRange:(NSRange)range documentAttributes:(NSDictionary<NSString *, id> *)dict;
-- (nullable NSData *)docFormatFromRange:(NSRange)range documentAttributes:(NSDictionary<NSString *, id> *)dict;
+- (nullable instancetype)initWithRTF:(NSData *)data documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict;
+- (nullable instancetype)initWithRTFD:(NSData *)data documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict;
+- (nullable instancetype)initWithHTML:(NSData *)data documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict;
+- (nullable instancetype)initWithHTML:(NSData *)data baseURL:(NSURL *)base documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict;
+- (nullable instancetype)initWithDocFormat:(NSData *)data documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict;
+- (nullable instancetype)initWithHTML:(NSData *)data options:(NSDictionary<NSAttributedStringDocumentReadingOptionKey, id> *)options documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict;
+- (nullable instancetype)initWithRTFDFileWrapper:(NSFileWrapper *)wrapper documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict;
+- (nullable NSData *)RTFFromRange:(NSRange)range documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> *)dict;
+- (nullable NSData *)RTFDFromRange:(NSRange)range documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> *)dict;
+- (nullable NSFileWrapper *)RTFDFileWrapperFromRange:(NSRange)range documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> *)dict;
+- (nullable NSData *)docFormatFromRange:(NSRange)range documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> *)dict;
 @end
 
 @interface NSMutableAttributedString (NSMutableAttributedStringDocumentFormats)
 // Methods replacing the receiver contents with an external document data.  options specify document attributes for interpreting the document contents.  NSDocumentTypeDocumentAttribute, NSCharacterEncodingDocumentAttribute, and NSDefaultAttributesDocumentAttribute are supported options key.  When they are not specified, these methods will examine the data and do their best to detect the appropriate attributes.  If dict is non-NULL, it will return a dictionary with various document-wide attributes accessible via NS...DocumentAttribute keys.
-- (BOOL)readFromURL:(NSURL *)url options:(NSDictionary<NSString *, id> *)opts documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict error:(NSError **)error  NS_AVAILABLE(10_11, 9_0);
-- (BOOL)readFromData:(NSData *)data options:(NSDictionary<NSString *, id> *)opts documentAttributes:(NSDictionary<NSString *, id> * __nullable * __nullable)dict error:(NSError **)error NS_AVAILABLE(10_0, 7_0);
+- (BOOL)readFromURL:(NSURL *)url options:(NSDictionary<NSAttributedStringDocumentReadingOptionKey, id> *)opts documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict error:(NSError **)error  API_AVAILABLE(macosx(10.5), ios(9.0), watchos(2.0), tvos(9.0));
+- (BOOL)readFromData:(NSData *)data options:(NSDictionary<NSAttributedStringDocumentReadingOptionKey, id> *)opts documentAttributes:(NSDictionary<NSAttributedStringDocumentAttributeKey, id> * __nullable * __nullable)dict error:(NSError **)error NS_AVAILABLE(10_0, 7_0);
 @end
 
 
 /************************ Misc methods ************************/
 @interface NSAttributedString (NSAttributedStringKitAdditions)
 // Attributes which should be copied/pasted with "copy font".
-- (NSDictionary<NSString *, id> *)fontAttributesInRange:(NSRange)range;
+- (NSDictionary<NSAttributedStringKey, id> *)fontAttributesInRange:(NSRange)range;
 
 // Attributes which should be copied/pasted with "copy ruler".
-- (NSDictionary<NSString *, id> *)rulerAttributesInRange:(NSRange)range;
+- (NSDictionary<NSAttributedStringKey, id> *)rulerAttributesInRange:(NSRange)range;
 
 // Returns YES if the receiver contains a property configured (NSAttachmentAttributeName with NSAttachmentCharacter) in range
 - (BOOL)containsAttachmentsInRange:(NSRange)range NS_AVAILABLE(10_11, 9_0);
@@ -248,8 +258,8 @@
 
 @interface NSAttributedString (NSAttributedStringPasteboardAdditions)  <NSPasteboardReading, NSPasteboardWriting>
 // Methods to determine what types can be loaded as NSAttributedStrings.
-+ (NSArray<NSString *> *)textTypes NS_AVAILABLE_MAC(10_5);
-+ (NSArray<NSString *> *)textUnfilteredTypes NS_AVAILABLE_MAC(10_5);
+@property(class, readonly, copy) NSArray<NSString *> *textTypes NS_AVAILABLE_MAC(10_5);
+@property(class, readonly, copy) NSArray<NSString *> *textUnfilteredTypes NS_AVAILABLE_MAC(10_5);
 @end
 
 @interface NSMutableAttributedString (NSMutableAttributedStringKitAdditions)
@@ -262,8 +272,8 @@
 @end
 
 /************************ Deprecated ************************/
-APPKIT_EXTERN NSString *NSCharacterShapeAttributeName NS_DEPRECATED_MAC(10_0, 10_11, "This attribute is bound to a specific implementation of ATS feature and not generically supported by wide range of fonts. The majority of characters accessed through this API are now encoded in the Unicode standard. Use the CTFont feature API for fine control over character shape choices.");
-APPKIT_EXTERN NSString *NSUsesScreenFontsDocumentAttribute NS_DEPRECATED_MAC(10_8, 10_11);
+APPKIT_EXTERN NSAttributedStringKey NSCharacterShapeAttributeName NS_DEPRECATED_MAC(10_0, 10_11, "This attribute is bound to a specific implementation of ATS feature and not generically supported by wide range of fonts. The majority of characters accessed through this API are now encoded in the Unicode standard. Use the CTFont feature API for fine control over character shape choices.");
+APPKIT_EXTERN NSAttributedStringKey NSUsesScreenFontsDocumentAttribute NS_DEPRECATED_MAC(10_8, 10_11);
 
 
 enum {
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSBezierPath.h
         Application Kit
-        Copyright (c) 1997-2016, Apple Inc.
+        Copyright (c) 1997-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -83,19 +83,13 @@
 
 // Default path rendering parameters.
 
-+ (void)setDefaultMiterLimit:(CGFloat)limit;
-+ (CGFloat)defaultMiterLimit;
-+ (void)setDefaultFlatness:(CGFloat)flatness;
-+ (CGFloat)defaultFlatness;
-
-+ (void)setDefaultWindingRule:(NSWindingRule)windingRule;
-+ (NSWindingRule)defaultWindingRule;
-+ (void)setDefaultLineCapStyle:(NSLineCapStyle)lineCapStyle;
-+ (NSLineCapStyle)defaultLineCapStyle;
-+ (void)setDefaultLineJoinStyle:(NSLineJoinStyle)lineJoinStyle;
-+ (NSLineJoinStyle)defaultLineJoinStyle;
-+ (void)setDefaultLineWidth:(CGFloat)lineWidth;
-+ (CGFloat)defaultLineWidth;
+@property (class) CGFloat defaultMiterLimit;
+@property (class) CGFloat defaultFlatness;
+
+@property (class) NSWindingRule defaultWindingRule;
+@property (class) NSLineCapStyle defaultLineCapStyle;
+@property (class) NSLineJoinStyle defaultLineJoinStyle;
+@property (class) CGFloat defaultLineWidth;
 
 // Path construction.
 
@@ -181,10 +175,10 @@
 - (void)appendBezierPathWithArcFromPoint:(NSPoint)point1
 				 toPoint:(NSPoint)point2
 				  radius:(CGFloat)radius;
-- (void)appendBezierPathWithGlyph:(NSGlyph)glyph inFont:(NSFont *)font;
-- (void)appendBezierPathWithGlyphs:(NSGlyph *)glyphs count:(NSInteger)count
-			    inFont:(NSFont *)font;
-- (void)appendBezierPathWithPackedGlyphs:(const char *)packedGlyphs;
+
+- (void)appendBezierPathWithCGGlyph:(CGGlyph)glyph inFont:(NSFont *)font NS_AVAILABLE_MAC(10_13);
+- (void)appendBezierPathWithCGGlyphs:(const CGGlyph *)glyphs count:(NSInteger)count inFont:(NSFont *)font NS_AVAILABLE_MAC(10_13);
+
 // Appends paths for a rounded rectangle.
 - (void)appendBezierPathWithRoundedRect:(NSRect)rect xRadius:(CGFloat)xRadius yRadius:(CGFloat)yRadius NS_AVAILABLE_MAC(10_5);
 
@@ -195,6 +189,11 @@
 @interface NSBezierPath (NSBezierPathDeprecated)
 - (BOOL)cachesBezierPath NS_DEPRECATED_MAC(10_0, 10_0);
 - (void)setCachesBezierPath:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_0);
+
+// The following NSGlyph-related methods are deprecated. Use corresponding CGGlyph-based methods instead
+- (void)appendBezierPathWithGlyph:(NSGlyph)glyph inFont:(NSFont *)font; // Deprecated. Use -appendBezierPathWithCGGlyph:inFont: instead
+- (void)appendBezierPathWithGlyphs:(NSGlyph *)glyphs count:(NSInteger)count inFont:(NSFont *)font; // Deprecated. Use -appendBezierPathWithCGGlyphs:count:inFont: instead
+- (void)appendBezierPathWithPackedGlyphs:(const char *)packedGlyphs; // Deprecated. Use -appendBezierPathWithCGGlyphs:count:inFont: instead
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBitmapImageRep.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBitmapImageRep.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBitmapImageRep.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBitmapImageRep.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSBitmapImageRep.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -56,20 +56,22 @@
     NSBitmapFormatThirtyTwoBitBigEndian NS_ENUM_AVAILABLE_MAC(10_10) = (1 << 11)
 };
 
-APPKIT_EXTERN NSString *NSImageCompressionMethod;	// TIFF input/output (NSTIFFCompression in NSNumber)
-APPKIT_EXTERN NSString *NSImageCompressionFactor;	// TIFF/JPEG input/output (float in NSNumber)
-APPKIT_EXTERN NSString *NSImageDitherTransparency;	// GIF output (BOOL in NSNumber)
-APPKIT_EXTERN NSString *NSImageRGBColorTable;		// GIF input/output (packed RGB in NSData)
-APPKIT_EXTERN NSString *NSImageInterlaced;		// PNG output (BOOL in NSNumber)
-APPKIT_EXTERN NSString *NSImageColorSyncProfileData;	// TIFF,GIF input/output (NSData)
-APPKIT_EXTERN NSString *NSImageFrameCount;	// GIF input (int in NSNumber) (read-only)
-APPKIT_EXTERN NSString *NSImageCurrentFrame;	// GIF input (int in NSNumber)
-APPKIT_EXTERN NSString *NSImageCurrentFrameDuration;	// GIF input (float in NSNumber) (read-only)
-APPKIT_EXTERN NSString *NSImageLoopCount            ;	// GIF input (int in NSNumber) (read-only)
-APPKIT_EXTERN NSString *NSImageGamma                ;	// PNG input/output (float in NSNumber)
-APPKIT_EXTERN NSString *NSImageProgressive          ;	// JPEG input/output (BOOL in NSNumber)
-APPKIT_EXTERN NSString *NSImageEXIFData             ;	// JPEG input/output (NSDictionary)
-APPKIT_EXTERN NSString *NSImageFallbackBackgroundColor  NS_AVAILABLE_MAC(10_5); // JPEG output (NSColor)
+typedef NSString * NSBitmapImageRepPropertyKey NS_EXTENSIBLE_STRING_ENUM;
+
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageCompressionMethod;       // TIFF input/output (NSTIFFCompression in NSNumber)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageCompressionFactor;	// TIFF/JPEG input/output (float in NSNumber)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageDitherTransparency;	// GIF output (BOOL in NSNumber)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageRGBColorTable;		// GIF input/output (packed RGB in NSData)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageInterlaced;                     // PNG output (BOOL in NSNumber)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageColorSyncProfileData; // TIFF,GIF input/output (NSData)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageFrameCount;                     // GIF input (int in NSNumber) (read-only)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageCurrentFrame;                 // GIF input (int in NSNumber)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageCurrentFrameDuration; // GIF input (float in NSNumber) (read-only)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageLoopCount;                       // GIF input (int in NSNumber) (read-only)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageGamma;                               // PNG input/output (float in NSNumber)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageProgressive;                   // JPEG input/output (BOOL in NSNumber)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageEXIFData;                         // JPEG input/output (NSDictionary)
+APPKIT_EXTERN NSBitmapImageRepPropertyKey NSImageFallbackBackgroundColor NS_AVAILABLE_MAC(10_5); // JPEG output (NSColor)
 
 @interface NSBitmapImageRep : NSImageRep <NSSecureCoding> {
     /*All instance variables are private*/
@@ -96,8 +98,8 @@
 
 - (nullable instancetype)initWithFocusedViewRect:(NSRect)rect;
 
-- (nullable instancetype)initWithBitmapDataPlanes:(unsigned char *__nullable *__nullable)planes pixelsWide:(NSInteger)width pixelsHigh:(NSInteger)height bitsPerSample:(NSInteger)bps samplesPerPixel:(NSInteger)spp hasAlpha:(BOOL)alpha isPlanar:(BOOL)isPlanar colorSpaceName:(NSString *)colorSpaceName bytesPerRow:(NSInteger)rBytes bitsPerPixel:(NSInteger)pBits;
-- (nullable instancetype)initWithBitmapDataPlanes:(unsigned char *__nullable *__nullable)planes pixelsWide:(NSInteger)width pixelsHigh:(NSInteger)height bitsPerSample:(NSInteger)bps samplesPerPixel:(NSInteger)spp hasAlpha:(BOOL)alpha isPlanar:(BOOL)isPlanar colorSpaceName:(NSString *)colorSpaceName  bitmapFormat:(NSBitmapFormat)bitmapFormat bytesPerRow:(NSInteger)rBytes bitsPerPixel:(NSInteger)pBits;
+- (nullable instancetype)initWithBitmapDataPlanes:(unsigned char *__nullable *__nullable)planes pixelsWide:(NSInteger)width pixelsHigh:(NSInteger)height bitsPerSample:(NSInteger)bps samplesPerPixel:(NSInteger)spp hasAlpha:(BOOL)alpha isPlanar:(BOOL)isPlanar colorSpaceName:(NSColorSpaceName)colorSpaceName bytesPerRow:(NSInteger)rBytes bitsPerPixel:(NSInteger)pBits;
+- (nullable instancetype)initWithBitmapDataPlanes:(unsigned char *__nullable *__nullable)planes pixelsWide:(NSInteger)width pixelsHigh:(NSInteger)height bitsPerSample:(NSInteger)bps samplesPerPixel:(NSInteger)spp hasAlpha:(BOOL)alpha isPlanar:(BOOL)isPlanar colorSpaceName:(NSColorSpaceName)colorSpaceName  bitmapFormat:(NSBitmapFormat)bitmapFormat bytesPerRow:(NSInteger)rBytes bitsPerPixel:(NSInteger)pBits;
 - (instancetype)initWithCGImage:(CGImageRef)cgImage NS_AVAILABLE_MAC(10_5);
 - (instancetype)initWithCIImage:(CIImage *)ciImage NS_AVAILABLE_MAC(10_5);
 
@@ -142,8 +144,8 @@
 - (void)setColor:(NSColor*)color atX:(NSInteger)x y:(NSInteger)y;
 - (nullable NSColor *)colorAtX:(NSInteger)x y:(NSInteger)y;
 
-- (void)getPixel:(NSUInteger[])p atX:(NSInteger)x y:(NSInteger)y;
-- (void)setPixel:(NSUInteger[])p atX:(NSInteger)x y:(NSInteger)y;
+- (void)getPixel:(NSUInteger[__nonnull])p atX:(NSInteger)x y:(NSInteger)y;
+- (void)setPixel:(NSUInteger[__nonnull])p atX:(NSInteger)x y:(NSInteger)y;
 
 @property (nullable, readonly) CGImageRef CGImage NS_AVAILABLE_MAC(10_5);
 
@@ -158,30 +160,30 @@
 
 @interface NSBitmapImageRep (NSBitmapImageFileTypeExtensions)
 
-+ (nullable NSData *)representationOfImageRepsInArray:(NSArray<NSImageRep *> *)imageReps usingType:(NSBitmapImageFileType)storageType properties:(NSDictionary<NSString *, id> *)properties;
++ (nullable NSData *)representationOfImageRepsInArray:(NSArray<NSImageRep *> *)imageReps usingType:(NSBitmapImageFileType)storageType properties:(NSDictionary<NSBitmapImageRepPropertyKey, id> *)properties;
 
-- (nullable NSData *)representationUsingType:(NSBitmapImageFileType)storageType properties:(NSDictionary<NSString *, id> *)properties;
+- (nullable NSData *)representationUsingType:(NSBitmapImageFileType)storageType properties:(NSDictionary<NSBitmapImageRepPropertyKey, id> *)properties;
 
-- (void)setProperty:(NSString *)property withValue:(nullable id)value;
-- (nullable id)valueForProperty:(NSString *)property;
+- (void)setProperty:(NSBitmapImageRepPropertyKey)property withValue:(nullable id)value;
+- (nullable id)valueForProperty:(NSBitmapImageRepPropertyKey)property;
 
 @end
 
 
-static const NSBitmapImageFileType NSTIFFFileType /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapImageFileTypeTIFF", macosx(10.0, 10.12))*/ = NSBitmapImageFileTypeTIFF;
-static const NSBitmapImageFileType NSBMPFileType /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapImageFileTypeBMP", macosx(10.0, 10.12))*/ = NSBitmapImageFileTypeBMP;
-static const NSBitmapImageFileType NSGIFFileType /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapImageFileTypeGIF", macosx(10.0, 10.12))*/ = NSBitmapImageFileTypeGIF;
-static const NSBitmapImageFileType NSJPEGFileType /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapImageFileTypeJPEG", macosx(10.0, 10.12))*/ = NSBitmapImageFileTypeJPEG;
-static const NSBitmapImageFileType NSPNGFileType /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapImageFileTypePNG", macosx(10.0, 10.12))*/ = NSBitmapImageFileTypePNG;
-static const NSBitmapImageFileType NSJPEG2000FileType /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapImageFileTypeJPEG2000", macosx(10.0, 10.12))*/ = NSBitmapImageFileTypeJPEG2000;
-
-static const NSBitmapFormat NSAlphaFirstBitmapFormat /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapFormatAlphaFirst", macosx(10.5, 10.12))*/ = NSBitmapFormatAlphaFirst;
-static const NSBitmapFormat NSAlphaNonpremultipliedBitmapFormat /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapFormatAlphaNonpremultiplied", macosx(10.0, 10.12))*/ = NSBitmapFormatAlphaNonpremultiplied;
-static const NSBitmapFormat NSFloatingPointSamplesBitmapFormat /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapFormatFloatingPointSamples", macosx(10.0, 10.12))*/ = NSBitmapFormatFloatingPointSamples;
-static const NSBitmapFormat NS16BitLittleEndianBitmapFormat /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapFormatSixteenBitLittleEndian", macosx(10.5, 10.12))*/ = NSBitmapFormatSixteenBitLittleEndian;
-static const NSBitmapFormat NS32BitLittleEndianBitmapFormat /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapFormatThirtyTwoBitLittleEndian", macosx(10.0, 10.12))*/ = NSBitmapFormatThirtyTwoBitLittleEndian;
-static const NSBitmapFormat NS16BitBigEndianBitmapFormat /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapFormatSixteenBitBigEndian", macosx(10.0, 10.12))*/ = NSBitmapFormatSixteenBitBigEndian;
-static const NSBitmapFormat NS32BitBigEndianBitmapFormat /*API_DEPRECATED_WITH_REPLACEMENT("NSBitmapFormatThirtyTwoBitBigEndian", macosx(10.0, 10.12))*/ = NSBitmapFormatThirtyTwoBitBigEndian;
+static const NSBitmapImageFileType NSTIFFFileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeTIFF", 10.0, 10.12)*/ = NSBitmapImageFileTypeTIFF;
+static const NSBitmapImageFileType NSBMPFileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeBMP", 10.0, 10.12)*/ = NSBitmapImageFileTypeBMP;
+static const NSBitmapImageFileType NSGIFFileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeGIF", 10.0, 10.12)*/ = NSBitmapImageFileTypeGIF;
+static const NSBitmapImageFileType NSJPEGFileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeJPEG", 10.0, 10.12)*/ = NSBitmapImageFileTypeJPEG;
+static const NSBitmapImageFileType NSPNGFileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypePNG", 10.0, 10.12)*/ = NSBitmapImageFileTypePNG;
+static const NSBitmapImageFileType NSJPEG2000FileType /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapImageFileTypeJPEG2000", 10.0, 10.12)*/ = NSBitmapImageFileTypeJPEG2000;
+
+static const NSBitmapFormat NSAlphaFirstBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatAlphaFirst", 10.5, 10.12)*/ = NSBitmapFormatAlphaFirst;
+static const NSBitmapFormat NSAlphaNonpremultipliedBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatAlphaNonpremultiplied", 10.0, 10.12)*/ = NSBitmapFormatAlphaNonpremultiplied;
+static const NSBitmapFormat NSFloatingPointSamplesBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatFloatingPointSamples", 10.0, 10.12)*/ = NSBitmapFormatFloatingPointSamples;
+static const NSBitmapFormat NS16BitLittleEndianBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatSixteenBitLittleEndian", 10.5, 10.12)*/ = NSBitmapFormatSixteenBitLittleEndian;
+static const NSBitmapFormat NS32BitLittleEndianBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatThirtyTwoBitLittleEndian", 10.0, 10.12)*/ = NSBitmapFormatThirtyTwoBitLittleEndian;
+static const NSBitmapFormat NS16BitBigEndianBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatSixteenBitBigEndian", 10.0, 10.12)*/ = NSBitmapFormatSixteenBitBigEndian;
+static const NSBitmapFormat NS32BitBigEndianBitmapFormat /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBitmapFormatThirtyTwoBitBigEndian", 10.0, 10.12)*/ = NSBitmapFormatThirtyTwoBitBigEndian;
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBox.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSBox.h
     Application Kit
-    Copyright (c) 1994-2016, Apple Inc.
+    Copyright (c) 1994-2017, Apple Inc.
     All rights reserved.
 */
 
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
@@ -1,7 +1,7 @@
 /*
     NSBrowser.h
     Application Kit
-    Copyright (c) 1994-2016, Apple Inc.
+    Copyright (c) 1994-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -9,12 +9,15 @@
 #import <AppKit/NSControl.h>
 #import <AppKit/NSDragging.h>
 #import <AppKit/NSViewController.h>
+#import <AppKit/NSApplication.h>
 
-#define NSAppKitVersionNumberWithContinuousScrollingBrowser 680.0
-#define NSAppKitVersionNumberWithColumnResizingBrowser      685.0
+static const NSAppKitVersion NSAppKitVersionNumberWithContinuousScrollingBrowser = 680.0;
+static const NSAppKitVersion NSAppKitVersionNumberWithColumnResizingBrowser = 685.0;
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * NSBrowserColumnsAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+
 @class NSMatrix, NSScroller, NSIndexSet;
 @protocol NSBrowserDelegate;
 
@@ -106,27 +109,27 @@
 @interface NSBrowser : NSControl
 {
     /* All instance variables are private */
-    id                  _nsreserved2;
-    SEL                 _nsreserved3;
-    id                  _delegate;
-    SEL                 _doubleAction;
-    Class               _matrixClass;
-    id                  _cellPrototype;
-    NSSize		_columnSize;
-    short		_numberOfVisibleColumns;
-    short		_minColumnWidth;
-    short		_firstVisibleColumn;
-    short		_maxVisibleColumns;
-    NSMutableArray	*_titles;
-    NSString		*_pathSeparator;
-    NSMutableArray	*_columns;
-    id                  _brAuxiliaryStorage;
-    NSString		*_firstColumnTitle;
-    NSScroller		*_scroller;
-    _Brflags            _brflags;
+    id                           _nsreserved2;
+    SEL                          _nsreserved3;
+    __weak id                    _delegate;
+    SEL                          _doubleAction;
+    Class                        _matrixClass;
+    id                           _cellPrototype;
+    NSSize		         _columnSize;
+    short		         _numberOfVisibleColumns;
+    short		         _minColumnWidth;
+    short		         _firstVisibleColumn;
+    short		         _maxVisibleColumns;
+    NSMutableArray	        *_titles;
+    NSString		        *_pathSeparator;
+    NSMutableArray	        *_columns;
+    id                           _brAuxiliaryStorage;
+    NSString		        *_firstColumnTitle;
+    NSScroller		        *_scroller;
+    _Brflags                    _brflags;
 }
 
-+ (Class)cellClass;
+@property (class, readonly) Class cellClass;
 
 - (void)loadColumnZero;
 @property (getter=isLoaded, readonly) BOOL loaded;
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
@@ -297,11 +300,11 @@
 
 /* Sets the name used to automatically save the receivers column configuration.  This setting is persistent.  If name is different from the current name, this method also reads in the saved column configuration for the new name and applies the values to the browser.  Column configuration is defined as an array of column content widths.  One width is saved for each level the user has reached.  That is, browser saves column width based on depth, not based on unique paths.  To do more complex column persistence, you should register for NSBrowserColumnConfigurationDidChangeNotifications and handle persistence yourself. 
  */
-@property (copy) NSString *columnsAutosaveName;
+@property (copy) NSBrowserColumnsAutosaveName columnsAutosaveName;
 
 /* Removes the column data stored under name from the applications user defaults. 
  */
-+ (void)removeSavedColumnsWithAutosaveName:(NSString *)name;
++ (void)removeSavedColumnsWithAutosaveName:(NSBrowserColumnsAutosaveName)name;
 
 
 #pragma mark -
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowserCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowserCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowserCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBrowserCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSBrowserCell.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -17,8 +17,8 @@
 - (instancetype)initImageCell:(nullable NSImage *)image NS_DESIGNATED_INITIALIZER;
 - (instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
-+ (nullable NSImage *)branchImage;
-+ (nullable NSImage *)highlightedBranchImage;
+@property (class, readonly, nullable, strong) NSImage *branchImage;
+@property (class, readonly, nullable, strong) NSImage *highlightedBranchImage;
 
 - (nullable NSColor *)highlightColorInView:(NSView *)controlView;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSButton.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -24,7 +24,7 @@
 @property BOOL imageHugsTitle API_AVAILABLE(macosx(10.12));
 
 - (void)setButtonType:(NSButtonType)type;
-@property NSInteger state;
+@property NSControlStateValue state;
 @property (getter=isBordered) BOOL bordered;
 @property (getter=isTransparent) BOOL transparent;
 - (void)setPeriodicDelay:(float)delay interval:(float)interval;
@@ -79,7 +79,7 @@
  @param action The action message sent by the control.
  @return An initialized button object.
  */
-+ (instancetype)checkboxWithTitle:(NSString *)title target:(nullable id)target action:(nullable SEL)action NS_SWIFT_NAME(init(checkboxWithTitle:target:action:)) NS_AVAILABLE_MAC(10_12);
++ (instancetype)checkboxWithTitle:(NSString *)title target:(nullable id)target action:(nullable SEL)action NS_AVAILABLE_MAC(10_12);
 
 /*!
  Creates a standard radio button with the provided title.
@@ -88,7 +88,7 @@
  @param action The action message sent by the control.
  @return An initialized button object.
  */
-+ (instancetype)radioButtonWithTitle:(NSString *)title target:(nullable id)target action:(nullable SEL)action NS_SWIFT_NAME(init(radioButtonWithTitle:target:action:)) NS_AVAILABLE_MAC(10_12);
++ (instancetype)radioButtonWithTitle:(NSString *)title target:(nullable id)target action:(nullable SEL)action NS_AVAILABLE_MAC(10_12);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSButtonCell.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -239,8 +239,8 @@
 static const NSBezelStyle NSInlineBezelStyle = NSBezelStyleInline;
 
 static const NSBezelStyle NSSmallIconButtonBezelStyle NS_ENUM_DEPRECATED_MAC(10_0, 10_0, "This bezel style is obsolete and should not be used.") = (NSBezelStyle)2;
-static const NSBezelStyle NSThickSquareBezelStyle API_DEPRECATED_WITH_REPLACEMENT("NSBezelStyleRegularSquare", macosx(10.0, 10.12)) = (NSBezelStyle)3;
-static const NSBezelStyle NSThickerSquareBezelStyle API_DEPRECATED_WITH_REPLACEMENT("NSBezelStyleRegularSquare", macosx(10.0, 10.12)) = (NSBezelStyle)4;
+static const NSBezelStyle NSThickSquareBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRegularSquare", 10.0, 10.12) = (NSBezelStyle)3;
+static const NSBezelStyle NSThickerSquareBezelStyle NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSBezelStyleRegularSquare", 10.0, 10.12) = (NSBezelStyle)4;
 
 @interface NSButtonCell(NSDeprecated)
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCIImageRep.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCIImageRep.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCIImageRep.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCIImageRep.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,13 +1,13 @@
 /*
         NSCIImageRep.h
         Application Kit
-        Copyright (c) 2003-2016, Apple Inc.
+        Copyright (c) 2003-2017, Apple Inc.
         All rights reserved.
 */
 
 #import <AppKit/NSImageRep.h>
 #import <AppKit/NSGraphics.h>
-#import <QuartzCore/CIImage.h>
+#import <CoreImage/CIImage.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCachedImageRep.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCachedImageRep.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCachedImageRep.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCachedImageRep.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSCachedImageRep.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCandidateListTouchBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCandidateListTouchBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCandidateListTouchBarItem.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCandidateListTouchBarItem.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSCandidateListTouchBarItem.h
     Application Kit
-    Copyright (c) 2016, Apple Inc.
+    Copyright (c) 2016-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -14,7 +14,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-/* NSCandidateListTouchBarItem is a touch bar item that shows the word completion candidates for assisting users typing with text input capable views. In addition to candidates supplied by its client, the touch bar item can show candidates coming from the active input method. NSCandidateListTouchBarItem has two states: expanded and collapsed. When expanded, the item replaces any touch bar items occupying its location on the bar.
+/* NSCandidateListTouchBarItem is an NSTouchBarItem that shows the word completion candidates for assisting users typing with text input capable views. In addition to candidates supplied by its client, the NSTouchBarItem can show candidates coming from the active input method. NSCandidateListTouchBarItem has two states: expanded and collapsed. When expanded, the item replaces any NSTouchBarItems occupying its location on the bar.
 */
 
 #pragma mark NSCandidateListTouchBarItem
@@ -46,10 +46,10 @@
 @property (nullable, weak) id <NSCandidateListTouchBarItemDelegate> delegate;
 
 #pragma mark Appearance State
-// Controls the visible state of the receiver touch bar item. The default is YES.
+// Controls the visible state of the item. The default is YES.
 @property (getter=isCollapsed) BOOL collapsed;
 
-// When YES, the touch bar item is allowed to be collapsed. YES by default.
+// When YES, the item is allowed to be collapsed. YES by default.
 @property BOOL allowsCollapsing;
 
 // Returns the state of its native candidate list visibility. When -collapsed=NO and not obscured by UI from the text input system, this property returns YES. KVO compliant. Clients should set candidates when YES.
@@ -59,17 +59,17 @@
 - (void)updateWithInsertionPointVisibility:(BOOL)isVisible;
 
 #pragma mark Input Method support
-// When YES, the touch bar item displays candidates from input methods when available instead of -candidates. YES by default.
+// When YES, the item displays candidates from input methods when available instead of -candidates. YES by default.
 @property BOOL allowsTextInputContextCandidates;
 
 #pragma mark Candidates
-// A block function for converting a candidate object into an NSAttributedString that will be displayed in the candidate bar. nil by default. Not required for displaying NSString, NSAttributedString, and NSTextCheckingResult candidates. In absence of NSFontAttributeName and NSForegroundColorAttributeName in the returned string, the standard touch bar appearance font and color are used instead of Helvetica 12.0 and +[NSColor blackColor].
+// A block function for converting a candidate object into an NSAttributedString that will be displayed in the candidate bar. nil by default. Not required for displaying NSString, NSAttributedString, and NSTextCheckingResult candidates. In absence of NSFontAttributeName and NSForegroundColorAttributeName in the returned string, the standard bar appearance font and color are used instead of Helvetica 12.0 and +[NSColor blackColor].
 @property (nullable, copy) NSAttributedString * (^attributedStringForCandidate)(CandidateType candidate, NSInteger index);
 
 // Returns an array of candidate objects previously set via -setCandidates:forSelectedRange:inString:view:.
 @property (readonly, copy) NSArray<CandidateType> *candidates;
  
-// Sets an array of candidate objects to be displayed in the candidate list bar item. The candidate objects are interpreted by -attributedStringForCandidate if the property is non-nil. NSCandidateListTouchBarItem can format NSString, NSAttributedString, and NSTextCheckingResult without the formatting block specified. The touch bar item will decide which candidates to place in the candidates array and in which order. The selectedRange and originalString arguments tell the context the list of candidates was originally derived from. For NSTextCheckingResult candidates, the selectedRange and originalString arguments should match those passed in to NSSpellChecker. The touch bar item will also arrange to display candidates near the selection in the view when appropriate.
+// Sets an array of candidate objects to be displayed in the candidate list bar item. The candidate objects are interpreted by -attributedStringForCandidate if the property is non-nil. NSCandidateListTouchBarItem can format NSString, NSAttributedString, and NSTextCheckingResult without the formatting block specified. The NSTouchBarItem will decide which candidates to place in the candidates array and in which order. The selectedRange and originalString arguments tell the context the list of candidates was originally derived from. For NSTextCheckingResult candidates, the selectedRange and originalString arguments should match those passed in to NSSpellChecker. The NSTouchBarItem will also arrange to display candidates near the selection in the view when appropriate.
 - (void)setCandidates:(NSArray<CandidateType> *)candidates forSelectedRange:(NSRange)selectedRange inString:(nullable NSString *)originalString;
 
 // The label displayed in the customization panel. The default is an empty string.
@@ -98,7 +98,7 @@
 @property (nullable, readonly, strong) NSCandidateListTouchBarItem *candidateListTouchBarItem NS_AVAILABLE_MAC(10_12_2);
 @end
 
-// The standard touch bar item identifier for NSCandidateListTouchBarItem. -[NSView candidateListTouchBarItem] concrete overrides should be using this identifier for instantiating the touch bar item.
+// The standard identifier for NSCandidateListTouchBarItem. -[NSView candidateListTouchBarItem] concrete overrides should be using this identifier for instantiating the NSTouchBarItem.
 APPKIT_EXTERN NSTouchBarItemIdentifier const NSTouchBarItemIdentifierCandidateList NS_AVAILABLE_MAC(10_12_2);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSCell.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -70,12 +70,15 @@
     NSScaleNone NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use NSImageScaleNone instead")
 } NS_ENUM_AVAILABLE_MAC(10_5);
 
-typedef NSInteger NSCellStateValue;
-enum {
-    NSMixedState = -1,
-    NSOffState   =  0,
-    NSOnState    =  1,
-};
+typedef NSInteger NSControlStateValue _NS_TYPED_EXTENSIBLE_ENUM;
+static const NSControlStateValue NSControlStateValueMixed = -1;
+static const NSControlStateValue NSControlStateValueOff = 0;
+static const NSControlStateValue NSControlStateValueOn = 1;
+
+typedef NSControlStateValue NSCellStateValue /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValue", 10_0, 10_13)*/;
+static const NSControlStateValue NSMixedState /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueMixed", 10_0, 10_13)*/ = NSControlStateValueMixed;
+static const NSControlStateValue NSOffState /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueOff", 10_0, 10_13)*/ = NSControlStateValueOff;
+static const NSControlStateValue NSOnState /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlStateValueOn", 10_0, 10_13)*/ = NSControlStateValueOn;
 
 /* NSButtonCell highlightsBy and showsStateBy mask */
 typedef NS_OPTIONS(NSUInteger, NSCellStyleMask) {
@@ -99,9 +102,9 @@
     NSControlSizeSmall,
     NSControlSizeMini,
 };
-static const NSControlSize NSRegularControlSize API_DEPRECATED_WITH_REPLACEMENT("NSControlSizeRegular", macosx(10.0, 10.12)) = NSControlSizeRegular;
-static const NSControlSize NSSmallControlSize API_DEPRECATED_WITH_REPLACEMENT("NSControlSizeSmall", macosx(10.0, 10.12)) = NSControlSizeSmall;
-static const NSControlSize NSMiniControlSize API_DEPRECATED_WITH_REPLACEMENT("NSControlSizeMini", macosx(10.0, 10.12)) = NSControlSizeMini;
+static const NSControlSize NSRegularControlSize NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlSizeRegular", 10.0, 10.12) = NSControlSizeRegular;
+static const NSControlSize NSSmallControlSize NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlSizeSmall", 10.0, 10.12) = NSControlSizeSmall;
+static const NSControlSize NSMiniControlSize NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSControlSizeMini", 10.0, 10.12) = NSControlSizeMini;
 
 typedef struct __CFlags {
     unsigned int        state:1;
@@ -121,7 +124,7 @@
     unsigned int        invalidObjectValue:1;
     unsigned int        invalidFont:1;
     NSLineBreakMode     lineBreakMode:3;
-    unsigned int        weakTargetHelperFlag:1;
+    unsigned int        __reserved:1 __unused;
     unsigned int        allowsAppearanceEffects:1;
     unsigned int        singleLineMode:1;
     unsigned int        actOnMouseDragged:1;
@@ -169,7 +172,7 @@
 }
 
 
-+ (BOOL)prefersTrackingUntilMouseUp;
+@property (class, readonly) BOOL prefersTrackingUntilMouseUp;
 
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
@@ -179,7 +182,7 @@
 
 @property (nullable, assign) NSView *controlView; // Must be an NSControl subclass, non-control view subclasses not allowed!
 @property NSCellType type;
-@property NSInteger state;
+@property NSControlStateValue state;
 @property (nullable, weak) id target; // Target is weak for zeroing-weak compatible objects in apps linked on 10.10 or later. Otherwise the behavior of this property is 'assign'.
 @property (nullable) SEL action;
 @property NSInteger tag;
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
 
@@ -290,7 +293,7 @@
 - (void)performClick:(nullable id)sender;
 
 @property NSFocusRingType focusRingType;
-+ (NSFocusRingType)defaultFocusRingType;
+@property (class, readonly) NSFocusRingType defaultFocusRingType;
 
 - (void)drawFocusRingMaskWithFrame:(NSRect)cellFrame inView:(NSView *)controlView NS_AVAILABLE_MAC(10_7);
 - (NSRect)focusRingMaskBoundsForFrame:(NSRect)cellFrame inView:(NSView *)controlView NS_AVAILABLE_MAC(10_7);
@@ -411,13 +414,13 @@
 APPKIT_EXTERN void NSDrawNinePartImage(NSRect frame, NSImage * __nullable topLeftCorner, NSImage * __nullable topEdgeFill, NSImage * __nullable topRightCorner, NSImage * __nullable leftEdgeFill, NSImage * __nullable centerFill, NSImage * __nullable rightEdgeFill, NSImage * __nullable bottomLeftCorner, NSImage * __nullable bottomEdgeFill, NSImage * __nullable bottomRightCorner, NSCompositingOperation op, CGFloat alphaFraction, BOOL flipped) NS_AVAILABLE_MAC(10_5);
 
 enum {
-    NSAnyType				= 0,
-    NSIntType				= 1,
-    NSPositiveIntType			= 2,
-    NSFloatType				= 3,
-    NSPositiveFloatType		= 4,
-    NSDoubleType			= 6,
-    NSPositiveDoubleType		= 7
-} NS_ENUM_DEPRECATED_MAC(10_0, 10_10, "Use formatters instead");
+    NSAnyType NS_ENUM_DEPRECATED_MAC(10_0, 10_0, "Use formatters instead") = 0,
+    NSIntType NS_ENUM_DEPRECATED_MAC(10_0, 10_0, "Use formatters instead") = 1,
+    NSPositiveIntType NS_ENUM_DEPRECATED_MAC(10_0, 10_0, "Use formatters instead") = 2,
+    NSFloatType NS_ENUM_DEPRECATED_MAC(10_0, 10_0, "Use formatters instead") = 3,
+    NSPositiveFloatType NS_ENUM_DEPRECATED_MAC(10_0, 10_0, "Use formatters instead") = 4,
+    NSDoubleType NS_ENUM_DEPRECATED_MAC(10_0, 10_0, "Use formatters instead") = 6,
+    NSPositiveDoubleType NS_ENUM_DEPRECATED_MAC(10_0, 10_0, "Use formatters instead") = 7
+};
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClickGestureRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClickGestureRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClickGestureRecognizer.h	2016-11-28 23:51:09.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClickGestureRecognizer.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSClickGestureRecognizer.h
     Application Kit
-    Copyright (c) 2013-2016, Apple Inc.
+    Copyright (c) 2013-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSClipView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSClipView.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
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
@@ -1,7 +1,7 @@
 /*
     NSCollectionView.h
     Application Kit
-    Copyright (c) 2005-2016, Apple Inc.
+    Copyright (c) 2005-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -44,8 +44,10 @@
     NSCollectionViewScrollPositionNearestVerticalEdge  = 1 << 8, /* Nearer of Leading,Trailing */
 };
 
+typedef NSString * NSCollectionViewSupplementaryElementKind NS_EXTENSIBLE_STRING_ENUM;
+
 @class NSButton, NSCollectionView, NSCollectionViewLayout, NSCollectionViewLayoutAttributes, NSCollectionViewTransitionLayout, NSDraggingImageComponent, NSImageView, NSIndexSet, NSMutableIndexSet, NSNib, NSTextField;
-@protocol NSCollectionViewDataSource, NSCollectionViewDelegate;
+@protocol NSCollectionViewDataSource, NSCollectionViewDelegate, NSCollectionViewPrefetching;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -80,7 +82,7 @@
 
 /* If your header contains a button that's set up to toggle section collapse, wire this outlet to it.  This enables CollectionView to automatically show and hide the button, based on whether the section's items all fit.
 */
-@property (nullable, assign) IBOutlet NSButton *sectionCollapseButton NS_AVAILABLE_MAC(10_12);
+@property (nullable, weak) IBOutlet NSButton *sectionCollapseButton NS_AVAILABLE_MAC(10_12);
 
 @end
 
@@ -90,7 +92,7 @@
 NS_CLASS_AVAILABLE_MAC(10_5)
 @interface NSCollectionViewItem : NSViewController <NSCopying, NSCollectionViewElement> {
 @private
-    NSCollectionView *_collectionView;
+    __weak NSCollectionView *_collectionView;
     struct {
         unsigned int isSelected:1;
         unsigned int suppressSelectionChangedNotification:1;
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
@@ -172,7 +174,8 @@
         unsigned int backgroundViewScrollsWithContent:1;
         unsigned int opensGaps:1;
         unsigned int visMode:1;
-        unsigned int reserved:11;
+        unsigned int restoringState:1;
+        unsigned int reserved:10;
     } _cvFlags;
     id _delegate;
     NSMutableArray *_backgroundLayers;
@@ -209,6 +212,10 @@
 */
 @property (nullable, weak) id<NSCollectionViewDataSource> dataSource NS_AVAILABLE_MAC(10_11);
 
+/* An optional assistant to the CollectionView's 'dataSource' (potentially the same object), that receives notifications conducive to managing item data pre-fetching.
+*/
+@property (nullable, weak) id<NSCollectionViewPrefetching> prefetchDataSource NS_AVAILABLE_MAC(10_13);
+
 /* The array of model objects that will be shown as "items" in this CollectionView.  The objects may be of any type(s).  If you prefer not to give the CollectionView a "dataSource", you can set its "content" property explicitly, or bind the CollectionView's NSContentBinding to an NSArrayController's arrangedObjects property, to provide the CollectionView with its model objects.  A CollectionView whose content is provided in this way cannot have more than one section.
 
 Each corresponding "item" instantiated by the CollectionView will have its representedObject property wired to the corresponding model object from this "content" array.  Attempts to set "content" to nil are ignored on OS X 10.10 and earlier.  On OS X 10.11 and later, setting "content" to nil raises an exception.  (Set "content" to an empty NSArray instead, if you want to empty the CollectionView.)
@@ -254,7 +261,7 @@
 
 Use this method to retrieve the layout information for a particular supplementary view. You should always use this method instead of querying the layout object directly.
 */
-- (nullable NSCollectionViewLayoutAttributes *)layoutAttributesForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
+- (nullable NSCollectionViewLayoutAttributes *)layoutAttributesForSupplementaryElementOfKind:(NSCollectionViewSupplementaryElementKind)kind atIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
 
 /* Returns the frame calculated by the receiver where it intends to place the subview for the NSCollectionViewItem at the given index. You can use this method in the draggingImage methods to determine which views are in the visible portion of the enclosing scroll view. Overriding this method will have no effect on the receiver's subview layout. For apps that target OS X 10.11 and later, you may want to use -layoutAttributesForItemAtIndexPath: instead, which provides more than just the item's frame. This method raises an exception if invoked for a CollectionView that has more than one section. Use -layoutAttributesForItemAtIndexPath: instead.
 */
@@ -332,25 +339,25 @@
 
 /* For each item identifier that the collection view will use, register either a nib or class from which to instantiate an item, or provide a nib file or class whose name matches the identifier you plan to use.  If a nib is registered, it must contain exactly one top-level NSCollectionViewItem.  If a class is registered instead of a nib, it will be instantiated via alloc/init.
  */
-- (void)registerClass:(nullable Class)itemClass forItemWithIdentifier:(NSString *)identifier NS_AVAILABLE_MAC(10_11);
-- (void)registerNib:(nullable NSNib *)nib forItemWithIdentifier:(NSString *)identifier NS_AVAILABLE_MAC(10_11);
+- (void)registerClass:(nullable Class)itemClass forItemWithIdentifier:(NSUserInterfaceItemIdentifier)identifier NS_AVAILABLE_MAC(10_11);
+- (void)registerNib:(nullable NSNib *)nib forItemWithIdentifier:(NSUserInterfaceItemIdentifier)identifier NS_AVAILABLE_MAC(10_11);
 
 /* For each supplementary view identifier that the collection view will use, register either a nib or class from which to instantiate a view, or provide a nib file or class whose name matches the identifier you plan to use.  If a nib is registered, it must contain exactly one top-level view, that conforms to the NSCollectionViewElement protocol.  If a class is registered instead of a nib, it will be instantiated via alloc/initWithFrame:.
  */
-- (void)registerClass:(nullable Class)viewClass forSupplementaryViewOfKind:(NSString *)kind withIdentifier:(NSString *)identifier NS_AVAILABLE_MAC(10_11);
-- (void)registerNib:(nullable NSNib *)nib forSupplementaryViewOfKind:(NSString *)kind withIdentifier:(NSString *)identifier NS_AVAILABLE_MAC(10_11);
+- (void)registerClass:(nullable Class)viewClass forSupplementaryViewOfKind:(NSCollectionViewSupplementaryElementKind)kind withIdentifier:(NSUserInterfaceItemIdentifier)identifier NS_AVAILABLE_MAC(10_11);
+- (void)registerNib:(nullable NSNib *)nib forSupplementaryViewOfKind:(NSCollectionViewSupplementaryElementKind)kind withIdentifier:(NSUserInterfaceItemIdentifier)identifier NS_AVAILABLE_MAC(10_11);
 
 /* Call this method from your data source object when asked to provide a new item for the collection view.  This method dequeues an existing item if one is available or creates a new one based on the nib file or class you previously registered.  If you have not registered a nib file or class for the given identifier, CollectionView will try to load a nib file named identifier.nib, or (failing that) find and instantiate an NSCollectionViewItem subclass named "identifier".
  
  If you a new item must be created from a class, this method initializes the item by invoking its -init method.  For nib-based items, this method loads the item from the provided nib file.  If an existing item was available for reuse, this method invokes the item's -prepareForReuse method instead.
  */
-- (__kindof NSCollectionViewItem *)makeItemWithIdentifier:(NSString *)identifier forIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
+- (__kindof NSCollectionViewItem *)makeItemWithIdentifier:(NSUserInterfaceItemIdentifier)identifier forIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
 
 /* Call this method from your data source object when asked to provide a new supplementary view for the collection view.  This method dequeues an existing view if one is available or creates a new one based on the nib file or class you previously registered.  If you have not registered a nib file or class for the given identifier, CollectionView will try to load a nib file named identifier.nib, or (failing that) find and instantiate an NSView subclass named "identifier".
  
  If a new view must be created from a class, this method initializes the view by invoking its -initWithFrame: method. For nib-based views, this method loads the view from the provided nib file.  If an existing view was available for reuse, this method invokes the view's -prepareForReuse method instead.
  */
-- (__kindof NSView *)makeSupplementaryViewOfKind:(NSString *)elementKind withIdentifier:(NSString *)identifier forIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
+- (__kindof NSView *)makeSupplementaryViewOfKind:(NSCollectionViewSupplementaryElementKind)elementKind withIdentifier:(NSUserInterfaceItemIdentifier)identifier forIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
 
 /* (Soft-Deprecated)  Invoked by a dataSource-less NSCollectionView when it needs a new item to represent the given model "object" (which is presumed to be a member of the CollectionView's "content" array).  Instantiates and returns a non-autoreleased item whose "representedObject" has been set to point to the given "object".  NSCollectionView's implementation of this method makes a copy of the CollectionView's itemPrototype (raising an exception if itemPrototype is nil).  You can override this method to customize the returned item or its view subtree however you wish, calling up to super first to obtain it.  Or, you can replace super's implementation entirely, to instantiate whatever kind of item you wish, potentially based on the type or properties of the given model "object".  The item returned from this factory method should NOT be autoreleased.
  
@@ -398,15 +405,15 @@
 
 /* Returns the supplementary view (if any) of the given elementKind that's associated with the given indexPath.  Returns nil if no such supplementary view is currently instantiated.
  */
-- (nullable NSView<NSCollectionViewElement> *)supplementaryViewForElementKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
+- (nullable NSView<NSCollectionViewElement> *)supplementaryViewForElementKind:(NSCollectionViewSupplementaryElementKind)elementKind atIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
 
 /* Returns the supplementary views that the CollectionView has instantiated and is managing as currently active.  Each such supplementary view is associated with an indexPath, and is part of the currently displayed view hierarchy.  Note that this list may include supplementary views that fall outside the CollectionView's current visibleRect (for example, recently visible section header or footer views that have been scrolled out of view, or section header or footer views that the CollectionView anticipates may soon be visible). To determine which of these views may actually be visible to the user, test each view.frame for intersection with the CollectionView's visibleRect.
  */
-- (NSArray<NSView<NSCollectionViewElement> *> *)visibleSupplementaryViewsOfKind:(NSString *)elementKind NS_AVAILABLE_MAC(10_11);
+- (NSArray<NSView<NSCollectionViewElement> *> *)visibleSupplementaryViewsOfKind:(NSCollectionViewSupplementaryElementKind)elementKind NS_AVAILABLE_MAC(10_11);
 
 /* Returns the index paths of the supplementary views of the given elementKind that are currently displayed by the CollectionView.  Note that these indexPaths correspond to the same supplementary views that "visibleSupplementaryViewsOfKind:" reports, and thus may include supplementary views that fall outside the CollectionView's current "visibleRect".
  */
-- (NSSet<NSIndexPath *> *)indexPathsForVisibleSupplementaryElementsOfKind:(NSString *)elementKind NS_AVAILABLE_MAC(10_11);
+- (NSSet<NSIndexPath *> *)indexPathsForVisibleSupplementaryElementsOfKind:(NSCollectionViewSupplementaryElementKind)elementKind NS_AVAILABLE_MAC(10_11);
 
 
 #pragma mark *** Modifying Items and Sections ***
@@ -552,7 +559,24 @@
 
 This method must always return a valid view.
 */
-- (NSView *)collectionView:(NSCollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath;
+- (NSView *)collectionView:(NSCollectionView *)collectionView viewForSupplementaryElementOfKind:(NSCollectionViewSupplementaryElementKind)kind atIndexPath:(NSIndexPath *)indexPath;
+
+@end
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
 
@@ -572,19 +596,21 @@
 /* Old Form (Single Section Only) */
 - (BOOL)collectionView:(NSCollectionView *)collectionView canDragItemsAtIndexes:(NSIndexSet *)indexes withEvent:(NSEvent *)event NS_AVAILABLE_MAC(10_6);
 
-/* This method is called after it has been determined that a drag should begin, but before the drag has been started. To refuse the drag, return NO. To start the drag, declare the pasteboard types that you support with -[NSPasteboard declareTypes:owner:], place your data for the items at the given index paths on the pasteboard, and return YES from the method. The drag image and other drag related information will be set up and provided by the view once this call returns YES. You need to implement this method, or -collectionView:pasteboardWriterForItemAtIndexPath:, for your collection view to be a drag source.
+/* This method is called after it has been determined that a drag should begin, but before the drag has been started. To refuse the drag, return NO. To start the drag, declare the pasteboard types that you support with -[NSPasteboard declareTypes:owner:], place your data for the items at the given index paths on the pasteboard, and return YES from the method. The drag image and other drag related information will be set up and provided by the view once this call returns YES. You need to implement this method, or -collectionView:pasteboardWriterForItemAtIndexPath: (its more modern counterpart), for your collection view to be a drag source.  If you want to put file promises on the pasteboard, using the modern NSFilePromiseProvider API added in macOS 10.12, implement -collectionView:pasteboardWriterForItemAtIndexPath: instead of this method, and have it return an NSFilePromiseProvider.
 */
 - (BOOL)collectionView:(NSCollectionView *)collectionView writeItemsAtIndexPaths:(NSSet<NSIndexPath *> *)indexPaths toPasteboard:(NSPasteboard *)pasteboard NS_AVAILABLE_MAC(10_11);
 
 /* Old Form (Single Section Only) */
 - (BOOL)collectionView:(NSCollectionView *)collectionView writeItemsAtIndexes:(NSIndexSet *)indexes toPasteboard:(NSPasteboard *)pasteboard NS_AVAILABLE_MAC(10_6);
 
-/* The delegate can support file promise drags by adding NSFilesPromisePboardType to the pasteboard in -collectionView:writeItemsAtIndexPaths:toPasteboard:. NSCollectionView implements -namesOfPromisedFilesDroppedAtDestination: to return the results of this delegate method. This method should return an array of filenames (not full paths) for the created files. The URL represents the drop location. For more information on file promise dragging, see documentation for the NSDraggingSource protocol and -namesOfPromisedFilesDroppedAtDestination:. You do not need to implement this method for your collection view to be a drag source.
+/* This is a legacy method for file promise dragging, that's invoked when the delegate has placed NSFilesPromisePboardType data on the dragging pasteboard (typically in -collectionView:writeItemsAtIndexPaths:toPasteboard:). When using file promises and targeting macOS 10.12 and later, you should instead implement -collectionView:pasteboardWriterForItemAtIndexPath: to return a fully configured NSFilePromiseProvider, whose delegate provides the file name resolution functionality that was previously delegated to this method.
+ 
+NSCollectionView implements -namesOfPromisedFilesDroppedAtDestination: to return the results of this delegate method. This method should return an array of filenames (not full paths) for the created files. `dropURL` specifies the drop location. You do not need to implement this method for your collection view to be a drag source.
 */
-- (NSArray<NSString *> *)collectionView:(NSCollectionView *)collectionView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropURL forDraggedItemsAtIndexPaths:(NSSet<NSIndexPath *> *)indexPaths NS_AVAILABLE_MAC(10_11);
+- (NSArray<NSString *> *)collectionView:(NSCollectionView *)collectionView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropURL forDraggedItemsAtIndexPaths:(NSSet<NSIndexPath *> *)indexPaths NS_DEPRECATED_MAC(10_11, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 /* Old Form (Single Section Only) */
-- (NSArray<NSString *> *)collectionView:(NSCollectionView *)collectionView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropURL forDraggedItemsAtIndexes:(NSIndexSet *)indexes NS_AVAILABLE_MAC(10_6);
+- (NSArray<NSString *> *)collectionView:(NSCollectionView *)collectionView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropURL forDraggedItemsAtIndexes:(NSIndexSet *)indexes NS_DEPRECATED_MAC(10_6, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 /* Allows the delegate to construct a custom dragging image for the items being dragged. 'indexPaths' contains the (section,item) identification of the items being dragged. 'event' is a reference to the  mouse down event that began the drag. 'dragImageOffset' is an in/out parameter. This method will be called with dragImageOffset set to NSZeroPoint, but it can be modified to re-position the returned image. A dragImageOffset of NSZeroPoint will cause the image to be centered under the mouse. You can safely call -[NSCollectionView draggingImageForItemsAtIndexPaths:withEvent:offset:] from within this method. You do not need to implement this method for your collection view to be a drag source.
 */
@@ -672,14 +698,14 @@
 
 /* Sent to notify the delegate that the CollectionView is about to add a supplementary view (e.g. a section header or footer view).  Each NSCollectionViewLayout class defines its own possible values and associated meanings for "elementKind".  (For example, NSCollectionViewFlowLayout declares NSCollectionElementKindSectionHeader and NSCollectionElementKindSectionFooter.)
 */
-- (void)collectionView:(NSCollectionView *)collectionView willDisplaySupplementaryView:(NSView *)view forElementKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
+- (void)collectionView:(NSCollectionView *)collectionView willDisplaySupplementaryView:(NSView *)view forElementKind:(NSCollectionViewSupplementaryElementKind)elementKind atIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
 
 /* Sent to notify the delegate that the CollectionView is no longer displaying the given NSCollectionViewItem instance.  This happens when the model changes, or when an item is scrolled out of view.  You should perform any actions necessary to help decommission the item (such as releasing expensive resources).  The CollectionView may retain the item instance and later reuse it to represent the same or a different model object.
 */
 - (void)collectionView:(NSCollectionView *)collectionView didEndDisplayingItem:(NSCollectionViewItem *)item forRepresentedObjectAtIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
 
 /* Sent to notify the delegate that the CollectionView is no longer displaying the given supplementary view. This happens when the model changes, or when a supplementary view is scrolled out of view. You should perform any actions necessary to help decommission the view (such as releasing expensive resources). The CollectionView may retain the view and later reuse it. */
-- (void)collectionView:(NSCollectionView *)collectionView didEndDisplayingSupplementaryView:(NSView *)view forElementOfKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
+- (void)collectionView:(NSCollectionView *)collectionView didEndDisplayingSupplementaryView:(NSView *)view forElementOfKind:(NSCollectionViewSupplementaryElementKind)elementKind atIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_11);
 
 
 #pragma mark *** Layout Transition Support ***
@@ -709,7 +735,7 @@
  */
 + (instancetype)setWithCollectionViewIndexPaths:(NSArray<NSIndexPath *> *)indexPaths NS_AVAILABLE_MAC(10_11);
 
-/* Executes the given block for each NSIndexPath in the set.  The index paths are enumerated in the order defined by NSIndexPath's -compare: method.  For CollectionView item index paths, this means all index paths in section 0, in ascending order, followed by all index paths in section 1, and so on.  You may pass the NSEnumerationReverse option to enumerate in the reverse order.  Set *stop = YES if desired, to halt the enumeration early.
+/* Executes the given block for each NSIndexPath in the set.  The index paths are enumerated in the order defined by NSIndexPath's -compare: method.  For CollectionView item index paths, this means all index paths in section 0, in ascending order, followed by all index paths in section 1, and so on.  You may pass the NSEnumerationReverse option to enumerate in the reverse order.  Set *stop = YES if desired, to halt the enumeration early.  Note that the given indexPath is not guaranteed to survive return from the block invocation, so if you wish to pass it outside the block, you must make a -copy (and later -release or -autorelease, if not using ARC).
  */
 - (void)enumerateIndexPathsWithOptions:(NSEnumerationOptions)opts usingBlock:(void (NS_NOESCAPE ^)(NSIndexPath *indexPath, BOOL *stop))block NS_AVAILABLE_MAC(10_11);
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewFlowLayout.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewFlowLayout.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewFlowLayout.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewFlowLayout.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSCollectionViewFlowLayout.h
     Application Kit
-    Copyright (c) 2015-2016, Apple Inc.
+    Copyright (c) 2015-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -15,8 +15,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-APPKIT_EXTERN NSString *const NSCollectionElementKindSectionHeader NS_AVAILABLE_MAC(10_11);
-APPKIT_EXTERN NSString *const NSCollectionElementKindSectionFooter NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN NSCollectionViewSupplementaryElementKind const NSCollectionElementKindSectionHeader NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN NSCollectionViewSupplementaryElementKind const NSCollectionElementKindSectionFooter NS_AVAILABLE_MAC(10_11);
 
 NS_CLASS_AVAILABLE_MAC(10_11)
 @interface NSCollectionViewFlowLayoutInvalidationContext : NSCollectionViewLayoutInvalidationContext
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewGridLayout.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewGridLayout.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewGridLayout.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewGridLayout.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSCollectionViewGridLayout.h
     Application Kit
-    Copyright (c) 2015-2016, Apple Inc.
+    Copyright (c) 2015-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewLayout.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSCollectionViewLayout.h
     Application Kit
-    Copyright (c) 2015-2016, Apple Inc.
+    Copyright (c) 2015-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -9,6 +9,7 @@
 #import <Foundation/NSDictionary.h>
 #import <Foundation/NSGeometry.h>
 #import <AppKit/AppKitDefines.h>
+#import <AppKit/NSCollectionView.h>
 
 /* The NSCollectionViewLayout class is provided as an abstract class for subclassing to define custom collection layouts.  Defining a custom layout is an advanced operation intended for applications with complex needs.
 */
@@ -24,9 +25,11 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * NSCollectionViewDecorationElementKind NS_EXTENSIBLE_STRING_ENUM;
+
 /* The elementKind that NSCollectionView uses to identify an inter-item gap, when the proposedDropOperation is NSCollectionViewDropBefore.  A client can customize the default look of the inter-item gap drop target indicator by registering a supplementary view nib or class for this elementKind.  If your -collectionView:validateDrop:proposedIndexPath:dropOperation: method disallows NSCollectionViewDropBefore operations, the CollectionView won't show this indicator.
 */
-APPKIT_EXTERN NSString *const NSCollectionElementKindInterItemGapIndicator NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN NSCollectionViewSupplementaryElementKind const NSCollectionElementKindInterItemGapIndicator NS_AVAILABLE_MAC(10_11);
 
 @class NSCollectionViewLayoutAttributes;
 @class NSCollectionView;
@@ -52,7 +55,8 @@
         unsigned int isHidden:1;
         unsigned int isClone:1;
         unsigned int isInterItemGap:1;
-        unsigned int reserved:27;
+        unsigned int isInterSectionGap:1;
+        unsigned int reserved:26;
     } _layoutFlags;
     NSInteger _zIndex;
     id _reserved[32];
@@ -67,12 +71,12 @@
 @property (nullable, strong) NSIndexPath *indexPath;
 
 @property (readonly) NSCollectionElementCategory representedElementCategory;
-@property (nullable, readonly) NSString *representedElementKind; // nil when representedElementCategory is NSCollectionElementCategoryItem
+@property (nullable, readonly) NSString *representedElementKind; // nil when representedElementCategory is NSCollectionElementCategoryItem. NSCollectionViewSupplementaryElementKind when representedElementCategory is NSCollectionElementCategorySupplementaryView or NSCollectionElementCategoryInterItemGap. NSCollectionViewDecorationElementKind when representedElementCategory is NSCollectionElementCategoryDecorationView.
 
 + (instancetype)layoutAttributesForItemWithIndexPath:(NSIndexPath *)indexPath;
 + (instancetype)layoutAttributesForInterItemGapBeforeIndexPath:(NSIndexPath *)indexPath;
-+ (instancetype)layoutAttributesForSupplementaryViewOfKind:(NSString *)elementKind withIndexPath:(NSIndexPath *)indexPath;
-+ (instancetype)layoutAttributesForDecorationViewOfKind:(NSString *)decorationViewKind withIndexPath:(NSIndexPath*)indexPath;
++ (instancetype)layoutAttributesForSupplementaryViewOfKind:(NSCollectionViewSupplementaryElementKind)elementKind withIndexPath:(NSIndexPath *)indexPath;
++ (instancetype)layoutAttributesForDecorationViewOfKind:(NSCollectionViewDecorationElementKind)decorationViewKind withIndexPath:(NSIndexPath*)indexPath;
 
 @end
 
@@ -129,11 +133,11 @@
 @property (readonly) BOOL invalidateDataSourceCounts; // if YES, the layout should requery section and item counts from the collection view - set to YES when the collection view is sent -reloadData and when items are inserted or deleted
 
 - (void)invalidateItemsAtIndexPaths:(NSSet<NSIndexPath *> *)indexPaths;
-- (void)invalidateSupplementaryElementsOfKind:(NSString *)elementKind atIndexPaths:(NSSet<NSIndexPath *> *)indexPaths;
-- (void)invalidateDecorationElementsOfKind:(NSString *)elementKind atIndexPaths:(NSSet<NSIndexPath *> *)indexPaths;
+- (void)invalidateSupplementaryElementsOfKind:(NSCollectionViewSupplementaryElementKind)elementKind atIndexPaths:(NSSet<NSIndexPath *> *)indexPaths;
+- (void)invalidateDecorationElementsOfKind:(NSCollectionViewDecorationElementKind)elementKind atIndexPaths:(NSSet<NSIndexPath *> *)indexPaths;
 @property (nullable, readonly) NSSet<NSIndexPath *> *invalidatedItemIndexPaths;
-@property (nullable, readonly) NSDictionary<NSString *, NSSet<NSIndexPath *> *> *invalidatedSupplementaryIndexPaths; // keys are element kind strings - values are NSSet<NSIndexPath *>
-@property (nullable, readonly) NSDictionary<NSString *, NSSet<NSIndexPath *> *> *invalidatedDecorationIndexPaths; // keys are element kind strings - values are NSSet<NSIndexPath *>
+@property (nullable, readonly) NSDictionary<NSCollectionViewSupplementaryElementKind, NSSet<NSIndexPath *> *> *invalidatedSupplementaryIndexPaths; // keys are element kind strings - values are NSSet<NSIndexPath *>
+@property (nullable, readonly) NSDictionary<NSCollectionViewDecorationElementKind, NSSet<NSIndexPath *> *> *invalidatedDecorationIndexPaths; // keys are element kind strings - values are NSSet<NSIndexPath *>
 
 @property NSPoint contentOffsetAdjustment; // delta to be applied to the collection view's current contentOffset - default is NSZeroPoint
 @property NSSize contentSizeAdjustment; // delta to be applied to the current content size - default is NSZeroSize
@@ -194,16 +198,16 @@
 - (void)invalidateLayout;
 - (void)invalidateLayoutWithContext:(NSCollectionViewLayoutInvalidationContext *)context;
 
-- (void)registerClass:(nullable Class)viewClass forDecorationViewOfKind:(NSString *)elementKind;
-- (void)registerNib:(nullable NSNib *)nib forDecorationViewOfKind:(NSString *)elementKind;
+- (void)registerClass:(nullable Class)viewClass forDecorationViewOfKind:(NSCollectionViewDecorationElementKind)elementKind;
+- (void)registerNib:(nullable NSNib *)nib forDecorationViewOfKind:(NSCollectionViewDecorationElementKind)elementKind;
 
 @end
 
 @interface NSCollectionViewLayout (NSSubclassingHooks)
 
-+ (Class)layoutAttributesClass; // override this method to provide a custom class to be used when instantiating instances of NSCollectionViewLayoutAttributes
+@property (class, readonly) Class layoutAttributesClass; // override this method to provide a custom class to be used when instantiating instances of NSCollectionViewLayoutAttributes
 
-+ (Class)invalidationContextClass; // override this method to provide a custom class to be used for invalidation contexts
+@property (class, readonly) Class invalidationContextClass; // override this method to provide a custom class to be used for invalidation contexts
 
 /* The collection view calls -prepareLayout once at its first layout as the first message to the layout instance.  The collection view calls -prepareLayout again after layout is invalidated and before requerying the layout information.  Subclasses should always call super if they override.
 */
@@ -213,8 +217,8 @@
 */
 - (NSArray<__kindof NSCollectionViewLayoutAttributes *> *)layoutAttributesForElementsInRect:(NSRect)rect; // return an array layout attributes instances for all the views in the given rect
 - (nullable NSCollectionViewLayoutAttributes *)layoutAttributesForItemAtIndexPath:(NSIndexPath *)indexPath;
-- (nullable NSCollectionViewLayoutAttributes *)layoutAttributesForSupplementaryViewOfKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)indexPath;
-- (nullable NSCollectionViewLayoutAttributes *)layoutAttributesForDecorationViewOfKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)indexPath;
+- (nullable NSCollectionViewLayoutAttributes *)layoutAttributesForSupplementaryViewOfKind:(NSCollectionViewSupplementaryElementKind)elementKind atIndexPath:(NSIndexPath *)indexPath;
+- (nullable NSCollectionViewLayoutAttributes *)layoutAttributesForDecorationViewOfKind:(NSCollectionViewDecorationElementKind)elementKind atIndexPath:(NSIndexPath *)indexPath;
 
 /* Returns an NSCollectionViewLayoutAttributes instance that identifies an appropriate proposed drop target from the given hover point.  If the point is between items, the returned layout attributes may describe an inter-item gap, which is distinguished by having a representedElementCategory of NSCollectionElementCategoryInterItemGap, and a representedElementKind of NSCollectionElementKindInterItemGapIndicator.  Its "frame" provides a bounding box for the gap, that will be used to position and size a drop target indicator, and its "indexPath" identifies the proposed "insert before" position.  The frame might not contain the given point, if the insertion indicator should lie elsewhere.  (For example, when a vertical Flow layout hit-tests a gap between rows, it may suggest an insertion gap to the left of the lower row's first item.)  Subclasses should override this method to return appropriate results based on their knowledge of the particular layout.  This method should return nil if no suitable drop target can be inferred from the given point.
 */
@@ -258,17 +262,17 @@
 // For each element on screen after the invalidation, initialLayoutAttributesForAppearingXXX will be called an an animation setup from those initial attributes to what ends up on screen.
 - (nullable NSCollectionViewLayoutAttributes *)initialLayoutAttributesForAppearingItemAtIndexPath:(NSIndexPath *)itemIndexPath;
 - (nullable NSCollectionViewLayoutAttributes *)finalLayoutAttributesForDisappearingItemAtIndexPath:(NSIndexPath *)itemIndexPath;
-- (nullable NSCollectionViewLayoutAttributes *)initialLayoutAttributesForAppearingSupplementaryElementOfKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)elementIndexPath;
-- (nullable NSCollectionViewLayoutAttributes *)finalLayoutAttributesForDisappearingSupplementaryElementOfKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)elementIndexPath;
-- (nullable NSCollectionViewLayoutAttributes *)initialLayoutAttributesForAppearingDecorationElementOfKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)decorationIndexPath;
-- (nullable NSCollectionViewLayoutAttributes *)finalLayoutAttributesForDisappearingDecorationElementOfKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)decorationIndexPath;
+- (nullable NSCollectionViewLayoutAttributes *)initialLayoutAttributesForAppearingSupplementaryElementOfKind:(NSCollectionViewSupplementaryElementKind)elementKind atIndexPath:(NSIndexPath *)elementIndexPath;
+- (nullable NSCollectionViewLayoutAttributes *)finalLayoutAttributesForDisappearingSupplementaryElementOfKind:(NSCollectionViewSupplementaryElementKind)elementKind atIndexPath:(NSIndexPath *)elementIndexPath;
+- (nullable NSCollectionViewLayoutAttributes *)initialLayoutAttributesForAppearingDecorationElementOfKind:(NSCollectionViewDecorationElementKind)elementKind atIndexPath:(NSIndexPath *)decorationIndexPath;
+- (nullable NSCollectionViewLayoutAttributes *)finalLayoutAttributesForDisappearingDecorationElementOfKind:(NSCollectionViewDecorationElementKind)elementKind atIndexPath:(NSIndexPath *)decorationIndexPath;
 
 // These methods are called by collection view during an update block.
 // Return an array of index paths to indicate views that the layout is deleting or inserting in response to the update.
-- (NSSet<NSIndexPath *> *)indexPathsToDeleteForSupplementaryViewOfKind:(NSString *)elementKind;
-- (NSSet<NSIndexPath *> *)indexPathsToDeleteForDecorationViewOfKind:(NSString *)elementKind;
-- (NSSet<NSIndexPath *> *)indexPathsToInsertForSupplementaryViewOfKind:(NSString *)elementKind;
-- (NSSet<NSIndexPath *> *)indexPathsToInsertForDecorationViewOfKind:(NSString *)elementKind;
+- (NSSet<NSIndexPath *> *)indexPathsToDeleteForSupplementaryViewOfKind:(NSCollectionViewSupplementaryElementKind)elementKind;
+- (NSSet<NSIndexPath *> *)indexPathsToDeleteForDecorationViewOfKind:(NSCollectionViewDecorationElementKind)elementKind;
+- (NSSet<NSIndexPath *> *)indexPathsToInsertForSupplementaryViewOfKind:(NSCollectionViewSupplementaryElementKind)elementKind;
+- (NSSet<NSIndexPath *> *)indexPathsToInsertForDecorationViewOfKind:(NSCollectionViewDecorationElementKind)elementKind;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewTransitionLayout.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewTransitionLayout.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewTransitionLayout.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewTransitionLayout.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSCollectionViewTransitionLayout.h
     Application Kit
-    Copyright (c) 2015-2016, Apple Inc.
+    Copyright (c) 2015-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -9,6 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * NSCollectionViewTransitionLayoutAnimatedKey NS_EXTENSIBLE_STRING_ENUM;
+
 NS_CLASS_AVAILABLE_MAC(10_11)
 @interface NSCollectionViewTransitionLayout : NSCollectionViewLayout
 #ifndef __OBJC2__
@@ -43,8 +45,8 @@
 // Designated initializer
 - (instancetype)initWithCurrentLayout:(NSCollectionViewLayout *)currentLayout nextLayout:(NSCollectionViewLayout *)newLayout;
 
-- (void)updateValue:(CGFloat)value forAnimatedKey:(NSString *)key;
-- (CGFloat)valueForAnimatedKey:(NSString *)key;
+- (void)updateValue:(CGFloat)value forAnimatedKey:(NSCollectionViewTransitionLayoutAnimatedKey)key;
+- (CGFloat)valueForAnimatedKey:(NSCollectionViewTransitionLayoutAnimatedKey)key;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColor.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,50 +1,67 @@
 /*
 	NSColor.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
 /* NSColors store colors. Often the only NSColor message you send is the "set" method, which makes the receiver the current color in the drawing context. There is usually no need to dive in and get the individual components (for instance, red, green, blue) that make up a color.
 
-An NSColor may be in one of several fixed number of "named" color spaces. Different named color spaces have different ways of getting at the components which define colors in that color space:
-
-  NSDeviceCMYKColorSpace	Cyan, magenta, yellow, black, and alpha components
-  NSDeviceWhiteColorSpace	White and alpha components
-  NSDeviceRGBColorSpace		Red, green, blue, and alpha components
-				Hue, saturation, brightness, and alpha components
-  NSCalibratedWhiteColorSpace	White and alpha components
-  NSCalibratedRGBColorSpace	Red, green, blue, and alpha components
-				Hue, saturation, brightness, and alpha components
-  NSNamedColorSpace		Catalog name, color name components
-  NSCustomColorSpace		Color space specified using NSColorSpace, with appropriate number of CGFloat components
-
-The named color space NSCustomColorSpace allows flexibility of using an arbitrary color space (specified via an NSColorSpace), and is the way to get colors in sRGB or P3 colorspaces.  These color spaces are preferred over the historical "calibrated" color spaces. Create NSCustomColorSpace colors with +colorSpaceWithColorSpace:components:count:, or the likes of colorWithSRGBRed:green:blue:alpha:.
+ There are three types of NSColors: Component based, pattern, and catalog.  Different types of NSColors provide different ways of getting at the values that define the colors:
  
-Alpha component defines opacity on devices which support it (1.0 == full opacity). On other devices the alpha is ignored when the color is used.
+     NSColorTypeComponentBased  Colors which have a color space (specified as NSColorSpace) and appropriate number of CGFloat components.
+     NSColorTypePattern         Colors that draw a pattern, specified as an NSImage.
+     NSColorTypeCatalog         Color with a catalog name and a color name. These colors can be dynamic and have multiple underlying color values.
+                                Calling set will choose the right underlying implementation.
 
-It's illegal to ask a color for components that are not defined for its colorspace. If you need to ask a color for a certain set of components (for instance, you need to know the RGB components of a color you got from the color panel), you should first convert the color to the appropriate colorspace using colorUsingColorSpace:, or the appropriate named colorspace using  colorUsingColorSpaceName:.  If the color is already in the specified colorspace, you get the same color back; otherwise a conversion occurs. You might also get back nil if the specified conversion cannot be done.
+ It's illegal to ask a color for components or other information that are not valid for the color's type. If you need to ask a color for a certain set of components, use methods such as colorUsingType: or colorUsingColorSpace: to first convert the color, and assuming you do not get back nil, then ask for the appropriate component.  If the color is already the specified type or in the specified color space, you get the same color back; otherwise a conversion occurs.
+ 
+ So, to get the colorSpace of an arbitrary color whose type you don't know:
+ 
+    NSColorSpace *colorSpace = [color colorUsingType:NSColorTypeComponentBased].colorSpace;
+ 
+ To get the sRGB red component of a color:
+ 
+    NSColor *sRGBColor = color.colorUsingColorSpace(NSColorSpace.sRGBColorSpace);
+    CGFloat red = sRGBColor ? sRGBColor.redComponent : someFallBackValue;
+ 
+ From the above example it's important to note that the explicitly named component accessors such as redComponent, cyanComponent, whiteComponent don't work on all component based colors.  For example, only component-based colors whose color space has an RGB model will respond to red/blue/greenComponent, so hence the conversion above. Instead of doing a conversion, you could also validate the color you have with something like:
+ 
+    if ((color.type == NSColorTypeComponentBased) && (color.colorSpace.colorSpaceModel == NSColorSpaceModelRGB)) red = color.redComponent;
+ 
+ But very often doing a conversion is a better approach since it will let you extract the value you want from any color, as long as conversion is possible.
+ 
+ All colors have an alphaComponent property, which defines opacity (1.0 == full opacity).  For some color types 1.0 is the only valid value.
+ 
+ Note that prior to 10.13, NSColor used its colorSpaceName property to distinguish different types of colors, rather than type. The name colorSpaceName is a bit misleading since the value doesn't literally correspond to the name of an NSColorSpace. Like type, colors with different colorSpaceName values provide different ways of getting at the components:  NSNamedColorSpace corresponds to NSColorTypeCatalog, NSPatternColorSpace corresponds to NSColorTypePattern, and NSCustomColorSpace corresponds to NSColorTypeComponentBased. There are five other colorSpaceName values which all also correspond to color type of NSColorTypeComponentBased: NSDeviceWhiteColorSpace, NSCalibratedWhiteColorSpace, NSDeviceRGBColorSpace, NSCalibratedRGBColorSpace, NSDeviceCMYKColorSpace.  In new code where possible use type instead of colorSpaceName.
 
-Subclassers of NSColor need to implement the methods colorSpaceName, set, the various methods which return the components for that color space, and the NSCoding protocol. Some other methods such as colorWithAlphaComponent:, isEqual:, colorUsingColorSpaceName:device:, and CGColor may also be implemented if they make sense for the colorspace. If isEqual: is overridden, so should hash (because if [a isEqual:b] then [a hash] == [b hash]). Mutable subclassers (if any) should also implement copyWithZone: to a true copy.
-*/
+ Subclassers of NSColor need to implement the methods type, set, setFill, setStroke, the accessors appropriate for the color's type, and the NSCoding protocol. In code that needs to run prior to 10.13, colorSpaceName should also be implemented.  Some other methods such as colorWithAlphaComponent:, isEqual:, colorUsingType:, colorUsingColorSpaceName:, and CGColor may also be implemented if needed. If isEqual: is overridden, so should hash (because if [a isEqual:b] then [a hash] == [b hash]). Mutable subclassers (if any) should also implement copyWithZone: to a true copy.
+ */
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSArray.h>
 #import <Foundation/NSDictionary.h>
 #import <Foundation/NSGeometry.h>
 #import <AppKit/AppKitDefines.h>
+#import <AppKit/NSApplication.h>
 #import <AppKit/NSCell.h>
+#import <AppKit/NSColorList.h>
 #import <AppKit/NSPasteboard.h>
-#import <QuartzCore/CIColor.h>
+#import <CoreImage/CIColor.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSImage, NSColorSpace;
 
-#define NSAppKitVersionNumberWithPatternColorLeakFix 641.0
+static const NSAppKitVersion NSAppKitVersionNumberWithPatternColorLeakFix = 641.0;
 
-// By default class properties are enabled and available for Swift 3 and ObjC apps
-#define NSCOLOR_USE_CLASS_PROPERTIES APPKIT_SWIFT_SDK_EPOCH_AT_LEAST(2)
+/* Enum to distinguish types of colors. The color type of a color determines which properties are valid for that color; it's an exception-raising error to use properties that are not valid for a color.
+ */
+typedef NS_ENUM(NSInteger, NSColorType) {
+    NSColorTypeComponentBased,  // Colors with colorSpace, and floating point color components
+    NSColorTypePattern,         // Colors with patternImage
+    NSColorTypeCatalog          // Colors with catalogNameComponent and colorNameComponent; these colors may have device and appearance specific representations
+};
 
 
 @interface NSColor : NSObject <NSCopying, NSSecureCoding, NSPasteboardReading, NSPasteboardWriting>
@@ -53,40 +70,42 @@
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
 
-/* Create colors with arbitrary colorspace. The colorspace should be component-based, and the number of components in the provided array should match the number dictated by the specified colorspace, plus one for alpha (supply 1.0 for opaque colors); otherwise an exception will be raised.
+/* Create component-based colors with arbitrary colorspace. The colorspace should be component-based, and the number of components in the provided array should match the number dictated by the specified colorspace, plus one for alpha (supply 1.0 for opaque colors); otherwise an exception will be raised.
 */
 + (NSColor *)colorWithColorSpace:(NSColorSpace *)space components:(const CGFloat *)components count:(NSInteger)numberOfComponents;
 
 
-/* Create NSCustomColorSpace colors in the sRGB, GenericGamma22Gray, or P3 colorspaces.
+/* Create component-based colors in the sRGB, GenericGamma22Gray, or P3 colorspaces.
 */
 + (NSColor *)colorWithSRGBRed:(CGFloat)red green:(CGFloat)green blue:(CGFloat)blue alpha:(CGFloat)alpha  NS_AVAILABLE_MAC(10_7);
 + (NSColor *)colorWithGenericGamma22White:(CGFloat)white alpha:(CGFloat)alpha  NS_AVAILABLE_MAC(10_7);
 + (NSColor *)colorWithDisplayP3Red:(CGFloat)red green:(CGFloat)green blue:(CGFloat)blue alpha:(CGFloat)alpha NS_AVAILABLE_MAC(10_12);
 
 
+/* Create component-based colors that are compatible with sRGB colorspace; these methods are effectively same as colorWithSRGBRed:... or colorWithGenericGamma22White:..., but provided for easier reuse of code that uses UIColor on iOS.  If red, green, blue, or saturation, brightness, or white values are outside of the 0..1 range, these will create colors in the extended sRGB (or for colorWithWhite:alpha:, extendedGenericGamma22GrayColorSpace) color spaces. This behavior is compatible with iOS UIColor.
+ */
++ (NSColor *)colorWithWhite:(CGFloat)white alpha:(CGFloat)alpha NS_AVAILABLE_MAC(10_9);
++ (NSColor *)colorWithRed:(CGFloat)red green:(CGFloat)green blue:(CGFloat)blue alpha:(CGFloat)alpha NS_AVAILABLE_MAC(10_9);
++ (NSColor *)colorWithHue:(CGFloat)hue saturation:(CGFloat)saturation brightness:(CGFloat)brightness alpha:(CGFloat)alpha NS_AVAILABLE_MAC(10_9);
+
+
 /* Create a RGB-based color using HSB component values. An exception will be raised if the color model of the provided color space is not RGB.
  */
 + (NSColor *)colorWithColorSpace:(NSColorSpace *)space hue:(CGFloat)hue saturation:(CGFloat)saturation brightness:(CGFloat)brightness alpha:(CGFloat)alpha NS_AVAILABLE_MAC(10_12);
 
 
-/* Create NSCustomColorSpace colors that are compatible with sRGB colorspace; these variants are provided for easier reuse of code that uses UIColor on iOS. It's typically better to specify the colorspace explicitly with one of the above methods.
- 
-If red, green, blue, or saturation, brightness, or white values are outside of the 0..1 range, these will create colors in the extended sRGB (or for colorWithWhite:alpha:, extendedGenericGamma22GrayColorSpace) color spaces. This behavior is compatible with iOS UIColor.
-*/
-+ (NSColor *)colorWithWhite:(CGFloat)white alpha:(CGFloat)alpha NS_AVAILABLE_MAC(10_9);
-+ (NSColor *)colorWithRed:(CGFloat)red green:(CGFloat)green blue:(CGFloat)blue alpha:(CGFloat)alpha NS_AVAILABLE_MAC(10_9);
-+ (NSColor *)colorWithHue:(CGFloat)hue saturation:(CGFloat)saturation brightness:(CGFloat)brightness alpha:(CGFloat)alpha NS_AVAILABLE_MAC(10_9);
 
+/* Look up and return catalog colors from standard color catalogs, or from NSColorList whose name matches the specified catalog name.
+ */
++ (nullable NSColor *)colorWithCatalogName:(NSColorListName)listName colorName:(NSColorName)colorName;
 
-/* Create NSCalibratedWhiteColorSpace or NSCalibratedRGBColorSpace colors.  In general colors in sRGB or P3 color spaces should be preferred.
+/* Create catalog colors from values stored with the given name in the Asset Catalog of the specified bundle.  To look in the main bundle, use the method without the bundle argument, or specify a nil bundle argument.
  */
-+ (NSColor *)colorWithCalibratedWhite:(CGFloat)white alpha:(CGFloat)alpha;
-+ (NSColor *)colorWithCalibratedRed:(CGFloat)red green:(CGFloat)green blue:(CGFloat)blue alpha:(CGFloat)alpha;
-+ (NSColor *)colorWithCalibratedHue:(CGFloat)hue saturation:(CGFloat)saturation brightness:(CGFloat)brightness alpha:(CGFloat)alpha;
++ (nullable NSColor *)colorNamed:(NSColorName)name bundle:(nullable NSBundle *)bundle NS_AVAILABLE_MAC(10_13);
++ (nullable NSColor *)colorNamed:(NSColorName)name NS_AVAILABLE_MAC(10_13);
 
 
-/* Create colors in various device color spaces.
+/* Create component-based colors in various device color spaces.
  */
 + (NSColor *)colorWithDeviceWhite:(CGFloat)white alpha:(CGFloat)alpha;
 + (NSColor *)colorWithDeviceRed:(CGFloat)red green:(CGFloat)green blue:(CGFloat)blue alpha:(CGFloat)alpha;
@@ -94,13 +113,39 @@
 + (NSColor *)colorWithDeviceCyan:(CGFloat)cyan magenta:(CGFloat)magenta yellow:(CGFloat)yellow black:(CGFloat)black alpha:(CGFloat)alpha;
 
 
-/* Create named colors from standard color catalogs (such as Pantone).
+/* Create component-based colors in NSCalibratedWhiteColorSpace or NSCalibratedRGBColorSpace color spaces. In general it's best to avoid these methods, since sRGB or P3 colors are preferred over the calibrated (aka "generic") color spaces.
+ */
++ (NSColor *)colorWithCalibratedWhite:(CGFloat)white alpha:(CGFloat)alpha;
++ (NSColor *)colorWithCalibratedRed:(CGFloat)red green:(CGFloat)green blue:(CGFloat)blue alpha:(CGFloat)alpha;
++ (NSColor *)colorWithCalibratedHue:(CGFloat)hue saturation:(CGFloat)saturation brightness:(CGFloat)brightness alpha:(CGFloat)alpha;
+
+
+/* Create pattern colors that paint with the specified image.
  */
-+ (nullable NSColor *)colorWithCatalogName:(NSString *)listName colorName:(NSString *)colorName;
++ (NSColor *)colorWithPatternImage:(NSImage *)image;
+
+
 
+/* Return the type of the color, which in turn determines which accessors are valid for this color. It's an exception-raising error to use properties that are not valid for a color; so, before using a given accessor on a color, call colorUsingType: to convert the color to the appropriate type. Or, if wanting to use colorSpace-specific accessors such as redComponent, convert to the desired colorSpace with colorUsingColorSpace:.
+ 
+ Note that as of macOS 10.13, the new APIs type and colorUsingType: replace colorSpaceName and colorUsingColorSpaceName: as the funnel APIs for determining the type of color.  In code destined to run on 10.13 and newer systems, subclassers are encouraged to implement these two rather than the older colorSpaceName based methods.
+ */
+@property (readonly) NSColorType type NS_AVAILABLE_MAC(10_13);
 
-#if NSCOLOR_USE_CLASS_PROPERTIES
-/* Some convenience methods to create colors in the calibrated color spaces...
+/* Convert the color to a color of different type; return nil if conversion is not possible.
+ */
+- (nullable NSColor *)colorUsingType:(NSColorType)type NS_AVAILABLE_MAC(10_13);
+
+
+/* colorUsingColorSpace: will convert existing color to a new color space, if the receiver can be represented as a component-based color.  This method will return the receiver if its colorspace is already the same as the one specified.  Will return nil if conversion is not possible.
+ 
+ This method is highly recommended before using any specialized component accessors such as redComponent, cyanComponent, etc, since these will raise an exception if the color is not in an appropriate color space.
+ */
+- (nullable NSColor *)colorUsingColorSpace:(NSColorSpace *)space;
+
+
+
+/* Some convenience methods to create standard colors. Do not make any assumptions about the actual color spaces used: For applications built against the 10.13 SDK these return colors in the sRGB or genericGamma22GrayColorSpace color spaces, while in older apps they use calibrated color spaces.
  */
 @property (class, strong, readonly) NSColor *blackColor;        /* 0.0 white */
 @property (class, strong, readonly) NSColor *darkGrayColor;     /* 0.333 white */
@@ -118,6 +163,11 @@
 @property (class, strong, readonly) NSColor *brownColor;        /* 0.6, 0.4, 0.2 RGB */
 @property (class, strong, readonly) NSColor *clearColor;        /* 0.0 white, 0.0 alpha */
 
+
+/* The following are system "meta" colors that are used for drawing user interface elements. Many of these colors are implemented as dynamic catalog colors whose values may vary between releases, and even between different appearances in an app (for instance when used in a light or dark appearance in a window, or when used in a Touch Bar).  Do not make assumptions about the color spaces or actual colors used.
+ 
+ If you do need to extract a CGColor (to use with a layer, say), always do it as lazily/late as possible, and update it whenever needed.  If you do need to extract color components, always convert to the desired color space first as described at the top of this file.
+ */
 @property (class, strong, readonly) NSColor *controlShadowColor;            // Dark border for controls
 @property (class, strong, readonly) NSColor *controlDarkShadowColor;        // Darker border for controls
 @property (class, strong, readonly) NSColor *controlColor;                  // Control face and old window background color
@@ -162,13 +212,26 @@
 @property (class, strong, readonly) NSColor *alternateSelectedControlColor;      // Similar to selectedControlColor; for use in lists and tables
 @property (class, strong, readonly) NSColor *alternateSelectedControlTextColor;  // Similar to selectedControlTextColor; see alternateSelectedControlColor
 
+@property (class, strong, readonly) NSColor *scrubberTexturedBackgroundColor NS_AVAILABLE_MAC(10_12_2); // Patterned background color for use in NSScrubber
+
 @property (class, strong, readonly) NSArray<NSColor *> *controlAlternatingRowBackgroundColors;  // Standard colors for alternating colored rows in tables and lists (for instance, light blue/white; don't assume just two colors)
 
-@property (class, readonly) NSControlTint currentControlTint;   // returns current system control tint
 
-#endif // NSCOLOR_USE_CLASS_PROPERTIES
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
 
-@property (class, strong, readonly) NSColor *scrubberTexturedBackgroundColor NS_AVAILABLE_MAC(10_12_2); // Patterned background color for use in NSScrubber
+
+
+@property (class, readonly) NSControlTint currentControlTint;   // returns current system control tint
 
 + (NSColor *)colorForControlTint:(NSControlTint)controlTint;	// pass in valid tint to get rough color matching. returns default if invalid tint
 
@@ -176,6 +239,7 @@
 - (nullable NSColor *)shadowWithLevel:(CGFloat)val;	// val = 0 => receiver, val = 1 => shadowColor
 
 
+
 /* Set the color: Sets the fill and stroke colors in the current drawing context. If the color doesn't know about alpha, it's set to 1.0. Should be implemented by subclassers.
 */
 - (void)set;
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
@@ -219,54 +263,62 @@
 
 /*** Methods to get various components of colors. Not all of the methods apply to all colors; if called, they raise. ***/
 
-/* Get the catalog and color name of standard colors from catalogs. These colors are special colors which are usually looked up on each device by their name.
+/* Get the catalog and color name of standard colors from catalogs. Valid only on colors whose type is NSColorTypeCatalog. These colors are special colors which can have different device or appearance specific underlying colors.
 */
-@property (readonly, copy) NSString *catalogNameComponent;
-@property (readonly, copy) NSString *colorNameComponent;
+@property (readonly, copy) NSColorListName catalogNameComponent;
+@property (readonly, copy) NSColorName colorNameComponent;
 
 /* Return localized versions of the above.
 */
 @property (readonly, copy) NSString *localizedCatalogNameComponent;
 @property (readonly, copy) NSString *localizedColorNameComponent;
 
-/* Get the red, green, or blue components of NSCalibratedRGB or NSDeviceRGB colors.  Starting in 10.7, it's also possible to call these on NSCustomColorSpace colors with color spaces with RGB model. 
-*/
-@property (readonly) CGFloat redComponent;
-@property (readonly) CGFloat greenComponent;
-@property (readonly) CGFloat blueComponent;
-- (void)getRed:(nullable CGFloat *)red green:(nullable CGFloat *)green blue:(nullable CGFloat *)blue alpha:(nullable CGFloat *)alpha;
+/* Get the red, green, or blue components of NSColorTypeComponentBased colors whose colorSpace model is RGB.  Raise for other types of colors.  To call these safely on unknown colors, you can use code like:
+ 
+    NSColor *sRGBColor = color.colorUsingColorSpace(NSColorSpace.sRGBColorSpace);
+    CGFloat red = sRGBColor ? sRGBColor.redComponent : someFallBackValue;
+ */
+@property (readonly) CGFloat redComponent;          // Valid only on component based colors whose colorSpace model is NSColorSpaceModelRGB.
+@property (readonly) CGFloat greenComponent;        // Valid only on component based colors whose colorSpace model is NSColorSpaceModelRGB.
+@property (readonly) CGFloat blueComponent;         // Valid only on component based colors whose colorSpace model is NSColorSpaceModelRGB.
+- (void)getRed:(nullable CGFloat *)red green:(nullable CGFloat *)green blue:(nullable CGFloat *)blue alpha:(nullable CGFloat *)alpha;           // Valid only on component based colors whose colorSpace model is NSColorSpaceModelRGB.
 
-/* Get the components of NSCalibratedRGB or NSDeviceRGB colors as hue, saturation, or brightness. Starting in 10.7, it's also possible to call these on NSCustomColorSpace colors with color spaces with RGB model. 
+/* Get the components of NSCalibratedRGB or NSDeviceRGB colors as hue, saturation, or brightness.  Raise for other types of colors.
 */
-@property (readonly) CGFloat hueComponent;
-@property (readonly) CGFloat saturationComponent;
-@property (readonly) CGFloat brightnessComponent;
-- (void)getHue:(nullable CGFloat *)hue saturation:(nullable CGFloat *)saturation brightness:(nullable CGFloat *)brightness alpha:(nullable CGFloat *)alpha;
+@property (readonly) CGFloat hueComponent;          // Valid only on component based colors whose colorSpace model is NSColorSpaceModelRGB.
+@property (readonly) CGFloat saturationComponent;   // Valid only on component based colors whose colorSpace model is NSColorSpaceModelRGB.
+@property (readonly) CGFloat brightnessComponent;   // Valid only on component based colors whose colorSpace model is NSColorSpaceModelRGB.
+- (void)getHue:(nullable CGFloat *)hue saturation:(nullable CGFloat *)saturation brightness:(nullable CGFloat *)brightness alpha:(nullable CGFloat *)alpha;     // Valid only on component based colors whose colorSpace model is NSColorSpaceModelRGB.
 
 
-/* Get the white component of NSCalibratedWhite or NSDeviceWhite colors. Starting in 10.7, it's possible to call these on NSCustomColorSpace colors with color spaces with grayscale model. 
+/* Get the white component of NSCalibratedWhite or NSDeviceWhite colors, or NSCustomColorSpace colors with color spaces with grayscale model.  Raise for other types of colors.
 */
-@property (readonly) CGFloat whiteComponent;
-- (void)getWhite:(nullable CGFloat *)white alpha:(nullable CGFloat *)alpha;
+@property (readonly) CGFloat whiteComponent;        // Valid only on component based colors whose colorSpace model is NSColorSpaceModelGray.
+- (void)getWhite:(nullable CGFloat *)white alpha:(nullable CGFloat *)alpha;     // Valid only on component based colors whose colorSpace model is NSColorSpaceModelGray.
 
 
-/* Get the CMYK components of NSDeviceCMYK colors.  Starting in 10.7, it's possible to call these on NSCustomColorSpace colors with color spaces with CMYK model. 
+/* Get the CMYK components of NSDeviceCMYK colors, or NSCustomColorSpace colors with color spaces with CMYK model.   Raise for other types of colors.
 */
-@property (readonly) CGFloat cyanComponent;
-@property (readonly) CGFloat magentaComponent;
-@property (readonly) CGFloat yellowComponent;
-@property (readonly) CGFloat blackComponent;
-- (void)getCyan:(nullable CGFloat *)cyan magenta:(nullable CGFloat *)magenta yellow:(nullable CGFloat *)yellow black:(nullable CGFloat *)black alpha:(nullable CGFloat *)alpha;
+@property (readonly) CGFloat cyanComponent;         // Valid only on component based colors whose colorSpace model is NSColorSpaceModelCMYK.
+@property (readonly) CGFloat magentaComponent;      // Valid only on component based colors whose colorSpace model is NSColorSpaceModelCMYK.
+@property (readonly) CGFloat yellowComponent;       // Valid only on component based colors whose colorSpace model is NSColorSpaceModelCMYK.
+@property (readonly) CGFloat blackComponent;        // Valid only on component based colors whose colorSpace model is NSColorSpaceModelCMYK.
+- (void)getCyan:(nullable CGFloat *)cyan magenta:(nullable CGFloat *)magenta yellow:(nullable CGFloat *)yellow black:(nullable CGFloat *)black alpha:(nullable CGFloat *)alpha;         // Valid only on component based colors whose colorSpace model is NSColorSpaceModelCMYK.
 
 
-/* For colors with custom colorspace; get the colorspace and individual floating point components, including alpha. Note that all these methods will work for other NSColors which have floating point components. They will raise exceptions otherwise, like other existing colorspace-specific methods.
+/* In colors with type == NSColorTypeComponentBased, return the colorspace and individual floating point components, including alpha.  Like other colorspace-specific methods these will raise exceptions on other color types.
 */
 @property (readonly, strong) NSColorSpace *colorSpace;
 @property (readonly) NSInteger numberOfComponents;
 - (void)getComponents:(CGFloat *)components;
 
 
-/* Get the alpha component. For colors which do not have alpha components, this will return 1.0 (opaque).
+/* Return the image used for the pattern color. Will raise exception for colors other than type == NSColorTypePattern.
+ */
+@property (readonly, strong) NSImage *patternImage;
+
+
+/* Get the alpha component. Valid on all colors; for colors which do not have alpha components, this will return 1.0 (opaque).
 */
 @property (readonly) CGFloat alphaComponent;
 
@@ -277,11 +329,6 @@
 - (void)writeToPasteboard:(NSPasteboard *)pasteBoard;
 
 
-/* Pattern methods. Note that colorWithPatternImage: mistakenly returns a non-autoreleased color in 10.1.x and earlier. This has been fixed in (NSAppKitVersionNumber >= NSAppKitVersionNumberWithPatternColorLeakFix), for apps linked post-10.1.x.
-*/
-+ (NSColor *)colorWithPatternImage:(NSImage*)image;
-@property (readonly, strong) NSImage *patternImage; 
-
 /* Draws the color and adorns it to indicate the type of color. Used by colorwells, swatches, and other UI objects that need to display colors. Implementation in NSColor simply draws the color (with an indication of transparency if the color isn't fully opaque); subclassers can draw more stuff as they see fit.
 */
 - (void)drawSwatchInRect:(NSRect)rect;
@@ -289,17 +336,35 @@
 
 /* Convert to and from CGColorRef.
 */
-+ (nullable NSColor *)colorWithCGColor:(CGColorRef)cgColor NS_AVAILABLE_MAC(10_8);   // May return nil
-@property (readonly) CGColorRef CGColor NS_RETURNS_INNER_POINTER NS_AVAILABLE_MAC(10_8);      // Returns an autoreleased CGColor. This will never be NULL, although the return value may be an approximation in some cases, so there isn't guaranteed round-trip fidelity.
++ (nullable NSColor *)colorWithCGColor:(CGColorRef)cgColor NS_AVAILABLE_MAC(10_8);          // May return nil
+@property (readonly) CGColorRef CGColor NS_RETURNS_INNER_POINTER NS_AVAILABLE_MAC(10_8);    // Returns an autoreleased CGColor. This will never be NULL, although the return value may be an approximation in some cases, so there isn't guaranteed round-trip fidelity.
 
 
 /* Global flag for determining whether an application supports alpha.  This flag is consulted when an application imports alpha (through color dragging, for instance). The value of this flag also determines whether the color panel has an opacity slider. This value is YES by default, indicating that the opacity components of imported colors will be set to 1.0. If an application wants alpha, it can either set the "NSIgnoreAlpha" default to NO or call the set method below.
 
 This method provides a global approach to removing alpha which might not always be appropriate. Applications which need to import alpha sometimes should set this flag to NO and explicitly make colors opaque in cases where it matters to them.
 */
-#if NSCOLOR_USE_CLASS_PROPERTIES
 @property (class) BOOL ignoresAlpha;
-#endif
+
+
+/* Get the color space name of the color. Note that here "color space name" doesn't refer to the name of an NSColorSpace, but rather an older way to distinguish the color type of different types of colors, as described at the top of this file. Should be implemented by subclassers for code destined to run on 10.12 or earlier. Newer code can choose to implement type instead.  This method will be deprecated in the near future.
+ */
+@property (readonly, copy) NSColorSpaceName colorSpaceName;
+
+
+/* Convert the color to a color of another color space name. This may return nil if the specified conversion cannot be done. The abstract implementation of this method returns the receiver if the specified name matches that of the receiver; otherwise it returns nil. Subclassers who can convert themselves to other color space names override this method to do something better.
+ 
+ The device description argument allows the color to specialize itself for the given device.  Device descriptions can be obtained from windows, screens, and printers with the "deviceDescription" method.
+ 
+ If device is nil then the current device (as obtained from the currently lockFocus'ed view's window or, if printing, the current printer) is used. The method without the device: argument passes nil for the device.
+ 
+ If colorSpaceName is nil, then the most appropriate color space is used.
+ 
+ These methods will be deprecated in the near future. colorUsingType: and colorUsingColorSpace: are the preferred ways to convert colors into other types or color spaces.
+ */
+- (nullable NSColor *)colorUsingColorSpaceName:(nullable NSColorSpaceName)name device:(nullable NSDictionary<NSDeviceDescriptionKey, id> *)deviceDescription;
+- (nullable NSColor *)colorUsingColorSpaceName:(NSColorSpaceName)name;
+
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorList.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorList.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorList.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorList.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSColorList.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -20,6 +20,9 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * NSColorListName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSColorName NS_EXTENSIBLE_STRING_ENUM;
+
 @class NSColor, NSBundle;
 
 @interface NSColorList : NSObject <NSSecureCoding> {
@@ -49,40 +52,40 @@
 
 /* Returns all color lists in the user's color list path, including those added at runtime. Creating a named color list and saving with writeToFile:nil will add it to this list; removeFile will remove it from this list. (That is what happens as the user creates and destroys color lists in the color panel.)
 */
-+ (NSArray<NSColorList *> *)availableColorLists;
+@property (class, readonly, copy) NSArray<NSColorList *> *availableColorLists;
 
 /* Returns the named color list from availableColorLists
 */
-+ (nullable NSColorList *)colorListNamed:(NSString *)name;
++ (nullable NSColorList *)colorListNamed:(NSColorListName)name;
 
 /* Creates a color list; specify @"" if you don't want a name. NOTE that this does not add the color list to availableColorLists until the color list is saved into the user's path with writeToFile:nil.
 */
-- (instancetype)initWithName:(NSString *)name;			
-- (nullable instancetype)initWithName:(NSString *)name fromFile:(nullable NSString *)path;	/* Load initial contents */
+- (instancetype)initWithName:(NSColorListName)name;
+- (nullable instancetype)initWithName:(NSColorListName)name fromFile:(nullable NSString *)path;	/* Load initial contents */
 
 /* Name of the color list
 */
-@property (nullable, readonly, copy) NSString *name;
+@property (nullable, readonly, copy) NSColorListName name;
 
 /* If key already exists, sets the corresponding color. Otherwise inserts the color at the end.
 */
-- (void)setColor:(NSColor *)color forKey:(NSString *)key;
+- (void)setColor:(NSColor *)color forKey:(NSColorName)key;
 
 /* Inserts color at the specified location. If a color by the same key is already in the list but at a different location it is removed from there.
 */
-- (void)insertColor:(NSColor *)color key:(NSString *)key atIndex:(NSUInteger)loc;
+- (void)insertColor:(NSColor *)color key:(NSColorName)key atIndex:(NSUInteger)loc;
 
 /* No-op if key doesn't exist.
 */
-- (void)removeColorWithKey:(NSString *)key;
+- (void)removeColorWithKey:(NSColorName)key;
 
 /* Returns nil if key doesn't exist.
 */
-- (nullable NSColor *)colorWithKey:(NSString *)key;
+- (nullable NSColor *)colorWithKey:(NSColorName)key;
 
 /* Use this array to get count of colors and enumerate them according to the ordering specified when inserting.
 */
-@property (readonly, copy) NSArray<NSString *> *allKeys;
+@property (readonly, copy) NSArray<NSColorName> *allKeys;
 
 /* Depends on the source of the colorlist file
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPanel.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSColorPanel.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -51,7 +51,7 @@
     id			_opacitySlider;
     id			_opacityText;
     id			_opacityView;
-    id			_modalButtons;
+    id            _modalButtons;
     id			_pickerView;
     id			_customViewsList;
     id			_customPickerList;
@@ -74,12 +74,12 @@
     BOOL		_continuous;
     BOOL		_allowColorSetting;
     BOOL		_stillInitializing;
-    BOOL                _reserved5;
+    BOOL                _hasModalAppearance;
     id			_opacityTextController;
 }
 
-+ (NSColorPanel *)sharedColorPanel;
-+ (BOOL)sharedColorPanelExists;
+@property (class, readonly, strong) NSColorPanel *sharedColorPanel;
+@property (class, readonly) BOOL sharedColorPanelExists;
 + (BOOL)dragColor:(NSColor *)color withEvent:(NSEvent *)event fromView:(NSView *)sourceView;
 + (void)setPickerMask:(NSColorPanelOptions)mask;
 + (void)setPickerMode:(NSColorPanelMode)mode;
@@ -108,15 +108,15 @@
 APPKIT_EXTERN NSNotificationName NSColorPanelColorDidChangeNotification;
 
 
-static const NSColorPanelMode NSNoModeColorPanel NS_AVAILABLE_MAC(10_5) /*API_DEPRECATED_WITH_REPLACEMENT("NSColorPanelModeNone", macosx(10.5, 10.12))*/ = NSColorPanelModeNone;
-static const NSColorPanelMode NSGrayModeColorPanel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorPanelModeGray", macosx(10.0, 10.12))*/ = NSColorPanelModeGray;
-static const NSColorPanelMode NSRGBModeColorPanel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorPanelModeRGB", macosx(10.0, 10.12))*/ = NSColorPanelModeRGB;
-static const NSColorPanelMode NSCMYKModeColorPanel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorPanelModeCMYK", macosx(10.0, 10.12))*/ = NSColorPanelModeCMYK;
-static const NSColorPanelMode NSHSBModeColorPanel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorPanelModeHSB", macosx(10.0, 10.12))*/ = NSColorPanelModeHSB;
-static const NSColorPanelMode NSCustomPaletteModeColorPanel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorPanelModeCustomPalette", macosx(10.0, 10.12))*/ = NSColorPanelModeCustomPalette;
-static const NSColorPanelMode NSColorListModeColorPanel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorPanelModeColorList", macosx(10.0, 10.12))*/ = NSColorPanelModeColorList;
-static const NSColorPanelMode NSWheelModeColorPanel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorPanelModeWheel", macosx(10.0, 10.12))*/ = NSColorPanelModeWheel;
-static const NSColorPanelMode NSCrayonModeColorPanel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorPanelModeCrayon", macosx(10.0, 10.12))*/ = NSColorPanelModeCrayon;
+static const NSColorPanelMode NSNoModeColorPanel NS_AVAILABLE_MAC(10_5) /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeNone", 10.5, 10.12)*/ = NSColorPanelModeNone;
+static const NSColorPanelMode NSGrayModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeGray", 10.0, 10.12)*/ = NSColorPanelModeGray;
+static const NSColorPanelMode NSRGBModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeRGB", 10.0, 10.12)*/ = NSColorPanelModeRGB;
+static const NSColorPanelMode NSCMYKModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeCMYK", 10.0, 10.12)*/ = NSColorPanelModeCMYK;
+static const NSColorPanelMode NSHSBModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeHSB", 10.0, 10.12)*/ = NSColorPanelModeHSB;
+static const NSColorPanelMode NSCustomPaletteModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeCustomPalette", 10.0, 10.12)*/ = NSColorPanelModeCustomPalette;
+static const NSColorPanelMode NSColorListModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeColorList", 10.0, 10.12)*/ = NSColorPanelModeColorList;
+static const NSColorPanelMode NSWheelModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeWheel", 10.0, 10.12)*/ = NSColorPanelModeWheel;
+static const NSColorPanelMode NSCrayonModeColorPanel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorPanelModeCrayon", 10.0, 10.12)*/ = NSColorPanelModeCrayon;
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicker.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicker.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicker.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicker.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSColorPicker.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h	2016-11-28 23:51:08.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPickerTouchBarItem.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  NSColorPickerTouchBarItem.h
  Application Kit
- Copyright (c) 2016-2016, Apple Inc.
+ Copyright (c) 2016-2017, Apple Inc.
  All rights reserved.
 */
 
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class NSViewController, NSColor, NSImage, NSString, NSColorList;
+@class NSViewController, NSColor, NSImage, NSString, NSColorList, NSColorSpace;
 
 NS_CLASS_AVAILABLE_MAC(10_12_2)
 @interface NSColorPickerTouchBarItem : NSTouchBarItem {
@@ -25,7 +25,7 @@
     NSImage *_buttonImage;
     NSColorList *_colorList;
     id _autounbinder;
-    id _colorPickerReserved __unused;
+    NSArray<NSColorSpace *> *_allowedColorSpaces;
     signed char _showsAlpha:1;
     signed char _supportsPressAndHoldVariants:1;
     signed char _enabled:1;
@@ -51,6 +51,9 @@
 /// Whether or not the picker should allow picking a color with non-1.0 alpha. Defaults to `!NSColor.ignoresAlpha`.
 @property BOOL showsAlpha;
 
+/// Controls the color spaces that the receiver is able to produce. If a color outside of the allowed spaces are displayed or selected, it will first be converted to the first color space in the array. `nil` signifies any color space is allowed. Empty array is an invalid value and will raise an exception if set. Defaults to `nil`.
+@property (copy, nullable) NSArray<NSColorSpace *> *allowedColorSpaces NS_AVAILABLE_MAC(10_13);
+
 /// The color list displayed in the list color picker. Defaults to the standard system color list. Setting a custom color list will disable the additional tints/shades that appear on long-press.
 @property (strong, null_resettable) NSColorList *colorList;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicking.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicking.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicking.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorPicking.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSColorPicking.h
     Application Kit
-    Copyright (c) 1994-2016, Apple Inc.
+    Copyright (c) 1994-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSpace.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSColorSpace.h
 	Application Kit
-	Copyright (c) 2004-2016, Apple Inc.
+	Copyright (c) 2004-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -15,9 +15,6 @@
 
 @class NSData;
 
-// By default class properties are enabled and available for Swift 3 and ObjC apps
-#define NSCOLORSPACE_USE_CLASS_PROPERTIES APPKIT_SWIFT_SDK_EPOCH_AT_LEAST(2)
-
 
 typedef NS_ENUM(NSInteger, NSColorSpaceModel) {
     NSColorSpaceModelUnknown = -1,
@@ -66,7 +63,6 @@
 @property (readonly) NSColorSpaceModel colorSpaceModel;
 @property (nullable, readonly, copy) NSString *localizedName;	// Will return nil if no localized name
 
-#if NSCOLORSPACE_USE_CLASS_PROPERTIES
 @property (class, strong, readonly) NSColorSpace *sRGBColorSpace NS_AVAILABLE_MAC(10_5);
 @property (class, strong, readonly) NSColorSpace *genericGamma22GrayColorSpace NS_AVAILABLE_MAC(10_6);             // The grayscale color space with gamma 2.2, compatible with sRGB
 
@@ -83,7 +79,6 @@
 @property (class, strong, readonly) NSColorSpace *deviceRGBColorSpace;		// NSColorSpace corresponding to Cocoa color space name NSDeviceRGBColorSpace
 @property (class, strong, readonly) NSColorSpace *deviceGrayColorSpace;		// NSColorSpace corresponding to Cocoa color space name NSDeviceWhiteColorSpace
 @property (class, strong, readonly) NSColorSpace *deviceCMYKColorSpace;		// NSColorSpace corresponding to Cocoa color space name NSDeviceCMYKColorSpace
-#endif
 
 /* Return the list of color spaces available on the system that are displayed by the color panel, in the order they are displayed in the color panel. Doesn't return arbitrary color spaces which may have been created on the fly, or spaces without user displayable names. Pass model==NSUnknownColorSpaceModel to get all color spaces. Empty array is returned if no color spaces are available for the specified model.
 */
@@ -92,14 +87,14 @@
 @end
 
 
-static const NSColorSpaceModel NSUnknownColorSpaceModel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorSpaceModelUnknown", macosx(10.0, 10.12))*/ = NSColorSpaceModelUnknown;
-static const NSColorSpaceModel NSGrayColorSpaceModel    /*API_DEPRECATED_WITH_REPLACEMENT("NSColorSpaceModelGray", macosx(10.0, 10.12))*/ = NSColorSpaceModelGray;
-static const NSColorSpaceModel NSRGBColorSpaceModel     /*API_DEPRECATED_WITH_REPLACEMENT("NSColorSpaceModelRGB", macosx(10.0, 10.12))*/ = NSColorSpaceModelRGB;
-static const NSColorSpaceModel NSCMYKColorSpaceModel    /*API_DEPRECATED_WITH_REPLACEMENT("NSColorSpaceModelCMYK", macosx(10.0, 10.12))*/ = NSColorSpaceModelCMYK;
-static const NSColorSpaceModel NSLABColorSpaceModel     /*API_DEPRECATED_WITH_REPLACEMENT("NSColorSpaceModelLAB", macosx(10.0, 10.12))*/ = NSColorSpaceModelLAB;
-static const NSColorSpaceModel NSDeviceNColorSpaceModel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorSpaceModelDeviceN", macosx(10.0, 10.12))*/ = NSColorSpaceModelDeviceN;
-static const NSColorSpaceModel NSIndexedColorSpaceModel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorSpaceModelIndexed", macosx(10.0, 10.12))*/ = NSColorSpaceModelIndexed;
-static const NSColorSpaceModel NSPatternColorSpaceModel /*API_DEPRECATED_WITH_REPLACEMENT("NSColorSpaceModelPatterned", macosx(10.0, 10.12))*/ = NSColorSpaceModelPatterned;
+static const NSColorSpaceModel NSUnknownColorSpaceModel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelUnknown", 10.0, 10.12)*/ = NSColorSpaceModelUnknown;
+static const NSColorSpaceModel NSGrayColorSpaceModel    /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelGray", 10.0, 10.12)*/ = NSColorSpaceModelGray;
+static const NSColorSpaceModel NSRGBColorSpaceModel     /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelRGB", 10.0, 10.12)*/ = NSColorSpaceModelRGB;
+static const NSColorSpaceModel NSCMYKColorSpaceModel    /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelCMYK", 10.0, 10.12)*/ = NSColorSpaceModelCMYK;
+static const NSColorSpaceModel NSLABColorSpaceModel     /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelLAB", 10.0, 10.12)*/ = NSColorSpaceModelLAB;
+static const NSColorSpaceModel NSDeviceNColorSpaceModel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelDeviceN", 10.0, 10.12)*/ = NSColorSpaceModelDeviceN;
+static const NSColorSpaceModel NSIndexedColorSpaceModel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelIndexed", 10.0, 10.12)*/ = NSColorSpaceModelIndexed;
+static const NSColorSpaceModel NSPatternColorSpaceModel /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSColorSpaceModelPatterned", 10.0, 10.12)*/ = NSColorSpaceModelPatterned;
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorWell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorWell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorWell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorWell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSColorWell.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBox.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSComboBox.h
 	Application Kit
-	Copyright (c) 1996-2016, Apple Inc.
+	Copyright (c) 1996-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -65,10 +65,10 @@
 
 @property BOOL completes;
 
-@property (nullable, assign) id<NSComboBoxDelegate> delegate;
+@property (nullable, weak) id<NSComboBoxDelegate> delegate;
 
 /* The dataSource will only be used when usesDataSource is YES */
-@property (nullable, assign) id<NSComboBoxDataSource> dataSource;
+@property (nullable, weak) id<NSComboBoxDataSource> dataSource;
 
 /* These methods can only be used when usesDataSource is NO */
 - (void)addItemWithObjectValue:(id)object;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBoxCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBoxCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBoxCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSComboBoxCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSComboBoxCell.h
 	Application Kit
-	Copyright (c) 1996-2016, Apple Inc.
+	Copyright (c) 1996-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSControl.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -154,8 +154,7 @@
 // Use formatters instead.  See -[NSControl formatter] and -[NSControl setFormatter:].
 - (void)setFloatingPointFormat:(BOOL)autoRange left:(NSUInteger)leftDigits right:(NSUInteger)rightDigits NS_DEPRECATED_MAC(10_0, 10_0);
 
-+ (void)setCellClass:(nullable Class)factoryId;
-+ (nullable Class)cellClass;
+@property (class, nullable) Class cellClass;
 
 @property (nullable, strong) __kindof NSCell *cell;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSController.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSController.h
 	Application Kit
-	Copyright (c) 2002-2016, Apple Inc.
+	Copyright (c) 2002-2017, Apple Inc.
 	All rights reserved.
  */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCursor.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,18 +1,19 @@
 /*
 	NSCursor.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
 #import <Foundation/NSObject.h>
 #import <Foundation/NSGeometry.h>
+#import <AppKit/NSApplication.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSColor, NSEvent, NSImage;
 
-#define NSAppKitVersionNumberWithCursorSizeSupport 682.0
+static const NSAppKitVersion NSAppKitVersionNumberWithCursorSizeSupport = 682.0;
 
 @interface NSCursor : NSObject <NSCoding> {
     /*All instance variables are private*/
@@ -28,7 +29,7 @@
 
 /* Returns the application's current cursor. This is not necessarily the cursor that is currently being displayed on the system. If you need the currently displayed cursor, use currentSystemCursor.
 */
-+ (NSCursor *)currentCursor;
+@property (class, readonly, strong) NSCursor *currentCursor;
 
 /* Returns an NSCursor whose image and hot spot match those of the cursor that is currently being displayed on the system, regardless of which application set that cursor. For example, this allows an inactive application to examine the image and hot spot of a cursor set by the active application. This API doesn't care whether the cursor is hidden; it will return an NSCursor whose image matches the cursor you would see if it were visible.
  
@@ -36,26 +37,26 @@
  
  This method returns nil if the currently displayed cursor could not be fetched.
  */
-+ (nullable NSCursor *)currentSystemCursor NS_AVAILABLE_MAC(10_6);
+@property (class, readonly, nullable, strong) NSCursor *currentSystemCursor NS_AVAILABLE_MAC(10_6);
 
-+ (NSCursor *)arrowCursor;
-+ (NSCursor *)IBeamCursor;
-+ (NSCursor *)pointingHandCursor;
-+ (NSCursor *)closedHandCursor;
-+ (NSCursor *)openHandCursor;
-+ (NSCursor *)resizeLeftCursor;
-+ (NSCursor *)resizeRightCursor;
-+ (NSCursor *)resizeLeftRightCursor;
-+ (NSCursor *)resizeUpCursor;
-+ (NSCursor *)resizeDownCursor;
-+ (NSCursor *)resizeUpDownCursor;
-+ (NSCursor *)crosshairCursor;
-+ (NSCursor *)disappearingItemCursor;
-+ (NSCursor *)operationNotAllowedCursor NS_AVAILABLE_MAC(10_5);
-+ (NSCursor *)dragLinkCursor NS_AVAILABLE_MAC(10_6);
-+ (NSCursor *)dragCopyCursor NS_AVAILABLE_MAC(10_6);
-+ (NSCursor *)contextualMenuCursor NS_AVAILABLE_MAC(10_6);
-+ (NSCursor *)IBeamCursorForVerticalLayout NS_AVAILABLE_MAC(10_7);
+@property (class, readonly, strong) NSCursor *arrowCursor;
+@property (class, readonly, strong) NSCursor *IBeamCursor;
+@property (class, readonly, strong) NSCursor *pointingHandCursor;
+@property (class, readonly, strong) NSCursor *closedHandCursor;
+@property (class, readonly, strong) NSCursor *openHandCursor;
+@property (class, readonly, strong) NSCursor *resizeLeftCursor;
+@property (class, readonly, strong) NSCursor *resizeRightCursor;
+@property (class, readonly, strong) NSCursor *resizeLeftRightCursor;
+@property (class, readonly, strong) NSCursor *resizeUpCursor;
+@property (class, readonly, strong) NSCursor *resizeDownCursor;
+@property (class, readonly, strong) NSCursor *resizeUpDownCursor;
+@property (class, readonly, strong) NSCursor *crosshairCursor;
+@property (class, readonly, strong) NSCursor *disappearingItemCursor;
+@property (class, readonly, strong) NSCursor *operationNotAllowedCursor NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, strong) NSCursor *dragLinkCursor NS_AVAILABLE_MAC(10_6);
+@property (class, readonly, strong) NSCursor *dragCopyCursor NS_AVAILABLE_MAC(10_6);
+@property (class, readonly, strong) NSCursor *contextualMenuCursor NS_AVAILABLE_MAC(10_6);
+@property (class, readonly, strong) NSCursor *IBeamCursorForVerticalLayout NS_AVAILABLE_MAC(10_7);
 
 - (instancetype)initWithImage:(NSImage *)newImage hotSpot:(NSPoint)point NS_DESIGNATED_INITIALIZER;
 - (instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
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
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomImageRep.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSCustomImageRep.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomTouchBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomTouchBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomTouchBarItem.h	2016-11-28 23:51:08.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCustomTouchBarItem.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  NSCustomTouchBarItem.h
  Application Kit
- Copyright (c) 2015-2016, Apple Inc.
+ Copyright (c) 2015-2017, Apple Inc.
  All rights reserved.
 */
 
@@ -17,20 +17,21 @@
     NSString *_customizationLabel;
     NSInteger _preferredPopoverTransposerPriority;
     Class _preferredPopoverTransposerClass;
+    CGFloat _preferredZOrder;
 #if !__OBJC2__
-    void *_customTouchBarItemReserved[4] __unused;
+    void *_customTouchBarItemReserved[3] __unused;
 #endif /* !__OBJC2__ */
 }
 
 /*
-    A view to be displayed in the touch bar in the location corresponding to this item. 
+    A view to be displayed in the NSTouchBar in the location corresponding to this item.
     By default, the getter for this property will return this item's view controller's view. If this property is set explicitly, the view controller will be set to nil.
     This property is archived.
 */
 @property (readwrite, strong) __kindof NSView *view;
 
 /*
-    A view controller whose view is to be displayed in the touch bar in the location corresponding to this item.
+    A view controller whose view is to be displayed in the NSTouchBar in the location corresponding to this item.
     By default, this property is nil. When set, this item's view property will automatically return the view associated with this view controller.
     This property is archived.
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSDataAsset.h
 	Application Kit
-	Copyright (c) 2015-2016, Apple Inc.
+	Copyright (c) 2015-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -9,6 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * NSDataAssetName NS_EXTENSIBLE_STRING_ENUM;
+
 /* An NSDataAsset instance provides access to a data entry in an asset catalog such as Images.xcassets. Data entries and image entries in asset catalogs do not share the same namespace. For example, if an asset catalog contains an image entry named @"foo" but no data entry named @"foo", [[NSDataAsset alloc] initWithName:@"foo"] will return nil.
 */
 
@@ -19,12 +21,12 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 /// Equivalent to -initWithName:name bundle:[NSBundle mainBundle];
-- (nullable instancetype)initWithName:(NSString *)name;
+- (nullable instancetype)initWithName:(NSDataAssetName)name;
 /// Create a data asset with the given name from the given bundle. Returns nil if the asset was not found.
-- (nullable instancetype)initWithName:(NSString *)name bundle:(NSBundle *)bundle NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithName:(NSDataAssetName)name bundle:(NSBundle *)bundle NS_DESIGNATED_INITIALIZER;
 
 /// The name used to reference the data asset
-@property (readonly, copy) NSString *name;
+@property (readonly, copy) NSDataAssetName name;
 /// The data for this asset, as stored in the asset catalog
 @property (readonly, copy) NSData *data;
 /// The Uniform Type Identifier for this data object.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePicker.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSDatePicker.h
 	Application Kit
-	Copyright (c) 2004-2016, Apple Inc.
+	Copyright (c) 2004-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -59,7 +59,7 @@
 
 #pragma mark *** Delegate ***
 
-@property (nullable, assign) id<NSDatePickerCellDelegate> delegate;
+@property (nullable, weak) id<NSDatePickerCellDelegate> delegate;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDatePickerCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSDatePickerCell.h
 	Application Kit
-	Copyright (c) 2004-2016, Apple Inc.
+	Copyright (c) 2004-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -54,7 +54,7 @@
         unsigned int forcesLeadingZeroes:1;
         unsigned int wrapsDateComponentArithmetic:1;
     } _dcFlags;
-    id _delegate;
+    __weak id<NSDatePickerCellDelegate> _delegate;
     NSCalendar *_calendar;
     NSLocale *_locale;
     NSTimeZone *_timeZone;
@@ -110,7 +110,7 @@
 
 #pragma mark *** Delegate ***
 
-@property (nullable, assign) id<NSDatePickerCellDelegate> delegate;
+@property (nullable, weak) id<NSDatePickerCellDelegate> delegate;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDictionaryController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDictionaryController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDictionaryController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDictionaryController.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSDictionaryController.h
 	Application Kit
-	Copyright (c) 2002-2016, Apple Inc.
+	Copyright (c) 2002-2017, Apple Inc.
 	All rights reserved.
  */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDockTile.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,16 +1,16 @@
 /*
 	NSDockTile.h
 	Application Kit
-	Copyright (c) 2006-2016, Apple Inc.
+	Copyright (c) 2006-2017, Apple Inc.
 	All rights reserved.
 */
 
 #import <Foundation/NSGeometry.h>
 #import <Foundation/NSObject.h>
 #import <Foundation/NSString.h>
+#import <AppKit/NSApplication.h>
 
-#define NSAppKitVersionNumberWithDockTilePlugInSupport 1001.0
-
+static const NSAppKitVersion NSAppKitVersionNumberWithDockTilePlugInSupport = 1001.0;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -19,7 +19,7 @@
 NS_CLASS_AVAILABLE(10_5, NA)
 @interface NSDockTile : NSObject {
     @private
-    id _owner;
+    __weak id _owner;
     void *_dockContextRef;
     NSView *_contentView;
     NSView *_frameView;
@@ -56,7 +56,7 @@
 
 /* -owner will return NSApp for the application dock tile, or the NSWindow for a mini window dock tile.
 */
-@property (readonly, assign) id owner;
+@property (readonly, weak) id owner;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocument.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,19 +1,21 @@
 /*
 	NSDocument.h
 	Application Kit
-	Copyright (c) 1997-2016, Apple Inc.
+	Copyright (c) 1997-2017, Apple Inc.
 	All rights reserved.
 */
 
+#import <AppKit/NSNib.h>
 #import <AppKit/NSNibDeclarations.h>
 #import <AppKit/NSUserInterfaceValidation.h>
 #import <Foundation/NSArray.h>
 #import <Foundation/NSDictionary.h>
 #import <Foundation/NSFilePresenter.h>
+#import <AppKit/NSPrintInfo.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class NSData, NSDate, NSError, NSFileWrapper, NSMenuItem, NSPageLayout, NSPrintInfo, NSPrintOperation, NSSavePanel, NSUndoManager, NSURL, NSView, NSWindow, NSWindowController;
+@class NSData, NSDate, NSError, NSFileWrapper, NSMenuItem, NSPageLayout, NSPrintInfo, NSPrintOperation, NSSavePanel, NSSharingService, NSSharingServicePicker, NSUndoManager, NSURL, NSView, NSWindow, NSWindowController;
 
 typedef NS_ENUM(NSUInteger, NSDocumentChangeType) {
 
@@ -458,13 +460,13 @@
  
 AppKit invokes this method at a variety of times, and not always on the main thread. For example, -autosaveWithImplicitCancellability:completionHandler: invokes this as part of determining whether the autosaving will be an NSAutosaveInPlaceOperation instead of an NSAutosaveElsewhereOperation. For another example, -canCloseDocumentWithDelegate:shouldCloseSelector:contextInfo: and NSDocumentController's machinery for handling unsaved changes at application termination time both invoke this as part of determining whether alerts about unsaved changes should be presented to the user.
 */
-+ (BOOL)autosavesInPlace NS_AVAILABLE_MAC(10_7);
+@property(class, readonly) BOOL autosavesInPlace NS_AVAILABLE_MAC(10_7);
 
 /* Return YES if the receiving subclass of NSDocument supports Mac OS 10.7 version preservation, NO otherwise. The default implementation of this method returns [self autosavesInPlace]. You can override it and return NO to declare that NSDocument should not preserve old document versions.
 
 Returning NO from this method will disable version browsing and -revertDocumentToSaved:, which rely on version preservation when autosaving in place. Returning YES from this method when +autosavesInPlace returns NO will result in undefined behavior.
  */
-+ (BOOL)preservesVersions NS_AVAILABLE_MAC(10_7);
+@property(class, readonly) BOOL preservesVersions NS_AVAILABLE_MAC(10_7);
 
 /* The action of the Browse Saved Versions menu item in a document-based application. The default implementation causes the document's main window, specified by [self windowForSheet], to enter the Versions browser.
 */
@@ -482,7 +484,7 @@
 
 AppKit invokes this method at a variety of times. For example, when -updateChangeCount is called with NSChangeDone (without NSChangeDiscardable), NSDocument will the next autosave to use NSAutosaveAsOperation and return the document into a draft.
 */
-+ (BOOL)autosavesDrafts NS_AVAILABLE_MAC(10_8);
+@property(class, readonly) BOOL autosavesDrafts NS_AVAILABLE_MAC(10_8);
 
 /* Return the document type that should be used for an autosave operation. The default implementation just returns [self fileType].
 */
@@ -633,11 +635,11 @@
 
 For backward binary compatibility with Mac OS 10.3 and earlier, the default implementation of this method invokes [self printShowingPrintPanel:showPrintPanel] if -printShowingPrintPanel: is overridden. When doing this it uses private functionality to arrange for 1) the print settings to take effect despite the fact that the override of -printShowingPrintPanel: can't possibly know about them, and 2) getting notified when the print operation has been completed, so it can message the delegate at the correct time. Correct messaging of the delegate is necessary for correct handling of the Print Apple event.
 */
-- (void)printDocumentWithSettings:(NSDictionary<NSString *, id> *)printSettings showPrintPanel:(BOOL)showPrintPanel delegate:(nullable id)delegate didPrintSelector:(nullable SEL)didPrintSelector contextInfo:(nullable void *)contextInfo;
+- (void)printDocumentWithSettings:(NSDictionary<NSPrintInfoAttributeKey, id> *)printSettings showPrintPanel:(BOOL)showPrintPanel delegate:(nullable id)delegate didPrintSelector:(nullable SEL)didPrintSelector contextInfo:(nullable void *)contextInfo;
 
 /* Create a print operation that can be run to print the document's current contents, and return it if successful. If not successful, return nil after setting *outError to an NSError that encapsulates the reason why the print operation could not be created. The NSPrintInfo attributes in the passed-in printSettings dictionary should be added to a copy of the document's print info, and the resulting print info should be used for the operation. The default implementation of this method does nothing. You must override it to enable printing in your application.
 */
-- (nullable NSPrintOperation *)printOperationWithSettings:(NSDictionary<NSString *, id> *)printSettings error:(NSError **)outError;
+- (nullable NSPrintOperation *)printOperationWithSettings:(NSDictionary<NSPrintInfoAttributeKey, id> *)printSettings error:(NSError **)outError;
 
 /* Run a print operation, possibly with printing UI presented document-modally. When printing is completed, regardless of success or failure, or has been cancelled, send the message selected by didRunSelector to the delegate, with the contextInfo as the last argument. The method selected by didRunSelector must have the same signature as:
 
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
@@ -713,7 +737,7 @@
 
 /* Return the name of the nib to be used by -makeWindowControllers. The default implementation returns nil. You can override this method to return the name of a nib in your application's resources; the class of the file's owner in that nib must match the class of this object, and the window outlet of the file's owner should be connected to a window. Virtually every subclass of NSDocument has to override either -makeWindowControllers or -windowNibName.
 */
-@property (nullable, readonly, copy) NSString *windowNibName;
+@property (nullable, readonly, copy) NSNibName windowNibName;
 
 /* Be notified that a window controller will or did load a nib with this document as the nib file's owner. The default implementations of these methods do nothing. You can override these methods to do additional setup during the creation of the document's user interface, especially when there's no other reason to create a custom subclass of NSWindowController, so you're not, and you're simply overriding -windowNibName instead of -makeWindowControllers.
 */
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
@@ -1,7 +1,7 @@
 /*
 	NSDocumentController.h
 	Application Kit
-	Copyright (c) 1997-2016, Apple Inc.
+	Copyright (c) 1997-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -29,7 +29,7 @@
     1) Instantiate your NSDocumentController subclass in the application's main nib, or
     2) Allocate and initialize an instance of your subclass in your application delegate's applicationWillFinishLaunching: method.
 */
-+ (__kindof NSDocumentController *)sharedDocumentController;
+@property (class, readonly, strong) __kindof NSDocumentController *sharedDocumentController;
 
 /* The designated initializer. The first instance of NSDocumentController to be allocate and initialized during application launch is used as the shared document controller.
 */
@@ -105,7 +105,7 @@
 */
 - (void)beginOpenPanelWithCompletionHandler:(void (^)(NSArray<NSURL *> * __nullable))completionHandler NS_AVAILABLE_MAC(10_8);
 
-/* Present an open panel, which may or may not be application-modal, to the user, specifying a list of UTIs for openable files. Invoke the completion handler with NSOKButton or NSCancelButton depending on how the user dismisses the panel.
+/* Present an open panel, which will always be non-modal, to the user, specifying a list of UTIs for openable files. Invoke the completion handler with NSOKButton or NSCancelButton depending on how the user dismisses the panel.
 
 You typically would not invoke this method directly. You can override it though if you need to customize the open panel before it gets displayed.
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentScripting.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentScripting.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentScripting.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDocumentScripting.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSDocumentScripting.h
         AppKit Framework
-        Copyright (c) 1997-2016, Apple Inc.
+        Copyright (c) 1997-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSDragging.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -12,6 +12,8 @@
 #import <Foundation/NSGeometry.h>
 #import <limits.h>
 
+#import <AppKit/NSPasteboard.h>
+
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSDraggingItem, NSDraggingSession, NSImage, NSPasteboard, NSView, NSWindow;
@@ -77,7 +79,7 @@
 - (nullable id)draggingSource;
 - (NSInteger)draggingSequenceNumber;
 - (void)slideDraggedImageTo:(NSPoint)screenPoint;
-- (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination;
+- (nullable NSArray<NSString *> *)namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 /* Controls the dragging formation while the drag is over this destination. The default value is the current drag formation. */
 @property NSDraggingFormation draggingFormation NS_AVAILABLE_MAC(10_7);
@@ -96,7 +98,7 @@
 
 /* Enumerate through each dragging item. Any changes made to the properties of the draggingItem are reflected in the drag and are automatically removed when the drag exits. Classes in the provided array must implement the NSPasteboardReading protocol. Cocoa classes that implement this protocol include NSImage, NSString, NSURL, NSColor, NSAttributedString, and NSPasteboardItem. For every item on the pasteboard, each class in the provided array will be queried for the types it can read using -readableTypesForPasteboard:. An instance will be created of the first class found in the provided array whose readable types match a conforming type contained in that pasteboard item. If an Instance is created from the pasteboard item data, it is placed into an NSDraggingItem along with the dragging properties of that item such as the dragging image. The NSDraggingItem is then passed as a parameter to the provided block. Additional search options, such as restricting the search to file URLs with particular content types, can be specified with a search options dictionary.  See the comments for the Pasteboard Reading Options keys in NSPasteboard.h for a full description. Note: all coordinate properties in the NSDraggingItem are in the coordinate system of view. If view is nil, the screen coordinate space is used.
 */
-- (void)enumerateDraggingItemsWithOptions:(NSDraggingItemEnumerationOptions)enumOpts forView:(nullable  NSView *)view classes:(NSArray<Class> *)classArray searchOptions:(NSDictionary<NSString *, id> *)searchOptions usingBlock:(void (^)(NSDraggingItem *draggingItem, NSInteger idx, BOOL *stop))block NS_AVAILABLE_MAC(10_7);
+- (void)enumerateDraggingItemsWithOptions:(NSDraggingItemEnumerationOptions)enumOpts forView:(nullable  NSView *)view classes:(NSArray<Class> *)classArray searchOptions:(NSDictionary<NSPasteboardReadingOptionKey, id> *)searchOptions usingBlock:(void (^)(NSDraggingItem *draggingItem, NSInteger idx, BOOL *stop))block NS_AVAILABLE_MAC(10_7);
 
 @property (readonly) NSSpringLoadingHighlight springLoadingHighlight NS_AVAILABLE_MAC(10_11);
 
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingItem.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingItem.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSDraggingItem.h
 	Application Kit
-	Copyright (c) 2010-2016, Apple Inc.
+	Copyright (c) 2010-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -16,26 +16,27 @@
 @protocol NSPasteboardWriting;
 
 
-APPKIT_EXTERN NSString * const NSDraggingImageComponentIconKey NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSString * const NSDraggingImageComponentLabelKey NS_AVAILABLE_MAC(10_7);
+typedef NSString * NSDraggingImageComponentKey NS_EXTENSIBLE_STRING_ENUM;
+APPKIT_EXTERN NSDraggingImageComponentKey const NSDraggingImageComponentIconKey NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN NSDraggingImageComponentKey const NSDraggingImageComponentLabelKey NS_AVAILABLE_MAC(10_7);
 
 NS_CLASS_AVAILABLE(10_7, NA)
 @interface NSDraggingImageComponent : NSObject {
 @private
-    NSString *_key;
+    NSDraggingImageComponentKey _key;
     id	_contents;
     NSRect _frame;
 }
 
-+ (NSDraggingImageComponent *)draggingImageComponentWithKey:(NSString *)key;
++ (NSDraggingImageComponent *)draggingImageComponentWithKey:(NSDraggingImageComponentKey)key;
 
 /* Designated initializer */
-- (instancetype)initWithKey:(NSString *)key NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithKey:(NSDraggingImageComponentKey)key NS_DESIGNATED_INITIALIZER;
 - (instancetype)init NS_UNAVAILABLE;
 
 /* key must be unique for each component in an NSDraggingItem. You can create your own named components, but the following names have special meaning. NSDraggingImageComponentIconKey is an image of the item being dragged. NSDraggingImageComponentLabelKey represents a textual label associate with the item, for example, a file name.
 */
-@property (copy) NSString *key;
+@property (copy) NSDraggingImageComponentKey key;
 
 /* An object providing the image contents of the component, typically you set an NSImage, but may be anything CALayer accepts.
 */
@@ -62,7 +63,7 @@
 
 /* The designated initializer. When creating an NSDraggingItem the pasteboardWriter must implement the NSPasteboardWriting protocol.
 */
-- (instancetype)initWithPasteboardWriter:(id <NSPasteboardWriting>) pasteboardWriter NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithPasteboardWriter:(id <NSPasteboardWriting>)pasteboardWriter NS_DESIGNATED_INITIALIZER;
 - (instancetype)init NS_UNAVAILABLE;
 
 /* When you create an NSDraggingItem, item is the pasteboardWriter passed to initWithPasteboardWriter. However, when enumerating dragging items in an NSDraggingSession or NSDraggingInfo object, item is not the original pasteboardWriter. It is an instance of one of the classes provided to the enumeration method.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingSession.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingSession.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingSession.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSDraggingSession.h
 	Application Kit
-	Copyright (c) 2010-2016, Apple Inc.
+	Copyright (c) 2010-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -72,7 +72,7 @@
 
 /* Enumerate through each dragging item. Any changes made to the properties of the draggingItem are reflected in the drag when the destination is not overriding them. Classes in the provided array must implement the NSPasteboardReading protocol. Cocoa classes that implement this protocol include NSImage, NSString, NSURL, NSColor, NSAttributedString, and NSPasteboardItem. For every item on the pasteboard, each class in the provided array will be queried for the types it can read using -readableTypesForPasteboard:. An instance will be created of the first class found in the provided array whose readable types match a conforming type contained in that pasteboard item. If an Instance is created from the pasteboard item data, it is placed into an NSDraggingItem along with the dragging properties of that item such as the drag image. The NSDraggingItem is then passed as a parameter to the provided block. Additional search options, such as restricting the search to file URLs with particular content types, can be specified with a search options dictionary.  See the comments for the Pasteboard Reading Options keys in NSPasteboard.h for a full description. Note: all coordinate properties in the NSDraggingItem are in the coordinate system of view. If view is nil, the screen coordinate space is used.
 */
-- (void)enumerateDraggingItemsWithOptions:(NSDraggingItemEnumerationOptions)enumOpts forView:(nullable NSView *)view classes:(NSArray<Class> *)classArray searchOptions:(NSDictionary<NSString *, id> *)searchOptions usingBlock:(void (NS_NOESCAPE ^)(NSDraggingItem *draggingItem, NSInteger idx, BOOL *stop))block;
+- (void)enumerateDraggingItemsWithOptions:(NSDraggingItemEnumerationOptions)enumOpts forView:(nullable NSView *)view classes:(NSArray<Class> *)classArray searchOptions:(NSDictionary<NSPasteboardReadingOptionKey, id> *)searchOptions usingBlock:(void (NS_NOESCAPE ^)(NSDraggingItem *draggingItem, NSInteger idx, BOOL *stop))block;
 @end
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDrawer.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,8 +1,8 @@
 /*
-        NSDrawer.h
-        Application Kit
-        Copyright (c) 1999-2016, Apple Inc.
-        All rights reserved.
+    NSDrawer.h
+    Application Kit
+    Copyright (c) 1999-2017, Apple Inc.
+    All rights reserved.
 */
 
 #import <CoreFoundation/CFDate.h>
@@ -23,15 +23,16 @@
 @protocol NSDrawerDelegate;
 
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
 {
-    /*All instance variables are private*/
+    /* All instance variables are private */
     NSDrawerState 	_drawerState;
     NSDrawerState	_drawerNextState;
     NSRectEdge 		_drawerEdge;
@@ -82,42 +83,29 @@
 
 @end
 
-@interface NSWindow(Drawers)
+@interface NSWindow(NSDrawers)
 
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
 
-/* Note that the size of a drawer is determined partly by its content, partly by
-the size of its parent window.  The size in the direction of the drawer's motion
-is determined by the drawer's content size, and may be manually changed by the
-user within the limits determined by the min and max content sizes (programmatic
-changes are not so limited.)  The size in the transverse direction is determined
-by the size of the parent window, combined with the drawer's leading and trailing
-offsets.  For finer control over the size of the drawer in the transverse direction,
-listen for the parent window's NSWindowDidResizeNotification and then reset the
-leading and/or trailing offsets accordingly.  The one overriding restriction is
-that a drawer can never be larger than its parent, and the sizes of both drawer
-and parent are constrained by this. */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEPSImageRep.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEPSImageRep.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEPSImageRep.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEPSImageRep.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSEPSImageRep.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSErrors.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSErrors.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSErrors.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSErrors.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSErrors.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSEvent.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSEvent.h
     Application Kit
-    Copyright (c) 1994-2016, Apple Inc.
+    Copyright (c) 1994-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -62,29 +62,29 @@
 #endif
 };
 
-static const NSEventType NSLeftMouseDown 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeLeftMouseDown", macosx(10.0, 10.12)) = NSEventTypeLeftMouseDown;
-static const NSEventType NSLeftMouseUp 		API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeLeftMouseUp", macosx(10.0, 10.12)) = NSEventTypeLeftMouseUp;
-static const NSEventType NSRightMouseDown 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeRightMouseDown", macosx(10.0, 10.12)) = NSEventTypeRightMouseDown;
-static const NSEventType NSRightMouseUp		API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeRightMouseUp", macosx(10.0, 10.12)) = NSEventTypeRightMouseUp;
-static const NSEventType NSMouseMoved 		API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeMouseMoved", macosx(10.0, 10.12)) = NSEventTypeMouseMoved;
-static const NSEventType NSLeftMouseDragged	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeLeftMouseDragged", macosx(10.0, 10.12)) = NSEventTypeLeftMouseDragged;
-static const NSEventType NSRightMouseDragged 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeRightMouseDragged", macosx(10.0, 10.12)) = NSEventTypeRightMouseDragged;
-static const NSEventType NSMouseEntered 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeMouseEntered", macosx(10.0, 10.12)) = NSEventTypeMouseEntered;
-static const NSEventType NSMouseExited 		API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeMouseExited", macosx(10.0, 10.12)) = NSEventTypeMouseExited;
-static const NSEventType NSKeyDown 		API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeKeyDown", macosx(10.0, 10.12)) = NSEventTypeKeyDown;
-static const NSEventType NSKeyUp 		API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeKeyUp", macosx(10.0, 10.12)) = NSEventTypeKeyUp;
-static const NSEventType NSFlagsChanged 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeFlagsChanged", macosx(10.0, 10.12)) = NSEventTypeFlagsChanged;
-static const NSEventType NSAppKitDefined 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeAppKitDefined", macosx(10.0, 10.12)) = NSEventTypeAppKitDefined;
-static const NSEventType NSSystemDefined 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeSystemDefined", macosx(10.0, 10.12)) = NSEventTypeSystemDefined;
-static const NSEventType NSApplicationDefined	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeApplicationDefined", macosx(10.0, 10.12)) = NSEventTypeApplicationDefined;
-static const NSEventType NSPeriodic 		API_DEPRECATED_WITH_REPLACEMENT("NSEventTypePeriodic", macosx(10.0, 10.12)) = NSEventTypePeriodic;
-static const NSEventType NSCursorUpdate 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeCursorUpdate", macosx(10.0, 10.12)) = NSEventTypeCursorUpdate;
-static const NSEventType NSScrollWheel 		API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeScrollWheel", macosx(10.0, 10.12)) = NSEventTypeScrollWheel;
-static const NSEventType NSTabletPoint 		API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeTabletPoint", macosx(10.0, 10.12)) = NSEventTypeTabletPoint;
-static const NSEventType NSTabletProximity 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeTabletProximity", macosx(10.0, 10.12)) = NSEventTypeTabletProximity;
-static const NSEventType NSOtherMouseDown	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeOtherMouseDown", macosx(10.0, 10.12)) = NSEventTypeOtherMouseDown;
-static const NSEventType NSOtherMouseUp 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeOtherMouseUp", macosx(10.0, 10.12)) = NSEventTypeOtherMouseUp;
-static const NSEventType NSOtherMouseDragged 	API_DEPRECATED_WITH_REPLACEMENT("NSEventTypeOtherMouseDragged", macosx(10.0, 10.12)) = NSEventTypeOtherMouseDragged;
+static const NSEventType NSLeftMouseDown 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeLeftMouseDown", 10.0, 10.12) = NSEventTypeLeftMouseDown;
+static const NSEventType NSLeftMouseUp 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeLeftMouseUp", 10.0, 10.12) = NSEventTypeLeftMouseUp;
+static const NSEventType NSRightMouseDown 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeRightMouseDown", 10.0, 10.12) = NSEventTypeRightMouseDown;
+static const NSEventType NSRightMouseUp		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeRightMouseUp", 10.0, 10.12) = NSEventTypeRightMouseUp;
+static const NSEventType NSMouseMoved 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeMouseMoved", 10.0, 10.12) = NSEventTypeMouseMoved;
+static const NSEventType NSLeftMouseDragged	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeLeftMouseDragged", 10.0, 10.12) = NSEventTypeLeftMouseDragged;
+static const NSEventType NSRightMouseDragged 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeRightMouseDragged", 10.0, 10.12) = NSEventTypeRightMouseDragged;
+static const NSEventType NSMouseEntered 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeMouseEntered", 10.0, 10.12) = NSEventTypeMouseEntered;
+static const NSEventType NSMouseExited 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeMouseExited", 10.0, 10.12) = NSEventTypeMouseExited;
+static const NSEventType NSKeyDown 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeKeyDown", 10.0, 10.12) = NSEventTypeKeyDown;
+static const NSEventType NSKeyUp 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeKeyUp", 10.0, 10.12) = NSEventTypeKeyUp;
+static const NSEventType NSFlagsChanged 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeFlagsChanged", 10.0, 10.12) = NSEventTypeFlagsChanged;
+static const NSEventType NSAppKitDefined 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeAppKitDefined", 10.0, 10.12) = NSEventTypeAppKitDefined;
+static const NSEventType NSSystemDefined 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeSystemDefined", 10.0, 10.12) = NSEventTypeSystemDefined;
+static const NSEventType NSApplicationDefined	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeApplicationDefined", 10.0, 10.12) = NSEventTypeApplicationDefined;
+static const NSEventType NSPeriodic 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypePeriodic", 10.0, 10.12) = NSEventTypePeriodic;
+static const NSEventType NSCursorUpdate 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeCursorUpdate", 10.0, 10.12) = NSEventTypeCursorUpdate;
+static const NSEventType NSScrollWheel 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeScrollWheel", 10.0, 10.12) = NSEventTypeScrollWheel;
+static const NSEventType NSTabletPoint 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeTabletPoint", 10.0, 10.12) = NSEventTypeTabletPoint;
+static const NSEventType NSTabletProximity 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeTabletProximity", 10.0, 10.12) = NSEventTypeTabletProximity;
+static const NSEventType NSOtherMouseDown	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeOtherMouseDown", 10.0, 10.12) = NSEventTypeOtherMouseDown;
+static const NSEventType NSOtherMouseUp 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeOtherMouseUp", 10.0, 10.12) = NSEventTypeOtherMouseUp;
+static const NSEventType NSOtherMouseDragged 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventTypeOtherMouseDragged", 10.0, 10.12) = NSEventTypeOtherMouseDragged;
 
 
 // For APIs introduced in Mac OS X 10.6 and later, this type is used with NS*Mask constants to indicate the events of interest.
@@ -132,30 +132,30 @@
     
 };
 
-static const NSEventMask NSLeftMouseDownMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskLeftMouseDown", macosx(10.0, 10.12)) = NSEventMaskLeftMouseDown;
-static const NSEventMask NSLeftMouseUpMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskLeftMouseUp", macosx(10.0, 10.12)) = NSEventMaskLeftMouseUp;
-static const NSEventMask NSRightMouseDownMask	 	API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskRightMouseDown", macosx(10.0, 10.12)) = NSEventMaskRightMouseDown;
-static const NSEventMask NSRightMouseUpMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskRightMouseUp", macosx(10.0, 10.12)) = NSEventMaskRightMouseUp;
-static const NSEventMask NSMouseMovedMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskMouseMoved", macosx(10.0, 10.12)) = NSEventMaskMouseMoved;
-static const NSEventMask NSLeftMouseDraggedMask 	API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskLeftMouseDragged", macosx(10.0, 10.12)) = NSEventMaskLeftMouseDragged;
-static const NSEventMask NSRightMouseDraggedMask 	API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskRightMouseDragged", macosx(10.0, 10.12)) = NSEventMaskRightMouseDragged;
-static const NSEventMask NSMouseEnteredMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskMouseEntered", macosx(10.0, 10.12)) = NSEventMaskMouseEntered;
-static const NSEventMask NSMouseExitedMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskMouseExited", macosx(10.0, 10.12)) = NSEventMaskMouseExited;
-static const NSEventMask NSKeyDownMask 			API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskKeyDown", macosx(10.0, 10.12)) = NSEventMaskKeyDown;
-static const NSEventMask NSKeyUpMask 			API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskKeyUp", macosx(10.0, 10.12)) = NSEventMaskKeyUp;
-static const NSEventMask NSFlagsChangedMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskFlagsChanged", macosx(10.0, 10.12)) = NSEventMaskFlagsChanged;
-static const NSEventMask NSAppKitDefinedMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskAppKitDefined", macosx(10.0, 10.12)) = NSEventMaskAppKitDefined;
-static const NSEventMask NSSystemDefinedMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskSystemDefined", macosx(10.0, 10.12)) = NSEventMaskSystemDefined;
-static const NSEventMask NSApplicationDefinedMask 	API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskApplicationDefined", macosx(10.0, 10.12)) = NSEventMaskApplicationDefined;
-static const NSEventMask NSPeriodicMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskPeriodic", macosx(10.0, 10.12)) = NSEventMaskPeriodic;
-static const NSEventMask NSCursorUpdateMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskCursorUpdate", macosx(10.0, 10.12)) = NSEventMaskCursorUpdate;
-static const NSEventMask NSScrollWheelMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskScrollWheel", macosx(10.0, 10.12)) = NSEventMaskScrollWheel;
-static const NSEventMask NSTabletPointMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskTabletPoint", macosx(10.0, 10.12)) = NSEventMaskTabletPoint;
-static const NSEventMask NSTabletProximityMask	 	API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskTabletProximity", macosx(10.0, 10.12)) = NSEventMaskTabletProximity;
-static const NSEventMask NSOtherMouseDownMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskOtherMouseDown", macosx(10.0, 10.12)) = NSEventMaskOtherMouseDown;
-static const NSEventMask NSOtherMouseUpMask 		API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskOtherMouseUp", macosx(10.0, 10.12)) = NSEventMaskOtherMouseUp;
-static const NSEventMask NSOtherMouseDraggedMask 	API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskOtherMouseDragged", macosx(10.0, 10.12)) = NSEventMaskOtherMouseDragged;
-static const NSEventMask NSAnyEventMask			API_DEPRECATED_WITH_REPLACEMENT("NSEventMaskAny", macosx(10.0, 10.12)) = NSUIntegerMax;
+static const NSEventMask NSLeftMouseDownMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskLeftMouseDown", 10.0, 10.12) = NSEventMaskLeftMouseDown;
+static const NSEventMask NSLeftMouseUpMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskLeftMouseUp", 10.0, 10.12) = NSEventMaskLeftMouseUp;
+static const NSEventMask NSRightMouseDownMask	 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskRightMouseDown", 10.0, 10.12) = NSEventMaskRightMouseDown;
+static const NSEventMask NSRightMouseUpMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskRightMouseUp", 10.0, 10.12) = NSEventMaskRightMouseUp;
+static const NSEventMask NSMouseMovedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskMouseMoved", 10.0, 10.12) = NSEventMaskMouseMoved;
+static const NSEventMask NSLeftMouseDraggedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskLeftMouseDragged", 10.0, 10.12) = NSEventMaskLeftMouseDragged;
+static const NSEventMask NSRightMouseDraggedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskRightMouseDragged", 10.0, 10.12) = NSEventMaskRightMouseDragged;
+static const NSEventMask NSMouseEnteredMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskMouseEntered", 10.0, 10.12) = NSEventMaskMouseEntered;
+static const NSEventMask NSMouseExitedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskMouseExited", 10.0, 10.12) = NSEventMaskMouseExited;
+static const NSEventMask NSKeyDownMask 			NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskKeyDown", 10.0, 10.12) = NSEventMaskKeyDown;
+static const NSEventMask NSKeyUpMask 			NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskKeyUp", 10.0, 10.12) = NSEventMaskKeyUp;
+static const NSEventMask NSFlagsChangedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskFlagsChanged", 10.0, 10.12) = NSEventMaskFlagsChanged;
+static const NSEventMask NSAppKitDefinedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskAppKitDefined", 10.0, 10.12) = NSEventMaskAppKitDefined;
+static const NSEventMask NSSystemDefinedMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskSystemDefined", 10.0, 10.12) = NSEventMaskSystemDefined;
+static const NSEventMask NSApplicationDefinedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskApplicationDefined", 10.0, 10.12) = NSEventMaskApplicationDefined;
+static const NSEventMask NSPeriodicMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskPeriodic", 10.0, 10.12) = NSEventMaskPeriodic;
+static const NSEventMask NSCursorUpdateMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskCursorUpdate", 10.0, 10.12) = NSEventMaskCursorUpdate;
+static const NSEventMask NSScrollWheelMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskScrollWheel", 10.0, 10.12) = NSEventMaskScrollWheel;
+static const NSEventMask NSTabletPointMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskTabletPoint", 10.0, 10.12) = NSEventMaskTabletPoint;
+static const NSEventMask NSTabletProximityMask	 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskTabletProximity", 10.0, 10.12) = NSEventMaskTabletProximity;
+static const NSEventMask NSOtherMouseDownMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskOtherMouseDown", 10.0, 10.12) = NSEventMaskOtherMouseDown;
+static const NSEventMask NSOtherMouseUpMask 		NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskOtherMouseUp", 10.0, 10.12) = NSEventMaskOtherMouseUp;
+static const NSEventMask NSOtherMouseDraggedMask 	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskOtherMouseDragged", 10.0, 10.12) = NSEventMaskOtherMouseDragged;
+static const NSEventMask NSAnyEventMask			NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventMaskAny", 10.0, 10.12) = NSUIntegerMax;
 
 #if __LP64__
 NS_INLINE NSEventMask NSEventMaskFromType(NSEventType type) { return (1UL << type); }
@@ -178,15 +178,15 @@
     NSEventModifierFlagDeviceIndependentFlagsMask    = 0xffff0000UL
 };
 
-static const NSEventModifierFlags NSAlphaShiftKeyMask         API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagCapsLock", macosx(10.0, 10.12)) = NSEventModifierFlagCapsLock;
-static const NSEventModifierFlags NSShiftKeyMask              API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagShift", macosx(10.0, 10.12)) = NSEventModifierFlagShift;
-static const NSEventModifierFlags NSControlKeyMask            API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagControl", macosx(10.0, 10.12)) = NSEventModifierFlagControl;
-static const NSEventModifierFlags NSAlternateKeyMask          API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagOption", macosx(10.0, 10.12)) = NSEventModifierFlagOption;
-static const NSEventModifierFlags NSCommandKeyMask            API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagCommand", macosx(10.0, 10.12)) = NSEventModifierFlagCommand;
-static const NSEventModifierFlags NSNumericPadKeyMask         API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagNumericPad", macosx(10.0, 10.12)) = NSEventModifierFlagNumericPad;
-static const NSEventModifierFlags NSHelpKeyMask               API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagHelp", macosx(10.0, 10.12)) = NSEventModifierFlagHelp;
-static const NSEventModifierFlags NSFunctionKeyMask           API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagFunction", macosx(10.0, 10.12)) = NSEventModifierFlagFunction;
-static const NSEventModifierFlags NSDeviceIndependentModifierFlagsMask    API_DEPRECATED_WITH_REPLACEMENT("NSEventModifierFlagDeviceIndependentFlagsMask", macosx(10.0, 10.12)) = NSEventModifierFlagDeviceIndependentFlagsMask;
+static const NSEventModifierFlags NSAlphaShiftKeyMask         NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagCapsLock", 10.0, 10.12) = NSEventModifierFlagCapsLock;
+static const NSEventModifierFlags NSShiftKeyMask              NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagShift", 10.0, 10.12) = NSEventModifierFlagShift;
+static const NSEventModifierFlags NSControlKeyMask            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagControl", 10.0, 10.12) = NSEventModifierFlagControl;
+static const NSEventModifierFlags NSAlternateKeyMask          NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagOption", 10.0, 10.12) = NSEventModifierFlagOption;
+static const NSEventModifierFlags NSCommandKeyMask            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagCommand", 10.0, 10.12) = NSEventModifierFlagCommand;
+static const NSEventModifierFlags NSNumericPadKeyMask         NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagNumericPad", 10.0, 10.12) = NSEventModifierFlagNumericPad;
+static const NSEventModifierFlags NSHelpKeyMask               NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagHelp", 10.0, 10.12) = NSEventModifierFlagHelp;
+static const NSEventModifierFlags NSFunctionKeyMask           NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagFunction", 10.0, 10.12) = NSEventModifierFlagFunction;
+static const NSEventModifierFlags NSDeviceIndependentModifierFlagsMask    NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventModifierFlagDeviceIndependentFlagsMask", 10.0, 10.12) = NSEventModifierFlagDeviceIndependentFlagsMask;
 
 /* pointer types for NSEventTypeTabletProximity events or mouse events with subtype NSEventSubtypeTabletProximity*/
 typedef NS_ENUM(NSUInteger, NSPointingDeviceType) {        
@@ -196,10 +196,10 @@
     NSPointingDeviceTypeEraser      = NX_TABLET_POINTER_ERASER
 };
 
-static const NSPointingDeviceType NSUnknownPointingDevice     API_DEPRECATED_WITH_REPLACEMENT("NSPointingDeviceTypeUnknown", macosx(10.0, 10.12)) = NSPointingDeviceTypeUnknown;
-static const NSPointingDeviceType NSPenPointingDevice         API_DEPRECATED_WITH_REPLACEMENT("NSPointingDeviceTypePen", macosx(10.0, 10.12)) = NSPointingDeviceTypePen;
-static const NSPointingDeviceType NSCursorPointingDevice      API_DEPRECATED_WITH_REPLACEMENT("NSPointingDeviceTypeCursor", macosx(10.0, 10.12)) = NSPointingDeviceTypeCursor;
-static const NSPointingDeviceType NSEraserPointingDevice      API_DEPRECATED_WITH_REPLACEMENT("NSPointingDeviceTypeEraser", macosx(10.0, 10.12)) = NSPointingDeviceTypeEraser;
+static const NSPointingDeviceType NSUnknownPointingDevice     NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypeUnknown", 10.0, 10.12) = NSPointingDeviceTypeUnknown;
+static const NSPointingDeviceType NSPenPointingDevice         NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypePen", 10.0, 10.12) = NSPointingDeviceTypePen;
+static const NSPointingDeviceType NSCursorPointingDevice      NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypeCursor", 10.0, 10.12) = NSPointingDeviceTypeCursor;
+static const NSPointingDeviceType NSEraserPointingDevice      NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPointingDeviceTypeEraser", 10.0, 10.12) = NSPointingDeviceTypeEraser;
 
 /* button masks for NSEventTypeTabletPoint events or mouse events with subtype NSEventSubtypeTabletPoint */
 typedef NS_OPTIONS(NSUInteger, NSEventButtonMask) {
@@ -208,9 +208,9 @@
     NSEventButtonMaskPenUpperSide          = NX_TABLET_BUTTON_PENUPPERSIDEMASK
 };
 
-static const NSEventButtonMask NSPenTipMask                API_DEPRECATED_WITH_REPLACEMENT("NSEventButtonMaskPenTip", macosx(10.0, 10.12)) = NSEventButtonMaskPenTip;
-static const NSEventButtonMask NSPenLowerSideMask          API_DEPRECATED_WITH_REPLACEMENT("NSEventButtonMaskPenLowerSide", macosx(10.0, 10.12)) = NSEventButtonMaskPenLowerSide;
-static const NSEventButtonMask NSPenUpperSideMask          API_DEPRECATED_WITH_REPLACEMENT("NSEventButtonMaskPenUpperSide", macosx(10.0, 10.12)) = NSEventButtonMaskPenUpperSide;
+static const NSEventButtonMask NSPenTipMask                NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventButtonMaskPenTip", 10.0, 10.12) = NSEventButtonMaskPenTip;
+static const NSEventButtonMask NSPenLowerSideMask          NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventButtonMaskPenLowerSide", 10.0, 10.12) = NSEventButtonMaskPenLowerSide;
+static const NSEventButtonMask NSPenUpperSideMask          NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventButtonMaskPenUpperSide", 10.0, 10.12) = NSEventButtonMaskPenUpperSide;
 
 typedef NS_OPTIONS(NSUInteger, NSEventPhase) {
     NSEventPhaseNone        = 0, // event not associated with a phase.
@@ -251,17 +251,17 @@
     NSEventSubtypeTouch  NS_ENUM_AVAILABLE_MAC(10_6)             = NX_SUBTYPE_MOUSE_TOUCH
 };
 
-static const NSEventSubtype NSWindowExposedEventType            API_DEPRECATED_WITH_REPLACEMENT("NSEventSubtypeWindowExposed", macosx(10.0, 10.12)) = NSEventSubtypeWindowExposed;
-static const NSEventSubtype NSApplicationActivatedEventType     API_DEPRECATED_WITH_REPLACEMENT("NSEventSubtypeApplicationActivated", macosx(10.0, 10.12)) = NSEventSubtypeApplicationActivated;
-static const NSEventSubtype NSApplicationDeactivatedEventType   API_DEPRECATED_WITH_REPLACEMENT("NSEventSubtypeApplicationDeactivated", macosx(10.0, 10.12)) = NSEventSubtypeApplicationDeactivated;
-static const NSEventSubtype NSWindowMovedEventType              API_DEPRECATED_WITH_REPLACEMENT("NSEventSubtypeWindowMoved", macosx(10.0, 10.12)) = NSEventSubtypeWindowMoved;
-static const NSEventSubtype NSScreenChangedEventType            API_DEPRECATED_WITH_REPLACEMENT("NSEventSubtypeScreenChanged", macosx(10.0, 10.12)) = NSEventSubtypeScreenChanged;
+static const NSEventSubtype NSWindowExposedEventType            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeWindowExposed", 10.0, 10.12) = NSEventSubtypeWindowExposed;
+static const NSEventSubtype NSApplicationActivatedEventType     NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeApplicationActivated", 10.0, 10.12) = NSEventSubtypeApplicationActivated;
+static const NSEventSubtype NSApplicationDeactivatedEventType   NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeApplicationDeactivated", 10.0, 10.12) = NSEventSubtypeApplicationDeactivated;
+static const NSEventSubtype NSWindowMovedEventType              NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeWindowMoved", 10.0, 10.12) = NSEventSubtypeWindowMoved;
+static const NSEventSubtype NSScreenChangedEventType            NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeScreenChanged", 10.0, 10.12) = NSEventSubtypeScreenChanged;
 static const NSEventSubtype NSAWTEventType                      NS_ENUM_DEPRECATED_MAC(10_10, 10_12, "This subtype no longer exists") = (NSEventSubtype)16;
-static const NSEventSubtype NSPowerOffEventType             API_DEPRECATED_WITH_REPLACEMENT("NSEventSubtypePowerOff", macosx(10.0, 10.12)) = NSEventSubtypePowerOff;
-static const NSEventSubtype NSMouseEventSubtype             API_DEPRECATED_WITH_REPLACEMENT("NSEventSubtypeMouseEvent", macosx(10.0, 10.12)) = NSEventSubtypeMouseEvent;
-static const NSEventSubtype NSTabletPointEventSubtype       API_DEPRECATED_WITH_REPLACEMENT("NSEventSubtypeTabletPoint", macosx(10.0, 10.12)) = NSEventSubtypeTabletPoint;
-static const NSEventSubtype NSTabletProximityEventSubtype   API_DEPRECATED_WITH_REPLACEMENT("NSEventSubtypeTabletProximity", macosx(10.0, 10.12)) = NSEventSubtypeTabletProximity;
-static const NSEventSubtype NSTouchEventSubtype             API_DEPRECATED_WITH_REPLACEMENT("NSEventSubtypeTouch", macosx(10.0, 10.12)) = NSEventSubtypeTouch;
+static const NSEventSubtype NSPowerOffEventType             NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypePowerOff", 10.0, 10.12) = NSEventSubtypePowerOff;
+static const NSEventSubtype NSMouseEventSubtype             NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeMouseEvent", 10.0, 10.12) = NSEventSubtypeMouseEvent;
+static const NSEventSubtype NSTabletPointEventSubtype       NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeTabletPoint", 10.0, 10.12) = NSEventSubtypeTabletPoint;
+static const NSEventSubtype NSTabletProximityEventSubtype   NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeTabletProximity", 10.0, 10.12) = NSEventSubtypeTabletProximity;
+static const NSEventSubtype NSTouchEventSubtype             NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSEventSubtypeTouch", 10.0, 10.12) = NSEventSubtypeTouch;
 
 
 // NSPressureBehavior - The pressure gesture behavior that describes how a pressure gesture behaves and progresses
@@ -322,7 +322,7 @@
     id _WSTimestamp;
     NSTimeInterval _timestamp;
     NSInteger _windowNumber;
-    NSWindow *_window;
+    __weak NSWindow *_window;
     NSGraphicsContext* _context;
     union {
         struct {
@@ -409,7 +409,7 @@
 @property (readonly) NSEventType type;
 @property (readonly) NSEventModifierFlags modifierFlags;
 @property (readonly) NSTimeInterval timestamp;
-@property (nullable, readonly, assign) NSWindow *window;
+@property (readonly, nullable, weak) NSWindow *window;
 @property (readonly) NSInteger windowNumber;
 @property (nullable, readonly, strong) NSGraphicsContext *context NS_DEPRECATED_MAC(10_0, 10_12, "This method always returns nil. If you need access to the current drawing context, use [NSGraphicsContext currentContext] inside of a draw operation.");
 
@@ -488,8 +488,7 @@
 
 /* Enable or disable coalescing of mouse movement events, including mouse moved, mouse dragged, and tablet events.  Coalescing is enabled by default.
 */
-+ (void)setMouseCoalescingEnabled:(BOOL)flag NS_AVAILABLE_MAC(10_5);
-+ (BOOL)isMouseCoalescingEnabled NS_AVAILABLE_MAC(10_5);
+@property (class, getter=isMouseCoalescingEnabled) BOOL mouseCoalescingEnabled NS_AVAILABLE_MAC(10_5);
 
 
 /* This message is valid for events of type NSEventTypeMagnify, on 10.5.2 or later */
@@ -574,7 +573,7 @@
 
 /* Returns the user's preference about using gesture scrolls as a way to track fluid swipes. This value is determined by the Mouse / Trackpad preference panel for the current user. Generally, NSScrollView will check this for you. However, if your app is not using an NSScrollView, or your NSResponder can receive scrollWheel messages without first being sent to an NSScrollView, then you should check this preference before calling -trackSwipeEventWithOptions:dampenAmountThresholdMin:max:usingHandler:
 */
-+ (BOOL)isSwipeTrackingFromScrollEventsEnabled NS_AVAILABLE_MAC(10_7);
+@property (class, readonly, getter=isSwipeTrackingFromScrollEventsEnabled) BOOL swipeTrackingFromScrollEventsEnabled NS_AVAILABLE_MAC(10_7);
 
 /* This method allows easy tracking and UI feedback of scroll events as fluid swipes. Fluid swipes are tracked not only to the end of the physical gesture phase by the user, but also to the completion of any UI animation that should be performed. Using this method allows your implementation to maintain a consistent fluid feel with other applications. Any gesture amount outside of the supplied minimum and maximum dampen amount is pre-dampened for you to provide an elastic feel.
 
@@ -601,20 +600,20 @@
 + (nullable NSEvent *)otherEventWithType:(NSEventType)type location:(NSPoint)location modifierFlags:(NSEventModifierFlags)flags timestamp:(NSTimeInterval)time windowNumber:(NSInteger)wNum context:(nullable NSGraphicsContext* __unused)unusedPassNil subtype:(short)subtype data1:(NSInteger)d1 data2:(NSInteger)d2;
 
 // global mouse coordinates
-+ (NSPoint)mouseLocation;
+@property (class, readonly) NSPoint mouseLocation;
 
 /* modifier keys currently down.  This returns the state of devices combined with synthesized events at the moment, independent of which events have been delivered via the event stream. */
-+ (NSEventModifierFlags)modifierFlags NS_AVAILABLE_MAC(10_6);
+@property (class, readonly) NSEventModifierFlags modifierFlags NS_AVAILABLE_MAC(10_6);
 
 /* mouse buttons currently down.  Returns indices of the mouse buttons currently down.  1 << 0 corresponds to leftMouse, 1 << 1 to rightMouse, and 1 << n, n >= 2 to other mouse buttons.  This returns the state of devices combined with synthesized events at the moment, independent of which events have been delivered via the event stream, so this method is not suitable for tracking. */
-+ (NSUInteger)pressedMouseButtons NS_AVAILABLE_MAC(10_6);
+@property (class, readonly) NSUInteger pressedMouseButtons NS_AVAILABLE_MAC(10_6);
 
 /* the time in which a second click must occur in order to be considered a doubleClick.  This is a system value so overrides will have no effect. */
-+ (NSTimeInterval)doubleClickInterval   NS_AVAILABLE_MAC(10_6);
+@property (class, readonly) NSTimeInterval doubleClickInterval   NS_AVAILABLE_MAC(10_6);
 /* the time for which a key must be held down in order to generate the first key repeat event.  This is a system value so overrides will have no effect. */
-+ (NSTimeInterval)keyRepeatDelay        NS_AVAILABLE_MAC(10_6);
+@property (class, readonly) NSTimeInterval keyRepeatDelay        NS_AVAILABLE_MAC(10_6);
 /* the time between subsequent key repeat events.  This is a system value so overrides will have no effect. */
-+ (NSTimeInterval)keyRepeatInterval     NS_AVAILABLE_MAC(10_6);
+@property (class, readonly) NSTimeInterval keyRepeatInterval     NS_AVAILABLE_MAC(10_6);
 
 /*
    API for monitoring events in other processes, or in your own process. For either +addGlobal or +addLocal, pass an event mask specifying which events you wish to monitor, and a block that will be called with the event to monitor.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseProvider.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSFilePromiseProvider.h
 	Application Kit
-	Copyright (c) 2015-2016, Apple Inc.
+	Copyright (c) 2015-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -22,7 +22,7 @@
     NSString *_fileType;
     NSArray<NSString *> *_reservedA;
     id _reservedB;
-    id <NSFilePromiseProviderDelegate> _delegate;
+    __weak id <NSFilePromiseProviderDelegate> _delegate;
     id _userInfo;
     NSURL *_destinationURL;
     NSInteger _dragggingSequenceNumber;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFilePromiseReceiver.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSFilePromiseReceiver.h
 	Application Kit
-	Copyright (c) 2015-2016, Apple Inc.
+	Copyright (c) 2015-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -37,7 +37,7 @@
 
 /* A view must register what types it accepts via -registerForDraggedTypes:. Use this class method to get the file promise drag types that NSFilePromiseReceiver can accept, in order to register a view to accept promised files.
  */
-+ (NSArray<NSString *> *)readableDraggedTypes;
+@property (class, readonly, copy) NSArray<NSString *> *readableDraggedTypes;
 
 /* The UTI of the file types promised (Note: The count of fileTypes should tell you the number of promised files, however, that is not guaranteed. Historically, some legacy file promisers only list each unique fileType once and write one or more files per type.
  */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFileWrapper.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFileWrapper.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFileWrapper.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFileWrapper.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSFileWrapper.h
         Application Kit
-        Copyright (c) 1995-2016, Apple Inc.
+        Copyright (c) 1995-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFileWrapperExtensions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFileWrapperExtensions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFileWrapperExtensions.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFileWrapperExtensions.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSFileWrapperExtensions.h
 	Application Kit
-	Copyright (c) 2002-2016, Apple Inc.
+	Copyright (c) 2002-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSFont.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -9,41 +9,17 @@
 #import <Foundation/NSString.h> // for NSStringEncoding
 #import <AppKit/AppKitDefines.h>
 #import <AppKit/NSCell.h> // for NSControlSize
+#import <AppKit/NSFontDescriptor.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSFontDescriptor, NSAffineTransform, NSGraphicsContext;
 
-/********* NSGlyph *********/
-/* This is the Application Kit glyph ID.
-*/
-typedef unsigned int NSGlyph;
-
-enum {
-    NSControlGlyph = 0x00FFFFFF, // An NSGlyph value representing control characters (i.e. tab, line breaks, etc)
-    NSNullGlyph = 0x0 // An NSGlyph value representing glyphs removed by the layout process
-};
-
 /********* Font Matrix *********/
 /* This is a font matrix value representing [1 0 0 1 0 0].
 */
 APPKIT_EXTERN const CGFloat * NSFontIdentityMatrix;
 
-/********* Glyph packing *********/
-/* Other glyph packing modes are deprecated.
-*/
-typedef NS_ENUM(NSUInteger, NSMultibyteGlyphPacking) {
-    NSNativeShortGlyphPacking = 5
-};
-
-/********* Screen Font Rendering Mode *********/
-typedef NS_ENUM(NSUInteger, NSFontRenderingMode) {
-    NSFontDefaultRenderingMode = 0, // Determines the actual mode based on the user preference settings
-    NSFontAntialiasedRenderingMode = 1, // Antialiased, floating-point advancements rendering mode (synonym to printerFont)
-    NSFontIntegerAdvancementsRenderingMode = 2, // integer advancements rendering mode
-    NSFontAntialiasedIntegerAdvancementsRenderingMode = 3 // Antialiased, integer advancements rendering mode
-};
-
 NS_AUTOMATED_REFCOUNT_WEAK_UNAVAILABLE
 @interface NSFont : NSObject <NSCopying, NSSecureCoding> {
     /* All instance variables are private */
@@ -98,14 +74,14 @@
 
 /* Following two factory methods return system font with NSFontWeightTrait. Returns the system font object corresponding to fontSize and weight. +monospacedDigitSystemFontOfSize:weight: always return a system font instance with monospaced digit glyphs. It's recommended to use the symbolic weight values declared in NSFontDescriptor.h. Due to sophisticated system font weight matching logic underneath, it's recommended to use this factory method all the time when getting non-standard weight system fonts instead of transforming existing instances via methods like -[NSFontManager convertFont:toSize]. When asked for a missing weight for the running version of OS X, this method returns the nearest heavier weight available if the application is linked against the current or older SDK; otherwise, it returns the nearest lighter weight available.
 */
-+ (NSFont *)systemFontOfSize:(CGFloat)fontSize weight:(CGFloat)weight NS_AVAILABLE_MAC(10_11);
-+ (NSFont *)monospacedDigitSystemFontOfSize:(CGFloat)fontSize weight:(CGFloat)weight NS_AVAILABLE_MAC(10_11);
++ (NSFont *)systemFontOfSize:(CGFloat)fontSize weight:(NSFontWeight)weight NS_AVAILABLE_MAC(10_11);
++ (NSFont *)monospacedDigitSystemFontOfSize:(CGFloat)fontSize weight:(NSFontWeight)weight NS_AVAILABLE_MAC(10_11);
 
 /* UI font size settings
 */
-+ (CGFloat)systemFontSize; // size of the standard System font.
-+ (CGFloat)smallSystemFontSize; // size of standard small System font.
-+ (CGFloat)labelFontSize;	// size of the standard Label Font.
+@property (class, readonly) CGFloat systemFontSize; // size of the standard System font.
+@property (class, readonly) CGFloat smallSystemFontSize; // size of standard small System font.
+@property (class, readonly) CGFloat labelFontSize; // size of the standard Label Font.
 
 + (CGFloat)systemFontSizeForControlSize:(NSControlSize)controlSize;
 
@@ -121,7 +97,6 @@
 /********* Glyph coverage *********/
 @property (readonly) NSUInteger numberOfGlyphs;
 @property (readonly) NSStringEncoding mostCompatibleStringEncoding;
-- (NSGlyph)glyphWithName:(NSString *)name;
 @property (readonly, strong) NSCharacterSet *coveredCharacterSet;
 
 /********* Font instance-wide metrics *********/
@@ -142,24 +117,18 @@
 @property (getter=isFixedPitch, readonly) BOOL fixedPitch;
 
 /********* Glyph metrics *********/
-- (NSRect)boundingRectForGlyph:(NSGlyph)glyph;
-- (NSSize)advancementForGlyph:(NSGlyph)glyph;
+/********* Glyph metrics *********/
+- (NSRect)boundingRectForCGGlyph:(CGGlyph)glyph NS_AVAILABLE_MAC(10_13);
+- (NSSize)advancementForCGGlyph:(CGGlyph)glyph NS_AVAILABLE_MAC(10_13);
 
 // bulk query
-- (void)getBoundingRects:(NSRectArray)bounds forGlyphs:(const NSGlyph *)glyphs count:(NSUInteger)glyphCount;
-- (void)getAdvancements:(NSSizeArray)advancements forGlyphs:(const NSGlyph *)glyphs count:(NSUInteger)glyphCount;
-- (void)getAdvancements:(NSSizeArray)advancements forPackedGlyphs:(const void *)packedGlyphs length:(NSUInteger)length; // only supports NSNativeShortGlyphPacking
+- (void)getBoundingRects:(NSRectArray)bounds forCGGlyphs:(const CGGlyph *)glyphs count:(NSUInteger)glyphCount NS_AVAILABLE_MAC(10_13);
+- (void)getAdvancements:(NSSizeArray)advancements forCGGlyphs:(const CGGlyph *)glyphs count:(NSUInteger)glyphCount NS_AVAILABLE_MAC(10_13);
 
 /********* NSGraphicsContext-related *********/
 - (void)set;
 - (void)setInContext:(NSGraphicsContext *)graphicsContext;
 
-/********* Rendering mode *********/
-@property (readonly, copy) NSFont *printerFont;
-@property (readonly, copy) NSFont *screenFont; // Same as screenFontWithRenderingMode:NSFontDefaultRenderingMode
-- (NSFont *)screenFontWithRenderingMode:(NSFontRenderingMode)renderingMode;
-@property (readonly) NSFontRenderingMode renderingMode;
-
 /********* Vertical mode *********/
 /* Returns a vertical version of the receiver if such a configuration is supported.  Returns the receiver if no vertical variant available.  A vertical font applies appropriate rotation to the text matrix in -setInContext:, returns vertical metrics, and enables the vertical glyph substitution feature by default. */
 @property (readonly, copy) NSFont *verticalFont NS_AVAILABLE_MAC(10_7);
@@ -168,11 +137,6 @@
 @property (getter=isVertical, readonly) BOOL vertical NS_AVAILABLE_MAC(10_7);
 @end
 
-/********* Glyph packing *********/
-/* Take a buffer of NSGlyphs, of some given length, and a packing type, and a place to put some packed glyphs.  Pack up the NSGlyphs according to the NSMultibyteGlyphPacking, null-terminate the bytes, and then put them into the output buffer.  Return the count of bytes output, including the null-terminator.  The output buffer (packedGlyphs) provided by the caller is guaranteed to be at least "count*4+1" bytes long. This function only supports NSNativeShortGlyphPacking on Mac OS X.
-*/
-APPKIT_EXTERN NSInteger NSConvertGlyphsToPackedGlyphs(NSGlyph * __nonnull glBuf, NSInteger count, NSMultibyteGlyphPacking packing, char * __nonnull packedGlyphs);
-
 /********* Notifications *********/
 /* This notification is posted when the antialias threshold is changed by the user.
 */
@@ -182,10 +146,50 @@
 */
 APPKIT_EXTERN NSNotificationName NSFontSetChangedNotification;
 
-NS_ASSUME_NONNULL_END
-
 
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
@@ -1,7 +1,7 @@
 /*
 	NSFontCollection.h
 	Application Kit
-	Copyright (c) 2010-2016, Apple Inc.
+	Copyright (c) 2010-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -33,6 +33,22 @@
 
 
 /*
+ Matching options
+ */
+typedef NSString * NSFontCollectionMatchingOptionKey NS_STRING_ENUM;
+// NSNumber BOOL specifying whether disabled fonts should be included in the list of matching descriptors (YES) or not (NO). When unspecified, CoreText assumes NO. This option is intended only for font management applications. This option will make descriptor matching slower.
+APPKIT_EXTERN NSFontCollectionMatchingOptionKey const NSFontCollectionIncludeDisabledFontsOption NS_AVAILABLE_MAC(10_7);
+
+// NSNumber BOOL controlling whether more than one copy of a font with the same PostScript name should be included in the list of matching descriptors
+APPKIT_EXTERN NSFontCollectionMatchingOptionKey const NSFontCollectionRemoveDuplicatesOption NS_AVAILABLE_MAC(10_7);
+
+// NSNumber BOOL specifying that auto-activation should not be used to find missing fonts
+APPKIT_EXTERN NSFontCollectionMatchingOptionKey const NSFontCollectionDisallowAutoActivationOption NS_AVAILABLE_MAC(10_7);
+
+
+typedef NSString * NSFontCollectionName NS_EXTENSIBLE_STRING_ENUM;
+
+/*
  NSFontCollection - immutable font list
  */
 NS_CLASS_AVAILABLE(10_7, NA)
@@ -45,7 +61,7 @@
 + (NSFontCollection *)fontCollectionWithDescriptors:(NSArray<NSFontDescriptor *> *)queryDescriptors;
 
 // Return a font collection matching all registered fonts
-+ (NSFontCollection *)fontCollectionWithAllAvailableDescriptors;
+@property (class, readonly, copy) NSFontCollection *fontCollectionWithAllAvailableDescriptors;
 
 // Return a collection with fonts for the specified locale.
 + (nullable NSFontCollection *)fontCollectionWithLocale:(NSLocale *)locale;
@@ -63,22 +79,22 @@
  */
 
 // Make the font collection visible by giving it a name
-+ (BOOL)showFontCollection:(NSFontCollection *)collection withName:(NSString *)name visibility:(NSFontCollectionVisibility)visibility error:(NSError **)error;
++ (BOOL)showFontCollection:(NSFontCollection *)collection withName:(NSFontCollectionName)name visibility:(NSFontCollectionVisibility)visibility error:(NSError **)error;
 
 // Remove font collection from view (for a persistent collection, deletes the named font collection from disk)
-+ (BOOL)hideFontCollectionWithName:(NSString *)name visibility:(NSFontCollectionVisibility)visibility error:(NSError **)error;
++ (BOOL)hideFontCollectionWithName:(NSFontCollectionName)name visibility:(NSFontCollectionVisibility)visibility error:(NSError **)error;
 
 // Rename named collection
-+ (BOOL)renameFontCollectionWithName:(NSString *)name visibility:(NSFontCollectionVisibility)visibility toName:(NSString *)name error:(NSError **)error;
++ (BOOL)renameFontCollectionWithName:(NSFontCollectionName)name visibility:(NSFontCollectionVisibility)visibility toName:(NSFontCollectionName)name error:(NSError **)error;
 
 // Named collections visible to this process (array of NSString)
-+ (NSArray<NSString *> *)allFontCollectionNames;
+@property (class, readonly, copy) NSArray<NSFontCollectionName> *allFontCollectionNames;
 
 // Return the specified named collection
-+ (nullable NSFontCollection *)fontCollectionWithName:(NSString *)name;
++ (nullable NSFontCollection *)fontCollectionWithName:(NSFontCollectionName)name;
 
 // Return the specified named collection with specified visibility
-+ (nullable NSFontCollection *)fontCollectionWithName:(NSString *)name visibility:(NSFontCollectionVisibility)visibility;
++ (nullable NSFontCollection *)fontCollectionWithName:(NSFontCollectionName)name visibility:(NSFontCollectionVisibility)visibility;
 
 /*
  Descriptor matching
@@ -94,11 +110,11 @@
 // These are determined at runtime as (matching queryDescriptors - matching exclusionDescriptors).
 // options may be nil or a dictionary containing any combination of {NSFontCollectionIncludeDisabledFontsOption, NSFontCollectionRemoveDuplicatesOption, NSFontCollectionDisallowAutoActivationOption}.
 @property (nullable, readonly, copy) NSArray<NSFontDescriptor *> *matchingDescriptors;
-- (nullable NSArray<NSFontDescriptor *> *)matchingDescriptorsWithOptions:(nullable NSDictionary<NSString *, NSNumber *> *)options;
+- (nullable NSArray<NSFontDescriptor *> *)matchingDescriptorsWithOptions:(nullable NSDictionary<NSFontCollectionMatchingOptionKey, NSNumber *> *)options;
 
 // Return a list of matching descriptors for a particular family
 - (nullable NSArray<NSFontDescriptor *> *)matchingDescriptorsForFamily:(NSString *)family;
-- (nullable NSArray<NSFontDescriptor *> *)matchingDescriptorsForFamily:(NSString *)family options:(nullable NSDictionary<NSString *, NSNumber *> *)options;
+- (nullable NSArray<NSFontDescriptor *> *)matchingDescriptorsForFamily:(NSString *)family options:(nullable NSDictionary<NSFontCollectionMatchingOptionKey, NSNumber *> *)options;
 
 @end
 
@@ -112,16 +128,16 @@
 + (NSMutableFontCollection *)fontCollectionWithDescriptors:(NSArray<NSFontDescriptor *> *)queryDescriptors;
 
 // Return a font collection matching all registered fonts
-+ (NSMutableFontCollection *)fontCollectionWithAllAvailableDescriptors;
+@property (class, readonly, copy) NSMutableFontCollection *fontCollectionWithAllAvailableDescriptors;
 
 // Return a collection with fonts for the specified locale.
 + (NSMutableFontCollection *)fontCollectionWithLocale:(NSLocale *)locale;
 
 // Return the specified named collection
-+ (nullable NSMutableFontCollection *)fontCollectionWithName:(NSString *)name;
++ (nullable NSMutableFontCollection *)fontCollectionWithName:(NSFontCollectionName)name;
 
 // Return the specified named collection with specified visibility
-+ (nullable NSMutableFontCollection *)fontCollectionWithName:(NSString *)name visibility:(NSFontCollectionVisibility)visibility;
++ (nullable NSMutableFontCollection *)fontCollectionWithName:(NSFontCollectionName)name visibility:(NSFontCollectionVisibility)visibility;
 
 @property (nullable, copy) NSArray<NSFontDescriptor *> *queryDescriptors;
 
@@ -136,18 +152,6 @@
 @end
 
 /*
- Matching options
- */
-// NSNumber BOOL specifying whether disabled fonts should be included in the list of matching descriptors (YES) or not (NO). When unspecified, CoreText assumes NO. This option is intended only for font management applications. This option will make descriptor matching slower.
-APPKIT_EXTERN NSString * const NSFontCollectionIncludeDisabledFontsOption NS_AVAILABLE_MAC(10_7);
-
-// NSNumber BOOL controlling whether more than one copy of a font with the same PostScript name should be included in the list of matching descriptors
-APPKIT_EXTERN NSString * const NSFontCollectionRemoveDuplicatesOption NS_AVAILABLE_MAC(10_7);
-
-// NSNumber BOOL specifying that auto-activation should not be used to find missing fonts
-APPKIT_EXTERN NSString * const NSFontCollectionDisallowAutoActivationOption NS_AVAILABLE_MAC(10_7);
-
-/*
  NSFontCollectionDidChangeNotification
  
  This notification is sent to the local notification center when a named, persistent collection is modified.
@@ -156,15 +160,17 @@
 APPKIT_EXTERN NSNotificationName const NSFontCollectionDidChangeNotification NS_AVAILABLE_MAC(10_7);
 
 // Notification user info dictionary keys
-APPKIT_EXTERN NSString * const NSFontCollectionActionKey NS_AVAILABLE_MAC(10_7);			// NSString: action taken
-APPKIT_EXTERN NSString * const NSFontCollectionNameKey NS_AVAILABLE_MAC(10_7);			// NSString: current name of affected collection
-APPKIT_EXTERN NSString * const NSFontCollectionOldNameKey NS_AVAILABLE_MAC(10_7);		// NSString: for NSFontCollectionWasRenamed, previous name of affected collection
-APPKIT_EXTERN NSString * const NSFontCollectionVisibilityKey NS_AVAILABLE_MAC(10_7);		// NSNumber: visibility of affected collection
+typedef NSString * NSFontCollectionUserInfoKey NS_STRING_ENUM;
+APPKIT_EXTERN NSFontCollectionUserInfoKey const NSFontCollectionActionKey NS_AVAILABLE_MAC(10_7);			// NSString: action taken
+APPKIT_EXTERN NSFontCollectionUserInfoKey const NSFontCollectionNameKey NS_AVAILABLE_MAC(10_7);			// NSString: current name of affected collection
+APPKIT_EXTERN NSFontCollectionUserInfoKey const NSFontCollectionOldNameKey NS_AVAILABLE_MAC(10_7);		// NSString: for NSFontCollectionWasRenamed, previous name of affected collection
+APPKIT_EXTERN NSFontCollectionUserInfoKey const NSFontCollectionVisibilityKey NS_AVAILABLE_MAC(10_7);		// NSNumber: visibility of affected collection
 
 // Values for NSFontCollectionAction
-APPKIT_EXTERN NSString * const NSFontCollectionWasShown NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSString * const NSFontCollectionWasHidden NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSString * const NSFontCollectionWasRenamed NS_AVAILABLE_MAC(10_7);
+typedef NSString * NSFontCollectionActionTypeKey NS_STRING_ENUM;
+APPKIT_EXTERN NSFontCollectionActionTypeKey const NSFontCollectionWasShown NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN NSFontCollectionActionTypeKey const NSFontCollectionWasHidden NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN NSFontCollectionActionTypeKey const NSFontCollectionWasRenamed NS_AVAILABLE_MAC(10_7);
 
 /*
  Standard named collections
@@ -172,10 +178,10 @@
  Standard mutable collection names -- these names are included in the list of allFontCollectionNames -- they have special meaning to the
  Cocoa font system and should not be hidden or renamed.
  */
-APPKIT_EXTERN NSString * const NSFontCollectionAllFonts NS_AVAILABLE_MAC(10_7);		// All fonts in the system
-APPKIT_EXTERN NSString * const NSFontCollectionUser NS_AVAILABLE_MAC(10_7);			// Per-user unmodifiable collection
-APPKIT_EXTERN NSString * const NSFontCollectionFavorites NS_AVAILABLE_MAC(10_7);		// Collection of the user's preferred font descriptors
-APPKIT_EXTERN NSString * const NSFontCollectionRecentlyUsed NS_AVAILABLE_MAC(10_7);	// Collection automatically maintained by NSFontManager
+APPKIT_EXTERN NSFontCollectionName const NSFontCollectionAllFonts NS_AVAILABLE_MAC(10_7);		// All fonts in the system
+APPKIT_EXTERN NSFontCollectionName const NSFontCollectionUser NS_AVAILABLE_MAC(10_7);			// Per-user unmodifiable collection
+APPKIT_EXTERN NSFontCollectionName const NSFontCollectionFavorites NS_AVAILABLE_MAC(10_7);		// Collection of the user's preferred font descriptors
+APPKIT_EXTERN NSFontCollectionName const NSFontCollectionRecentlyUsed NS_AVAILABLE_MAC(10_7);	// Collection automatically maintained by NSFontManager
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSFontDescriptor.h
 	Application Kit
-	Copyright (c) 2003-2016, Apple Inc.
+	Copyright (c) 2003-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -21,46 +21,40 @@
 */
 NS_ASSUME_NONNULL_BEGIN
 
-typedef uint32_t NSFontSymbolicTraits;
-
-/* Font appearance info (upper 16 bits of NSFontSymbolicTraits */
-/*!
-    @enum NSFontFamilyClass
-    @abstract Stylistic class values.
-    @discussion NSFontFamilyClass classifies certain stylistic qualities of the font. These values correspond closely to the font class values in the OpenType 'OS/2' table. The class values are bundled in the upper four bits of the NSFontSymbolicTraits and can be accessed via NSFontFamilyClassMask. For specific meaning of each identifier, refer to the OpenType specification.
- */
-enum {
-    NSFontUnknownClass = 0 << 28,
-    NSFontOldStyleSerifsClass = 1 << 28,
-    NSFontTransitionalSerifsClass = 2 << 28,
-    NSFontModernSerifsClass = 3 << 28,
-    NSFontClarendonSerifsClass = 4 << 28,
-    NSFontSlabSerifsClass = 5 << 28,
-    NSFontFreeformSerifsClass = 7 << 28,
-    NSFontSansSerifClass = 8 << 28,
-    NSFontOrnamentalsClass = 9 << 28,
-    NSFontScriptsClass = 10 << 28,
-    NSFontSymbolicClass = 12 << 28
-};	
-typedef uint32_t NSFontFamilyClass;
-
-enum {
-    NSFontFamilyClassMask = 0xF0000000
-};
-
-/* Typeface info (lower 16 bits of NSFontSymbolicTraits */
-enum {
-    NSFontItalicTrait = (1 << 0),
-    NSFontBoldTrait = (1 << 1),
-    NSFontExpandedTrait = (1 << 5), // expanded and condensed traits are mutually exclusive
-    NSFontCondensedTrait = (1 << 6),
-    NSFontMonoSpaceTrait = (1 << 10), // Use fixed-pitch glyphs if available. May have multiple glyph advances (most CJK glyphs may contain two spaces)
-    NSFontVerticalTrait = (1 << 11), // Use vertical glyph variants and metrics
-    NSFontUIOptimizedTrait = (1 << 12) // Synthesize appropriate attributes for UI rendering such as control titles if necessary
-};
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
 
-- (nullable id)objectForKey:(NSString *)attribute;
+- (nullable id)objectForKey:(NSFontDescriptorAttributeName)attribute;
 
-@property (readonly, copy) NSDictionary<NSString *, id> *fontAttributes;
+@property (readonly, copy) NSDictionary<NSFontDescriptorAttributeName, id> *fontAttributes;
 
 /* Instantiation */
-+ (NSFontDescriptor *)fontDescriptorWithFontAttributes:(nullable NSDictionary<NSString *, id> *)attributes;
++ (NSFontDescriptor *)fontDescriptorWithFontAttributes:(nullable NSDictionary<NSFontDescriptorAttributeName, id> *)attributes;
 + (NSFontDescriptor *)fontDescriptorWithName:(NSString *)fontName size:(CGFloat)size;
 + (NSFontDescriptor *)fontDescriptorWithName:(NSString *)fontName matrix:(NSAffineTransform *)matrix;
 
-- (instancetype)initWithFontAttributes:(nullable NSDictionary<NSString *, id> *)attributes;
+- (instancetype)initWithFontAttributes:(nullable NSDictionary<NSFontDescriptorAttributeName, id> *)attributes;
 /* Instance conversion */
 /* Returns "normalized" font descriptors matching the receiver. mandatoryKeys is an NSSet instance containing keys that are required to be identical in order to be matched. mandatoryKeys can be nil.
 */
-- (NSArray<NSFontDescriptor *> *)matchingFontDescriptorsWithMandatoryKeys:(nullable NSSet<NSString *> *)mandatoryKeys;
+- (NSArray<NSFontDescriptor *> *)matchingFontDescriptorsWithMandatoryKeys:(nullable NSSet<NSFontDescriptorAttributeName> *)mandatoryKeys;
 
 /* Returns a "normalized" font descriptor matching the receiver. It is the first element returned from -matchingFontDescriptorsWithMandatoryKeys:. mandatoryKeys is an NSSet instance containing keys that are required to be identical in order to be matched. mandatoryKeys can be nil.
  */
-- (nullable NSFontDescriptor *)matchingFontDescriptorWithMandatoryKeys:(nullable NSSet<NSString *> *)mandatoryKeys NS_AVAILABLE_MAC(10_5);
+- (nullable NSFontDescriptor *)matchingFontDescriptorWithMandatoryKeys:(nullable NSSet<NSFontDescriptorAttributeName> *)mandatoryKeys NS_AVAILABLE_MAC(10_5);
 
-- (NSFontDescriptor *)fontDescriptorByAddingAttributes:(NSDictionary<NSString *, id> *)attributes; // the new attributes take precedence over the existing ones in the receiver
-- (NSFontDescriptor *)fontDescriptorWithSymbolicTraits:(NSFontSymbolicTraits)symbolicTraits;
+- (NSFontDescriptor *)fontDescriptorByAddingAttributes:(NSDictionary<NSFontDescriptorAttributeName, id> *)attributes; // the new attributes take precedence over the existing ones in the receiver
+- (NSFontDescriptor *)fontDescriptorWithSymbolicTraits:(NSFontDescriptorSymbolicTraits)symbolicTraits;
 - (NSFontDescriptor *)fontDescriptorWithSize:(CGFloat)newPointSize;
 - (NSFontDescriptor *)fontDescriptorWithMatrix:(NSAffineTransform *)matrix;
 - (NSFontDescriptor *)fontDescriptorWithFace:(NSString *)newFace;
@@ -106,80 +103,113 @@
 
 /* Predefined font attributes not defined in NSAttributedString.h */
 
-APPKIT_EXTERN NSString * NSFontFamilyAttribute;
-APPKIT_EXTERN NSString * NSFontNameAttribute;
-APPKIT_EXTERN NSString * NSFontFaceAttribute;
-APPKIT_EXTERN NSString * NSFontSizeAttribute; 
-APPKIT_EXTERN NSString * NSFontVisibleNameAttribute; 
-
-APPKIT_EXTERN NSString * NSFontMatrixAttribute                  ; // An NSAffineTransform instance. (default: identity matrix)
-APPKIT_EXTERN NSString * NSFontVariationAttribute               ; // An NSDictionary instance describing variation axis (default: supplied by font)
-APPKIT_EXTERN NSString * NSFontCharacterSetAttribute            ; // An NSCharacterSet instance representing a set of Unicode characters covered by the font. (default: supplied by font)
-APPKIT_EXTERN NSString * NSFontCascadeListAttribute             ; // An NSArray instance. Each member of the array is a sub-descriptor. (default: the system default cascading list for user's locale)
-APPKIT_EXTERN NSString * NSFontTraitsAttribute                  ; // An NSDictionary instance fully describing font traits. (default: supplied by font)
-APPKIT_EXTERN NSString * NSFontFixedAdvanceAttribute            ; // A float represented as an NSNumber. The value overrides glyph advancement specified by the font. (default: 0.0)
-APPKIT_EXTERN NSString * NSFontFeatureSettingsAttribute          NS_AVAILABLE_MAC(10_5); // An array of dictionaries representing non-default font feature settings. Each dictionary contains NSFontFeatureTypeIdentifierKey and NSFontFeatureSelectorIdentifierKey.
-
-APPKIT_EXTERN NSString * NSFontColorAttribute 			NS_DEPRECATED_MAC(10_3, 10_4); // This attribute is obsolete. Use NSForegroundColorAttributeName instead.
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontFamilyAttribute;
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontNameAttribute;
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontFaceAttribute;
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontSizeAttribute;
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontVisibleNameAttribute;
+
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontMatrixAttribute                  ; // An NSAffineTransform instance. (default: identity matrix)
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontVariationAttribute               ; // An NSDictionary instance describing variation axis (default: supplied by font)
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontCharacterSetAttribute            ; // An NSCharacterSet instance representing a set of Unicode characters covered by the font. (default: supplied by font)
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontCascadeListAttribute             ; // An NSArray instance. Each member of the array is a sub-descriptor. (default: the system default cascading list for user's locale)
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontTraitsAttribute                  ; // An NSDictionary instance fully describing font traits. (default: supplied by font)
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontFixedAdvanceAttribute            ; // A float represented as an NSNumber. The value overrides glyph advancement specified by the font. (default: 0.0)
+APPKIT_EXTERN NSFontDescriptorAttributeName NSFontFeatureSettingsAttribute          NS_AVAILABLE_MAC(10_5); // An array of dictionaries representing non-default font feature settings. Each dictionary contains NSFontFeatureTypeIdentifierKey and NSFontFeatureSelectorIdentifierKey.
 
 /* Font traits keys */
 /* This key is used with a trait dictionary to get the symbolic traits value as an NSNumber.
 */
-APPKIT_EXTERN NSString * NSFontSymbolicTrait;
+APPKIT_EXTERN NSFontDescriptorTraitKey NSFontSymbolicTrait;
 
 /* This key is used with a trait dictionary to get the normalized weight value as an NSNumber. The valid value range is from -1.0 to 1.0. The value of 0.0 corresponds to the regular or medium font weight.
 */
-APPKIT_EXTERN NSString * NSFontWeightTrait;
+APPKIT_EXTERN NSFontDescriptorTraitKey NSFontWeightTrait;
 
 /* This key is used with a trait dictionary to get the relative inter-glyph spacing value as an NSNumber. The valid value range is from -1.0 to 1.0. The value of 0.0 corresponds to the regular glyph spacing.
 */
-APPKIT_EXTERN NSString * NSFontWidthTrait;
+APPKIT_EXTERN NSFontDescriptorTraitKey NSFontWidthTrait;
 
 /* This key is used with a trait dictionary to get the relative slant angle value as an NSNumber. The valid value range is from -1.0 to 1.0. The value or 0.0 corresponds to 0 degree clockwise rotation from the vertical and 1.0 corresponds to 30 degrees clockwise rotation.
 */
-APPKIT_EXTERN NSString * NSFontSlantTrait;
+APPKIT_EXTERN NSFontDescriptorTraitKey NSFontSlantTrait;
 
 /* Font variation keys */
 /* This key is used with a variation axis dictionary to get the axis identifier value as an NSNumber.
 */
-APPKIT_EXTERN NSString * NSFontVariationAxisIdentifierKey;
+APPKIT_EXTERN NSFontDescriptorVariationKey NSFontVariationAxisIdentifierKey;
 
 /* This key is used with a variation axis dictionary to get the  minimum axis value as an NSNumber.
 */
-APPKIT_EXTERN NSString * NSFontVariationAxisMinimumValueKey;
+APPKIT_EXTERN NSFontDescriptorVariationKey NSFontVariationAxisMinimumValueKey;
 
 /* This key is used with a variation axis dictionary to get the maximum axis value as an NSNumber.
 */
-APPKIT_EXTERN NSString * NSFontVariationAxisMaximumValueKey;
+APPKIT_EXTERN NSFontDescriptorVariationKey NSFontVariationAxisMaximumValueKey;
 
 /* This key is used with a variation axis dictionary to get the default axis value as an NSNumber.
 */
-APPKIT_EXTERN NSString * NSFontVariationAxisDefaultValueKey;
+APPKIT_EXTERN NSFontDescriptorVariationKey NSFontVariationAxisDefaultValueKey;
 
 /* This key is used with a variation axis dictionary to get the localized variation axis name.
 */
-APPKIT_EXTERN NSString * NSFontVariationAxisNameKey;
+APPKIT_EXTERN NSFontDescriptorVariationKey NSFontVariationAxisNameKey;
 
 /* Font feature keys */
 /* A number object specifying font feature type such as ligature, character shape, etc. Refer to ATS/SFNTLayoutTypes.h for predefined feature types.
  */
-APPKIT_EXTERN NSString * NSFontFeatureTypeIdentifierKey NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSFontDescriptorFeatureKey NSFontFeatureTypeIdentifierKey NS_AVAILABLE_MAC(10_5);
 
 /* A number object specifying font feature selector such as common ligature off, traditional character shape, etc. Refer to ATS/SFNTLayoutTypes.h for predefined feature selectors.
  */
-APPKIT_EXTERN NSString * NSFontFeatureSelectorIdentifierKey NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSFontDescriptorFeatureKey NSFontFeatureSelectorIdentifierKey NS_AVAILABLE_MAC(10_5);
 
 /* Font weight trait */
 /* Predefined symbolic weight values used for NSFontWeightTrait and +[NSFont systemFontOfSize:weight:].
  */
-APPKIT_EXTERN const CGFloat NSFontWeightUltraLight NS_AVAILABLE_MAC(10_11);
-APPKIT_EXTERN const CGFloat NSFontWeightThin NS_AVAILABLE_MAC(10_11);
-APPKIT_EXTERN const CGFloat NSFontWeightLight NS_AVAILABLE_MAC(10_11);
-APPKIT_EXTERN const CGFloat NSFontWeightRegular NS_AVAILABLE_MAC(10_11);
-APPKIT_EXTERN const CGFloat NSFontWeightMedium NS_AVAILABLE_MAC(10_11);
-APPKIT_EXTERN const CGFloat NSFontWeightSemibold NS_AVAILABLE_MAC(10_11);
-APPKIT_EXTERN const CGFloat NSFontWeightBold NS_AVAILABLE_MAC(10_11);
-APPKIT_EXTERN const CGFloat NSFontWeightHeavy NS_AVAILABLE_MAC(10_11);
-APPKIT_EXTERN const CGFloat NSFontWeightBlack NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN const NSFontWeight NSFontWeightUltraLight NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN const NSFontWeight NSFontWeightThin NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN const NSFontWeight NSFontWeightLight NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN const NSFontWeight NSFontWeightRegular NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN const NSFontWeight NSFontWeightMedium NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN const NSFontWeight NSFontWeightSemibold NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN const NSFontWeight NSFontWeightBold NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN const NSFontWeight NSFontWeightHeavy NS_AVAILABLE_MAC(10_11);
+APPKIT_EXTERN const NSFontWeight NSFontWeightBlack NS_AVAILABLE_MAC(10_11);
+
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
@@ -1,7 +1,7 @@
 /*
 	NSFontManager.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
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
@@ -1,7 +1,7 @@
 /*
 	NSFontPanel.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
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
-+ (BOOL)sharedFontPanelExists;
+@property (class, readonly, strong) NSFontPanel *sharedFontPanel;
+@property (class, readonly) BOOL sharedFontPanelExists;
 
 @property (nullable, strong) NSView *accessoryView;
 - (void)setPanelFont:(NSFont *)fontObj isMultiple:(BOOL)flag;
@@ -111,6 +125,7 @@
 @end
 
 
+// The following enum items are deprecated. Use NSFontPanelModeMask instead
 enum {
     NSFontPanelFaceModeMask = 1 << 0,
     NSFontPanelSizeModeMask = 1 << 1,
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSForm.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSForm.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSForm.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSForm.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSForm.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFormCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFormCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFormCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFormCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSFormCell.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGestureRecognizer.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSGestureRecognizer.h
     Application Kit
-    Copyright (c) 2013-2016, Apple Inc.
+    Copyright (c) 2013-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -57,7 +57,7 @@
      -(void)handleGesture;
      -(void)handleGesture:(NSGestureRecognizer*)gestureRecognizer;
 */
-- (instancetype)initWithTarget:(id)target action:(nullable SEL)action NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithTarget:(nullable id)target action:(nullable SEL)action NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
 @property (nullable, weak) id target;
@@ -146,7 +146,7 @@
 - (void)reset;
 
 // same behavior as the equivalent delegate methods, but can be used by subclasses to define class-wide prevention rules
-// for example, a NSTapGestureRecognizer never prevents another NSTapGestureRecognizer with a higher tap count
+// for example, a NSTapGestureRecognizer never prevents another NSClickGestureRecognizer with a higher click count
 - (BOOL)canPreventGestureRecognizer:(NSGestureRecognizer *)preventedGestureRecognizer;
 - (BOOL)canBePreventedByGestureRecognizer:(NSGestureRecognizer *)preventingGestureRecognizer;
 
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
@@ -1,6 +1,6 @@
-/*	
+/*
 	NSGlyphInfo.h
-	Copyright (c) 2002-2016, Apple Inc.
+	Copyright (c) 2002-2017, Apple Inc.
 	All rights reserved.
 */
 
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
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSGradient.h
 	Application Kit
-	Copyright (c) 2006-2016, Apple Inc.
+	Copyright (c) 2006-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphics.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSGraphics.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -12,23 +12,21 @@
 
 @class NSColor, NSView;
 
-/*=== CONSTANTS ===*/
-/* operation types for composite operators */
-/* Constants moved from dpsOpenStep.h */
+/* Operation types for composite operators */
 typedef NS_ENUM(NSUInteger, NSCompositingOperation) {
     /* Porter-Duff compositing operations */
     /* http://www.w3.org/TR/2014/CR-compositing-1-20140220/#porterduffcompositingoperators */
     NSCompositingOperationClear,
-    NSCompositingOperationCopy,		
-    NSCompositingOperationSourceOver,	
-    NSCompositingOperationSourceIn,	
-    NSCompositingOperationSourceOut,	
-    NSCompositingOperationSourceAtop,	
-    NSCompositingOperationDestinationOver,	
-    NSCompositingOperationDestinationIn,	
-    NSCompositingOperationDestinationOut,	
-    NSCompositingOperationDestinationAtop,	
-    NSCompositingOperationXOR,		
+    NSCompositingOperationCopy,
+    NSCompositingOperationSourceOver,
+    NSCompositingOperationSourceIn,
+    NSCompositingOperationSourceOut,
+    NSCompositingOperationSourceAtop,
+    NSCompositingOperationDestinationOver,
+    NSCompositingOperationDestinationIn,
+    NSCompositingOperationDestinationOut,
+    NSCompositingOperationDestinationAtop,
+    NSCompositingOperationXOR,
     NSCompositingOperationPlusDarker,
     NSCompositingOperationHighlight NS_DEPRECATED_MAC(10_0, 10_0, "Use NSCompositingOperationSourceOver instead"),
     NSCompositingOperationPlusLighter,
@@ -56,45 +54,48 @@
 };
 
 
-static const NSCompositingOperation NSCompositeClear API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationClear", macosx(10.0, 10.12)) = NSCompositingOperationClear;
-static const NSCompositingOperation NSCompositeCopy API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationCopy", macosx(10.0, 10.12)) = NSCompositingOperationCopy;
-static const NSCompositingOperation NSCompositeSourceOver API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationSourceOver", macosx(10.0, 10.12)) = NSCompositingOperationSourceOver;
-static const NSCompositingOperation NSCompositeSourceIn API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationSourceIn", macosx(10.0, 10.12)) = NSCompositingOperationSourceIn;
-static const NSCompositingOperation NSCompositeSourceOut API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationSourceOut", macosx(10.0, 10.12)) = NSCompositingOperationSourceOut;
-static const NSCompositingOperation NSCompositeSourceAtop API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationSourceAtop", macosx(10.0, 10.12)) = NSCompositingOperationSourceAtop;
-static const NSCompositingOperation NSCompositeDestinationOver API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationDestinationOver", macosx(10.0, 10.12)) = NSCompositingOperationDestinationOver;
-static const NSCompositingOperation NSCompositeDestinationIn API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationDestinationIn", macosx(10.0, 10.12)) = NSCompositingOperationDestinationIn;
-static const NSCompositingOperation NSCompositeDestinationOut API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationDestinationOut", macosx(10.0, 10.12)) = NSCompositingOperationDestinationOut;
-static const NSCompositingOperation NSCompositeDestinationAtop API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationDestinationAtop", macosx(10.0, 10.12)) = NSCompositingOperationDestinationAtop;
-static const NSCompositingOperation NSCompositeXOR API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationXOR", macosx(10.0, 10.12)) = NSCompositingOperationXOR;
-static const NSCompositingOperation NSCompositePlusDarker API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationPlusDarker", macosx(10.0, 10.12)) = NSCompositingOperationPlusDarker;
-static const NSCompositingOperation NSCompositeHighlight NS_DEPRECATED_MAC(10_0, 10_0, "Use NSCompositingOperationHighlight instead") = NSCompositingOperationHighlight;
-static const NSCompositingOperation NSCompositePlusLighter API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationPlusLighter", macosx(10.0, 10.12)) = NSCompositingOperationPlusLighter;
-static const NSCompositingOperation NSCompositeMultiply	API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationMultiply", macosx(10.0, 10.12)) = NSCompositingOperationMultiply;
-static const NSCompositingOperation NSCompositeScreen API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationScreen", macosx(10.0, 10.12)) = NSCompositingOperationScreen;
-static const NSCompositingOperation NSCompositeOverlay API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationOverlay", macosx(10.0, 10.12)) = NSCompositingOperationOverlay;
-static const NSCompositingOperation NSCompositeDarken API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationDarken", macosx(10.0, 10.12)) = NSCompositingOperationDarken;
-static const NSCompositingOperation NSCompositeLighten API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationLighten", macosx(10.0, 10.12)) = NSCompositingOperationLighten;
-static const NSCompositingOperation NSCompositeColorDodge API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationColorDodge", macosx(10.0, 10.12)) = NSCompositingOperationColorDodge;
-static const NSCompositingOperation NSCompositeColorBurn API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationColorBurn", macosx(10.0, 10.12)) = NSCompositingOperationColorBurn;
-static const NSCompositingOperation NSCompositeSoftLight API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationSoftLight", macosx(10.0, 10.12)) = NSCompositingOperationSoftLight;
-static const NSCompositingOperation NSCompositeHardLight API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationHardLight", macosx(10.0, 10.12)) = NSCompositingOperationHardLight;
-static const NSCompositingOperation NSCompositeDifference API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationDifference", macosx(10.0, 10.12)) = NSCompositingOperationDifference;
-static const NSCompositingOperation NSCompositeExclusion API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationExclusion", macosx(10.0, 10.12)) = NSCompositingOperationExclusion;
-
-static const NSCompositingOperation NSCompositeHue API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationHue", macosx(10.0, 10.12)) = NSCompositingOperationHue;
-static const NSCompositingOperation NSCompositeSaturation API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationSaturation", macosx(10.0, 10.12)) = NSCompositingOperationSaturation;
-static const NSCompositingOperation NSCompositeColor API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationColor", macosx(10.0, 10.12)) = NSCompositingOperationColor;
-static const NSCompositingOperation NSCompositeLuminosity API_DEPRECATED_WITH_REPLACEMENT("NSCompositingOperationLuminosity", macosx(10.0, 10.12)) = NSCompositingOperationLuminosity;
+static const NSCompositingOperation NSCompositeClear NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationClear", 10.0, 10.12) = NSCompositingOperationClear;
+static const NSCompositingOperation NSCompositeCopy NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationCopy", 10.0, 10.12) = NSCompositingOperationCopy;
+static const NSCompositingOperation NSCompositeSourceOver NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceOver", 10.0, 10.12) = NSCompositingOperationSourceOver;
+static const NSCompositingOperation NSCompositeSourceIn NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceIn", 10.0, 10.12) = NSCompositingOperationSourceIn;
+static const NSCompositingOperation NSCompositeSourceOut NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceOut", 10.0, 10.12) = NSCompositingOperationSourceOut;
+static const NSCompositingOperation NSCompositeSourceAtop NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceAtop", 10.0, 10.12) = NSCompositingOperationSourceAtop;
+static const NSCompositingOperation NSCompositeDestinationOver NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationOver", 10.0, 10.12) = NSCompositingOperationDestinationOver;
+static const NSCompositingOperation NSCompositeDestinationIn NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationIn", 10.0, 10.12) = NSCompositingOperationDestinationIn;
+static const NSCompositingOperation NSCompositeDestinationOut NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationOut", 10.0, 10.12) = NSCompositingOperationDestinationOut;
+static const NSCompositingOperation NSCompositeDestinationAtop NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDestinationAtop", 10.0, 10.12) = NSCompositingOperationDestinationAtop;
+static const NSCompositingOperation NSCompositeXOR NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationXOR", 10.0, 10.12) = NSCompositingOperationXOR;
+static const NSCompositingOperation NSCompositePlusDarker NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationPlusDarker", 10.0, 10.12) = NSCompositingOperationPlusDarker;
+static const NSCompositingOperation NSCompositeHighlight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSourceOver", 10.0, 10.0) = NSCompositingOperationHighlight;
+static const NSCompositingOperation NSCompositePlusLighter NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationPlusLighter", 10.0, 10.12) = NSCompositingOperationPlusLighter;
+static const NSCompositingOperation NSCompositeMultiply	NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationMultiply", 10.0, 10.12) = NSCompositingOperationMultiply;
+static const NSCompositingOperation NSCompositeScreen NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationScreen", 10.0, 10.12) = NSCompositingOperationScreen;
+static const NSCompositingOperation NSCompositeOverlay NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationOverlay", 10.0, 10.12) = NSCompositingOperationOverlay;
+static const NSCompositingOperation NSCompositeDarken NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDarken", 10.0, 10.12) = NSCompositingOperationDarken;
+static const NSCompositingOperation NSCompositeLighten NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationLighten", 10.0, 10.12) = NSCompositingOperationLighten;
+static const NSCompositingOperation NSCompositeColorDodge NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationColorDodge", 10.0, 10.12) = NSCompositingOperationColorDodge;
+static const NSCompositingOperation NSCompositeColorBurn NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationColorBurn", 10.0, 10.12) = NSCompositingOperationColorBurn;
+static const NSCompositingOperation NSCompositeSoftLight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSoftLight", 10.0, 10.12) = NSCompositingOperationSoftLight;
+static const NSCompositingOperation NSCompositeHardLight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationHardLight", 10.0, 10.12) = NSCompositingOperationHardLight;
+static const NSCompositingOperation NSCompositeDifference NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationDifference", 10.0, 10.12) = NSCompositingOperationDifference;
+static const NSCompositingOperation NSCompositeExclusion NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationExclusion", 10.0, 10.12) = NSCompositingOperationExclusion;
+
+static const NSCompositingOperation NSCompositeHue NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationHue", 10.0, 10.12) = NSCompositingOperationHue;
+static const NSCompositingOperation NSCompositeSaturation NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationSaturation", 10.0, 10.12) = NSCompositingOperationSaturation;
+static const NSCompositingOperation NSCompositeColor NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationColor", 10.0, 10.12) = NSCompositingOperationColor;
+static const NSCompositingOperation NSCompositeLuminosity NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSCompositingOperationLuminosity", 10.0, 10.12) = NSCompositingOperationLuminosity;
 
 
 
 
-/* types of window backing store */
+/* Types of window backing stores.
+ */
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
@@ -129,21 +130,22 @@
 } NS_ENUM_AVAILABLE_MAC(10_5);
 
 
+typedef NSString * NSColorSpaceName NS_STRING_ENUM;
 /* Predefined colorspace names.
 */
-APPKIT_EXTERN NSString *NSCalibratedWhiteColorSpace;	/* 1.0 == white */
-APPKIT_EXTERN NSString *NSCalibratedRGBColorSpace;
-APPKIT_EXTERN NSString *NSDeviceWhiteColorSpace;	/* 1.0 == white */
-APPKIT_EXTERN NSString *NSDeviceRGBColorSpace;
-APPKIT_EXTERN NSString *NSDeviceCMYKColorSpace;
-APPKIT_EXTERN NSString *NSNamedColorSpace;		/* Used for "catalog" colors */
-APPKIT_EXTERN NSString *NSPatternColorSpace;
-APPKIT_EXTERN NSString *NSCustomColorSpace;		/* Used to indicate a custom gstate in images */
+APPKIT_EXTERN NSColorSpaceName NSCalibratedWhiteColorSpace;	/* 1.0 == white */
+APPKIT_EXTERN NSColorSpaceName NSCalibratedRGBColorSpace;
+APPKIT_EXTERN NSColorSpaceName NSDeviceWhiteColorSpace;	/* 1.0 == white */
+APPKIT_EXTERN NSColorSpaceName NSDeviceRGBColorSpace;
+APPKIT_EXTERN NSColorSpaceName NSDeviceCMYKColorSpace;
+APPKIT_EXTERN NSColorSpaceName NSNamedColorSpace;		/* Used for "catalog" colors */
+APPKIT_EXTERN NSColorSpaceName NSPatternColorSpace;
+APPKIT_EXTERN NSColorSpaceName NSCustomColorSpace;		/* Used to indicate a custom gstate in images */
 
 /* Prefer colorspaces where 1.0 means white.
  */
-APPKIT_EXTERN NSString *NSCalibratedBlackColorSpace     /* 1.0 == black */ NS_DEPRECATED_MAC(10_0, 10_6);	
-APPKIT_EXTERN NSString *NSDeviceBlackColorSpace 	/* 1.0 == black */ NS_DEPRECATED_MAC(10_0, 10_6);
+APPKIT_EXTERN NSColorSpaceName NSCalibratedBlackColorSpace     /* 1.0 == black */ NS_DEPRECATED_MAC(10_0, 10_6);
+APPKIT_EXTERN NSColorSpaceName NSDeviceBlackColorSpace 	/* 1.0 == black */ NS_DEPRECATED_MAC(10_0, 10_6);
 
 
 /* NSWindowDepth defines the values used in setting window depth limits. "0" indicates default depth. Window depths should not be made persistent as they will not be the same across systems. Use the functions NSBitsPerSampleFromDepth(), NSColorSpaceFromDepth(), NSBitsPerPixelFromDepth(), and NSPlanarFromDepth() to extract info from an NSWindowDepth 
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
-
-APPKIT_EXTERN NSWindowDepth NSBestDepth (NSString *colorSpace, NSInteger bps, NSInteger bpp, BOOL planar, BOOL * __nullable exactMatch);
+APPKIT_EXTERN NSWindowDepth NSBestDepth (NSColorSpaceName colorSpace, NSInteger bps, NSInteger bpp, BOOL planar, BOOL * __nullable exactMatch);
 APPKIT_EXTERN BOOL NSPlanarFromDepth (NSWindowDepth depth);
-APPKIT_EXTERN NSString * __nullable NSColorSpaceFromDepth (NSWindowDepth depth);
+APPKIT_EXTERN NSColorSpaceName __nullable NSColorSpaceFromDepth (NSWindowDepth depth);
 APPKIT_EXTERN NSInteger NSBitsPerSampleFromDepth(NSWindowDepth depth);
 APPKIT_EXTERN NSInteger NSBitsPerPixelFromDepth(NSWindowDepth depth);
-APPKIT_EXTERN NSInteger NSNumberOfColorComponents(NSString *colorSpaceName);
+APPKIT_EXTERN NSInteger NSNumberOfColorComponents(NSColorSpaceName colorSpaceName);
 APPKIT_EXTERN const NSWindowDepth *NSAvailableWindowDepths (void); /* 0 terminated */
 
 
@@ -179,18 +179,19 @@
 /* Approximate color gamut for use by NSScreen and NSWindow
  */
 typedef NS_ENUM(NSInteger, NSDisplayGamut) {
-    NSDisplayGamutSRGB NS_SWIFT_NAME(sRGB) = 1,
-    NSDisplayGamutP3 NS_SWIFT_NAME(p3)
+    NSDisplayGamutSRGB = 1,
+    NSDisplayGamutP3 
 } NS_ENUM_AVAILABLE_MAC(10_12);
 
 /* Keys for deviceDescription dictionaries.
 */
-APPKIT_EXTERN NSString *NSDeviceResolution;		/* NSValue containing NSSize, basically dpi */
-APPKIT_EXTERN NSString *NSDeviceColorSpaceName;	/* NSString */
-APPKIT_EXTERN NSString *NSDeviceBitsPerSample;		/* NSValue containing int */
-APPKIT_EXTERN NSString *NSDeviceIsScreen;		/* "YES" or not there */
-APPKIT_EXTERN NSString *NSDeviceIsPrinter;		/* "YES" or not there */
-APPKIT_EXTERN NSString *NSDeviceSize;			/* NSValue containing NSSize */
+typedef NSString * NSDeviceDescriptionKey NS_EXTENSIBLE_STRING_ENUM;
+APPKIT_EXTERN NSDeviceDescriptionKey NSDeviceResolution;		/* NSValue containing NSSize, basically dpi */
+APPKIT_EXTERN NSDeviceDescriptionKey NSDeviceColorSpaceName;	/* NSString */
+APPKIT_EXTERN NSDeviceDescriptionKey NSDeviceBitsPerSample;		/* NSValue containing int */
+APPKIT_EXTERN NSDeviceDescriptionKey NSDeviceIsScreen;		/* "YES" or not there */
+APPKIT_EXTERN NSDeviceDescriptionKey NSDeviceIsPrinter;		/* "YES" or not there */
+APPKIT_EXTERN NSDeviceDescriptionKey NSDeviceSize;			/* NSValue containing NSSize */
 
 
 /* Graphics functions
@@ -214,7 +215,7 @@
 APPKIT_EXTERN void NSDrawButton(NSRect rect, NSRect clipRect);
 APPKIT_EXTERN void NSEraseRect(NSRect rect);
 APPKIT_EXTERN NSColor * __nullable NSReadPixel(NSPoint passedPoint);
-APPKIT_EXTERN void NSDrawBitmap(NSRect rect, NSInteger width, NSInteger height, NSInteger bps, NSInteger spp, NSInteger bpp, NSInteger bpr, BOOL isPlanar, BOOL hasAlpha, NSString *colorSpaceName, const unsigned char *const __nullable data[5]);
+APPKIT_EXTERN void NSDrawBitmap(NSRect rect, NSInteger width, NSInteger height, NSInteger bps, NSInteger spp, NSInteger bpp, NSInteger bpr, BOOL isPlanar, BOOL hasAlpha, NSColorSpaceName colorSpaceName, const unsigned char *const __nullable data[__nonnull 5]);
 
 APPKIT_EXTERN void NSHighlightRect(NSRect rect) NS_DEPRECATED_MAC(10_0, 10_0);
 APPKIT_EXTERN void NSBeep(void);
@@ -266,10 +267,10 @@
 APPKIT_EXTERN void NSShowAnimationEffect(NSAnimationEffect animationEffect, NSPoint centerLocation, NSSize size, __nullable id animationDelegate, __nullable SEL didEndSelector, void * __nullable contextInfo);
 
 /* NSCountWindows, NSWindowList, NSCountWindowsForContext, and NSWindowListForContext are deprecated on Mac OS 10.6 and later.  Use +[NSWindow windowNumbersWithOptions:] instead */
-APPKIT_EXTERN void NSCountWindows(NSInteger *count) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[Window windowNumbersWithOptions:] instead");
-APPKIT_EXTERN void NSWindowList(NSInteger size, NSInteger list[]) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[Window windowNumbersWithOptions:] instead");
-APPKIT_EXTERN void NSCountWindowsForContext(NSInteger context, NSInteger *count) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[Window windowNumbersWithOptions:] instead");
-APPKIT_EXTERN void NSWindowListForContext(NSInteger context, NSInteger size, NSInteger list[]) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[Window windowNumbersWithOptions:] instead");
+APPKIT_EXTERN void NSCountWindows(NSInteger *count) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[NSWindow windowNumbersWithOptions:] instead");
+APPKIT_EXTERN void NSWindowList(NSInteger size, NSInteger list[__nonnull]) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[NSWindow windowNumbersWithOptions:] instead");
+APPKIT_EXTERN void NSCountWindowsForContext(NSInteger context, NSInteger *count) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[NSWindow windowNumbersWithOptions:] instead");
+APPKIT_EXTERN void NSWindowListForContext(NSInteger context, NSInteger size, NSInteger list[__nonnull]) NS_DEPRECATED_MAC(10_0, 10_6, "Use +[NSWindow windowNumbersWithOptions:] instead");
 /* This method does nothing, and is deprecated */
 APPKIT_EXTERN void NSCopyBits(NSInteger srcGState, NSRect srcRect, NSPoint destPoint) NS_DEPRECATED_MAC(10_0, 10_10);
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphicsContext.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphicsContext.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphicsContext.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGraphicsContext.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSGraphicsContext.h
         Application Kit
-        Copyright (c) 1997-2016, Apple Inc.
+        Copyright (c) 1997-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -20,14 +20,14 @@
 @class NSBitmapImageRep;
 
 /* Attributes that can be passed to graphicsContextWithAttributes: method */
-APPKIT_EXTERN NSString * NSGraphicsContextDestinationAttributeName; // Can be an instance of NSWindow, NSMutableData, NSBitmapImageRep, or NSURL.
-
-// Attributes for NSMutableData or NSURL destinations
-APPKIT_EXTERN NSString * NSGraphicsContextRepresentationFormatAttributeName; // Specifies destination file format
+typedef NSString * NSGraphicsContextAttributeKey NS_STRING_ENUM;
+APPKIT_EXTERN NSGraphicsContextAttributeKey NSGraphicsContextDestinationAttributeName; // Can be an instance of NSWindow, NSMutableData, NSBitmapImageRep, or NSURL.
+APPKIT_EXTERN NSGraphicsContextAttributeKey NSGraphicsContextRepresentationFormatAttributeName; // Specifies destination file format. Used only for NSMutableData or NSURL destinations
 
 // Supported file format
-APPKIT_EXTERN NSString * NSGraphicsContextPSFormat;
-APPKIT_EXTERN NSString * NSGraphicsContextPDFFormat;
+typedef NSString * NSGraphicsContextRepresentationFormatName NS_STRING_ENUM;
+APPKIT_EXTERN NSGraphicsContextRepresentationFormatName NSGraphicsContextPSFormat;
+APPKIT_EXTERN NSGraphicsContextRepresentationFormatName NSGraphicsContextPDFFormat;
 
 typedef NS_ENUM(NSUInteger, NSImageInterpolation) {
    NSImageInterpolationDefault = 0,
@@ -41,7 +41,7 @@
 }
 
 // Instantiates from an appropriate concrete subclass depending on NSGraphicsContextDestinationAttributeName attribute
-+ (nullable NSGraphicsContext *)graphicsContextWithAttributes:(NSDictionary<NSString *, id> *)attributes;
++ (nullable NSGraphicsContext *)graphicsContextWithAttributes:(NSDictionary<NSGraphicsContextAttributeKey, id> *)attributes;
 
 // Convenience cover method for [NSGraphicsContext graphicsContextWithAttributes:[NSDictionary dictionaryWithObject:<NSWindow instance> forKey:NSGraphicsContextDestinationAttributeName]]
 + (NSGraphicsContext *)graphicsContextWithWindow:(NSWindow *)window;
@@ -55,8 +55,7 @@
 + (NSGraphicsContext *)graphicsContextWithCGContext:(CGContextRef)graphicsPort flipped:(BOOL)initialFlippedState NS_AVAILABLE_MAC(10_10);
 
 // Setting and identifying the current context in the thread
-+ (nullable NSGraphicsContext *)currentContext;
-+ (void)setCurrentContext:(nullable NSGraphicsContext *)context;
+@property (class, nullable, strong) NSGraphicsContext *currentContext;
 
 // Convenience cover method for [[NSGraphicsContext currentContext] isDrawingToScreen]
 + (BOOL)currentContextDrawingToScreen;
@@ -68,7 +67,7 @@
 + (void)restoreGraphicsState;
 
 // Returns attributes used to create this instance
-@property (nullable, readonly, copy) NSDictionary<NSString *, id> *attributes;
+@property (nullable, readonly, copy) NSDictionary<NSGraphicsContextAttributeKey, id> *attributes;
 
 // Testing the drawing destination
 @property (getter=isDrawingToScreen, readonly) BOOL drawingToScreen;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGridView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGridView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGridView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGridView.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSGridView.h
 	Application Kit
-	Copyright (c) 2015-2016, Apple Inc.
+	Copyright (c) 2015-2017, Apple Inc.
 	All rights reserved.
  */
 
@@ -57,10 +57,11 @@
     NSMutableArray *_rows;
     NSMapTable *_cellTable;
     NSInteger _currentConstraintGeneration;
-    
+#if !__OBJC2__
     id  _reserved __unused;
     id  _reserved2 __unused;
     id  _reserved3 __unused;
+#endif
 }
 
 - (instancetype)initWithFrame:(NSRect)frameRect NS_DESIGNATED_INITIALIZER;
@@ -116,10 +117,11 @@
     NSGridView *_owningGridView;
     NSMutableArray <NSGridCell*> *_cells;
     NSLayoutYAxisAnchor* _top;
-    
+#if !__OBJC2__
     id  _reserved __unused;
     id  _reserved2 __unused;
     id  _reserved3 __unused;
+#endif
     
     NSGridCellPlacement _yPlacement;
     NSGridRowAlignment _rowAlignment;
@@ -157,9 +159,11 @@
     NSGridView *_owningGridView;
     NSLayoutXAxisAnchor *_leading;
     
+#if !__OBJC2__
     id  _reserved __unused;
     id  _reserved2 __unused;
     id  _reserved3 __unused;
+#endif
     
     NSInteger _hasContentInGeneration;
     NSGridCellPlacement _xPlacement;
@@ -189,15 +193,17 @@
 NS_CLASS_AVAILABLE_MAC(10_12)
 @interface NSGridCell : NSObject <NSCoding> {
 @private
-    NSGridRow *_row;
-    NSGridColumn *_column;
+    __weak NSGridRow *_row;
+    __weak NSGridColumn *_column;
     NSView  *_contentView;
     NSGridCell *_headOfMergedCell;
     NSArray<NSLayoutConstraint*> *_customPlacementConstraints;
     
+#if !__OBJC2__
     id  _reserved __unused;
     id  _reserved2 __unused;
     id  _reserved3 __unused;
+#endif
     
     NSGridCellPlacement _xPlacement;
     NSGridCellPlacement _yPlacement;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h	2016-11-28 23:51:04.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGroupTouchBarItem.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,11 +1,13 @@
 /*
  NSGroupTouchBarItem.h
  Application Kit
- Copyright (c) 2015-2016, Apple Inc.
+ Copyright (c) 2015-2017, Apple Inc.
  All rights reserved.
 */
 
 #import <AppKit/NSTouchBarItem.h>
+#import <AppKit/NSUserInterfaceLayout.h>
+#import <AppKit/NSUserInterfaceCompression.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -14,20 +16,41 @@
 @private
     NSTouchBar *_groupTouchBar;
     NSString *_customizationLabel;
+    NSUserInterfaceLayoutDirection _groupUserInterfaceLayoutDirection;
+    struct __gtbiFlags {
+        unsigned int hasAutomaticLayoutDirection:1;
+        unsigned int reserved:31;
+    } _gtbiFlags;
+    id _private;
 #if !__OBJC2__
-    void *_groupTouchBarItemReserved[4] __unused;
+    void *_groupTouchBarItemReserved[1] __unused;
 #endif /* !__OBJC2__ */
 }
 
 /*
-    Returns an autoreleased NSGroupTouchBarItem with a groupTouchBar built from the given items array. Customization is not enabled by default when creating a NSGroupTouchBarItem this way.
+    Returns an autoreleased NSGroupTouchBarItem whose groupTouchBar is built from the given items array.
+    Customization is not enabled by default when creating an NSGroupTouchBarItem this way.
 */
-+ (NSGroupTouchBarItem *)groupItemWithIdentifier:(NSTouchBarItemIdentifier)identifier items:(NSArray<NSTouchBarItem *> *)items;
++ (instancetype)groupItemWithIdentifier:(NSTouchBarItemIdentifier)identifier items:(NSArray<NSTouchBarItem *> *)items;
 
 /*
-    A touch bar, presented seamlessly as part of the touch bar this item is hosted in.
-    This touch bar may have its own principal item, and can be customized (or not) per the normal touch bar customization rules.
-    By default this is an empty touch bar that cannot be customized. This property is archived.
+    Creates a NSGroupTouchBarItem with the allowed compression options provided in the order AppKit defines.
+    Default order: BreakEqualWidths, ReduceMetrics, HideText, HideImages.
+    This should only be used with standard options provided by AppKit. Custom options need to be added using the prioritizedCompressionOptions property.
+ */
++ (instancetype)groupItemWithIdentifier:(NSTouchBarItemIdentifier)identifier items:(NSArray<NSTouchBarItem *> *)items allowedCompressionOptions:(NSUserInterfaceCompressionOptions *)allowedCompressionOptions NS_AVAILABLE_MAC(10_13);
+
+/*
+    Creates a NSGroupTouchBarItem with the appropriate settings to match system style alerts in NSTouchBar.
+    Spacing between items is under control of the client, but in general NSTouchBarItemIdentifierFixedSpaceLarge is recommended anywhere additional spacing is required.
+    The groupUserInterfaceLayoutDirection will be set to [NSApp userInterfaceLayoutDirection].
+ */
++ (instancetype)alertStyleGroupItemWithIdentifier:(NSTouchBarItemIdentifier)identifier NS_AVAILABLE_MAC(10_13);
+
+/*
+    An NSTouchBar, presented seamlessly as part of the NSTouchBar this item is hosted in.
+    The NSTouchBar may have its own principal item, and can be customized (or not) per the normal customization rules.
+    By default this is an empty bar that cannot be customized. This property is archived.
 */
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
@@ -1,7 +1,7 @@
 /*
    NSHapticFeedback.h
    Application Kit
-   Copyright (c) 2015-2016, Apple Inc.
+   Copyright (c) 2015-2017, Apple Inc.
    All rights reserved.
 */
 
@@ -33,7 +33,7 @@
 @interface NSHapticFeedbackManager : NSObject
 /* The most appropriate feedback performer for the current input device, accessibility settings and user preferences. Note: This device may change during the life of your application. Always request the defaultPerformer when you need perform feedback.
  */
-+ (id<NSHapticFeedbackPerformer>)defaultPerformer;
+@property (class, readonly, strong) id<NSHapticFeedbackPerformer> defaultPerformer;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHelpManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHelpManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHelpManager.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSHelpManager.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSHelpManager.h
 	Application Kit
-	Copyright (c) 1995-2016, Apple Inc.
+	Copyright (c) 1995-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -16,6 +16,10 @@
 
 @class NSAttributedString, NSWindow;
 
+typedef NSString * NSHelpBookName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSHelpAnchorName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSHelpManagerContextHelpKey NS_EXTENSIBLE_STRING_ENUM;
+
 @interface NSHelpManager : NSObject
 {
     /*All instance variables are private*/
@@ -28,9 +32,8 @@
     NSBundle		*_helpBundle;
 }
 
-+ (NSHelpManager *)sharedHelpManager;
-+ (void)setContextHelpModeActive:(BOOL)active;
-+ (BOOL)isContextHelpModeActive;
+@property (class, readonly, strong) NSHelpManager *sharedHelpManager;
+@property (class, getter=isContextHelpModeActive) BOOL contextHelpModeActive;
 
 - (void)setContextHelp:(NSAttributedString *)attrString forObject:(id)object;
 - (void)removeContextHelpForObject:(id)object;
@@ -38,8 +41,8 @@
 
 - (BOOL)showContextHelpForObject:(id)object locationHint:(NSPoint)pt;
 
-- (void)openHelpAnchor:(NSString *)anchor inBook:(nullable NSString *)book;
-- (void)findString:(NSString *)query inBook:(nullable NSString *)book;
+- (void)openHelpAnchor:(NSHelpAnchorName)anchor inBook:(nullable NSHelpBookName)book;
+- (void)findString:(NSString *)query inBook:(nullable NSHelpBookName)book;
 
 /* Register one or more help books in the given bundle.  The main bundle is automatically registered by -openHelpAnchor:inBook: and -findString:inBook:.  You can use -registerBooksInBundle: to register help books in a plugin bundle, for example.  The Info.plist in the bundle should contain a help book directory path, which specifies one or more folders containing help books.  Returns NO if the bundle doesn't contain any help books or if registration fails.  Returns YES on successful registration. */
 - (BOOL)registerBooksInBundle:(NSBundle *)bundle NS_AVAILABLE_MAC(10_6);
@@ -58,7 +61,7 @@
 //
 
 @interface NSBundle(NSBundleHelpExtension)
-- (nullable NSAttributedString *)contextHelpForKey:(NSString *)key;	/* return nil if not found */
+- (nullable NSAttributedString *)contextHelpForKey:(NSHelpManagerContextHelpKey)key;	/* return nil if not found */
 @end
 
 //
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2016-11-28 23:51:05.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSImage.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -16,13 +16,16 @@
 #import <AppKit/NSLayoutConstraint.h>
 #import <ApplicationServices/ApplicationServices.h>
 
-#define NS_IMAGE_DECLARES_DESIGNATED_INITIALIZERS APPKIT_SWIFT_SDK_EPOCH_AT_LEAST(2)
-
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSColor, NSImageRep, NSGraphicsContext, NSURL;
 @protocol NSImageDelegate;
 
+typedef NSString * NSImageName NS_EXTENSIBLE_STRING_ENUM;
+
+APPKIT_EXTERN NSImageHintKey const NSImageHintCTM NS_AVAILABLE_MAC(10_6); // value is NSAffineTransform
+APPKIT_EXTERN NSImageHintKey const NSImageHintInterpolation NS_AVAILABLE_MAC(10_6); // value is NSNumber with NSImageInterpolation enum value
+APPKIT_EXTERN NSImageHintKey const NSImageHintUserInterfaceLayoutDirection NS_AVAILABLE_MAC(10_12); // value is NSNumber with NSUserInterfaceLayoutDirection enum value
 
 typedef NS_ENUM(NSUInteger, NSImageLoadStatus) {
     NSImageLoadStatusCompleted,
@@ -50,7 +53,7 @@
 @interface NSImage : NSObject <NSCopying, NSCoding, NSSecureCoding, NSPasteboardReading, NSPasteboardWriting>
 {
     /*All instance variables are private*/
-    NSString *_name;
+    NSImageName _name;
     NSSize _size;
     struct __imageFlags {
 	unsigned int scalable:1;
@@ -80,12 +83,10 @@
     _NSImageAuxiliary *_imageAuxiliary;
 }
 
-+ (nullable NSImage *)imageNamed:(NSString *)name;	/* If this finds & creates the image, only name is saved when archived */
++ (nullable NSImage *)imageNamed:(NSImageName)name;	/* If this finds & creates the image, only name is saved when archived */
 
-#if NS_IMAGE_DECLARES_DESIGNATED_INITIALIZERS
 - (instancetype)initWithSize:(NSSize)size NS_DESIGNATED_INITIALIZER;
 - (instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
-#endif
 
 - (nullable instancetype)initWithData:(NSData *)data;			/* When archived, saves contents */
 - (nullable instancetype)initWithContentsOfFile:(NSString *)fileName;	/* When archived, saves contents */
@@ -102,8 +103,8 @@
 + (NSImage *)imageWithSize:(NSSize)size flipped:(BOOL)drawingHandlerShouldBeCalledWithFlippedContext drawingHandler:(BOOL (^)(NSRect dstRect))drawingHandler NS_AVAILABLE_MAC(10_8);
 
 @property NSSize size;
-- (BOOL)setName:(nullable NSString *)string;
-- (nullable NSString *)name;
+- (BOOL)setName:(nullable NSImageName)string;
+- (nullable NSImageName)name;
 @property (copy) NSColor *backgroundColor;
 @property BOOL usesEPSOnResolutionMismatch;
 @property BOOL prefersColorMatch;
@@ -112,7 +113,7 @@
 
 - (void)drawAtPoint:(NSPoint)point fromRect:(NSRect)fromRect operation:(NSCompositingOperation)op fraction:(CGFloat)delta;
 - (void)drawInRect:(NSRect)rect fromRect:(NSRect)fromRect operation:(NSCompositingOperation)op fraction:(CGFloat)delta;
-- (void)drawInRect:(NSRect)dstSpacePortionRect fromRect:(NSRect)srcSpacePortionRect operation:(NSCompositingOperation)op fraction:(CGFloat)requestedAlpha respectFlipped:(BOOL)respectContextIsFlipped hints:(nullable NSDictionary<NSString *, id> *)hints NS_AVAILABLE_MAC(10_6);
+- (void)drawInRect:(NSRect)dstSpacePortionRect fromRect:(NSRect)srcSpacePortionRect operation:(NSCompositingOperation)op fraction:(CGFloat)requestedAlpha respectFlipped:(BOOL)respectContextIsFlipped hints:(nullable NSDictionary<NSImageHintKey, id> *)hints NS_AVAILABLE_MAC(10_6);
 - (BOOL)drawRepresentation:(NSImageRep *)imageRep inRect:(NSRect)rect;
 
 /* This is exactly equivalent to calling -[image drawInRect:rect fromRect:NSZeroRect operation:NSCompositeSourceOver fraction:1 respectFlipped:YES hints:nil].
@@ -141,12 +142,12 @@
 /* These return union of all the types registered with NSImageRep.
 */
-+ (NSArray<NSString *> *)imageTypes NS_AVAILABLE_MAC(10_5);
-+ (NSArray<NSString *> *)imageUnfilteredTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *imageTypes NS_AVAILABLE_MAC(10_5);
+@property (class, readonly, copy) NSArray<NSString *> *imageUnfilteredTypes NS_AVAILABLE_MAC(10_5);
 
 + (BOOL)canInitWithPasteboard:(NSPasteboard *)pasteboard;
 
@@ -208,15 +209,15 @@
  
  The CGImageRef returned is guaranteed to live as long as the current autorelease pool.  The caller should not release the CGImage.  This is the standard Cocoa convention, but people may not realize that it applies to CFTypes.
  */
-- (nullable CGImageRef)CGImageForProposedRect:(nullable NSRect *)proposedDestRect context:(nullable NSGraphicsContext *)referenceContext hints:(nullable NSDictionary<NSString *, id> *)hints NS_AVAILABLE_MAC(10_6) CF_RETURNS_NOT_RETAINED;
+- (nullable CGImageRef)CGImageForProposedRect:(nullable NSRect *)proposedDestRect context:(nullable NSGraphicsContext *)referenceContext hints:(nullable NSDictionary<NSImageHintKey, id> *)hints NS_AVAILABLE_MAC(10_6) CF_RETURNS_NOT_RETAINED;
 
 /* Select best representation.  The parameters have the same meaning and behavior as in -CGImageForProposedRect:context:hints:.
  */
-- (nullable NSImageRep *)bestRepresentationForRect:(NSRect)rect context:(nullable NSGraphicsContext *)referenceContext hints:(nullable NSDictionary<NSString *, id> *)hints NS_AVAILABLE_MAC(10_6);
+- (nullable NSImageRep *)bestRepresentationForRect:(NSRect)rect context:(nullable NSGraphicsContext *)referenceContext hints:(nullable NSDictionary<NSImageHintKey, id> *)hints NS_AVAILABLE_MAC(10_6);
 
 /* Answers the question, "If you were to draw the image in the passed destination rect in the passed context respecting the passed flippedness with the passed hints, would the test rect in the context intersect a non-transparent portion of the image?"
  */
-- (BOOL)hitTestRect:(NSRect)testRectDestSpace withImageDestinationRect:(NSRect)imageRectDestSpace context:(nullable NSGraphicsContext *)context hints:(nullable NSDictionary<NSString *, id> *)hints flipped:(BOOL)flipped NS_AVAILABLE_MAC(10_6);
+- (BOOL)hitTestRect:(NSRect)testRectDestSpace withImageDestinationRect:(NSRect)imageRectDestSpace context:(nullable NSGraphicsContext *)context hints:(nullable NSDictionary<NSImageHintKey, id> *)hints flipped:(BOOL)flipped NS_AVAILABLE_MAC(10_6);
 
 - (CGFloat)recommendedLayerContentsScale:(CGFloat)preferredContentsScale NS_AVAILABLE_MAC(10_7);
 - (id)layerContentsForContentsScale:(CGFloat)layerContentsScale NS_AVAILABLE_MAC(10_7);
@@ -226,10 +227,6 @@
 
 @end
 
-APPKIT_EXTERN NSString * const NSImageHintCTM NS_AVAILABLE_MAC(10_6); // value is NSAffineTransform
-APPKIT_EXTERN NSString * const NSImageHintInterpolation NS_AVAILABLE_MAC(10_6); // value is NSNumber with NSImageInterpolation enum value
-APPKIT_EXTERN NSString * const NSImageHintUserInterfaceLayoutDirection NS_AVAILABLE_MAC(10_12); // value is NSNumber with NSUserInterfaceLayoutDirection enum value
-
 @protocol NSImageDelegate <NSObject>
 @optional
 
@@ -242,12 +239,12 @@
 @end
 
 @interface NSBundle(NSBundleImageExtension)
-- (nullable NSImage *)imageForResource:(NSString *)name NS_AVAILABLE_MAC(10_7); /* May return nil if no file found */
+- (nullable NSImage *)imageForResource:(NSImageName)name NS_AVAILABLE_MAC(10_7); /* May return nil if no file found */
 
 /* Neither of the following methods can return images with multiple representations in different files (for example, MyImage.png and MyImage@2x.png.) The above method is generally prefered.
  */
-- (nullable NSString *)pathForImageResource:(NSString *)name;	/* May return nil if no file found */
-- (nullable NSURL *)URLForImageResource:(NSString *)name NS_AVAILABLE_MAC(10_6); /* May return nil if no file found */
+- (nullable NSString *)pathForImageResource:(NSImageName)name;	/* May return nil if no file found */
+- (nullable NSURL *)URLForImageResource:(NSImageName)name NS_AVAILABLE_MAC(10_6); /* May return nil if no file found */
 @end
 
 @interface NSImage (NSDeprecated)
@@ -294,195 +291,198 @@
   
  The string value of each symbol is the same as the constant name without the "ImageName" part.  For example, NSImageNameBonjour is @"NSBonjour".  This is documented so that images can be used by name in Interface Builder.
  */
-APPKIT_EXTERN NSString * const NSImageNameQuickLookTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameBluetoothTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameIChatTheaterTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameSlideshowTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameQuickLookTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameBluetoothTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameIChatTheaterTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameSlideshowTemplate NS_AVAILABLE_MAC(10_5);
 
 /*  This image is appropriate on an 'action' button.  An action button is a popup that has the same contents as the contextual menu for a related control.
  */
-APPKIT_EXTERN NSString * const NSImageNameActionTemplate NS_AVAILABLE_MAC(10_5); 
+APPKIT_EXTERN NSImageName const NSImageNameActionTemplate NS_AVAILABLE_MAC(10_5); 
 
 /*  This image can be used as a badge for a 'smart' item.  In 10.5, this and the 'action' image are both gears.  Please avoid using a gear for other situations, and if you do, use custom art.
  */
-APPKIT_EXTERN NSString * const NSImageNameSmartBadgeTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameSmartBadgeTemplate NS_AVAILABLE_MAC(10_5);
 
 /* These images are intended for use in a segmented control for switching view interfaces for another part of the window.
  */
-APPKIT_EXTERN NSString * const NSImageNameIconViewTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameListViewTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameColumnViewTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameFlowViewTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameIconViewTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameListViewTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameColumnViewTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameFlowViewTemplate NS_AVAILABLE_MAC(10_5);
 
-APPKIT_EXTERN NSString * const NSImageNamePathTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNamePathTemplate NS_AVAILABLE_MAC(10_5);
 
 /* Place this image to the right of invalid data.  For example, use it if the user tries to commit a form when it's missing a required name field.
  */
-APPKIT_EXTERN NSString * const NSImageNameInvalidDataFreestandingTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameLockLockedTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameLockUnlockedTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameInvalidDataFreestandingTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameLockLockedTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameLockUnlockedTemplate NS_AVAILABLE_MAC(10_5);
 
 /* Use these images for "go forward" or "go back" functions, as seen in Safari's toolbar.  These images will automatically mirror when the user interface layout direction is right to left.
  */
-APPKIT_EXTERN NSString * const NSImageNameGoForwardTemplate NS_AVAILABLE_MAC(10_12);
-APPKIT_EXTERN NSString * const NSImageNameGoBackTemplate NS_AVAILABLE_MAC(10_12);
+APPKIT_EXTERN NSImageName const NSImageNameGoForwardTemplate NS_AVAILABLE_MAC(10_12);
+APPKIT_EXTERN NSImageName const NSImageNameGoBackTemplate NS_AVAILABLE_MAC(10_12);
 
 /* These images are like GoForward and GoBack except that they always point in the specified direction regardless of layout direction.  See also the right and left facing triangle images.
  */
-APPKIT_EXTERN NSString * const NSImageNameGoRightTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameGoLeftTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameGoRightTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameGoLeftTemplate NS_AVAILABLE_MAC(10_5);
 
 /* Prefer the GoForward and GoBack or GoLeft and GoRight images for situations where they apply.  These generic triangles aren't endorsed for any particular use, but you can use them if you don't have any better art.
  */
-APPKIT_EXTERN NSString * const NSImageNameRightFacingTriangleTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameLeftFacingTriangleTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameRightFacingTriangleTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameLeftFacingTriangleTemplate NS_AVAILABLE_MAC(10_5);
 
-APPKIT_EXTERN NSString * const NSImageNameAddTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameRemoveTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameRevealFreestandingTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameFollowLinkFreestandingTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameEnterFullScreenTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameExitFullScreenTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameStopProgressTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameStopProgressFreestandingTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameRefreshTemplate NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameRefreshFreestandingTemplate NS_AVAILABLE_MAC(10_5);
-
-APPKIT_EXTERN NSString * const NSImageNameBonjour NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameComputer NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameFolderBurnable NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameFolderSmart NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameFolder NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameNetwork NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameAddTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameRemoveTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameRevealFreestandingTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameFollowLinkFreestandingTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameEnterFullScreenTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameExitFullScreenTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameStopProgressTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameStopProgressFreestandingTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameRefreshTemplate NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameRefreshFreestandingTemplate NS_AVAILABLE_MAC(10_5);
+
+APPKIT_EXTERN NSImageName const NSImageNameBonjour NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameComputer NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameFolderBurnable NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameFolderSmart NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameFolder NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameNetwork NS_AVAILABLE_MAC(10_5);
 
 /* NSImageNameDotMac will continue to work for the forseeable future, and will return the same image as NSImageNameMobileMe.
  */
-APPKIT_EXTERN NSString * const NSImageNameDotMac NS_DEPRECATED_MAC(10_5, 10_7);
-APPKIT_EXTERN NSString * const NSImageNameMobileMe NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameDotMac NS_DEPRECATED_MAC(10_5, 10_7);
+APPKIT_EXTERN NSImageName const NSImageNameMobileMe NS_AVAILABLE_MAC(10_6);
 
 /* This image is appropriate as a drag image for multiple items.
  */
-APPKIT_EXTERN NSString * const NSImageNameMultipleDocuments NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameMultipleDocuments NS_AVAILABLE_MAC(10_5);
 
 /* These images are intended for use in toolbars in preference windows.
  */
-APPKIT_EXTERN NSString * const NSImageNameUserAccounts NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNamePreferencesGeneral NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameAdvanced NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameUserAccounts NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNamePreferencesGeneral NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameAdvanced NS_AVAILABLE_MAC(10_5);
 
 /* These images are intended for use in other toolbars.
  */
-APPKIT_EXTERN NSString * const NSImageNameInfo NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameFontPanel NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameColorPanel NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameInfo NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameFontPanel NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameColorPanel NS_AVAILABLE_MAC(10_5);
 
 /* These images are appropriate for use in sharing or permissions interfaces.
  */
-APPKIT_EXTERN NSString * const NSImageNameUser NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameUserGroup NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSImageNameEveryone NS_AVAILABLE_MAC(10_5);  
-APPKIT_EXTERN NSString * const NSImageNameUserGuest NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameUser NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameUserGroup NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSImageName const NSImageNameEveryone NS_AVAILABLE_MAC(10_5);  
+APPKIT_EXTERN NSImageName const NSImageNameUserGuest NS_AVAILABLE_MAC(10_6);
 
 /* These images are the default state images used by NSMenuItem.  Drawing these outside of menus is discouraged.
 */
-APPKIT_EXTERN NSString * const NSImageNameMenuOnStateTemplate NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameMenuMixedStateTemplate NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameMenuOnStateTemplate NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameMenuMixedStateTemplate NS_AVAILABLE_MAC(10_6);
 
 /* The name @"NSApplicationIcon" has been available since Mac OS X 10.0.  The symbol NSImageNameApplicationIcon is new in 10.6.
  */
-APPKIT_EXTERN NSString * const NSImageNameApplicationIcon NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameApplicationIcon NS_AVAILABLE_MAC(10_6);
 
-APPKIT_EXTERN NSString * const NSImageNameTrashEmpty NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameTrashFull NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameHomeTemplate NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameBookmarksTemplate NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameCaution NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameStatusAvailable NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameStatusPartiallyAvailable NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameStatusUnavailable NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameStatusNone NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSImageNameShareTemplate NS_AVAILABLE_MAC(10_8);
-
-/* These images are appropriate for use only in Touch Bar items.
- */
-APPKIT_EXTERN NSString * const NSImageNameTouchBarAddDetailTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarAddTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarAlarmTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarAudioInputMuteTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarAudioInputTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarAudioOutputMuteTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarAudioOutputVolumeHighTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarAudioOutputVolumeLowTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarAudioOutputVolumeMediumTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarAudioOutputVolumeOffTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarBookmarksTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarColorPickerFill NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarColorPickerFont NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarColorPickerStroke NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarCommunicationAudioTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarCommunicationVideoTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarComposeTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarDeleteTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarDownloadTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarEnterFullScreenTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarExitFullScreenTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarFastForwardTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarFolderCopyToTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarFolderMoveToTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarFolderTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarGetInfoTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarGoBackTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarGoDownTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarGoForwardTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarGoUpTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarHistoryTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarIconViewTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarListViewTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarMailTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarNewFolderTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarNewMessageTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarOpenInBrowserTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarPauseTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarPlayheadTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarPlayPauseTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarPlayTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarQuickLookTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarRecordStartTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarRecordStopTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarRefreshTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarRewindTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarRotateLeftTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarRotateRightTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSearchTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarShareTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSidebarTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSkipAhead15SecondsTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSkipAhead30SecondsTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSkipAheadTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSkipBack15SecondsTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSkipBack30SecondsTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSkipBackTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSkipToEndTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSkipToStartTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarSlideshowTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTagIconTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTextBoldTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTextBoxTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTextCenterAlignTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTextItalicTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTextJustifiedAlignTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTextLeftAlignTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTextListTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTextRightAlignTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTextStrikethroughTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarTextUnderlineTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarUserAddTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarUserGroupTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarUserTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTrashEmpty NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameTrashFull NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameHomeTemplate NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameBookmarksTemplate NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameCaution NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameStatusAvailable NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameStatusPartiallyAvailable NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameStatusUnavailable NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameStatusNone NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSImageName const NSImageNameShareTemplate NS_AVAILABLE_MAC(10_8);
+
+/* These images are appropriate for use only in NSTouchBarItems.
+ */
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarAddDetailTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarAddTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarAlarmTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarAudioInputMuteTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarAudioInputTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarAudioOutputMuteTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarAudioOutputVolumeHighTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarAudioOutputVolumeLowTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarAudioOutputVolumeMediumTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarAudioOutputVolumeOffTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarBookmarksTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarColorPickerFill NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarColorPickerFont NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarColorPickerStroke NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarCommunicationAudioTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarCommunicationVideoTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarComposeTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarDeleteTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarDownloadTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarEnterFullScreenTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarExitFullScreenTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarFastForwardTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarFolderCopyToTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarFolderMoveToTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarFolderTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarGetInfoTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarGoBackTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarGoDownTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarGoForwardTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarGoUpTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarHistoryTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarIconViewTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarListViewTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarMailTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarNewFolderTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarNewMessageTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarOpenInBrowserTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarPauseTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarPlayPauseTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarPlayTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarQuickLookTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarRecordStartTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarRecordStopTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarRefreshTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarRewindTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarRotateLeftTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarRotateRightTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSearchTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarShareTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSidebarTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSkipAhead15SecondsTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSkipAhead30SecondsTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSkipAheadTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSkipBack15SecondsTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSkipBack30SecondsTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSkipBackTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSkipToEndTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSkipToStartTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarSlideshowTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTagIconTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTextBoldTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTextBoxTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTextCenterAlignTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTextItalicTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTextJustifiedAlignTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTextLeftAlignTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTextListTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTextRightAlignTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTextStrikethroughTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarTextUnderlineTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarUserAddTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarUserGroupTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarUserTemplate NS_AVAILABLE_MAC(10_12_2);
 
 /* If you have a volume indicator, use NSImageNameTouchBarAudioOutputVolume{Off,Low,Medium,High}Template, which align the speaker correctly.  For volume controls, use NSImageNameTouchBarVolume{Down,Up}Template.
  */
-APPKIT_EXTERN NSString * const NSImageNameTouchBarVolumeDownTemplate NS_AVAILABLE_MAC(10_12_2);
-APPKIT_EXTERN NSString * const NSImageNameTouchBarVolumeUpTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarVolumeDownTemplate NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarVolumeUpTemplate NS_AVAILABLE_MAC(10_12_2);
+
+/* If you have an NSTouchBarItem with a seekable media control, NSImageNameTouchBarPlayheadTemplate is suitable for use in displaying the playhead.
+ */
+APPKIT_EXTERN NSImageName const NSImageNameTouchBarPlayheadTemplate NS_AVAILABLE_MAC(10_12_2);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSImageCell.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageRep.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSImageRep.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -13,6 +13,7 @@
 #import <AppKit/AppKitDefines.h>
 #import <AppKit/NSGraphics.h>
 #import <AppKit/NSColorSpace.h>
+#import <AppKit/NSPasteboard.h>
 #import <AppKit/NSUserInterfaceLayout.h>
 #import <ApplicationServices/ApplicationServices.h>
 
@@ -20,6 +21,8 @@
 
 @class NSPasteboard, NSGraphicsContext, NSURL;
 
+typedef NSString * NSImageHintKey NS_STRING_ENUM;
+
 /* NSImageRepMatchesDevice indicates the value is variable, depending on the output device. It can be passed in (or received back) as the value of bitsPerSample, pixelsWide, and pixelsHigh.
 */
 enum {
@@ -46,7 +49,7 @@
         unsigned int internalLayoutDirection:2;
 	unsigned int gsaved:14;
     } _repFlags;
-    NSString *_colorSpaceName;
+    NSColorSpaceName _colorSpaceName;
     NSSize _size;
     int _pixelsWide;
     int _pixelsHigh;
@@ -60,14 +63,14 @@
 - (BOOL)draw;
 - (BOOL)drawAtPoint:(NSPoint)point;
 - (BOOL)drawInRect:(NSRect)rect;
-- (BOOL)drawInRect:(NSRect)dstSpacePortionRect fromRect:(NSRect)srcSpacePortionRect operation:(NSCompositingOperation)op fraction:(CGFloat)requestedAlpha respectFlipped:(BOOL)respectContextIsFlipped hints:(nullable NSDictionary<NSString *, id> *)hints NS_AVAILABLE_MAC(10_6);
+- (BOOL)drawInRect:(NSRect)dstSpacePortionRect fromRect:(NSRect)srcSpacePortionRect operation:(NSCompositingOperation)op fraction:(CGFloat)requestedAlpha respectFlipped:(BOOL)respectContextIsFlipped hints:(nullable NSDictionary<NSImageHintKey, id> *)hints NS_AVAILABLE_MAC(10_6);
 
 /* Methods to return info about the image. NSImageRep provides storage for all of these; however, it's illegal to set them in some subclasses.
 */
 @property NSSize size;
 @property (getter=hasAlpha) BOOL alpha;
 @property (getter=isOpaque) BOOL opaque;
-@property (copy) NSString *colorSpaceName;
+@property (copy) NSColorSpaceName colorSpaceName;
 @property NSInteger bitsPerSample;
 @property NSInteger pixelsWide;
 @property NSInteger pixelsHigh;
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
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSImageView.h
     Application Kit
-    Copyright (c) 1994-2016, Apple Inc.
+    Copyright (c) 1994-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputManager.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputManager.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSInputManager.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
  */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputServer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputServer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputServer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInputServer.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSInputServer.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -67,7 +67,7 @@
     id _delegate;
 }
 
-- initWithDelegate:(null_unspecified id)delegate name:(null_unspecified NSString *)name NS_DEPRECATED_MAC(10_0, 10_6);
+- (instancetype) initWithDelegate:(null_unspecified id)delegate name:(null_unspecified NSString *)name NS_DEPRECATED_MAC(10_0, 10_6);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInterfaceStyle.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInterfaceStyle.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInterfaceStyle.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSInterfaceStyle.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSInterfaceStyle.h
         Application Kit
-        Copyright (c) 1995-2016, Apple Inc.
+        Copyright (c) 1995-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -9,11 +9,11 @@
 #import <AppKit/AppKitDefines.h>
 
 enum {
-    NSNoInterfaceStyle = 0,    // Default value for a window's interfaceStyle
-    NSNextStepInterfaceStyle = 1, 
-    NSWindows95InterfaceStyle = 2,
-    NSMacintoshInterfaceStyle = 3
-} NS_ENUM_DEPRECATED_MAC(10_0, 10_8);
+    NSNoInterfaceStyle NS_ENUM_DEPRECATED_MAC(10_0, 10_8) = 0,    // Default value for a window's interfaceStyle
+    NSNextStepInterfaceStyle NS_ENUM_DEPRECATED_MAC(10_0, 10_8) = 1,
+    NSWindows95InterfaceStyle NS_ENUM_DEPRECATED_MAC(10_0, 10_8) = 2,
+    NSMacintoshInterfaceStyle NS_ENUM_DEPRECATED_MAC(10_0, 10_8) = 3
+};
 typedef NSUInteger NSInterfaceStyle NS_DEPRECATED_MAC(10_0, 10_8); // Deprecated in 10.8
 
 APPKIT_EXTERN NSInterfaceStyle NSInterfaceStyleForKey(NSString *key, NSResponder *responder) NS_DEPRECATED_MAC(10_0, 10_8);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSItemProvider.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSItemProvider.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSItemProvider.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSItemProvider.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSItemProvider.h
 	Application Kit
-	Copyright (c) 2014-2016, Apple Inc.
+	Copyright (c) 2014-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSKeyValueBinding.h
 	Application Kit
-	Copyright (c) 2002-2016, Apple Inc.
+	Copyright (c) 2002-2017, Apple Inc.
 	All rights reserved.
  */
 
@@ -21,25 +21,29 @@
 
 APPKIT_EXTERN BOOL NSIsControllerMarker(__nullable id object);
 
+typedef NSString * NSBindingName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSBindingOption NS_STRING_ENUM;
+
 // keys for the returned dictionary of -infoForBinding:
-APPKIT_EXTERN NSString * NSObservedObjectKey;
-APPKIT_EXTERN NSString * NSObservedKeyPathKey;
-APPKIT_EXTERN NSString * NSOptionsKey;
+typedef NSString * NSBindingInfoKey NS_STRING_ENUM;
+APPKIT_EXTERN NSBindingInfoKey NSObservedObjectKey;
+APPKIT_EXTERN NSBindingInfoKey NSObservedKeyPathKey;
+APPKIT_EXTERN NSBindingInfoKey NSOptionsKey;
 
 @interface NSObject (NSKeyValueBindingCreation)
 
-+ (void)exposeBinding:(NSString *)binding;    // bindings specified here will be exposed automatically in -exposedBindings (unless implementations explicitly filter them out, for example in subclasses)
-@property (readonly, copy) NSArray<NSString *> *exposedBindings;   // for a new key exposed through this method, the default implementation simply falls back to key-value coding
-- (nullable Class)valueClassForBinding:(NSString *)binding;    // optional - mostly for matching transformers
++ (void)exposeBinding:(NSBindingName)binding;    // bindings specified here will be exposed automatically in -exposedBindings (unless implementations explicitly filter them out, for example in subclasses)
+@property (readonly, copy) NSArray<NSBindingName> *exposedBindings;   // for a new key exposed through this method, the default implementation simply falls back to key-value coding
+- (nullable Class)valueClassForBinding:(NSBindingName)binding;    // optional - mostly for matching transformers
 
 /* Bindings are considered to be a property of the object which is bound (the object the following two methods are sent to) and all information related to bindings should be retained by the object; all standard bindings on AppKit objects (views, cells, table columns, controllers) unbind their bindings automatically when they are released, but if you create key-value bindings for other kind of objects, you need to make sure that you remove those bindings when you release them (observed objects don't retain their observers, so controllers/model objects might continue referencing and messaging the objects that was bound to them).
 */
-- (void)bind:(NSString *)binding toObject:(id)observable withKeyPath:(NSString *)keyPath options:(nullable NSDictionary<NSString *, id> *)options;    // placeholders and value transformers are specified in options dictionary
-- (void)unbind:(NSString *)binding;
+- (void)bind:(NSBindingName)binding toObject:(id)observable withKeyPath:(NSString *)keyPath options:(nullable NSDictionary<NSBindingOption, id> *)options;    // placeholders and value transformers are specified in options dictionary
+- (void)unbind:(NSBindingName)binding;
 
 /* Returns a dictionary with information about a binding or nil if the binding is not bound (this is mostly for use by subclasses which want to analyze the existing bindings of an object) - the dictionary contains three key/value pairs: NSObservedObjectKey: object bound, NSObservedKeyPathKey: key path bound, NSOptionsKey: dictionary with the options and their values for the bindings.
 */
-- (nullable NSDictionary<NSString *, id> *)infoForBinding:(NSString *)binding;
+- (nullable NSDictionary<NSBindingInfoKey, id> *)infoForBinding:(NSBindingName)binding;
 
 /* Returns an array of NSAttributeDescriptions that describe the options for aBinding. The descriptions are used by Interface Builder to build the options editor UI of the bindings inspector. Each binding may have multiple options. The options and attribute descriptions have 3 properties in common: 
 
@@ -50,15 +54,15 @@
 - The default value shown in the options editor comes from the attribute description's defaultValue.*/
 
 
-- (NSArray<NSAttributeDescription *> *)optionDescriptionsForBinding:(NSString *)binding NS_AVAILABLE_MAC(10_5);
+- (NSArray<NSAttributeDescription *> *)optionDescriptionsForBinding:(NSBindingName)binding NS_AVAILABLE_MAC(10_5);
 
 
 @end
 
 @interface NSObject (NSPlaceholders)
 
-+ (void)setDefaultPlaceholder:(nullable id)placeholder forMarker:(nullable id)marker withBinding:(NSString *)binding;    // marker can be nil or one of NSMultipleValuesMarker, NSNoSelectionMarker, NSNotApplicableMarker
-+ (nullable id)defaultPlaceholderForMarker:(nullable id)marker withBinding:(NSString *)binding;    // marker can be nil or one of NSMultipleValuesMarker, NSNoSelectionMarker, NSNotApplicableMarker
++ (void)setDefaultPlaceholder:(nullable id)placeholder forMarker:(nullable id)marker withBinding:(NSBindingName)binding;    // marker can be nil or one of NSMultipleValuesMarker, NSNoSelectionMarker, NSNotApplicableMarker
++ (nullable id)defaultPlaceholderForMarker:(nullable id)marker withBinding:(NSBindingName)binding;    // marker can be nil or one of NSMultipleValuesMarker, NSNoSelectionMarker, NSNotApplicableMarker
 
 @end
 
@@ -95,113 +99,113 @@
 @end
 
 // constants for binding names
-APPKIT_EXTERN NSString * NSAlignmentBinding;
-APPKIT_EXTERN NSString * NSAlternateImageBinding;
-APPKIT_EXTERN NSString * NSAlternateTitleBinding;
-APPKIT_EXTERN NSString * NSAnimateBinding;
-APPKIT_EXTERN NSString * NSAnimationDelayBinding;
-APPKIT_EXTERN NSString * NSArgumentBinding;
-APPKIT_EXTERN NSString * NSAttributedStringBinding;
-APPKIT_EXTERN NSString * NSContentArrayBinding;
-APPKIT_EXTERN NSString * NSContentArrayForMultipleSelectionBinding;
-APPKIT_EXTERN NSString * NSContentBinding;
-APPKIT_EXTERN NSString * NSContentDictionaryBinding		NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * NSContentHeightBinding;
-APPKIT_EXTERN NSString * NSContentObjectBinding;
-APPKIT_EXTERN NSString * NSContentObjectsBinding;
-APPKIT_EXTERN NSString * NSContentSetBinding;
-APPKIT_EXTERN NSString * NSContentValuesBinding;
-APPKIT_EXTERN NSString * NSContentWidthBinding;
-APPKIT_EXTERN NSString * NSCriticalValueBinding;
-APPKIT_EXTERN NSString * NSDataBinding;
-APPKIT_EXTERN NSString * NSDisplayPatternTitleBinding;
-APPKIT_EXTERN NSString * NSDisplayPatternValueBinding;
-APPKIT_EXTERN NSString * NSDocumentEditedBinding;
-APPKIT_EXTERN NSString * NSDoubleClickArgumentBinding;
-APPKIT_EXTERN NSString * NSDoubleClickTargetBinding;
-APPKIT_EXTERN NSString * NSEditableBinding;
-APPKIT_EXTERN NSString * NSEnabledBinding;
-APPKIT_EXTERN NSString * NSExcludedKeysBinding		NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * NSFilterPredicateBinding;
-APPKIT_EXTERN NSString * NSFontBinding;
-APPKIT_EXTERN NSString * NSFontBoldBinding;
-APPKIT_EXTERN NSString * NSFontFamilyNameBinding;
-APPKIT_EXTERN NSString * NSFontItalicBinding;
-APPKIT_EXTERN NSString * NSFontNameBinding;
-APPKIT_EXTERN NSString * NSFontSizeBinding;
-APPKIT_EXTERN NSString * NSHeaderTitleBinding;
-APPKIT_EXTERN NSString * NSHiddenBinding;
-APPKIT_EXTERN NSString * NSImageBinding;
-APPKIT_EXTERN NSString * NSIncludedKeysBinding		NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * NSInitialKeyBinding		NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * NSInitialValueBinding		NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * NSIsIndeterminateBinding;
-APPKIT_EXTERN NSString * NSLabelBinding;
-APPKIT_EXTERN NSString * NSLocalizedKeyDictionaryBinding		NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * NSManagedObjectContextBinding;
-APPKIT_EXTERN NSString * NSMaximumRecentsBinding;
-APPKIT_EXTERN NSString * NSMaxValueBinding;
-APPKIT_EXTERN NSString * NSMaxWidthBinding;
-APPKIT_EXTERN NSString * NSMinValueBinding;
-APPKIT_EXTERN NSString * NSMinWidthBinding;
-APPKIT_EXTERN NSString * NSMixedStateImageBinding;
-APPKIT_EXTERN NSString * NSOffStateImageBinding;
-APPKIT_EXTERN NSString * NSOnStateImageBinding;
-APPKIT_EXTERN NSString * NSPositioningRectBinding            NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSString * NSPredicateBinding;
-APPKIT_EXTERN NSString * NSRecentSearchesBinding;
-APPKIT_EXTERN NSString * NSRepresentedFilenameBinding;
-APPKIT_EXTERN NSString * NSRowHeightBinding;
-APPKIT_EXTERN NSString * NSSelectedIdentifierBinding;
-APPKIT_EXTERN NSString * NSSelectedIndexBinding;
-APPKIT_EXTERN NSString * NSSelectedLabelBinding;
-APPKIT_EXTERN NSString * NSSelectedObjectBinding;
-APPKIT_EXTERN NSString * NSSelectedObjectsBinding;
-APPKIT_EXTERN NSString * NSSelectedTagBinding;
-APPKIT_EXTERN NSString * NSSelectedValueBinding;
-APPKIT_EXTERN NSString * NSSelectedValuesBinding;
-APPKIT_EXTERN NSString * NSSelectionIndexesBinding;
-APPKIT_EXTERN NSString * NSSelectionIndexPathsBinding;
-APPKIT_EXTERN NSString * NSSortDescriptorsBinding;
-APPKIT_EXTERN NSString * NSTargetBinding;
-APPKIT_EXTERN NSString * NSTextColorBinding;
-APPKIT_EXTERN NSString * NSTitleBinding;
-APPKIT_EXTERN NSString * NSToolTipBinding;
-APPKIT_EXTERN NSString * NSTransparentBinding		NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * NSValueBinding;
-APPKIT_EXTERN NSString * NSValuePathBinding;
-APPKIT_EXTERN NSString * NSValueURLBinding;
-APPKIT_EXTERN NSString * NSVisibleBinding;
-APPKIT_EXTERN NSString * NSWarningValueBinding;
-APPKIT_EXTERN NSString * NSWidthBinding;
+APPKIT_EXTERN NSBindingName NSAlignmentBinding;
+APPKIT_EXTERN NSBindingName NSAlternateImageBinding;
+APPKIT_EXTERN NSBindingName NSAlternateTitleBinding;
+APPKIT_EXTERN NSBindingName NSAnimateBinding;
+APPKIT_EXTERN NSBindingName NSAnimationDelayBinding;
+APPKIT_EXTERN NSBindingName NSArgumentBinding;
+APPKIT_EXTERN NSBindingName NSAttributedStringBinding;
+APPKIT_EXTERN NSBindingName NSContentArrayBinding;
+APPKIT_EXTERN NSBindingName NSContentArrayForMultipleSelectionBinding;
+APPKIT_EXTERN NSBindingName NSContentBinding;
+APPKIT_EXTERN NSBindingName NSContentDictionaryBinding		NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSBindingName NSContentHeightBinding;
+APPKIT_EXTERN NSBindingName NSContentObjectBinding;
+APPKIT_EXTERN NSBindingName NSContentObjectsBinding;
+APPKIT_EXTERN NSBindingName NSContentSetBinding;
+APPKIT_EXTERN NSBindingName NSContentValuesBinding;
+APPKIT_EXTERN NSBindingName NSContentWidthBinding;
+APPKIT_EXTERN NSBindingName NSCriticalValueBinding;
+APPKIT_EXTERN NSBindingName NSDataBinding;
+APPKIT_EXTERN NSBindingName NSDisplayPatternTitleBinding;
+APPKIT_EXTERN NSBindingName NSDisplayPatternValueBinding;
+APPKIT_EXTERN NSBindingName NSDocumentEditedBinding;
+APPKIT_EXTERN NSBindingName NSDoubleClickArgumentBinding;
+APPKIT_EXTERN NSBindingName NSDoubleClickTargetBinding;
+APPKIT_EXTERN NSBindingName NSEditableBinding;
+APPKIT_EXTERN NSBindingName NSEnabledBinding;
+APPKIT_EXTERN NSBindingName NSExcludedKeysBinding		NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSBindingName NSFilterPredicateBinding;
+APPKIT_EXTERN NSBindingName NSFontBinding;
+APPKIT_EXTERN NSBindingName NSFontBoldBinding;
+APPKIT_EXTERN NSBindingName NSFontFamilyNameBinding;
+APPKIT_EXTERN NSBindingName NSFontItalicBinding;
+APPKIT_EXTERN NSBindingName NSFontNameBinding;
+APPKIT_EXTERN NSBindingName NSFontSizeBinding;
+APPKIT_EXTERN NSBindingName NSHeaderTitleBinding;
+APPKIT_EXTERN NSBindingName NSHiddenBinding;
+APPKIT_EXTERN NSBindingName NSImageBinding;
+APPKIT_EXTERN NSBindingName NSIncludedKeysBinding		NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSBindingName NSInitialKeyBinding		NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSBindingName NSInitialValueBinding		NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSBindingName NSIsIndeterminateBinding;
+APPKIT_EXTERN NSBindingName NSLabelBinding;
+APPKIT_EXTERN NSBindingName NSLocalizedKeyDictionaryBinding		NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSBindingName NSManagedObjectContextBinding;
+APPKIT_EXTERN NSBindingName NSMaximumRecentsBinding;
+APPKIT_EXTERN NSBindingName NSMaxValueBinding;
+APPKIT_EXTERN NSBindingName NSMaxWidthBinding;
+APPKIT_EXTERN NSBindingName NSMinValueBinding;
+APPKIT_EXTERN NSBindingName NSMinWidthBinding;
+APPKIT_EXTERN NSBindingName NSMixedStateImageBinding;
+APPKIT_EXTERN NSBindingName NSOffStateImageBinding;
+APPKIT_EXTERN NSBindingName NSOnStateImageBinding;
+APPKIT_EXTERN NSBindingName NSPositioningRectBinding            NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN NSBindingName NSPredicateBinding;
+APPKIT_EXTERN NSBindingName NSRecentSearchesBinding;
+APPKIT_EXTERN NSBindingName NSRepresentedFilenameBinding;
+APPKIT_EXTERN NSBindingName NSRowHeightBinding;
+APPKIT_EXTERN NSBindingName NSSelectedIdentifierBinding;
+APPKIT_EXTERN NSBindingName NSSelectedIndexBinding;
+APPKIT_EXTERN NSBindingName NSSelectedLabelBinding;
+APPKIT_EXTERN NSBindingName NSSelectedObjectBinding;
+APPKIT_EXTERN NSBindingName NSSelectedObjectsBinding;
+APPKIT_EXTERN NSBindingName NSSelectedTagBinding;
+APPKIT_EXTERN NSBindingName NSSelectedValueBinding;
+APPKIT_EXTERN NSBindingName NSSelectedValuesBinding;
+APPKIT_EXTERN NSBindingName NSSelectionIndexesBinding;
+APPKIT_EXTERN NSBindingName NSSelectionIndexPathsBinding;
+APPKIT_EXTERN NSBindingName NSSortDescriptorsBinding;
+APPKIT_EXTERN NSBindingName NSTargetBinding;
+APPKIT_EXTERN NSBindingName NSTextColorBinding;
+APPKIT_EXTERN NSBindingName NSTitleBinding;
+APPKIT_EXTERN NSBindingName NSToolTipBinding;
+APPKIT_EXTERN NSBindingName NSTransparentBinding		NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSBindingName NSValueBinding;
+APPKIT_EXTERN NSBindingName NSValuePathBinding;
+APPKIT_EXTERN NSBindingName NSValueURLBinding;
+APPKIT_EXTERN NSBindingName NSVisibleBinding;
+APPKIT_EXTERN NSBindingName NSWarningValueBinding;
+APPKIT_EXTERN NSBindingName NSWidthBinding;
 
 // constants for binding options
-APPKIT_EXTERN NSString * NSAllowsEditingMultipleValuesSelectionBindingOption;
-APPKIT_EXTERN NSString * NSAllowsNullArgumentBindingOption;
-APPKIT_EXTERN NSString * NSAlwaysPresentsApplicationModalAlertsBindingOption;
-APPKIT_EXTERN NSString * NSConditionallySetsEditableBindingOption;
-APPKIT_EXTERN NSString * NSConditionallySetsEnabledBindingOption;
-APPKIT_EXTERN NSString * NSConditionallySetsHiddenBindingOption;
-APPKIT_EXTERN NSString * NSContinuouslyUpdatesValueBindingOption;
-APPKIT_EXTERN NSString * NSCreatesSortDescriptorBindingOption;
-APPKIT_EXTERN NSString * NSDeletesObjectsOnRemoveBindingsOption;
-APPKIT_EXTERN NSString * NSDisplayNameBindingOption;
-APPKIT_EXTERN NSString * NSDisplayPatternBindingOption;
-APPKIT_EXTERN NSString * NSContentPlacementTagBindingOption		NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * NSHandlesContentAsCompoundValueBindingOption;
-APPKIT_EXTERN NSString * NSInsertsNullPlaceholderBindingOption;
-APPKIT_EXTERN NSString * NSInvokesSeparatelyWithArrayObjectsBindingOption;
-APPKIT_EXTERN NSString * NSMultipleValuesPlaceholderBindingOption;
-APPKIT_EXTERN NSString * NSNoSelectionPlaceholderBindingOption;
-APPKIT_EXTERN NSString * NSNotApplicablePlaceholderBindingOption;
-APPKIT_EXTERN NSString * NSNullPlaceholderBindingOption;
-APPKIT_EXTERN NSString * NSRaisesForNotApplicableKeysBindingOption;
-APPKIT_EXTERN NSString * NSPredicateFormatBindingOption;
-APPKIT_EXTERN NSString * NSSelectorNameBindingOption;
-APPKIT_EXTERN NSString * NSSelectsAllWhenSettingContentBindingOption;
-APPKIT_EXTERN NSString * NSValidatesImmediatelyBindingOption;
-APPKIT_EXTERN NSString * NSValueTransformerNameBindingOption;
-APPKIT_EXTERN NSString * NSValueTransformerBindingOption;
+APPKIT_EXTERN NSBindingOption NSAllowsEditingMultipleValuesSelectionBindingOption;
+APPKIT_EXTERN NSBindingOption NSAllowsNullArgumentBindingOption;
+APPKIT_EXTERN NSBindingOption NSAlwaysPresentsApplicationModalAlertsBindingOption;
+APPKIT_EXTERN NSBindingOption NSConditionallySetsEditableBindingOption;
+APPKIT_EXTERN NSBindingOption NSConditionallySetsEnabledBindingOption;
+APPKIT_EXTERN NSBindingOption NSConditionallySetsHiddenBindingOption;
+APPKIT_EXTERN NSBindingOption NSContinuouslyUpdatesValueBindingOption;
+APPKIT_EXTERN NSBindingOption NSCreatesSortDescriptorBindingOption;
+APPKIT_EXTERN NSBindingOption NSDeletesObjectsOnRemoveBindingsOption;
+APPKIT_EXTERN NSBindingOption NSDisplayNameBindingOption;
+APPKIT_EXTERN NSBindingOption NSDisplayPatternBindingOption;
+APPKIT_EXTERN NSBindingOption NSContentPlacementTagBindingOption		NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSBindingOption NSHandlesContentAsCompoundValueBindingOption;
+APPKIT_EXTERN NSBindingOption NSInsertsNullPlaceholderBindingOption;
+APPKIT_EXTERN NSBindingOption NSInvokesSeparatelyWithArrayObjectsBindingOption;
+APPKIT_EXTERN NSBindingOption NSMultipleValuesPlaceholderBindingOption;
+APPKIT_EXTERN NSBindingOption NSNoSelectionPlaceholderBindingOption;
+APPKIT_EXTERN NSBindingOption NSNotApplicablePlaceholderBindingOption;
+APPKIT_EXTERN NSBindingOption NSNullPlaceholderBindingOption;
+APPKIT_EXTERN NSBindingOption NSRaisesForNotApplicableKeysBindingOption;
+APPKIT_EXTERN NSBindingOption NSPredicateFormatBindingOption;
+APPKIT_EXTERN NSBindingOption NSSelectorNameBindingOption;
+APPKIT_EXTERN NSBindingOption NSSelectsAllWhenSettingContentBindingOption;
+APPKIT_EXTERN NSBindingOption NSValidatesImmediatelyBindingOption;
+APPKIT_EXTERN NSBindingOption NSValueTransformerNameBindingOption;
+APPKIT_EXTERN NSBindingOption NSValueTransformerBindingOption;
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,16 +1,16 @@
 /*
  NSLayoutAnchor.h
  Application Kit
- Copyright (c) 2015-2016, Apple Inc.
+ Copyright (c) 2015-2017, Apple Inc.
  All rights reserved.
  */
 
 #import <Foundation/NSGeometry.h>
-#import <Foundation/NSObject.h>
+#import <Foundation/NSArray.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class NSLayoutConstraint;
+@class NSLayoutConstraint, NSLayoutDimension;
 
 /*
  An NSLayoutAnchor represents an edge or dimension of a layout item.  Its concrete subclasses allow concise creation of constraints.  The idea is that instead of invoking +[NSLayoutConstraint constraintWithItem: attribute: relatedBy: toItem: attribute: multiplier: constant:] directly, you can instead do something like this:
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
 
 
@@ -76,6 +92,7 @@
 - (NSLayoutConstraint*)constraintEqualToAnchor:(NSLayoutDimension*)anchor multiplier:(CGFloat)m constant:(CGFloat)c;
 - (NSLayoutConstraint*)constraintGreaterThanOrEqualToAnchor:(NSLayoutDimension*)anchor multiplier:(CGFloat)m constant:(CGFloat)c;
 - (NSLayoutConstraint*)constraintLessThanOrEqualToAnchor:(NSLayoutDimension*)anchor multiplier:(CGFloat)m constant:(CGFloat)c;
+
 @end
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSLayoutConstraint.h
 	Application Kit
-	Copyright (c) 2009-2016, Apple Inc.
+	Copyright (c) 2009-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -37,7 +37,7 @@
     NSLayoutAttributeCenterX,
     NSLayoutAttributeCenterY,
     NSLayoutAttributeLastBaseline,
-    NSLayoutAttributeBaseline NS_SWIFT_UNAVAILABLE("Use '.lastBaseline' instead") = NSLayoutAttributeLastBaseline,
+    NSLayoutAttributeBaseline = NSLayoutAttributeLastBaseline,
     NSLayoutAttributeFirstBaseline NS_ENUM_AVAILABLE_MAC(10_11),
     
     NSLayoutAttributeNotAnAttribute = 0
@@ -53,7 +53,7 @@
     NSLayoutFormatAlignAllTrailing = (1 << NSLayoutAttributeTrailing),
     NSLayoutFormatAlignAllCenterX = (1 << NSLayoutAttributeCenterX),
     NSLayoutFormatAlignAllCenterY = (1 << NSLayoutAttributeCenterY),
-    NSLayoutFormatAlignAllBaseline NS_SWIFT_UNAVAILABLE("Use '.alignAllLastBaseline' instead") = (1 << NSLayoutAttributeBaseline),
+    NSLayoutFormatAlignAllBaseline = (1 << NSLayoutAttributeBaseline),
     NSLayoutFormatAlignAllLastBaseline = NSLayoutFormatAlignAllBaseline,
     NSLayoutFormatAlignAllFirstBaseline NS_ENUM_AVAILABLE_MAC(10_11) = (1 << NSLayoutAttributeFirstBaseline),
     
@@ -94,7 +94,7 @@
 
 /* Where AppKit's use of priority levels interacts with the user's use, we must define the priority levels involved.  Note that most of the time there is no interaction.  The use of priority levels is likely to be local to one sub-area of the window that is under the control of one author.  
  */
-typedef float NSLayoutPriority NS_AVAILABLE_MAC(10_7);
+typedef float NSLayoutPriority _NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_7);
 
 static const NSLayoutPriority NSLayoutPriorityRequired NS_AVAILABLE_MAC(10_7) = 1000; // a required constraint.  Do not exceed this.
 static const NSLayoutPriority NSLayoutPriorityDefaultHigh NS_AVAILABLE_MAC(10_7) = 750; // this is the priority level with which a button resists compressing its content.  Note that it is higher than NSLayoutPriorityWindowSizeStayPut.  Thus dragging to resize a window will not make buttons clip.  Rather the window frame is constrained.
@@ -104,13 +104,14 @@
 static const NSLayoutPriority NSLayoutPriorityDefaultLow NS_AVAILABLE_MAC(10_7) = 250; // this is the priority level at which a button hugs its contents horizontally.
 static const NSLayoutPriority NSLayoutPriorityFittingSizeCompression NS_AVAILABLE_MAC(10_7) = 50; // When you issue -[NSView fittingSize], the smallest size that is large enough for the view's contents is computed.  This is the priority level with which the view wants to be as small as possible in that computation.  It's quite low.  It is generally not appropriate to make a constraint at exactly this priority.  You want to be higher or lower.
 
+
 NS_CLASS_AVAILABLE(10_7, NA)
 @interface NSLayoutConstraint : NSObject <NSAnimatablePropertyContainer>
 {
     @private
     id _container;
-    id _firstItem;
-    id _secondItem;
+    __weak id _firstItem;
+    __weak id _secondItem;
     CGFloat _constant;
     CGFloat _loweredConstant;
     id _markerAndPositiveExtraVar;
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
@@ -191,7 +192,7 @@
 
 /* Name a constraint by setting its identifier. The identifier is output in the constraint's description. Identifiers starting with NS are reserved by the system.
  */
-@property (nullable, copy) NSString *identifier;
+@property (nullable, copy) NSString * identifier;
 
 @end
 
@@ -225,7 +226,6 @@
 @property (readonly, strong) NSLayoutYAxisAnchor *firstBaselineAnchor NS_AVAILABLE(10_11, 9_0);
 @property (readonly, strong) NSLayoutYAxisAnchor *lastBaselineAnchor NS_AVAILABLE(10_11, 9_0);
 
-
 @property (readonly, copy) NSArray<NSLayoutConstraint *> *constraints NS_AVAILABLE_MAC(10_7);	// This property is deprecated and should be avoided.  Instead, create IB outlets or otherwise maintain references to constraints you need to reference directly.
 
 - (void)addConstraint:(NSLayoutConstraint *)constraint NS_AVAILABLE_MAC(10_7);	// This method is deprecated and should be avoided.  Instead, set NSLayoutConstraint's active property to YES.
@@ -271,7 +271,7 @@
 
 /* constraint based layout engages lazily when someone tries to use it.  If you do all of your constraint set up in -updateConstraints, you might never even receive updateConstraints if no one makes a constraint.  To fix this chicken and egg problem, override this method to return YES if your view needs the window to use constraint based layout.  
  */
-+ (BOOL)requiresConstraintBasedLayout NS_AVAILABLE_MAC(10_7);
+@property (class, readonly) BOOL requiresConstraintBasedLayout NS_AVAILABLE_MAC(10_7);
 
 @end
 
@@ -321,7 +321,7 @@
  
  Note that not all views have an intrinsicContentSize.  A horizontal slider has an intrinsic height, but no intrinsic width - the slider artwork has no intrinsic best width.  A horizontal NSSlider returns (NSViewNoIntrinsicMetric, <slider height>) for intrinsicContentSize.  An NSBox returns (NSViewNoIntrinsicMetric, NSViewNoIntrinsicMetric).  The _intrinsic_ content size is concerned only with data that is in the view itself, not in other views.
  */
-APPKIT_EXTERN const CGFloat NSViewNoInstrinsicMetric NS_SWIFT_UNAVAILABLE("Use 'NSViewNoIntrinsicMetric' instead"); // Deprecated. Use NSViewNoIntrinsicMetric.
+APPKIT_EXTERN const CGFloat NSViewNoInstrinsicMetric; // Deprecated. Use NSViewNoIntrinsicMetric.
 APPKIT_EXTERN const CGFloat NSViewNoIntrinsicMetric NS_AVAILABLE_MAC(10_11); // -1
 
 @property (readonly) NSSize intrinsicContentSize NS_AVAILABLE_MAC(10_7);
@@ -383,7 +383,7 @@
 @interface NSWindow (NSConstraintBasedLayoutDebugging)
 /* This draws a visual representation of the given constraints in the receiver window.  It's a nice way to understand exactly what a collection of constraints specifies.  
  */
-- (void)visualizeConstraints:(NSArray<NSLayoutConstraint *> *)constraints NS_AVAILABLE_MAC(10_7);
+- (void)visualizeConstraints:(nullable NSArray<NSLayoutConstraint *> *)constraints NS_AVAILABLE_MAC(10_7);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutGuide.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutGuide.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutGuide.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutGuide.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,14 +1,14 @@
 /*
 	NSLayoutGuide.h
 	Application Kit
-	Copyright (c) 2015-2016, Apple Inc.
+	Copyright (c) 2015-2017, Apple Inc.
 	All rights reserved.
  */
 
 #import <AppKit/NSView.h>
 #import <AppKit/NSLayoutConstraint.h>
 #import <AppKit/NSLayoutAnchor.h>
-
+#import <AppKit/NSUserInterfaceItemIdentification.h>
 
 NS_ASSUME_NONNULL_BEGIN
 @class NSISVariable;
@@ -19,32 +19,31 @@
 @interface NSLayoutGuide : NSObject <NSCoding, NSUserInterfaceItemIdentification>
 {
     @private
-    NSView       *_owningView;
+    id            _owningView;
     NSString     *_identifier;
     NSISVariable *_minYVariable;
     NSISVariable *_minXVariable;
     NSISVariable *_widthVariable;
     NSISVariable *_heightVariable;
-    NSLayoutXAxisAnchor *_left;
-    NSLayoutXAxisAnchor *_right;
-    NSLayoutXAxisAnchor *_leading;
-    NSLayoutXAxisAnchor *_trailing;
-    NSLayoutYAxisAnchor *_top;
-    NSLayoutYAxisAnchor *_bottom;
-    NSLayoutDimension   *_width;
-    NSLayoutDimension   *_height;
-    NSLayoutXAxisAnchor *_centerX;
-    NSLayoutYAxisAnchor *_centerY;
+    __weak NSLayoutXAxisAnchor *_left;
+    __weak NSLayoutXAxisAnchor *_right;
+    __weak NSLayoutXAxisAnchor *_leading;
+    __weak NSLayoutXAxisAnchor *_trailing;
+    __weak NSLayoutYAxisAnchor *_top;
+    __weak NSLayoutYAxisAnchor *_bottom;
+    __weak NSLayoutDimension   *_width;
+    __weak NSLayoutDimension   *_height;
+    __weak NSLayoutXAxisAnchor *_centerX;
+    __weak NSLayoutYAxisAnchor *_centerY;
     
     NSRect  _frame;
     id _aux;
     id  _reserved2 __unused;
 
     unsigned int    _shouldBeArchived:1;
-    unsigned int    _weakHelper:1;
     unsigned int    _frameNeedsUpdate:1;
     unsigned int    _frameIsObserved:1;
-    unsigned int    _reservedFlags:28 __unused;
+    unsigned int    _reservedFlags:29 __unused;
 }
 
 
@@ -55,7 +54,7 @@
 @property (weak, nullable) NSView *owningView;
 
 // For ease of debugging.  'NS' prefix is reserved for system-created layout guides.
-@property (copy) NSString *identifier;
+@property (copy) NSUserInterfaceItemIdentifier identifier;
 
 
 /* 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSLayoutManager.h
         Application Kit
-        Copyright (c) 1994-2015, Apple Inc.
+        Copyright (c) 1994-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -51,7 +51,7 @@
 
 @protocol NSTextLayoutOrientationProvider
 // A property describing the receiver's layout orientation.  This property defines the default value for the range of string laid out in the receiver in absence of explicit NSVerticalGlyphFormAttributeName attribute.  For example, when NSTextLayoutOrientationVertical, the default value for NSVerticalGlyphFormAttributeName is 1.  When rendering into the receiver, the Text System assumes the coordinate system is appropriately rotated.
-@property(readonly) NSTextLayoutOrientation layoutOrientation NS_AVAILABLE(10_7, 7_0);
+@property (readonly) NSTextLayoutOrientation layoutOrientation NS_AVAILABLE(10_7, 7_0);
 @end
 
 typedef NS_ENUM(NSInteger, NSTypesetterBehavior) {
@@ -179,7 +179,7 @@
 
 // Accessor for the NSTextStorage object owning the receiver.
 // Avoid assigning a text storage directly through this property.  Adding a layout manager to a text storage through -[NSTextStorage addLayoutManager:] will use the property for assigning the new text storage.
-@property(nullable, assign) NSTextStorage *textStorage;
+@property (nullable, assign) NSTextStorage *textStorage;
 
 // This method should be used instead of the primitive -setTextStorage: if you need to replace a NSLayoutManager's NSTextStorage with a new one, leaving all related objects intact.  This method deals with all the work of making sure the NSLayoutManager doesn't get deallocated and transferring all the NSLayoutManagers on the old NSTextStorage to the new one.
 - (void)replaceTextStorage:(NSTextStorage *)newTextStorage;
@@ -188,7 +188,7 @@
 /**************************** Text containers ****************************/
 
 // NSTextContainer objects owner by the receiver.
-@property(readonly) NSArray<NSTextContainer *> *textContainers;
+@property (readonly) NSArray<NSTextContainer *> *textContainers;
 
 // Add a container to the end of the array.  Must invalidate layout of all glyphs after the previous last container (i.e., glyphs that were not previously laid out because they would not fit anywhere).
 - (void)addTextContainer:(NSTextContainer *)container;
@@ -208,7 +208,7 @@
 
 /**************************** Delegate ****************************/
 
-@property(nullable, assign) id <NSLayoutManagerDelegate> delegate;
+@property (nullable, weak) id <NSLayoutManagerDelegate> delegate;
 
 
 /*********************** Global layout manager options ***********************/
@@ -229,7 +229,7 @@
 @property BOOL allowsNonContiguousLayout NS_AVAILABLE(10_5, 7_0);
 
 // Even if non-contiguous layout is allowed, it may not always be used, and there may not always be layout holes.  This method returns YES if there might currently be non-contiguous portions of the text laid out.
-@property(readonly) BOOL hasNonContiguousLayout NS_AVAILABLE(10_5, 7_0);
+@property (readonly) BOOL hasNonContiguousLayout NS_AVAILABLE(10_5, 7_0);
 
 // These methods allow you to set/query whether the NSLayoutManager will lay out text in the background, i.e. on the main thread when it is idle.  The default is YES, but this should be set to NO whenever the layout manager is being accessed from other threads.
 @property BOOL backgroundLayoutEnabled;
@@ -241,7 +241,7 @@
 
 /*********************** Typesetter ***********************/
 // By default an NSLayoutManager uses the shared default typesetter.  Setting the typesetter invalidates all glyphs in the NSLayoutManager.  It can't just invalidate layout because the typesetter may have contributed to the actual glyphs as well (e.g. hyphenation).
-@property(strong) __kindof NSTypesetter *typesetter;
+@property (strong) __kindof NSTypesetter *typesetter;
 
 // Specifies the typesetter behavior (compatibility setting) value for the layout manager.  The default is determined by the version of AppKit against which the application is linked.
 @property NSTypesetterBehavior typesetterBehavior;
@@ -283,12 +283,12 @@
 /************************ Get glyphs and glyph properties ************************/
 
 // Returns the total number of glyphs.  If non-contiguous layout is not enabled, this will force generation of glyphs for all characters.
-@property(readonly) NSUInteger numberOfGlyphs;
+@property (readonly) NSUInteger numberOfGlyphs;
 
 // If non-contiguous layout is not enabled, these will cause generation of all glyphs up to and including glyphIndex.  The first CGGlyphAtIndex variant returns kCGFontIndexInvalid if the requested index is out of the range (0, numberOfGlyphs), and optionally returns a flag indicating whether the requested index is in range.  The second CGGlyphAtIndex variant raises a NSRangeError if the requested index is out of range.
 - (CGGlyph)CGGlyphAtIndex:(NSUInteger)glyphIndex isValidIndex:(nullable BOOL *)isValidIndex NS_AVAILABLE(10_11,7_0);
 - (CGGlyph)CGGlyphAtIndex:(NSUInteger)glyphIndex NS_AVAILABLE(10_11,7_0);
-- (BOOL)isValidGlyphIndex:(NSUInteger)glyphIndex NS_AVAILABLE(10_11,7_0);
+- (BOOL)isValidGlyphIndex:(NSUInteger)glyphIndex API_AVAILABLE(macosx(10.0), ios(7.0), watchos(2.0), tvos(9.0));
 
 // If non-contiguous layout is not enabled, this will cause generation of all glyphs up to and including glyphIndex.  It will return the glyph property associated with the glyph at the specified index.
 - (NSGlyphProperty)propertyForGlyphAtIndex:(NSUInteger)glyphIndex NS_AVAILABLE(10_5, 7_0);
@@ -351,9 +351,9 @@
 - (NSRect)lineFragmentUsedRectForGlyphAtIndex:(NSUInteger)glyphIndex effectiveRange:(nullable NSRangePointer)effectiveGlyphRange withoutAdditionalLayout:(BOOL)flag NS_AVAILABLE(10_0, 9_0);
 
 // Return info about the extra line fragment.  The extra line fragment is used for displaying the line at the end of document when the last character in the document causes a line or paragraph break.  Since the extra line is not associated with any glyph inside the layout manager, the information is handed separately from other line fragment rects.  Typically the extra line fragment is placed in the last document content text container along with other normal line fragment rects.  Line fragment rects and line fragment used rects are always in container coordinates.
-@property(readonly) NSRect extraLineFragmentRect;
-@property(readonly) NSRect extraLineFragmentUsedRect;
-@property(nullable, readonly) NSTextContainer *extraLineFragmentTextContainer;
+@property (readonly) NSRect extraLineFragmentRect;
+@property (readonly) NSRect extraLineFragmentUsedRect;
+@property (nullable, readonly) NSTextContainer *extraLineFragmentTextContainer;
 
 
 // Returns the location for the given glyph within its line fragment.  If this glyph does not have an explicit location set for it (i.e., it is part of (but not first in) a sequence of nominally spaced characters), the location is calculated by glyph advancements from the location of the most recent preceding glyph with a location set.  Glyph locations are relative to their line fragment rect's origin.  This will cause glyph generation and layout for the line fragment containing the specified glyph, or if non-contiguous layout is not enabled, up to and including that line fragment.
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
@@ -1,19 +1,31 @@
 /*
-    NSLevelIndicatorCell.h
+    NSLevelIndicator.h
     Application Kit
-    Copyright (c) 2004-2016, Apple Inc.
+    Copyright (c) 2004-2017, Apple Inc.
     All rights reserved.
 */
 
 #import <AppKit/NSControl.h>
 #import <AppKit/NSLevelIndicatorCell.h>
 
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
 
 @interface NSLevelIndicator : NSControl {
 }
 
 @property NSLevelIndicatorStyle levelIndicatorStyle NS_AVAILABLE_MAC(10_10);
 
+#pragma mark Value Thresholds
+
 @property double minValue;
 
 @property double maxValue;
@@ -22,6 +34,8 @@
 
 @property double criticalValue;
 
+#pragma mark Tick Marks
+
 @property NSTickMarkPosition tickMarkPosition;
 
 @property NSInteger numberOfTickMarks;
@@ -31,5 +45,34 @@
 - (double)tickMarkValueAtIndex:(NSInteger)index;
 - (NSRect)rectOfTickMarkAtIndex:(NSInteger)index;
 
-@end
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
 /*
     NSLevelIndicatorCell.h
     Application Kit
-    Copyright (c) 2004-2016, Apple Inc.
+    Copyright (c) 2004-2017, Apple Inc.
     All rights reserved.
 */
 
 #import <AppKit/NSActionCell.h>
 #import <AppKit/NSSliderCell.h>
 
-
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
 
 @interface NSLevelIndicatorCell : NSActionCell {
-  @private
+@private
     double _value;
     double _minValue;
     double _maxValue;
@@ -28,17 +27,19 @@
     int    _numberOfTickMarks;
     int    _numberOfMajorTickMarks;
     struct {
-	unsigned int indicatorStyle:4;
+        unsigned int indicatorStyle:4;
         unsigned int tickMarkPosition:1;
         unsigned int selectable:1;
-	unsigned int ratingPlaceholder:1;
-	unsigned int reserved:25;
+        unsigned int placeholderVisibility:2;
+        unsigned int tieredCapacity:1;
+        unsigned int inTableView:1;
+        unsigned int reserved:22;
     } _liFlags;
     NSRect _cellFrame;
-    int    _reserved1;
-    int    _reserved2;
-    int    _reserved3;
-    int    _reserved4;
+    id     _aux;
+    id     _core;
+    int    _reserved1 __unused;
+    int    _reserved2 __unused;
 }
 
 - (instancetype)initWithLevelIndicatorStyle:(NSLevelIndicatorStyle)levelIndicatorStyle;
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
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMagnificationGestureRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMagnificationGestureRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMagnificationGestureRecognizer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMagnificationGestureRecognizer.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSMagnificationGestureRecognizer.h
     Application Kit
-    Copyright (c) 2013-2016, Apple Inc.
+    Copyright (c) 2013-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMatrix.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSMatrix.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -45,29 +45,25 @@
     unsigned int	refusesFirstResponder:1;
     unsigned int	useSimpleTrackingMode:1;
     unsigned int	checkForSimpleTrackingMode:1;
-    unsigned int	liveResizeImageCacheingEnabled:1;
-    unsigned int 	hasCachedSubclassIsSafeForLiveResize:1;
-    unsigned int	subclassIsSafeForLiveResize:1;
-    unsigned int 	tmpAllowNonVisibleCellsToBecomeFirstResponder:1;
-    unsigned int 	needsRedrawBeforeFirstLiveResizeCache:1;
-    unsigned int        browserOptimizationsEnabled:1;
-    unsigned int        drawingContextMenuHighlight:1;
+    unsigned int	reservedMatrix2:3;
+    unsigned int	tmpAllowNonVisibleCellsToBecomeFirstResponder:1;
+    unsigned int	reservedMatrix3:1;
+    unsigned int	browserOptimizationsEnabled:1;
+    unsigned int	drawingContextMenuHighlight:1;
     unsigned int	drawingContextMenuHighlightOnAllSelectedRows:1;
-    unsigned int      autorecalculatesCellSize:1;
-    unsigned int       cellSizeNeedsAutorecalc:1;
+    unsigned int	autorecalculatesCellSize:1;
+    unsigned int	cellSizeNeedsAutorecalc:1;
     unsigned int	reservedMatrix:2;
 #else
     unsigned int	reservedMatrix:2;
-    unsigned int       cellSizeNeedsAutorecalc:1;
-    unsigned int      autorecalculatesCellSize:1;
+    unsigned int	cellSizeNeedsAutorecalc:1;
+    unsigned int	autorecalculatesCellSize:1;
     unsigned int	drawingContextMenuHighlightOnAllSelectedRows:1;
-    unsigned int        drawingContextMenuHighlight:1;
-    unsigned int        browserOptimizationsEnabled:1;
-    unsigned int 	needsRedrawBeforeFirstLiveResizeCache:1;
-    unsigned int 	tmpAllowNonVisibleCellsToBecomeFirstResponder:1;
-    unsigned int	subclassIsSafeForLiveResize:1;
-    unsigned int 	hasCachedSubclassIsSafeForLiveResize:1;
-    unsigned int	liveResizeImageCacheingEnabled:1;
+    unsigned int	drawingContextMenuHighlight:1;
+    unsigned int	browserOptimizationsEnabled:1;
+    unsigned int	reservedMatrix3:1;
+    unsigned int	tmpAllowNonVisibleCellsToBecomeFirstResponder:1;
+    unsigned int	reservedMatrix2:3;
     unsigned int	checkForSimpleTrackingMode:1;
     unsigned int	useSimpleTrackingMode:1;
     unsigned int	refusesFirstResponder:1;
@@ -97,25 +93,25 @@
 @interface NSMatrix : NSControl <NSUserInterfaceValidations>
 {
     /*All instance variables are private*/
-    id                  _reserved2;
-    SEL                 _reserved3;
-    SEL                 _doubleAction;
-    SEL                 _errorAction;
-    id                  _delegate;
-    id                  _selectedCell;
-    NSInteger           _selectedRow;
-    NSInteger           _selectedCol;
-    NSInteger           _numRows;
-    NSInteger           _numCols;
-    NSSize              _cellSize;
-    NSSize              _intercell;
-    id                  _font;
-    id                  _protoCell;
-    id                  _cellClass;
-    NSColor             *_backgroundColor;
-    id                  _private;
-    NSMutableArray	*_cells;
-    _MFlags              _mFlags;
+    id                          _reserved2;
+    SEL                         _reserved3;
+    SEL                         _doubleAction;
+    SEL                         _errorAction;
+    __weak id                   _delegate;
+    id                          _selectedCell;
+    NSInteger                   _selectedRow;
+    NSInteger                   _selectedCol;
+    NSInteger                   _numRows;
+    NSInteger                   _numCols;
+    NSSize                      _cellSize;
+    NSSize                      _intercell;
+    id                          _font;
+    id                          _protoCell;
+    id                          _cellClass;
+    NSColor                    *_backgroundColor;
+    id                          _private;
+    NSMutableArray	       *_cells;
+    _MFlags                     _mFlags;
 }
 
 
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
@@ -1,7 +1,7 @@
 /* 
     NSMediaLibraryBrowserController.h
     Application Kit
-    Copyright (c) 2012-2016, Apple Inc.
+    Copyright (c) 2012-2017, Apple Inc.
     All rights reserved.
 */
 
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
@@ -1,7 +1,7 @@
 /*
  NSMenu.h
  Application Kit
- Copyright (c) 1996-2016, Apple Inc.
+ Copyright (c) 1996-2017, Apple Inc.
  All rights reserved.
 */
 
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
@@ -1,7 +1,7 @@
 /*
         NSMenuItem.h
         Application Kit
-        Copyright (c) 1996-2016, Apple Inc.
+        Copyright (c) 1996-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -69,8 +69,7 @@
     } _miFlags;
 }
 
-+ (void)setUsesUserKeyEquivalents:(BOOL)flag;
-+ (BOOL)usesUserKeyEquivalents;
+@property (class) BOOL usesUserKeyEquivalents;
 
 + (NSMenuItem *)separatorItem;
 
@@ -99,11 +98,12 @@
 
 @property (readonly, copy) NSString *userKeyEquivalent;
 
-- (void)setTitleWithMnemonic:(NSString *)stringWithAmpersand;
+/* By default, when a menu item is hidden, its key equivalent is ignored. By setting this property to YES, you allow a hidden item's key equivalent to be considered when searching for a menu item that matches a key event. This is useful to provide a keyboard shortcut when it's not necessary to have a visible menu item in the menubar. Note that Apple HI guidelines generally recommend that keyboard shortcuts should be clearly indicated in a menu, so this property should be used only rarely. */
+@property BOOL allowsKeyEquivalentWhenHidden NS_AVAILABLE_MAC(10_13);
 
 @property (nullable, strong) NSImage *image;
 
-@property NSInteger state;
+@property NSControlStateValue state;
 @property (null_resettable, strong) NSImage *onStateImage; // checkmark by default
 @property (nullable, strong) NSImage *offStateImage; // none by default
 @property (null_resettable, strong) NSImage *mixedStateImage; // horizontal line by default?
@@ -159,6 +159,7 @@
 - (void)setMnemonicLocation:(NSUInteger)location NS_DEPRECATED_MAC(10_0, 10_6);
 - (NSUInteger)mnemonicLocation NS_DEPRECATED_MAC(10_0, 10_6);
 - (null_unspecified NSString *)mnemonic NS_DEPRECATED_MAC(10_0, 10_6);
+- (void)setTitleWithMnemonic:(NSString *)stringWithAmpersand NS_DEPRECATED_WITH_REPLACEMENT_MAC("setTitle:", 10_0, 10_13);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuItemCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSMenuItemCell.h
         Application Kit
-        Copyright (c) 1997-2016, Apple Inc.
+        Copyright (c) 1997-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSMenuView.h
         Application Kit
-        Copyright (c) 1997-2016, Apple Inc.
+        Copyright (c) 1997-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovie.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovie.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovie.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovie.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSMovie.h
         Application Kit
-        Copyright (c) 2000-2016, Apple Inc.
+        Copyright (c) 2000-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovieView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovieView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovieView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovieView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,6 +1,6 @@
 /*
         NSMovieView.h
-        Copyright (c) 1998-2016, Apple Inc. All rights reserved.
+        Copyright (c) 1998-2017, Apple Inc. All rights reserved.
 */
 
 // Please note that NSMovie and NSMovieView are deprecated. NSMovieView does not exist in 64-bit.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNib.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSNib.h
 	Application Kit
-	Copyright (c) 2003-2016, Apple Inc.
+	Copyright (c) 2003-2017, Apple Inc.
 	All rights reserved.
 
 NSNib serves as a wrapper around a single InterfaceBuilder nib.  When an NSNib instance is created from a nib file, all of the data needed to instantiate the nib (the object graph as well as images and sounds that might be in the nib bundle) are read from the disk, however the nib is not instantiated until you call one of the instantiation methods.
@@ -19,6 +19,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * NSNibName NS_EXTENSIBLE_STRING_ENUM;
+
 @class NSIBObjectData;
 
 @interface NSNib : NSObject <NSCoding> {
@@ -34,7 +36,7 @@
         unsigned int _reserved:29;
     } _flags;
     NSString *_path;
-    id reserved2 __unused;
+    id _reusableDecoder;
 }
 
 
@@ -43,7 +45,7 @@
 // The resulting bundle is used for locating resources such as images and localized
 // strings.
 //
-- (nullable instancetype)initWithNibNamed:(NSString *)nibName bundle:(nullable NSBundle *)bundle;
+- (nullable instancetype)initWithNibNamed:(NSNibName)nibName bundle:(nullable NSBundle *)bundle;
 
 // Initializes an instance with nib data and specified bundle for locating resources
 // such as images and localized strings. If bundle is nil, the main bundle is assumed.
@@ -57,7 +59,7 @@
 // objects should be strong (retain) to demonstrate ownership and prevent deallocation.
 // Alternatively, one may hold a strong reference to the top level objects array.
 //
-- (BOOL)instantiateWithOwner:(nullable id)owner topLevelObjects:(NSArray * __nonnull * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
+- (BOOL)instantiateWithOwner:(nullable id)owner topLevelObjects:(NSArray * __nullable * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibConnector.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibConnector.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibConnector.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibConnector.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSNibConnector.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibControlConnector.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibControlConnector.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibControlConnector.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibControlConnector.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSNibControlConnector.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibDeclarations.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibDeclarations.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibDeclarations.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibDeclarations.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSNibDeclarations.h
         Application Kit
-        Copyright (c) 1996-2016, Apple Inc.
+        Copyright (c) 1996-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibLoading.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,12 +1,13 @@
 /*
 	NSNibLoading.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
 #import <Foundation/NSArray.h>
 #import <Foundation/NSBundle.h>
+#import <AppKit/NSNib.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -14,7 +15,7 @@
 
 @interface NSBundle(NSNibLoading)
 
-- (BOOL)loadNibNamed:(NSString *)nibName owner:(nullable id)owner topLevelObjects:(NSArray * __nonnull * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
+- (BOOL)loadNibNamed:(NSNibName)nibName owner:(nullable id)owner topLevelObjects:(NSArray * __nullable * __nullable)topLevelObjects NS_AVAILABLE_MAC(10_8);
     /* Load a nib from this bundle with the specified file name and owner. Upon success, the method returns YES and the optional out-parameter topLevelObjects is populated with the top level objects of the nib. The objects adhere to the standard Cocoa memory management rules and are autoreleased. IBOutlet properties to top level objects should be strong (retain) to demonstrate ownership and prevent deallocation. Alternatively, one may hold a strong reference to the top level objects array. */
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibOutletConnector.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibOutletConnector.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibOutletConnector.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSNibOutletConnector.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSNibOutletConnector.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSObjectController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSObjectController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSObjectController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSObjectController.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSObjectController.h
 	Application Kit
-	Copyright (c) 2002-2016, Apple Inc.
+	Copyright (c) 2002-2017, Apple Inc.
 	All rights reserved.
  */
 
@@ -52,9 +52,9 @@
 - (void)removeObject:(id)object;    // if the object is the current content object of the controller, clears the content - if the controller's content is bound to another object or controller through a relationship key, the relationship of the 'master' object will be cleared
    // determines whether controller allows adding and removing objects
 @property (getter=isEditable) BOOL editable;
-- (void)add:(nullable id)sender;    // creates a new object and adds it through addObject:
+- (IBAction)add:(nullable id)sender;    // creates a new object and adds it through addObject:
 @property (readonly) BOOL canAdd;    // can be used in bindings controlling the enabling of buttons, for example
-- (void)remove:(nullable id)sender;    // removes content object through removeObject:
+- (IBAction)remove:(nullable id)sender;    // removes content object through removeObject:
 @property (readonly) BOOL canRemove;    // can be used in bindings controlling the enabling of buttons, for example
 - (BOOL)validateUserInterfaceItem:(id <NSValidatedUserInterfaceItem>)item;    // overridden to automatically disable user interface elements sending action methods to the controller (for example if canAdd returns NO, menu items with the add: action are disabled)
 
@@ -70,7 +70,7 @@
 
 - (BOOL)fetchWithRequest:(nullable NSFetchRequest *)fetchRequest merge:(BOOL)merge error:(NSError **)error;    // subclasses can override this method to customize the fetch request, for example to specify fetch limits (passing nil for the fetch request will result in the default fetch request to be used; this method will never be invoked with a nil fetch request from within the standard Cocoa frameworks) - the merge flag determines whether the controller replaces the entire content with the fetch result or merges the existing content with the fetch result
 
-- (void)fetch:(nullable id)sender;
+- (IBAction)fetch:(nullable id)sender;
 
 
 @property BOOL usesLazyFetching NS_AVAILABLE_MAC(10_5); // defaults to NO. 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSOpenGL.h
         Application Kit
-        Copyright (c) 2000-2016, Apple Inc.
+        Copyright (c) 2000-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -9,17 +9,10 @@
 #import <Foundation/Foundation.h>
 #import <OpenGL/gltypes.h>
 
-#define NS_OPENGL_PIXEL_FORMAT_DECLARES_DESIGNATED_INITIALIZERS APPKIT_SWIFT_SDK_EPOCH_AT_LEAST(2)
-
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSData, NSView, NSScreen;
 
-/*
-** NSOpenGL current API version
-*/
-#define NSOPENGL_CURRENT_VERSION  1
-
 /* Option names for NSOpenGLSetOption() and NSOpenGLGetOption() */
 typedef enum {
 	NSOpenGLGOFormatCacheSize  = 501,	/* Set the size of the pixel format cache        */
@@ -118,9 +111,7 @@
     void *_reserved4 __unused;
 }
 
-#if NS_OPENGL_PIXEL_FORMAT_DECLARES_DESIGNATED_INITIALIZERS
 - (nullable NSOpenGLPixelFormat *)initWithCGLPixelFormatObj:(struct _CGLPixelFormatObject *)format NS_AVAILABLE_MAC(10_6) NS_DESIGNATED_INITIALIZER;
-#endif
 - (nullable instancetype)initWithAttributes:(const NSOpenGLPixelFormatAttribute *)attribs;
 - (nullable id)initWithData:(null_unspecified NSData*)attribs NS_DEPRECATED_MAC(10_0, 10_6, "Use -initWithAttributes: instead");
 
@@ -202,7 +193,7 @@
 @interface NSOpenGLContext : NSObject <NSLocking>
 {
 @private
-    NSView *_view;
+    __weak NSView *_view;
     struct _CGLContextObject *_CGLContext;
 }
 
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
 
 
-static const NSOpenGLContextParameter NSOpenGLCPSwapInterval /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterSwapInterval", macosx(10.5, 10.12))*/ = NSOpenGLContextParameterSwapInterval;
-static const NSOpenGLContextParameter NSOpenGLCPSurfaceOrder /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterSurfaceOrder", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterSurfaceOrder;
-static const NSOpenGLContextParameter NSOpenGLCPSurfaceOpacity /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterSurfaceOpacity", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterSurfaceOpacity;
-static const NSOpenGLContextParameter NSOpenGLCPSurfaceBackingSize /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterSurfaceBackingSize", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterSurfaceBackingSize;
-static const NSOpenGLContextParameter NSOpenGLCPReclaimResources /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterReclaimResources", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterReclaimResources;
-static const NSOpenGLContextParameter NSOpenGLCPCurrentRendererID /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterCurrentRendererID", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterCurrentRendererID;
-static const NSOpenGLContextParameter NSOpenGLCPGPUVertexProcessing /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterGPUVertexProcessing", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterGPUVertexProcessing;
-static const NSOpenGLContextParameter NSOpenGLCPGPUFragmentProcessing /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterGPUFragmentProcessing", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterGPUFragmentProcessing;
-static const NSOpenGLContextParameter NSOpenGLCPHasDrawable /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterHasDrawable", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterHasDrawable;
-static const NSOpenGLContextParameter NSOpenGLCPMPSwapsInFlight /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterMPSwapsInFlight", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterMPSwapsInFlight;
-
-static const NSOpenGLContextParameter NSOpenGLCPSwapRectangle /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterSwapRectangle", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterSwapRectangle;
-static const NSOpenGLContextParameter NSOpenGLCPSwapRectangleEnable /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterSwapRectangleEnable", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterSwapRectangleEnable;
-static const NSOpenGLContextParameter NSOpenGLCPRasterizationEnable /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterRasterizationEnable", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterRasterizationEnable;
-static const NSOpenGLContextParameter NSOpenGLCPStateValidation /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterStateValidation", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterStateValidation;
-static const NSOpenGLContextParameter NSOpenGLCPSurfaceSurfaceVolatile /*API_DEPRECATED_WITH_REPLACEMENT("NSOpenGLContextParameterSurfaceSurfaceVolatile", macosx(10.0, 10.12))*/ = NSOpenGLContextParameterSurfaceSurfaceVolatile;
+static const NSOpenGLContextParameter NSOpenGLCPSwapInterval /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSwapInterval", 10.5, 10.12)*/ = NSOpenGLContextParameterSwapInterval;
+static const NSOpenGLContextParameter NSOpenGLCPSurfaceOrder /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceOrder", 10.0, 10.12)*/ = NSOpenGLContextParameterSurfaceOrder;
+static const NSOpenGLContextParameter NSOpenGLCPSurfaceOpacity /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceOpacity", 10.0, 10.12)*/ = NSOpenGLContextParameterSurfaceOpacity;
+static const NSOpenGLContextParameter NSOpenGLCPSurfaceBackingSize /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceBackingSize", 10.0, 10.12)*/ = NSOpenGLContextParameterSurfaceBackingSize;
+static const NSOpenGLContextParameter NSOpenGLCPReclaimResources /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterReclaimResources", 10.0, 10.12)*/ = NSOpenGLContextParameterReclaimResources;
+static const NSOpenGLContextParameter NSOpenGLCPCurrentRendererID /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterCurrentRendererID", 10.0, 10.12)*/ = NSOpenGLContextParameterCurrentRendererID;
+static const NSOpenGLContextParameter NSOpenGLCPGPUVertexProcessing /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterGPUVertexProcessing", 10.0, 10.12)*/ = NSOpenGLContextParameterGPUVertexProcessing;
+static const NSOpenGLContextParameter NSOpenGLCPGPUFragmentProcessing /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterGPUFragmentProcessing", 10.0, 10.12)*/ = NSOpenGLContextParameterGPUFragmentProcessing;
+static const NSOpenGLContextParameter NSOpenGLCPHasDrawable /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterHasDrawable", 10.0, 10.12)*/ = NSOpenGLContextParameterHasDrawable;
+static const NSOpenGLContextParameter NSOpenGLCPMPSwapsInFlight /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterMPSwapsInFlight", 10.0, 10.12)*/ = NSOpenGLContextParameterMPSwapsInFlight;
+
+static const NSOpenGLContextParameter NSOpenGLCPSwapRectangle /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSwapRectangle", 10.0, 10.12)*/ = NSOpenGLContextParameterSwapRectangle;
+static const NSOpenGLContextParameter NSOpenGLCPSwapRectangleEnable /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSwapRectangleEnable", 10.0, 10.12)*/ = NSOpenGLContextParameterSwapRectangleEnable;
+static const NSOpenGLContextParameter NSOpenGLCPRasterizationEnable /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterRasterizationEnable", 10.0, 10.12)*/ = NSOpenGLContextParameterRasterizationEnable;
+static const NSOpenGLContextParameter NSOpenGLCPStateValidation /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterStateValidation", 10.0, 10.12)*/ = NSOpenGLContextParameterStateValidation;
+static const NSOpenGLContextParameter NSOpenGLCPSurfaceSurfaceVolatile /*NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSOpenGLContextParameterSurfaceSurfaceVolatile", 10.0, 10.12)*/ = NSOpenGLContextParameterSurfaceSurfaceVolatile;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLLayer.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSOpenGLLayer.h
         Application Kit
-        Copyright (c) 2008-2016, Apple Inc.
+        Copyright (c) 2008-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -16,14 +16,14 @@
 @interface NSOpenGLLayer : CAOpenGLLayer
 {
 @private
-    NSOpenGLPixelFormat *_openGLPixelFormat;
-    NSOpenGLContext *_openGLContext;
-    void *_reserved[5] __unused;
+#ifndef __OBJC2__
+    void *_reserved[7] __unused;
+#endif
 }
 
 /* Provides access to the layer's associated view.  Subclasses shouldn't invoke -setView:, but can override it if desired to intercept the layer's association to, or dissociation from, a view.
 */
-@property (nullable, assign) NSView *view;
+@property (nullable, weak) NSView *view;
 
 /* Provides access to the layer's associated NSOpenGLPixelFormat.  Subclasses shouldn't invoke -setOpenGLPixelFormat:, but can override it if desired to intercept assignment of the layer's pixel format.
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGLView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSOpenGLView.h
         Application Kit
-        Copyright (c) 2000-2016, Apple Inc.
+        Copyright (c) 2000-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenPanel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenPanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenPanel.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenPanel.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSOpenPanel.h
     Application Kit
-    Copyright (c) 1994-2016, Apple Inc.
+    Copyright (c) 1994-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOutlineView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSOutlineView.h
     Application Kit
-    Copyright (c) 1997-2016, Apple Inc.
+    Copyright (c) 1997-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -114,7 +114,7 @@
     id                   _expandingItem;
     NSMutableArray       *_draggedItems;
     _OVFlags             _ovFlags;
-    id                   _ovLock;
+    id                   _unused_ovLock __unused;
     long                *_indentArray;
     long                 _originalWidth;
     id                   _expandSet;
@@ -125,10 +125,14 @@
     id                   _ovReserved;
 }
 
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wincompatible-property-type"
 
 @property (nullable, weak) id <NSOutlineViewDelegate> delegate;
 @property (nullable, weak) id <NSOutlineViewDataSource> dataSource;
 
+#pragma clang diagnostic pop
+
 /* The 'outlineTableColumn' is the column that displays data in a hierarchical fashion, indented one identationlevel per level, decorated with indentation marker (disclosure triangle) on rows that are expandable. A nil 'outlineTableColumn' is silently ignored. On 10.5 and higher, this value is saved in encodeWithCoder: and restored in initWithCoder:.
 */
 @property (nullable, assign) NSTableColumn *outlineTableColumn;
@@ -326,7 +330,7 @@
 
 /* Dragging Destination Support - NSOutlineView data source objects can support file promised drags via by adding  NSFilesPromisePboardType to the pasteboard in outlineView:writeItems:toPasteboard:.  NSOutlineView implements -namesOfPromisedFilesDroppedAtDestination: to return the results of this data source method.  This method should returns an array of filenames for the created files (filenames only, not full paths).  The URL represents the drop location.  For more information on file promise dragging, see documentation on the NSDraggingSource protocol and -namesOfPromisedFilesDroppedAtDestination:.
 */
-- (NSArray<NSString *> *)outlineView:(NSOutlineView *)outlineView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedItems:(NSArray *)items;
+- (NSArray<NSString *> *)outlineView:(NSOutlineView *)outlineView namesOfPromisedFilesDroppedAtDestination:(NSURL *)dropDestination forDraggedItems:(NSArray *)items NS_DEPRECATED_MAC(10_0, 10_13, "Use NSFilePromiseReceiver objects instead");
 
 @end
 
@@ -378,7 +382,7 @@
 - (void)outlineView:(NSOutlineView *)outlineView didDragTableColumn:(NSTableColumn *)tableColumn;
 
 /* Optional - Tool Tip support
-    When the user pauses over a cell, the value returned from this method will be displayed in a tooltip.  'point' represents the current mouse location in view coordinates.  If you don't want a tooltip at that location, return nil or the empty string.  On entry, 'rect' represents the proposed active area of the tooltip.  By default, rect is computed as [cell drawingRectForBounds:cellFrame].  To control the default active area, you can modify the 'rect' parameter.
+    When the user pauses over a cell, the value returned from this method will be displayed in a tooltip.  'point' represents the current mouse location in view coordinates.  If you don't want a tooltip at that location, return an empty string.  On entry, 'rect' represents the proposed active area of the tooltip.  By default, rect is computed as [cell drawingRectForBounds:cellFrame].  To control the default active area, you can modify the 'rect' parameter.
 */
 - (NSString *)outlineView:(NSOutlineView *)outlineView toolTipForCell:(NSCell *)cell rect:(NSRectPointer)rect tableColumn:(nullable NSTableColumn *)tableColumn item:(id)item mouseLocation:(NSPoint)mouseLocation;
 
@@ -477,8 +481,8 @@
  
  NOTE: These keys are backwards compatible to 10.7, however, the symbol is not exported prior to 10.9 and the regular string value must be used (i.e.: @"NSOutlineViewDisclosureButtonKey").
  */
-APPKIT_EXTERN NSString * const NSOutlineViewDisclosureButtonKey NS_AVAILABLE_MAC(10_9); // The normal triangle disclosure button
-APPKIT_EXTERN NSString * const NSOutlineViewShowHideButtonKey NS_AVAILABLE_MAC(10_9); // The show/hide button used in "Source Lists"
+APPKIT_EXTERN NSUserInterfaceItemIdentifier const NSOutlineViewDisclosureButtonKey NS_AVAILABLE_MAC(10_9); // The normal triangle disclosure button
+APPKIT_EXTERN NSUserInterfaceItemIdentifier const NSOutlineViewShowHideButtonKey NS_AVAILABLE_MAC(10_9); // The show/hide button used in "Source Lists"
 
 /* Notifications
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFImageRep.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFImageRep.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFImageRep.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFImageRep.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSPDFImageRep.h
         Application Kit
-        Copyright (c) 1999-2016, Apple Inc.
+        Copyright (c) 1999-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFInfo.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFInfo.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFInfo.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFInfo.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSPDFInfo.h
         Application Kit
-        Copyright (c) 2013-2016, Apple Inc.
+        Copyright (c) 2013-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -30,7 +30,7 @@
 @property (copy) NSArray<NSString *> *tagNames;
 @property NSPaperOrientation orientation;
 @property NSSize paperSize;
-@property (readonly) NSMutableDictionary<NSString *, id> *attributes;
+@property (readonly) NSMutableDictionary<NSPrintInfoAttributeKey, id> *attributes;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFPanel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFPanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFPanel.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPDFPanel.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSPDFPanel.h
         Application Kit
-        Copyright (c) 2013-2016, Apple Inc.
+        Copyright (c) 2013-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPICTImageRep.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPICTImageRep.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPICTImageRep.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPICTImageRep.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSPICTImageRep.h
         Application Kit
-        Copyright (c) 1997-2016, Apple Inc.
+        Copyright (c) 1997-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -25,8 +25,8 @@
 #endif
 }
 
-+ (nullable instancetype)imageRepWithData:(NSData*)pictData;
-- (nullable instancetype)initWithData:(NSData*)pictData;
++ (nullable instancetype)imageRepWithData:(NSData *)pictData;
+- (nullable instancetype)initWithData:(NSData *)pictData;
 
 @property (readonly, copy) NSData *PICTRepresentation;
 @property (readonly) NSRect boundingBox;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageController.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  NSPageController.h
  Application Kit
- Copyright (c) 2011-2016, Apple Inc.
+ Copyright (c) 2011-2017, Apple Inc.
  All rights reserved.
  */
 
@@ -16,6 +16,8 @@
 @class NSMutableDictionary, NSView;
 @protocol NSPageControllerDelegate;
 
+typedef NSString * NSPageControllerObjectIdentifier NS_EXTENSIBLE_STRING_ENUM;
+
 typedef NS_ENUM(NSInteger, NSPageControllerTransitionStyle) {
     NSPageControllerTransitionStyleStackHistory, // Pages are stacked on top of each other. Pages animate out to the right to reveal the previous page. Next pages animate in from the right. (See Safari as an example)
     NSPageControllerTransitionStyleStackBook,	 // Pages are stacked on top of each other. Pages animate out to the left to reveal the next page. Previous pages animate in from the left. (See Preview as an example)
@@ -27,9 +29,9 @@
 @private
     NSView *_contentView;
     NSViewController *_selectedViewController;
-    NSString *_currentIdentifier;
+    NSPageControllerObjectIdentifier _currentIdentifier;
     NSPageControllerTransitionStyle _transitionStyle;
-    id<NSPageControllerDelegate> _delegate;
+    __weak id<NSPageControllerDelegate> _delegate;
     NSInteger _selectedIndex;
     NSMutableArray *_arrangedObjects;
     NSMutableArray *_snapshots;
@@ -56,13 +58,13 @@
     NSMutableDictionary *_templateCache;
     NSView *_transitionView;
     
-    id _animator;
+    __weak id _animator;
     NSDictionary *_animationsDictionary;
     
     id _private;
 }
 
-@property (nullable, assign) IBOutlet id<NSPageControllerDelegate> delegate;
+@property (nullable, weak) IBOutlet id<NSPageControllerDelegate> delegate;
 
 /* The viewController associated with the selected arrangedObject. May be nil if delegate is not supplying viewControllers.
  */
@@ -106,11 +108,11 @@
 
 /* Return the identifier of the view controller that owns a view to display the object. If NSPageController does not have an unused viewController for this identifier, then you will be asked to create one via pageController:viewControllerForIdentifier.
  */
-- (NSString *)pageController:(NSPageController *)pageController identifierForObject:(id)object;
+- (NSPageControllerObjectIdentifier)pageController:(NSPageController *)pageController identifierForObject:(id)object;
 
 /* NSPageController will cache as many viewControllers and views as necessary to maintain performance. This method is called whenever another instance is required. Note: The viewController may become the selectedViewController after a transition if necessary.
  */
-- (NSViewController *)pageController:(NSPageController *)pageController viewControllerForIdentifier:(NSString *)identifier;
+- (NSViewController *)pageController:(NSPageController *)pageController viewControllerForIdentifier:(NSPageControllerObjectIdentifier)identifier;
 
 /* NOTE: The following 2 methods are only useful if you also implement the above two methods.
  */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPageLayout.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSPageLayout.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanGestureRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanGestureRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanGestureRecognizer.h	2016-11-28 23:51:05.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanGestureRecognizer.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPanGestureRecognizer.h
     Application Kit
-    Copyright (c) 2013-2016, Apple Inc.
+    Copyright (c) 2013-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPanel.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPanel.h
     Application Kit
-    Copyright (c) 1994-2016, Apple Inc.
+    Copyright (c) 1994-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,6 +1,6 @@
 /*
         NSParagraphStyle.h
-        Copyright (c) 1994-2015, Apple Inc.  All rights reserved.
+        Copyright (c) 1994-2017, Apple Inc.  All rights reserved.
  
 	NSParagraphStyle and NSMutableParagraphStyle hold paragraph style information
 	NSTextTab holds information about a single tab stop
@@ -15,7 +15,8 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // NSTextTab
-APPKIT_EXTERN NSString * NSTabColumnTerminatorsAttributeName NS_AVAILABLE(10_0, 7_0); // An attribute for NSTextTab options.  The value is NSCharacterSet.  The character set is used to determine the tab column terminating character.  The tab and newline characters are implied even if not included in the character set.
+typedef NSString * NSTextTabOptionKey NS_STRING_ENUM;
+APPKIT_EXTERN NSTextTabOptionKey  NSTabColumnTerminatorsAttributeName NS_AVAILABLE(10_0, 7_0); // An attribute for NSTextTab options.  The value is NSCharacterSet.  The character set is used to determine the tab column terminating character.  The tab and newline characters are implied even if not included in the character set.
 
 NS_CLASS_AVAILABLE(10_0, 7_0) @interface NSTextTab : NSObject <NSCopying, NSCoding, NSSecureCoding>
 {
@@ -34,12 +35,12 @@
 
 + (NSCharacterSet *)columnTerminatorsForLocale:(nullable NSLocale *)aLocale NS_AVAILABLE(10_11, 7_0); // Returns the column terminators for locale. Passing nil returns an instance corresponding to +[NSLocale systemLocale]. For matching user's formatting preferences, pass +[NSLocale currentLocale]. Can be used as the value for NSTabColumnTerminatorsAttributeName to make a decimal tab stop.
 
-- (instancetype)initWithTextAlignment:(NSTextAlignment)alignment location:(CGFloat)loc options:(NSDictionary<NSString *, id> *)options NS_DESIGNATED_INITIALIZER; // Initializes a text tab with the text alignment, location, and options.  The text alignment is used to determine the position of text inside the tab column.
+- (instancetype)initWithTextAlignment:(NSTextAlignment)alignment location:(CGFloat)loc options:(NSDictionary<NSTextTabOptionKey, id> *)options NS_DESIGNATED_INITIALIZER; // Initializes a text tab with the text alignment, location, and options.  The text alignment is used to determine the position of text inside the tab column.
 
 
-@property(readonly) NSTextAlignment alignment;  // Defines the alignment of tab column contents. NSTextAlignmentNatural and NSTextAlignmentJustified are resolved either NSTextAlignmentLeft or NSTextAlignmentRight based on the user's preferred language.
-@property(readonly) CGFloat location; // Location of the tab stop inside the line fragment rect coordinate system
-@property(readonly) NSDictionary<NSString *, id> *options; // Optional configuration attributes
+@property (readonly) NSTextAlignment alignment;  // Defines the alignment of tab column contents. NSTextAlignmentNatural and NSTextAlignmentJustified are resolved either NSTextAlignmentLeft or NSTextAlignmentRight based on the user's preferred language.
+@property (readonly) CGFloat location; // Location of the tab stop inside the line fragment rect coordinate system
+@property (readonly) NSDictionary<NSTextTabOptionKey, id> *options; // Optional configuration attributes
 @end
 
 
@@ -82,40 +83,40 @@
     id _extraData;
 }
 
-+ (NSParagraphStyle *)defaultParagraphStyle; // This class method returns a shared and cached NSParagraphStyle instance with the default style settings, with same value as the result of [[NSParagraphStyle alloc] init].
+@property (class, readonly, copy) NSParagraphStyle *defaultParagraphStyle; // This class property returns a shared and cached NSParagraphStyle instance with the default style settings, with same value as the result of [[NSParagraphStyle alloc] init].
 
 + (NSWritingDirection)defaultWritingDirectionForLanguage:(nullable NSString *)languageName;  // languageName is in ISO lang region format
 
-@property(readonly) CGFloat lineSpacing; // "Leading": distance between the bottom of one line fragment and top of next (applied between lines in the same container). This value is included in the line fragment heights in layout manager.
-@property(readonly) CGFloat paragraphSpacing; // Distance between the bottom of this paragraph and top of next (or the beginning of its paragraphSpacingBefore, if any).
-@property(readonly) NSTextAlignment alignment;
+@property (readonly) CGFloat lineSpacing; // "Leading": distance between the bottom of one line fragment and top of next (applied between lines in the same container). This value is included in the line fragment heights in layout manager.
+@property (readonly) CGFloat paragraphSpacing; // Distance between the bottom of this paragraph and top of next (or the beginning of its paragraphSpacingBefore, if any).
+@property (readonly) NSTextAlignment alignment;
 
 // The following values are relative to the appropriate margin (depending on the paragraph direction)
 
-@property(readonly) CGFloat headIndent; // Distance from margin to front edge of paragraph
-@property(readonly) CGFloat tailIndent; // Distance from margin to back edge of paragraph; if negative or 0, from other margin
-@property(readonly) CGFloat firstLineHeadIndent; // Distance from margin to edge appropriate for text direction
+@property (readonly) CGFloat headIndent; // Distance from margin to front edge of paragraph
+@property (readonly) CGFloat tailIndent; // Distance from margin to back edge of paragraph; if negative or 0, from other margin
+@property (readonly) CGFloat firstLineHeadIndent; // Distance from margin to edge appropriate for text direction
 
-@property(readonly) CGFloat minimumLineHeight; // Line height is the distance from bottom of descenders to top of ascenders; basically the line fragment height. Does not include lineSpacing (which is added after this computation).
-@property(readonly) CGFloat maximumLineHeight; // 0 implies no maximum.
+@property (readonly) CGFloat minimumLineHeight; // Line height is the distance from bottom of descenders to top of ascenders; basically the line fragment height. Does not include lineSpacing (which is added after this computation).
+@property (readonly) CGFloat maximumLineHeight; // 0 implies no maximum.
 
-@property(readonly) NSLineBreakMode lineBreakMode;
+@property (readonly) NSLineBreakMode lineBreakMode;
 
-@property(readonly) NSWritingDirection baseWritingDirection;
+@property (readonly) NSWritingDirection baseWritingDirection;
 
-@property(readonly) CGFloat lineHeightMultiple; // Natural line height is multiplied by this factor (if positive) before being constrained by minimum and maximum line height.
-@property(readonly) CGFloat paragraphSpacingBefore; // Distance between the bottom of the previous paragraph (or the end of its paragraphSpacing, if any) and the top of this paragraph.
+@property (readonly) CGFloat lineHeightMultiple; // Natural line height is multiplied by this factor (if positive) before being constrained by minimum and maximum line height.
+@property (readonly) CGFloat paragraphSpacingBefore; // Distance between the bottom of the previous paragraph (or the end of its paragraphSpacing, if any) and the top of this paragraph.
 
 // Specifies the threshold for hyphenation.  Valid values lie between 0.0 and 1.0 inclusive.  Hyphenation will be attempted when the ratio of the text width as broken without hyphenation to the width of the line fragment is less than the hyphenation factor.  When this takes on its default value of 0.0, the layout manager's hyphenation factor is used instead.  When both are 0.0, hyphenation is disabled.
-@property(readonly) float hyphenationFactor;
+@property (readonly) float hyphenationFactor;
 
-@property(readonly,copy) NSArray<NSTextTab *> *tabStops NS_AVAILABLE(10_0, 7_0); // An array of NSTextTabs. Contents should be ordered by location. The default value is an array of 12 left-aligned tabs at 28pt interval
-@property(readonly) CGFloat defaultTabInterval NS_AVAILABLE(10_0, 7_0); // The default tab interval used for locations beyond the last element in tabStops
+@property (readonly,copy) NSArray<NSTextTab *> *tabStops NS_AVAILABLE(10_0, 7_0); // An array of NSTextTabs. Contents should be ordered by location. The default value is an array of 12 left-aligned tabs at 28pt interval
+@property (readonly) CGFloat defaultTabInterval NS_AVAILABLE(10_0, 7_0); // The default tab interval used for locations beyond the last element in tabStops
 
-@property(readonly) BOOL allowsDefaultTighteningForTruncation NS_AVAILABLE(10_11, 9_0); // Tightens inter-character spacing in attempt to fit lines wider than the available space if the line break mode is one of the truncation modes before starting to truncate. YES by default for apps linked against 10.11 and later SDK. The maximum amount of tightening performed is determined by the system based on contexts such as font, line width, etc.
+@property (readonly) BOOL allowsDefaultTighteningForTruncation NS_AVAILABLE(10_11, 9_0); // Tightens inter-character spacing in attempt to fit lines wider than the available space if the line break mode is one of the truncation modes before starting to truncate. YES by default for apps linked against 10.11 and later SDK. The maximum amount of tightening performed is determined by the system based on contexts such as font, line width, etc.
 
 // Specifies the threshold for using tightening as an alternative to truncation when -allowsDefaultTighteningForTruncation=NO.  When the line break mode specifies truncation, the text system will attempt to tighten inter-character spacing as an alternative to truncation, provided that the ratio of the text width to the line fragment width does not exceed 1.0 + tighteningFactorForTruncation.  Otherwise the text will be truncated at a location determined by the line break mode.  The default value is 0.0 for apps linked against 10.11 and later SDK. This property is ignored when -allowsDefaultTighteningForTruncation=YES. Explicitly setting this property to 0.0 has a side effect of also setting -allowsDefaultTighteningForTruncation to NO.
-@property(readonly) float tighteningFactorForTruncation;
+@property (readonly) float tighteningFactorForTruncation;
 
 @property (readonly, copy) NSArray<__kindof NSTextBlock *> *textBlocks;    // Array to specify the text blocks containing the paragraph, nested from outermost to innermost.
 @property (readonly, copy) NSArray<NSTextList *> *textLists;     // Array to specify the text lists containing the paragraph, nested from outermost to innermost.
@@ -140,7 +141,7 @@
 @property CGFloat lineHeightMultiple;
 @property CGFloat paragraphSpacingBefore;
 @property float hyphenationFactor;
-@property(null_resettable, copy) NSArray<NSTextTab *> *tabStops NS_AVAILABLE(10_0, 7_0);
+@property (null_resettable, copy) NSArray<NSTextTab *> *tabStops NS_AVAILABLE(10_0, 7_0);
 @property CGFloat defaultTabInterval NS_AVAILABLE(10_0, 7_0);
 @property BOOL allowsDefaultTighteningForTruncation NS_AVAILABLE(10_11, 9_0);
 
@@ -150,8 +151,8 @@
 - (void)setParagraphStyle:(NSParagraphStyle *)obj NS_AVAILABLE(10_0, 9_0);
 
 @property float tighteningFactorForTruncation;
-@property(copy) NSArray<__kindof NSTextBlock *> *textBlocks;
-@property(copy) NSArray<NSTextList *> *textLists;
+@property (copy) NSArray<__kindof NSTextBlock *> *textBlocks;
+@property (copy) NSArray<NSTextList *> *textLists;
 @property NSInteger headerLevel;
 @end
 
@@ -166,7 +167,7 @@
 
 @interface NSTextTab (NSTextTabDeprecated)
 - (instancetype)initWithType:(NSTextTabType)type location:(CGFloat)loc; // Use -initWithTextAlignment:location:options:
-@property(readonly) NSTextTabType tabStopType; // Use -alignment and -options
+@property (readonly) NSTextTabType tabStopType; // Use -alignment and -options
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboard.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSPasteboard.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -19,29 +19,31 @@
 
-APPKIT_EXTERN NSString *NSGeneralPboard;
-APPKIT_EXTERN NSString *NSFontPboard;
-APPKIT_EXTERN NSString *NSRulerPboard;
-APPKIT_EXTERN NSString *NSFindPboard;
-APPKIT_EXTERN NSString *NSDragPboard;
+typedef NSString * NSPasteboardName NS_EXTENSIBLE_STRING_ENUM;
+APPKIT_EXTERN NSPasteboardName NSPasteboardNameGeneral NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSPasteboardName NSPasteboardNameFont NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSPasteboardName NSPasteboardNameRuler NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSPasteboardName NSPasteboardNameFind NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSPasteboardName NSPasteboardNameDrag NS_AVAILABLE_MAC(10_13);
 
 /* Options for prepareForNewContentsWithOptions: */
 
@@ -50,10 +52,21 @@
 } NS_ENUM_AVAILABLE_MAC(10_12);
 
  /* An NSPasteboard can contain multiple items.  Any object that implements the NSPasteboardWriting and NSPasteboardReading protocols can be written and read on the pasteboard directly.  This allows common pasteboard classes such as URLs, colors, images, strings, attributed strings, and sounds to be written and read without an intermediary object.  The custom classes of an application can also implement these protocols for use with the pasteboard.
 */
 
-
 @class NSPasteboardItem;
 
 @interface NSPasteboard : NSObject
@@ -70,11 +83,11 @@
     void *		_reserved[3] __unused;
 }
 
-+ (NSPasteboard *)generalPasteboard;
-+ (NSPasteboard *)pasteboardWithName:(NSString *)name;
+@property (class, readonly, strong) NSPasteboard *generalPasteboard;
++ (NSPasteboard *)pasteboardWithName:(NSPasteboardName)name;
 + (NSPasteboard *)pasteboardWithUniqueName;
 
-@property (readonly, copy) NSString *name;
+@property (readonly, copy) NSPasteboardName name;
 
 @property (readonly) NSInteger changeCount;
 
@@ -82,7 +95,7 @@
 
 /* Prepares the pasteboard for new contents, clearing the existing contents of the pasteboard. This is the first step in providing data on the pasteboard. Any options specified will persist until prepareForNewContentsWithOptions: or clearContents is called. Returns the change count of the pasteboard.
  */
-- (NSInteger)prepareForNewContentsWithOptions:(NSPasteboardContentsOptions)options NS_SWIFT_NAME(prepareForNewContents(with:)) NS_AVAILABLE_MAC(10_12);
+- (NSInteger)prepareForNewContentsWithOptions:(NSPasteboardContentsOptions)options NS_AVAILABLE_MAC(10_12);
 
 /* Prepares the pasteboard for new contents, clearing the existing contents of the pasteboard.  This is equivalent to calling prepareForNewContentsWithOptions: with no options.  Returns the change count of the pasteboard.
 */
@@ -98,7 +111,7 @@
 
 Example: there are five items on the pasteboard, two contain TIFF data, two contain RTF data, one contains a private data type.  Calling -readObjectsForClasses: with just the NSImage class, will return an array containing two image objects.  Calling with just the NSAttributedString class, will return an array containing two attributed strings.  Calling with both classes will return two image objects and two attributed strings.  Note that in the above examples, the count of objects returned is less than the number of items on the pasteboard.  Only objects of the requested classes are returned.  You can always ensure to receive one object per item on the pasteboard by including the NSPasteboardItem class in the array of classes.  In this example, an array containing the NSImage, NSAttributedString, and NSSPasteboardItem classes will return an array with two images, two attributed strings, and one pasteboard item containing the private data type.
 */
-- (nullable NSArray *)readObjectsForClasses:(NSArray<Class> *)classArray options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE_MAC(10_6);
+- (nullable NSArray *)readObjectsForClasses:(NSArray<Class> *)classArray options:(nullable NSDictionary<NSPasteboardReadingOptionKey, id> *)options NS_AVAILABLE_MAC(10_6);
 
 
 /* Returns all pasteboard items.  Returns nil if there is an error retrieving pasteboard items.
@@ -118,7 +131,7 @@
 
 /* Method to validate whether at least one instance of any of the provided classes can be created with data on the pasteboard.  Classes in the provided array must implement the NSPasteboardReading protocol.  Additional options, such as restricting the search to file URLs, or URLs particular content types, can be specified with an options dictionary.  See the comments for the reading option keys for a full description.
 */
-- (BOOL)canReadObjectForClasses:(NSArray<Class> *)classArray options:(nullable NSDictionary<NSString *, id> *)options NS_AVAILABLE_MAC(10_6);
+- (BOOL)canReadObjectForClasses:(NSArray<Class> *)classArray options:(nullable NSDictionary<NSPasteboardReadingOptionKey, id> *)options NS_AVAILABLE_MAC(10_6);
 
 
 /* The following methods all operate on what is conceptually the first item on the pasteboard.  They accept UTIs and pboard type strings.  In a future release they may take only UTIs.
 /*** NSPasteboardWriting and NSPasteboardReading Protocols ***/
 
 
@@ -195,19 +196,19 @@
 @required
 /* Returns an array of UTI strings of data types the receiver can write to the pasteboard.  By default, data for the first returned type is put onto the pasteboard immediately, with the remaining types being promised.  To change the default behavior, implement -writingOptionsForType:pasteboard: and return NSPasteboardWritingPromised to lazily provided data for types, return no option to provide the data for that type immediately.  Use the pasteboard argument to provide different types based on the pasteboard name, if desired.  Do not perform other pasteboard operations in the method implementation.
  */
-- (NSArray<NSString *> *)writableTypesForPasteboard:(NSPasteboard *)pasteboard;
+- (NSArray<NSPasteboardType> *)writableTypesForPasteboard:(NSPasteboard *)pasteboard;
 
 
 @optional
 /* Returns options for writing data of a type to a pasteboard.  Use the pasteboard argument to provide different options based on the pasteboard name, if desired.  Do not perform other pasteboard operations in the method implementation.
  */
    -/* Pasteboard Reading Options
+- (NSPasteboardWritingOptions)writingOptionsForType:(NSPasteboardType)type pasteboard:(NSPasteboard *)pasteboard;
 
 
 @required
 /* Returns the appropriate property list object for the provided type.  This will commonly be the NSData for that data type.  However, if this method returns either a string, or any other property-list type, the pasteboard will automatically convert these items to the correct NSData format required for the pasteboard.
  */
-- (nullable id)pasteboardPropertyListForType:(NSString *)type;
+- (nullable id)pasteboardPropertyListForType:(NSPasteboardType)type;
 
 @end
 
@@ -232,19 +233,19 @@
 /* Returns an array of data types as UTI strings that the receiver can read from the pasteboard and be initialized from.  By default, the NSData for the type is provided to -initWithPasteboardPropertyList:ofType:.  By implementing -readingOptionsForType:pasteboard: and specifying a different option, the NSData for that type can be automatically converted to an NSString or property list object before being passed to -readingOptionsForType:pasteboard:.  Use the pasteboard argument to provide different types based on the pasteboard name, if desired.  Do not perform other pasteboard operations in the method implementation.
  */
 @required
-+ (NSArray<NSString *> *)readableTypesForPasteboard:(NSPasteboard *)pasteboard;
++ (NSArray<NSPasteboardType> *)readableTypesForPasteboard:(NSPasteboard *)pasteboard;
 
 
 @optional
 /* Returns options for reading data of a type from a pasteboard.  Use the pasteboard argument to provide different options based on the pasteboard name, if desired.  Do not perform other pasteboard operations in the method implementation.
  */
-+ (NSPasteboardReadingOptions)readingOptionsForType:(NSString *)type pasteboard:(NSPasteboard *)pasteboard;
++ (NSPasteboardReadingOptions)readingOptionsForType:(NSPasteboardType)type pasteboard:(NSPasteboard *)pasteboard;
 
 
 /* Initializes an instance with a property list object and a type string.  By default, the property list object is the NSData for that type on the pasteboard.  By specifying an NSPasteboardReading option for a type, the data on the pasteboard can be retrieved and automatically converted to a string or property list instead.  This method is considered optional because if there is a single type returned from +readableTypesForPasteboard, and that type uses the NSPasteboardReadingAsKeyedArchive reading option, then initWithCoder: will be called to initialize a new instance from the keyed archive.
  */
 @optional
-- (nullable id)initWithPasteboardPropertyList:(id)propertyList ofType:(NSString *)type;
+- (nullable id)initWithPasteboardPropertyList:(id)propertyList ofType:(NSPasteboardType)type;
 
 @end
 
@@ -288,29 +289,29 @@
 /*** Pboard Types ***/
 
 /* Use of pboard types should be replaced with use of UTIs.  Pboard types will be deprecated in a future release. */
-APPKIT_EXTERN NSString *NSStringPboardType;	    // Use NSPasteboardTypeString
-APPKIT_EXTERN NSString *NSFilenamesPboardType;	    // Use -writeObjects: to write file URLs to the pasteboard
-APPKIT_EXTERN NSString *NSTIFFPboardType;	    // Use NSPasteboardTypeTIFF
-APPKIT_EXTERN NSString *NSRTFPboardType;	    // Use NSPasteboardTypeRTF
-APPKIT_EXTERN NSString *NSTabularTextPboardType;    // Use NSPasteboardTypeTabularText
-APPKIT_EXTERN NSString *NSFontPboardType;	    // Use NSPasteboardTypeFont
-APPKIT_EXTERN NSString *NSRulerPboardType;	    // Use NSPasteboardTypeRuler
-APPKIT_EXTERN NSString *NSColorPboardType;	    // Use NSPasteboardTypeColor
-APPKIT_EXTERN NSString *NSRTFDPboardType;	    // Use NSPasteboardTypeRTFD
-APPKIT_EXTERN NSString *NSHTMLPboardType;	    // Use NSPasteboardTypeHTML
-APPKIT_EXTERN NSString *NSURLPboardType;	    // Use -writeObjects: to write URLs to the pasteboard
-APPKIT_EXTERN NSString *NSPDFPboardType;	    // Use NSPasteboardTypePDF
-APPKIT_EXTERN NSString *NSMultipleTextSelectionPboardType   NS_AVAILABLE_MAC(10_5); // Use NSPasteboardTypeMultipleTextSelection
-
-APPKIT_EXTERN NSString *NSPostScriptPboardType;	    // Use @"com.adobe.encapsulated-postscript"
-APPKIT_EXTERN NSString *NSVCardPboardType; // Use (NSString *)kUTTypeVCard
-APPKIT_EXTERN NSString *NSInkTextPboardType; // Use (NSString *)kUTTypeInkText
+APPKIT_EXTERN NSPasteboardType NSStringPboardType;	    // Use NSPasteboardTypeString
+APPKIT_EXTERN NSPasteboardType NSFilenamesPboardType;	    // Use -writeObjects: to write file URLs to the pasteboard
+APPKIT_EXTERN NSPasteboardType NSTIFFPboardType;	    // Use NSPasteboardTypeTIFF
+APPKIT_EXTERN NSPasteboardType NSRTFPboardType;	    // Use NSPasteboardTypeRTF
+APPKIT_EXTERN NSPasteboardType NSTabularTextPboardType;    // Use NSPasteboardTypeTabularText
+APPKIT_EXTERN NSPasteboardType NSFontPboardType;	    // Use NSPasteboardTypeFont
+APPKIT_EXTERN NSPasteboardType NSRulerPboardType;        // Use NSPasteboardTypeRuler
+APPKIT_EXTERN NSPasteboardType NSColorPboardType;        // Use NSPasteboardTypeColor
+APPKIT_EXTERN NSPasteboardType NSRTFDPboardType;        // Use NSPasteboardTypeRTFD
+APPKIT_EXTERN NSPasteboardType NSHTMLPboardType;        // Use NSPasteboardTypeHTML
+APPKIT_EXTERN NSPasteboardType NSURLPboardType;        // Use -writeObjects: to write URLs to the pasteboard
+APPKIT_EXTERN NSPasteboardType NSPDFPboardType;        // Use NSPasteboardTypePDF
+APPKIT_EXTERN NSPasteboardType NSMultipleTextSelectionPboardType   NS_AVAILABLE_MAC(10_5); // Use NSPasteboardTypeMultipleTextSelection
+
+APPKIT_EXTERN NSPasteboardType NSPostScriptPboardType;        // Use @"com.adobe.encapsulated-postscript"
+APPKIT_EXTERN NSPasteboardType NSVCardPboardType; // Use (NSString *)kUTTypeVCard
+APPKIT_EXTERN NSPasteboardType NSInkTextPboardType; // Use (NSString *)kUTTypeInkText
 
 // HFS Promise type for dragging only
-APPKIT_EXTERN NSString *NSFilesPromisePboardType; // Use (NSString *)kPasteboardTypeFileURLPromise
+APPKIT_EXTERN NSPasteboardType NSFilesPromisePboardType; // Use (NSString *)kPasteboardTypeFileURLPromise
 
 /* This UTI constant has been replaced by NSPasteboardTypeTextFinderOptions. */
-APPKIT_EXTERN NSString *const NSPasteboardTypeFindPanelSearchOptions	NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSPasteboardType const NSPasteboardTypeFindPanelSearchOptions    NS_AVAILABLE_MAC(10_6);
 
 /*** File Contents ***/
 
@@ -318,32 +319,38 @@
 
 @interface NSPasteboard(NSFileContents)
 - (BOOL)writeFileContents:(NSString *)filename;
-- (nullable NSString *)readFileContentsType:(nullable NSString *)type toFile:(NSString *)filename;
+- (nullable NSString *)readFileContentsType:(nullable NSPasteboardType)type toFile:(NSString *)filename;
 
 - (BOOL)writeFileWrapper:(NSFileWrapper *)wrapper;
 - (nullable NSFileWrapper *)readFileWrapper;
 
 @end
 
-APPKIT_EXTERN NSString *NSFileContentsPboardType;   
+APPKIT_EXTERN NSPasteboardType NSFileContentsPboardType;
 
-APPKIT_EXTERN NSString * __nullable NSCreateFilenamePboardType( NSString *fileType);
-APPKIT_EXTERN NSString * __nullable NSCreateFileContentsPboardType( NSString *fileType);
-APPKIT_EXTERN NSString * __nullable NSGetFileType( NSString *pboardType);
-APPKIT_EXTERN NSArray<NSString *> * __nullable NSGetFileTypes( NSArray<NSString *> *pboardTypes);
+APPKIT_EXTERN NSPasteboardType __nullable NSCreateFilenamePboardType(NSString *fileType);
+APPKIT_EXTERN NSPasteboardType __nullable NSCreateFileContentsPboardType(NSString *fileType);
+APPKIT_EXTERN NSString * __nullable NSGetFileType(NSPasteboardType pboardType);
+APPKIT_EXTERN NSArray<NSString *> * __nullable NSGetFileTypes(NSArray<NSPasteboardType> *pboardTypes);
 
 
 /*** Deprecated ***/
 
 /*** Everything remaining in this header is deprecated and should not be used ***/
 
+APPKIT_EXTERN NSPasteboardName NSGeneralPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameGeneral", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSFontPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameFont", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSRulerPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameRuler", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSFindPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameFind", 10.0, 10.13);
+APPKIT_EXTERN NSPasteboardName NSDragPboard NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSPasteboardNameDrag", 10.0, 10.13);
+
 /* NSPICTPboardType is deprecated in SnowLeopard.  The PICT format was formally deprecated in Tiger along with QuickDraw.  Applications should not be explicitly providing or looking for PICT data on the pasteboard.
 
 To aid in this deprecation, if PICT is the only image type on the pasteboard, as is sometimes the case when copying images from 32-bit Carbon applications, a translated image type will be automatically reported and provided by NSPasteboard.  The translated type is added to the types array ahead of PICT so that the deprecated PICT format is not the preferred format.  In addition, when an application provides image data to NSPasteboard, the Carbon Pasteboard Manager will automatically make a PICT translation available to 32-bit Carbon applications.
 
 Although NSPICTPboardType and its UTI equivalent kUTTypePICT will appear in a pasteboard's type array retrieved from the existing NSPasteboard API, it may cease to be reported in future releases.
 */
-APPKIT_EXTERN NSString *NSPICTPboardType NS_DEPRECATED_MAC(10_0, 10_6);
+APPKIT_EXTERN NSPasteboardType NSPICTPboardType NS_DEPRECATED_MAC(10_0, 10_6);
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPasteboardItem.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSPasteboardItem.h
 	Application Kit
-	Copyright (c) 2008-2016, Apple Inc.
+	Copyright (c) 2008-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -46,27 +46,27 @@
 
 /* Returns an array of UTI strings of the data types supported by the receiver.
 */
-@property (readonly, copy) NSArray<NSString *> *types;
+@property (readonly, copy) NSArray<NSPasteboardType> *types;
 
 /* Given an array of types, will return the first type contained in the pasteboard item, according to the sender's ordering of types.  It will check for UTI conformance of the requested types, preferring an exact match to conformance.
 */
-- (nullable NSString *)availableTypeFromArray:(NSArray<NSString *> *)types;
+- (nullable NSPasteboardType)availableTypeFromArray:(NSArray<NSPasteboardType> *)types;
 
 /* Promises the types and registers the data provider to be messaged to provide the data for that type when requested.
 */
-- (BOOL)setDataProvider:(id <NSPasteboardItemDataProvider>)dataProvider forTypes:(NSArray *)types;
+- (BOOL)setDataProvider:(id<NSPasteboardItemDataProvider>)dataProvider forTypes:(NSArray<NSPasteboardType> *)types;
 
 /* Sets a value for the provided UTI type string.
 */
-- (BOOL)setData:(nullable NSData *)data forType:(NSString *)type;
-- (BOOL)setString:(nullable NSString *)string forType:(NSString *)type;
-- (BOOL)setPropertyList:(nullable id)propertyList forType:(NSString *)type;
+- (BOOL)setData:(NSData *)data forType:(NSPasteboardType)type;
+- (BOOL)setString:(NSString *)string forType:(NSPasteboardType)type;
+- (BOOL)setPropertyList:(id)propertyList forType:(NSPasteboardType)type;
 
 /* Returns a value for the provided UTI type string.
 */
-- (nullable NSData *)dataForType:(NSString *)type;
-- (nullable NSString *)stringForType:(NSString *)type;
-- (nullable id)propertyListForType:(NSString *)type;
+- (nullable NSData *)dataForType:(NSPasteboardType)type;
+- (nullable NSString *)stringForType:(NSPasteboardType)type;
+- (nullable id)propertyListForType:(NSPasteboardType)type;
 
 @end
 
@@ -76,7 +76,7 @@
 /* Implemented by the data provider of a pasteboard item, to provide the data for a particular UTI type.
 */
 @required
-- (void)pasteboard:(nullable NSPasteboard *)pasteboard item:(NSPasteboardItem *)item provideDataForType:(NSString *)type;
+- (void)pasteboard:(nullable NSPasteboard *)pasteboard item:(NSPasteboardItem *)item provideDataForType:(NSPasteboardType)type;
 
 /* One data provider can provide data for more than one pasteboard item.  This method is called when the pasteboard no longer needs the data provider for any of its pasteboard items.  This can be either because the data provider has fulfilled all promises, or because ownership of the pasteboard has changed.
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathCell.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPathCell.h
     Application Kit
-    Copyright (c) 2005-2016, Apple Inc.
+    Copyright (c) 2005-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -62,7 +62,7 @@
     NSAnimation *_animation;
     NSArray *_allowedTypes;
     SEL _doubleAction;
-    id _delegate;
+    __weak id<NSPathCellDelegate> _delegate;
     struct {
         unsigned int cbs:4;
         unsigned int reserved:28;
@@ -83,11 +83,11 @@
 
 @property (nullable, copy) NSArray<NSString *> *allowedTypes;
 
-@property (nullable, assign) id<NSPathCellDelegate> delegate;
+@property (nullable, weak) id<NSPathCellDelegate> delegate;
 
 /* Returns the class used to create pathComponentCells when automatically filling up the control. Subclassers can override this method to return a custom cell class that will automatically be used. By default, it will return [NSPathComponentCell class], or a specialized subclass thereof.
 */
-+ (Class)pathComponentCellClass;
+@property (class, readonly) Class pathComponentCellClass;
     
 @property (copy) NSArray<__kindof NSPathComponentCell *>  *pathComponentCells;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPathComponentCell.h
     Application Kit
-    Copyright (c) 2006-2016, Apple Inc.
+    Copyright (c) 2006-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -36,12 +36,12 @@
         unsigned int isDropTarget:1;
         unsigned int reserved:27;
     } _flags; 
-    id _aux __unused;
+    NSImage *_originalImage;
 }
 
 /* See NSPathComponent.h for details on the image & URL properties.
 */
-@property (nullable, copy) NSImage *image;
+@property (nullable, strong) NSImage *image;
 
 @property (nullable, copy) NSURL *URL;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControl.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPathControl.h
     Application Kit
-    Copyright (c) 2005-2016, Apple Inc.
+    Copyright (c) 2005-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControlItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControlItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControlItem.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPathControlItem.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  NSPathControlItem.h
  Application Kit
- Copyright (c) 2013-2016, Apple Inc.
+ Copyright (c) 2013-2017, Apple Inc.
  All rights reserved.
  */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPersistentDocument.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPersistentDocument.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPersistentDocument.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPersistentDocument.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSPersistentDocument.h
 	Application Kit
-	Copyright (c) 2004-2016, Apple Inc.
+	Copyright (c) 2004-2017, Apple Inc.
 	All rights reserved.
  */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButton.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButton.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButton.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButton.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSPopUpButton.h
         Application Kit
-        Copyright (c) 1997-2016, Apple Inc.
+        Copyright (c) 1997-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButtonCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButtonCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButtonCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopUpButtonCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSPopUpButtonCell.h
         Application Kit
-        Copyright (c) 1997-2016, Apple Inc.
+        Copyright (c) 1997-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopover.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPopover.h
     Application Kit
-    Copyright (c) 2010-2016, Apple Inc.
+    Copyright (c) 2010-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -64,7 +64,7 @@
     NSView *_positioningView;
     NSViewController *_contentViewController;
     NSWindow *_positioningWindow;
-    NSPopoverAppearance _appearance;
+    NSInteger _appearance;
     NSPopoverBehavior _behavior;
     id _popoverPrivateData;
     NSRectEdge _preferredEdge;
@@ -120,6 +120,8 @@
 @property(nullable, weak) IBOutlet id <NSPopoverDelegate> delegate;
 
 #if MAC_OS_X_VERSION_MIN_REQUIRED >= MAC_OS_X_VERSION_10_10
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wavailability"
 
 /*!
  * The appearance of the popover. The popover's contentView will inherit this appearance. The default effective appearance is the NSAppearanceNameVibrantLight appearance.
@@ -130,6 +132,7 @@
 
 @property (readonly, strong) NSAppearance *effectiveAppearance NS_AVAILABLE_MAC(10_10);
 
+#pragma clang diagnostic pop
 #else
 
 /*!
@@ -195,13 +198,12 @@
  */
 APPKIT_EXTERN NSString * const NSPopoverCloseReasonKey NS_AVAILABLE_MAC(10_7);
 
-/* Specifies that the popover is being closed in a standard way; a possible value for NSPopoverCloseReasonKey.
- */
-APPKIT_EXTERN NSString * const NSPopoverCloseReasonStandard NS_AVAILABLE_MAC(10_7);
-
-/* Specifies that the popover has been closed because it is being detached to a window; a possible value for NSPopoverCloseReasonKey.
- */
-APPKIT_EXTERN NSString * const NSPopoverCloseReasonDetachToWindow NS_AVAILABLE_MAC(10_7);
+/* Possible values for NSPopoverCloseReasonKey */
+typedef NSString * NSPopoverCloseReasonValue NS_STRING_ENUM;
+/* the popover is being closed in a standard way */
+APPKIT_EXTERN NSPopoverCloseReasonValue const NSPopoverCloseReasonStandard NS_AVAILABLE_MAC(10_7);
+/* The popover has been closed because it is being detached to a window */
+APPKIT_EXTERN NSPopoverCloseReasonValue const NSPopoverCloseReasonDetachToWindow NS_AVAILABLE_MAC(10_7);
 
 /*  Sent before the popover is shown. 
  */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h	2016-11-18 16:36:10.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  NSPopoverTouchBarItem.h
  Application Kit
- Copyright (c) 2015-2016, Apple Inc.
+ Copyright (c) 2015-2017, Apple Inc.
  All rights reserved.
 */
 
@@ -34,7 +34,7 @@
 }
 
 /*
-    The touch bar displayed when this item is "popped." By default this is an empty touch bar that cannot be customized. This property is archived.
+    The NSTouchBar displayed when this item is "popped." By default this is an empty bar that cannot be customized. This property is archived.
 */
 @property (strong) NSTouchBar *popoverTouchBar;
 
@@ -44,7 +44,7 @@
 @property (readwrite, copy, null_resettable) NSString *customizationLabel;
 
 /*
-    The view displayed when the item is in its hosted touch bar. By default, this is an NSButton whose target is this popover item, whose action is showPopover:, and whose image and title are bound to this item's collapsedRepresentationImage and collapsedRepresentationLabel respectively. This property is archived.
+    The view displayed when the item is in its hosted NSTouchBar. By default, this is an NSButton whose target is this popover item, whose action is showPopover:, and whose image and title are bound to this item's collapsedRepresentationImage and collapsedRepresentationLabel respectively. This property is archived.
 */
 @property (strong) __kindof NSView *collapsedRepresentation;
 
@@ -59,7 +59,7 @@
 @property (strong) NSString *collapsedRepresentationLabel;
 
 /*
-    A touchbar to be used exclusively for press-and-hold popovers. This touch bar can be the same as the one used for "popoverTouchBar" property, but does not have to be. When non-nil this touch bar will be displayed while the user holds their finger down on the collapsed representation and released when the user raises their finger. This tracking behavior is automatic, but popovers with custom collapsed representations will still need to send -showPopover: to start tracking.
+    An NSTouchBar to be used exclusively for press-and-hold popovers. This NSTouchBar can be the same as the one used for "popoverTouchBar" property, but does not have to be. When non-nil this NSTouchBar will be displayed while the user holds their finger down on the collapsed representation and released when the user raises their finger. This tracking behavior is automatic, but popovers with custom collapsed representations will still need to send -showPopover: to start tracking.
 
     This property is archived.
 */
@@ -71,12 +71,12 @@
 @property BOOL showsCloseButton;
 
 /*
-    Replaces the main touch bar with this item's popover touch bar. If this item is not visible, this method will have no effect. If this item ceases to be visible, the popover touch bar will automatically be ordered out.
+    Replaces the main NSTouchBar with this item's popover NSTouchBar. If this item is not visible, this method will have no effect. If this item ceases to be visible, the popover NSTouchBar will automatically be ordered out.
 */
 - (void)showPopover:(nullable id)sender;
 
 /*
-    This method will restore the previously visible main touch bar. This method can be invoked explicitly to order out a popover if interacting with an item inside it should close it.
+    This method will restore the previously visible main NSTouchBar. This method can be invoked explicitly to order out a popover if interacting with an item inside it should close it.
 */
 - (void)dismissPopover:(nullable id)sender;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditor.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSPredicateEditor.h
 	Application Kit
-	Copyright (c) 2006-2016, Apple Inc.
+	Copyright (c) 2006-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditorRowTemplate.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditorRowTemplate.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditorRowTemplate.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPredicateEditorRowTemplate.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSPredicateEditorRowTemplate.h
 	Application Kit
-	Copyright (c) 2006-2016, Apple Inc.
+	Copyright (c) 2006-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressGestureRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressGestureRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressGestureRecognizer.h	2016-11-28 23:51:08.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressGestureRecognizer.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPressGestureRecognizer.h
     Application Kit
-    Copyright (c) 2013-2016, Apple Inc.
+    Copyright (c) 2013-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressureConfiguration.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressureConfiguration.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressureConfiguration.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPressureConfiguration.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSPressureConfiguration.h
     Application Kit
-    Copyright (c) 2013-2016, Apple Inc.
+    Copyright (c) 2013-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintInfo.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSPrintInfo.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -10,6 +10,8 @@
 #import <Foundation/NSDictionary.h>
 #import <AppKit/AppKitDefines.h>
 
+#import <AppKit/NSPrinter.h>
+
 NS_ASSUME_NONNULL_BEGIN
 
 @class NSPDFInfo, NSPrinter;
@@ -29,54 +31,62 @@
     NSClipPagination = 2
 };
 
-/* Valid values for the NSPrintJobDisposition attribute.
-*/
-APPKIT_EXTERN NSString * const NSPrintSpoolJob;
-APPKIT_EXTERN NSString * const NSPrintPreviewJob;
-APPKIT_EXTERN NSString * const NSPrintSaveJob;
-APPKIT_EXTERN NSString * const NSPrintCancelJob;
+
+typedef NSString * NSPrintInfoAttributeKey NS_EXTENSIBLE_STRING_ENUM;
 
 /* Keys for page setup attributes that are recognized by NSPrintInfo.
 */
-APPKIT_EXTERN NSString * const NSPrintPaperName; // an NSString
-APPKIT_EXTERN NSString * const NSPrintPaperSize; // an NSValue containing an NSSize, in points
-APPKIT_EXTERN NSString * const NSPrintOrientation; // an NSNumber containing NSPaperOrientationPortrait or NSPaperOrientationLandscape
-APPKIT_EXTERN NSString * const NSPrintScalingFactor; // an NSNumber containing a floating-point percentage
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintPaperName; // an NSString
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintPaperSize; // an NSValue containing an NSSize, in points
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintOrientation; // an NSNumber containing NSPaperOrientationPortrait or NSPaperOrientationLandscape
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintScalingFactor; // an NSNumber containing a floating-point percentage
 
 /* Keys for pagination attributes that are recognized by NSPrintInfo.
 */
-APPKIT_EXTERN NSString * const NSPrintLeftMargin; // an NSNumber containing a measurement in floating-point points
-APPKIT_EXTERN NSString * const NSPrintRightMargin; // an NSNumber containing a measurement in floating-point points
-APPKIT_EXTERN NSString * const NSPrintTopMargin; // an NSNumber containing a measurement in floating-point points
-APPKIT_EXTERN NSString * const NSPrintBottomMargin; // an NSNumber containing a measurement in floating-point points
-APPKIT_EXTERN NSString * const NSPrintHorizontallyCentered; // an NSNumber containing a boolean value
-APPKIT_EXTERN NSString * const NSPrintVerticallyCentered; // an NSNumber containing a boolean value
-APPKIT_EXTERN NSString * const NSPrintHorizontalPagination; // an NSNumber containing NSAutoPagination, NSFitPagination, or NSClipPagination
-APPKIT_EXTERN NSString * const NSPrintVerticalPagination; // an NSNumber containing NSAutoPagination, NSFitPagination, or NSClipPagination
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintLeftMargin; // an NSNumber containing a measurement in floating-point points
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintRightMargin; // an NSNumber containing a measurement in floating-point points
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintTopMargin; // an NSNumber containing a measurement in floating-point points
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintBottomMargin; // an NSNumber containing a measurement in floating-point points
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintHorizontallyCentered; // an NSNumber containing a boolean value
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintVerticallyCentered; // an NSNumber containing a boolean value
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintHorizontalPagination; // an NSNumber containing NSAutoPagination, NSFitPagination, or NSClipPagination
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintVerticalPagination; // an NSNumber containing NSAutoPagination, NSFitPagination, or NSClipPagination
 
 /* Keys for print job attributes that are recognized by NSPrintInfo.
 */
-APPKIT_EXTERN NSString * const NSPrintPrinter;	// an NSPrinter
-APPKIT_EXTERN NSString * const NSPrintCopies; // an NSNumber containing the number of copies of the print job to be printed
-APPKIT_EXTERN NSString * const NSPrintAllPages; // an NSNumber containing a boolean value
-APPKIT_EXTERN NSString * const NSPrintFirstPage; // an NSNumber containing the one-based index of the first job in the page to print
-APPKIT_EXTERN NSString * const NSPrintLastPage; // an NSNumber containing the one-based index of the last job in the page to print
-APPKIT_EXTERN NSString * const NSPrintMustCollate; // an NSNumber containing a boolean value
-APPKIT_EXTERN NSString * const NSPrintReversePageOrder; // an NSNumber containing a boolean value
-APPKIT_EXTERN NSString * const NSPrintJobDisposition; // an NSString equal to NSPrintSpoolJob, NSPrintPreviewJob, NSPrintSaveJob, or NSPrintCancelJob
-APPKIT_EXTERN NSString * const NSPrintPagesAcross; // an NSNumber containing the number of logical pages to be placed across a physical sheet
-APPKIT_EXTERN NSString * const NSPrintPagesDown; // an NSNumber containing the number of logical pages to be placed down a physical sheet
-APPKIT_EXTERN NSString * const NSPrintTime; // an NSDate containing the time at which printing should begin
-APPKIT_EXTERN NSString * const NSPrintDetailedErrorReporting; // an NSNumber containing a boolean value
-APPKIT_EXTERN NSString * const NSPrintFaxNumber; // an NSString containing a fax number
-APPKIT_EXTERN NSString * const NSPrintPrinterName; // an NSString containing the name of a printer
-APPKIT_EXTERN NSString * const NSPrintSelectionOnly NS_AVAILABLE_MAC(10_6); // an NSNumber containing a boolean value
-APPKIT_EXTERN NSString * const NSPrintJobSavingURL NS_AVAILABLE_MAC(10_6); // an NSURL containing the location to which the job file will be saved, for NSPrintSaveJob
-APPKIT_EXTERN NSString * const NSPrintJobSavingFileNameExtensionHidden NS_AVAILABLE_MAC(10_6); // A boolean NSNumber for whether the job file's name extension should be hidden, for NSPrintSaveJob
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintPrinter;	// an NSPrinter
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintCopies; // an NSNumber containing the number of copies of the print job to be printed
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintAllPages; // an NSNumber containing a boolean value
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintFirstPage; // an NSNumber containing the one-based index of the first job in the page to print
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintLastPage; // an NSNumber containing the one-based index of the last job in the page to print
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintMustCollate; // an NSNumber containing a boolean value
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintReversePageOrder; // an NSNumber containing a boolean value
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintJobDisposition; // an NSPrintJobDispositionValue equal to NSPrintSpoolJob, NSPrintPreviewJob, NSPrintSaveJob, or NSPrintCancelJob
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintPagesAcross; // an NSNumber containing the number of logical pages to be placed across a physical sheet
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintPagesDown; // an NSNumber containing the number of logical pages to be placed down a physical sheet
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintTime; // an NSDate containing the time at which printing should begin
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintDetailedErrorReporting; // an NSNumber containing a boolean value
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintFaxNumber; // an NSString containing a fax number
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintPrinterName; // an NSString containing the name of a printer
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintSelectionOnly NS_AVAILABLE_MAC(10_6); // an NSNumber containing a boolean value
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintJobSavingURL NS_AVAILABLE_MAC(10_6); // an NSURL containing the location to which the job file will be saved, for NSPrintSaveJob
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintJobSavingFileNameExtensionHidden NS_AVAILABLE_MAC(10_6); // A boolean NSNumber for whether the job file's name extension should be hidden, for NSPrintSaveJob
 
 /* Keys for page adornment attributes that are recognized by NSPrintInfo.
 */
-APPKIT_EXTERN NSString * const NSPrintHeaderAndFooter; // a boolean NSNumber for whether the results of -[NSView pageHeader] and -[NSView pageFooter] should be drawn on pages
+APPKIT_EXTERN NSPrintInfoAttributeKey const NSPrintHeaderAndFooter; // a boolean NSNumber for whether the results of -[NSView pageHeader] and -[NSView pageFooter] should be drawn on pages
+
+
+/* Valid values for the NSPrintJobDisposition attribute.
+ */
+typedef NSString * NSPrintJobDispositionValue NS_STRING_ENUM;
+APPKIT_EXTERN NSPrintJobDispositionValue const NSPrintSpoolJob;
+APPKIT_EXTERN NSPrintJobDispositionValue const NSPrintPreviewJob;
+APPKIT_EXTERN NSPrintJobDispositionValue const NSPrintSaveJob;
+APPKIT_EXTERN NSPrintJobDispositionValue const NSPrintCancelJob;
+
+
+typedef NSString *NSPrintInfoSettingKey NS_EXTENSIBLE_STRING_ENUM;
 
 @interface NSPrintInfo : NSObject<NSCopying, NSCoding> {
     @private
@@ -86,22 +96,21 @@
 
 /* Set or get the "shared" instance of NSPrintInfo. The shared print info object is the one that is used automatically by -[NSPageLayout runModal] and +[NSPrintOperation printOperationWithView:].
 */
-+ (void)setSharedPrintInfo:(NSPrintInfo *)printInfo;
-+ (NSPrintInfo *)sharedPrintInfo;
+@property (class, strong) NSPrintInfo *sharedPrintInfo;
 
 /* Given a dictionary that contains attribute entries, initialize. Attributes that are recognized by the NSPrintInfo class will be silently validated in the context of the printer selected by the attributes dictionary, or the default printer if the attributes dictionary selects no printer. Attributes that are not recognized by the NSPrintInfo class will be preserved, and returned in the dictionary returned by the -dictionary method, but otherwise ignored. This is the designated initializer for this class.
 */
-- (instancetype)initWithDictionary:(NSDictionary<NSString *, id> *)attributes NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithDictionary:(NSDictionary<NSPrintInfoAttributeKey, id> *)attributes NS_DESIGNATED_INITIALIZER;
 - (instancetype)initWithCoder:(NSCoder *)inDecoder NS_DESIGNATED_INITIALIZER;
 - (instancetype)init; // Convience method that calls through to initWithDictionary:nil
 
 /* Return a dictionary that contains attribute entries. This dictionary may contain attributes that were not specified in the dictionary originally passed to this object by -initWithDictionary. Changes to this dictionary will be reflected in the values returned by subsequent invocations of other of this class' methods.
 */
-- (NSMutableDictionary<NSString *, id> *)dictionary;
+- (NSMutableDictionary<NSPrintInfoAttributeKey, id> *)dictionary;
 
 /* Set or get the values of the paper attributes.  Because an NSPrintInfo's paper name, paper size, and orientation attributes must be kept consistent, invocation of any of the setting methods in this group may affect the values returned by subsequent invocations of any of the getting methods in this group.  For example, paper name and paper size must always agree, and the value returned by -paperSize always takes orientation into account.
 */
-@property (nullable, copy) NSString *paperName;
+@property (nullable, copy) NSPrinterPaperName paperName;
 @property NSSize paperSize;
 @property NSPaperOrientation orientation;
 @property CGFloat scalingFactor NS_AVAILABLE_MAC(10_6);
@@ -119,7 +128,7 @@
 
 /* Set or get the value of the job disposition attribute.
 */
-@property (copy) NSString *jobDisposition;
+@property (copy) NSPrintJobDispositionValue jobDisposition;
 
 /* Set or get the destination printer specified by this object.
 */
@@ -143,12 +152,12 @@
 
 /* Return the default printer, if one has been selected by the user, nil otherwise.
 */
-+ (nullable NSPrinter *)defaultPrinter;
+@property (class, readonly, nullable, strong) NSPrinter *defaultPrinter;
 
 
 /* The print info's print settings. You can put values in this dictionary to store them in any preset that the user creates while editing this print info with a print panel. Such values must be property list objects. This class is key-value coding (KVC) and key-value observing (KVO) compliant for "printSettings" so you can often bind controls in print panel accessory views directly to entries in this dictionary. You can also use this dictionary to get values that have been set by other parts of the printing system, like a printer driver's print dialog extension (the same sort of values that are returned by the Carbon Printing Manager's PMPrintSettingsGetValue() function). Other parts of the printing system often use key strings like "com.apple.print.PrintSettings.PMColorSyncProfileID" but dots like those in key strings wouldn't work well with KVC, so those dots are replaced with underscores in keys that appear in this dictionary, as in "com_apple_print_PrintSettings_PMColorSyncProfileID". You should use the same convention when adding entries to this dictionary.
 */
-@property (readonly, strong) NSMutableDictionary<NSString *, id> *printSettings NS_AVAILABLE_MAC(10_5);
+@property (readonly, strong) NSMutableDictionary<NSPrintInfoSettingKey, id> *printSettings NS_AVAILABLE_MAC(10_5);
 
 /* Return a Printing Manager PMPrintSession, PMPageFormat, or PMPrintSettings object, respectively. The returned object is always consistent with the state of the NSPrintInfo at the moment the method is invoked, but isn't necessarily updated immediately if other NSPrintInfo methods like -setPaperSize: and -setPaperOrientation: are invoked. The returned object will always be valid (in the Printing Manager sense). If you set any values in the returned PMPageFormat or PMPrintSettings you should afterward invoke -updateFromPMPageFormat or -updateFromPMPrintSettings, respectively. You don't also have to call PMSessionValidatePageFormat() or PMSessionValidatePrintSettings() if you do that. You should not call PMRelease() for the returned object, except of course to balance any calls of PMRetain() you do.
 */
@@ -181,7 +190,7 @@
 
 /* A method that was deprecated in Mac OS 10.2. NSPrintInfo's implementation of this method recognizes only a small fixed set of paper names, and does not take the details of any particular printer into account. You should use -[NSPrinter pageSizeForPaper:] instead.
 */
-+ (NSSize)sizeForPaperName:(nullable NSString *)name NS_DEPRECATED_MAC(10_0, 10_2);
++ (NSSize)sizeForPaperName:(nullable NSPrinterPaperName)name NS_DEPRECATED_MAC(10_0, 10_2);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintOperation.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSPrintOperation.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -56,8 +56,7 @@
 
 /* The current print operation for this thread. If this is nil, there is no current operation for the current thread.
 */
-+ (nullable NSPrintOperation *)currentOperation;
-+ (void)setCurrentOperation:(nullable NSPrintOperation *)operation;
+@property (class, nullable, strong) NSPrintOperation *currentOperation;
 
 /* Return YES if the operation for copying to PDF or EPS, NO if it's for printing.
 */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintPanel.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintPanel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintPanel.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrintPanel.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSPrintPanel.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -10,6 +10,7 @@
 #import <Foundation/NSArray.h>
 #import <Foundation/NSDictionary.h>
 #import <Foundation/NSSet.h>
+#import <AppKit/NSHelpManager.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -43,20 +44,22 @@
 
 /* Valid values for passing into -[NSPrintPanel setJobStyleHint:].
 */
-APPKIT_EXTERN NSString * const NSPrintPhotoJobStyleHint;
-APPKIT_EXTERN NSString * const NSPrintAllPresetsJobStyleHint NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSString * const NSPrintNoPresetsJobStyleHint NS_AVAILABLE_MAC(10_6);
+typedef NSString * NSPrintPanelJobStyleHint NS_STRING_ENUM;
+APPKIT_EXTERN NSPrintPanelJobStyleHint const NSPrintPhotoJobStyleHint;
+APPKIT_EXTERN NSPrintPanelJobStyleHint const NSPrintAllPresetsJobStyleHint NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSPrintPanelJobStyleHint const NSPrintNoPresetsJobStyleHint NS_AVAILABLE_MAC(10_6);
 
 /* The keys of the entries that must be in the dictionaries returned by NSPrintPanelAccessorizing's -localizedSummaryItems method.
 */
-APPKIT_EXTERN NSString * const NSPrintPanelAccessorySummaryItemNameKey NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSPrintPanelAccessorySummaryItemDescriptionKey NS_AVAILABLE_MAC(10_5);
+typedef NSString * NSPrintPanelAccessorySummaryKey NS_STRING_ENUM;
+APPKIT_EXTERN NSPrintPanelAccessorySummaryKey const NSPrintPanelAccessorySummaryItemNameKey NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSPrintPanelAccessorySummaryKey const NSPrintPanelAccessorySummaryItemDescriptionKey NS_AVAILABLE_MAC(10_5);
 
 @protocol NSPrintPanelAccessorizing
 
 /* Return the text that summarizes the settings that the user has chosen using this print panel accessory view and that should appear in the summary pane of the print panel. It must be an array of dictionaries (not nil), each of which has an NSPrintPanelAccessorySummaryItemNameKey entry and an NSPrintPanelAccessorySummaryItemDescriptionKey entry whose values are strings. A print panel accessory view must be KVO-compliant for "localizedSummaryItems" because NSPrintPanel observes it to keep what it displays in its Summary view up to date. (In Mac OS 10.5 there is no way for the user to see your accessory view and the Summary view at the same time, but that might not always be true in the future.)
 */
-- (NSArray<NSDictionary<NSString *, NSString *> *> *)localizedSummaryItems;
+- (NSArray<NSDictionary<NSPrintPanelAccessorySummaryKey, NSString *> *> *)localizedSummaryItems;
 
 @optional
 
@@ -111,12 +114,12 @@
 
 /* The HTML help anchor for the print panel. You can override the standard anchor of the print panel's help button.
 */
-@property (nullable, copy) NSString *helpAnchor NS_AVAILABLE_MAC(10_5);
+@property (nullable, copy) NSHelpAnchorName helpAnchor NS_AVAILABLE_MAC(10_5);
 
 
 
 // Set or get a string that provides a hint about the type of print job in which this print panel is being used. This controls the set of items that appear in the Presets menu. The string must be one of the job style hint strings declared above, or nil to show general presets.
-@property (nullable, copy) NSString *jobStyleHint;
+@property (nullable, copy) NSPrintPanelJobStyleHint jobStyleHint;
 
 
 /* Present a print panel to the user, document-modally. When the user has dismissed it, send the message selected by didEndSelector to the delegate, with the contextInfo as the last argument. The method selected by didEndSelector must have the same signature as:
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPrinter.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSPrinter.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -9,6 +9,7 @@
 #import <Foundation/NSObject.h>
 #import <Foundation/NSArray.h>
 #import <Foundation/NSDictionary.h>
+#import <AppKit/NSGraphics.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -22,6 +23,9 @@
     NSPrinterTableError = 2
 };
 
+typedef NSString * NSPrinterTypeName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSPrinterPaperName NS_EXTENSIBLE_STRING_ENUM;
+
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
@@ -51,7 +55,7 @@
 
 /* Given a string of the sort returned by +printerTypes:, return the first printer whose description matches, or nil if no available printer matches.
 */
-+ (nullable NSPrinter *)printerWithType:(NSString *)type;
++ (nullable NSPrinter *)printerWithType:(NSPrinterTypeName)type;
 
 /* Return the printer's human-readable name, or an empty string for failure.
 */
@@ -59,7 +63,7 @@
 
 /* Return a human-readable description of the printer's make and model, or an empty string for failure.
 */
-@property (readonly, copy) NSString *type;
+@property (readonly, copy) NSPrinterTypeName type;
 
 /* Return the PostScript language level of the printer if it is a PostScript printer, or 0 if it is not a PostScript printer or for failure.
 */
@@ -67,11 +71,11 @@
 
 /* Given a valid paper name, return the corresponding paper size in points, or NSZeroSize for failure.
 */
-- (NSSize)pageSizeForPaper:(NSString *)paperName;
+- (NSSize)pageSizeForPaper:(NSPrinterPaperName)paperName;
 
 /* Return a dictionary that describes the printing device using entries keyed by the NSDevice... strings declared in NSGraphics.h. The only entry that is guaranteed to exist in the returned dictionary is NSDeviceIsPrinter.
 */
-@property (readonly, copy) NSDictionary<NSString *, id> *deviceDescription;
+@property (readonly, copy) NSDictionary<NSDeviceDescriptionKey, id> *deviceDescription;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSProgressIndicator.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSProgressIndicator.h
         Application Kit
-        Copyright (c) 1997-2016, Apple Inc.
+        Copyright (c) 1997-2017, Apple Inc.
         All rights reserved.
 */
 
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
 
-//================================================================================
-//	NSProgressIndicator interface
-//
-@interface NSProgressIndicator : NSView <NSAccessibilityProgressIndicator>
-{
+@interface NSProgressIndicator : NSView <NSAccessibilityProgressIndicator> {
 @private
-    /* Persistent properties */
-    BOOL		_isBezeled;		// has or not a 3D bezel around the progress indicator (invariant)
-    BOOL		_isIndeterminate;	// YES by default
+    BOOL		_isBezeled;
+    BOOL		_isIndeterminate;
     BOOL		_threadedAnimation;
-    
-    double		_minimum;		// 0 by default
-    double		_maximum;		// 100 by default
-    
-    /* Non-persistent properties */
-    double		_value;			// _minimum by default
-    
+    double		_minimum;
+    double		_maximum;
+    double		_value;
     unsigned int        _animationIndex;
-    NSTimeInterval	_animationDelay;	// 5/60 of a seconds by default
-
+    NSTimeInterval	_animationDelay;
     id			_timer;
-
     CGFloat     _drawingWidth;
-
     id		_roundColor;
     id          _reserved __unused;
-
-    volatile struct __progressIndicatorFlags {
+    struct __progressIndicatorFlags {
         unsigned int isSpinning:1;
         unsigned int isVector:1;
         unsigned int isLocked:1;
@@ -81,14 +48,12 @@
         unsigned int _isDetaching:1;
         unsigned int RESERVED:7;
     } _progressIndicatorFlags;
-
-    /* For future use */
     id _NSProgressIndicatorReserved1 __unused;
 }
 
-	/* Options */
+#pragma mark Options
 
-@property (getter=isIndeterminate) BOOL indeterminate;				
+@property (getter=isIndeterminate) BOOL indeterminate;
 
 @property (getter=isBezeled) BOOL bezeled;
 
@@ -96,33 +61,52 @@
 
 @property NSControlSize controlSize;
 
-	/* Determinate progress indicator */
+#pragma mark Determinate progress indicator
 
 @property double doubleValue;
 
-- (void)incrementBy:(double)delta;			// equivalent to [self setDoubleValue:[self doubleValue] + delta]
+/* Equivalent to [self setDoubleValue:[self doubleValue] + delta].
+ */
+- (void)incrementBy:(double)delta;
 
 @property double minValue;
 @property double maxValue;
 
-/* Indeterminate progress indicator */
+#pragma mark Indeterminate progress indicator
 
-@property BOOL usesThreadedAnimation;				// returns YES if the PI uses a thread instead of a timer (default in NO)
+/* YES if the NSProgressIndicator uses a thread instead of a timer (defaults to NO).
+ */
+@property BOOL usesThreadedAnimation;
 
 - (void)startAnimation:(nullable id)sender;
 - (void)stopAnimation:(nullable id)sender;
 
-
 @property NSProgressIndicatorStyle style;
 
-// For the spinning style, it will size the spinning arrows to their default size.  
-// For the bar style, the height will be set to the recommended height. 
-- (void) sizeToFit;
+/* For the spinning style, it will size the spinning arrows to their default size. For the bar style, the height will be set to the recommended height.
+ */
+- (void)sizeToFit;
 
 @property (getter=isDisplayedWhenStopped) BOOL displayedWhenStopped;
 
 @end
 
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSQuickDrawView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSQuickDrawView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSQuickDrawView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSQuickDrawView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSQuickDrawView.h
         Application Kit
-        Copyright (c) 1999-2016, Apple Inc.
+        Copyright (c) 1999-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSResponder.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSResponder.h
         Application Kit
-        Copyright (c) 1994-2016, Apple Inc.
+        Copyright (c) 1994-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -9,6 +9,7 @@
 #import <Foundation/NSArray.h>
 #import <AppKit/NSEvent.h>
 #import <AppKit/NSAccessibilityProtocols.h>
+#import <AppKit/NSPasteboard.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -26,7 +27,7 @@
 @property (nullable, assign) NSResponder *nextResponder;
 - (BOOL)tryToPerform:(SEL)action with:(nullable id)object;
 - (BOOL)performKeyEquivalent:(NSEvent *)event;
-- (nullable id)validRequestorForSendType:(NSString *)sendType returnType:(NSString *)returnType;
+- (nullable id)validRequestorForSendType:(nullable NSPasteboardType)sendType returnType:(nullable NSPasteboardType)returnType;
 - (void)mouseDown:(NSEvent *)event;
 - (void)rightMouseDown:(NSEvent *)event;
 - (void)otherMouseDown:(NSEvent *)event;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRotationGestureRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRotationGestureRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRotationGestureRecognizer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRotationGestureRecognizer.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSRotationGestureRecognizer.h
     Application Kit
-    Copyright (c) 2013-2016, Apple Inc.
+    Copyright (c) 2013-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRuleEditor.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSRuleEditor.h
 	Application Kit
-	Copyright (c) 2006-2016, Apple Inc.
+	Copyright (c) 2006-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -41,6 +41,16 @@
 @class NSIndexSet, NSView, NSPredicate, NSString, NSViewAnimation;
 @protocol NSRuleEditorDelegate;
 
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
@@ -1,7 +1,7 @@
 /*
         NSRulerMarker.h
         Application Kit
-        Copyright (c) 1994-2016, Apple Inc.
+        Copyright (c) 1994-2017, Apple Inc.
         All rights reserved.
 */
 
@@ -42,7 +42,7 @@
 
 /* Returns the ruler.
  */
-@property (readonly, assign) NSRulerView *ruler;
+@property (readonly, weak) NSRulerView *ruler;
 
 
 /* The location is set by the -init... method and the -setLocation: method.  Location is an x position for horizontal rulers or a y position for vertical rulers.  It is expressed in the client view's coordinate system.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h	2017-03-03 20:14:11.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSRulerView.h
     Application Kit
-    Copyright (c) 1994-2016, Apple Inc.
+    Copyright (c) 1994-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -12,15 +12,20 @@
 
 @class NSScrollView, NSRulerMarker;
 
-/* Values for NSRulerOrientation */
 typedef NS_ENUM(NSUInteger, NSRulerOrientation) {
     NSHorizontalRuler,
     NSVerticalRuler
 };
 
+typedef NSString * NSRulerViewUnitName NS_EXTENSIBLE_STRING_ENUM;
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitInches NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitCentimeters NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitPoints NS_AVAILABLE_MAC(10_13);
+APPKIT_EXTERN NSRulerViewUnitName const NSRulerViewUnitPicas NS_AVAILABLE_MAC(10_13);
+
 @interface NSRulerView : NSView {
 @private
-    NSScrollView *_scrollView;
+    __weak NSScrollView *_scrollView;
     NSRulerOrientation _orientation;
 
     NSString *_units;
@@ -30,7 +35,7 @@
     CGFloat _thicknessForMarkers;
     CGFloat _thicknessForAccessoryView;
 
-    NSView *_clientView;
+    __weak NSView *_clientView;
     NSMutableArray *_markers;
     NSView *_accessoryView;
 
@@ -49,7 +54,7 @@
 
 /************************* Registering new units *************************/
 
-+ (void)registerUnitWithName:(NSString *)unitName abbreviation:(NSString *)abbreviation unitToPointsConversionFactor:(CGFloat)conversionFactor stepUpCycle:(NSArray<NSNumber *> *)stepUpCycle stepDownCycle:(NSArray<NSNumber *> *)stepDownCycle;
++ (void)registerUnitWithName:(NSRulerViewUnitName)unitName abbreviation:(NSString *)abbreviation unitToPointsConversionFactor:(CGFloat)conversionFactor stepUpCycle:(NSArray<NSNumber *> *)stepUpCycle stepDownCycle:(NSArray<NSNumber *> *)stepDownCycle;
 
 /**************************** Initialization ****************************/
 
@@ -86,7 +91,7 @@
 
 /**************************** Rule configuration ****************************/
 
-@property (copy) NSString *measurementUnits;
+@property (copy) NSRulerViewUnitName measurementUnits;
     // The units of the ruler start out with the user's preferred measurement.  They can be changed if desired.  The units set must be registered with the ruler factory.  By default Inches, Centimeters, Picas, and Points are supported.
 
 @property CGFloat originOffset;
@@ -161,7 +166,7 @@
 - (void)rulerView:(NSRulerView *)ruler willSetClientView:(NSView *)newClient;
     // This is sent to the existing client before it is replaced by the new client.  The existing client can catch this to clean up any cached state it keeps while it is the client of a ruler.
 
-// This additional mapping allows mapping between location and point for clients with rotated coordinate system (i.e. vertical text view)
+// This additional mapping allows mapping between location and point for clients with rotated coordinate system (e.g. vertical text view)
 - (CGFloat)rulerView:(NSRulerView *)ruler locationForPoint:(NSPoint)point NS_AVAILABLE_MAC(10_7);
 - (NSPoint)rulerView:(NSRulerView *)ruler pointForLocation:(CGFloat)point NS_AVAILABLE_MAC(10_7);
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRunningApplication.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSRunningApplication.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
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
@@ -1,7 +1,7 @@
 /*
     NSSavePanel.h
     Application Kit
-    Copyright (c) 1994-2016, Apple Inc.
+    Copyright (c) 1994-2017, Apple Inc.
     All rights reserved.
 */
 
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
@@ -73,8 +73,8 @@
     IBOutlet NSView       *_directoryPopUpContainer;
     IBOutlet NSControl    *_directoryPopUp;
     IBOutlet NSTextField  *_directoryPopUpLabel;
-    IBOutlet NSBox        *_navViewContainer;
-    IBOutlet NSBox        *_accessoryViewContainer;
+    IBOutlet NSView       *_navViewContainer;
+    IBOutlet NSView       *_accessoryViewContainer;
     IBOutlet NSView       *_bottomControlsContainer;
     IBOutlet NSButton     *_hideExtensionButton;
     IBOutlet NSButton     *_newFolderButton;
@@ -130,9 +130,15 @@
 */
 @property (nullable, strong) NSView *accessoryView;
 
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wincompatible-property-type"
+
 /* Gets and sets the delegate.
 */
-@property (nullable, assign) id<NSOpenSavePanelDelegate> delegate;
+@property (nullable, weak) id<NSOpenSavePanelDelegate> delegate;
+
+#pragma clang diagnostic pop
+
 
 /*  NSSavePanel: Returns YES if the panel is expanded. Defaults to NO, and persists in the user defaults.
     NSOpenPanel: Not used.
@@ -204,17 +210,17 @@
 #pragma mark -
 #pragma mark Displaying/Showing
 
-/* NSSavePanel/NSOpenPanel: Presents the panel as a sheet modal to 'window' and returns immediately. Desired properties of the panel should be properly setup before calling this method. The completion handler block will be called after the user has closed the panel, however, the open/save panel sheet may still be on screen. If you require the sheet to be offscreen (for example, to show an alert), first call [savePanel orderOut:nil] to close it. The passed in 'result' will be NSFileHandlingPanelOKButton==1 or NSFileHandlingPanelCancelButton==0.
+/* NSSavePanel/NSOpenPanel: Presents the panel as a sheet modal to 'window' and returns immediately. Desired properties of the panel should be properly setup before calling this method. The completion handler block will be called after the user has closed the panel, however, the open/save panel sheet may still be on screen. If you require the sheet to be offscreen (for example, to show an alert), first call [savePanel orderOut:nil] to close it. The passed in 'result' will be NSModalResponseOK==1 or NSModalResponseCancel==0.
 */
-- (void)beginSheetModalForWindow:(NSWindow *)window completionHandler:(void (^)(NSInteger result))handler NS_AVAILABLE_MAC(10_6);
+- (void)beginSheetModalForWindow:(NSWindow *)window completionHandler:(void (^)(NSModalResponse result))handler NS_AVAILABLE_MAC(10_6);
 
-/* NSSavePanel/NSOpenPanel: Presents the panel as a modeless window and returns immediately. Desired properties of the panel should be properly setup before calling this method. The completion handler block will be called after the user has closed the panel. The passed in 'result' will be NSFileHandlingPanelOKButton==1 or NSFileHandlingPanelCancelButton==0.
+/* NSSavePanel/NSOpenPanel: Presents the panel as a modeless window and returns immediately. Desired properties of the panel should be properly setup before calling this method. The completion handler block will be called after the user has closed the panel. The passed in 'result' will be NSModalResponseOK==1 or NSModalResponseCancel==0.
 */
-- (void)beginWithCompletionHandler:(void (^)(NSInteger result))handler NS_AVAILABLE_MAC(10_6);
+- (void)beginWithCompletionHandler:(void (^)(NSModalResponse result))handler NS_AVAILABLE_MAC(10_6);
 
-/* NSSavePanel/NSOpenPanel: Presents the panel as an application modal window. It returns only after the user has closed the panel. The return value is NSFileHandlingPanelOKButton==1 or NSFileHandlingPanelCancelButton==0.
+/* NSSavePanel/NSOpenPanel: Presents the panel as an application modal window. It returns only after the user has closed the panel. The return value is NSModalResponseOK==1 or NSModalResponseCancel==0.
 */
-- (NSInteger)runModal;
+- (NSModalResponse)runModal;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSScreen.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -27,18 +27,18 @@
     id _auxiliaryStorage;
 }
 
-+ (nullable NSArray<NSScreen *> *)screens;		/* All screens; first one is "zero" screen */
-+ (nullable NSScreen *)mainScreen;	/* Screen with key window */
-+ (nullable NSScreen *)deepestScreen;
+@property (class, readonly, copy) NSArray<NSScreen *> *screens;	/* All screens; first one is "zero" screen */
+@property (class, readonly, nullable, strong) NSScreen *mainScreen;	/* Screen with key window */
+@property (class, readonly, nullable, strong) NSScreen *deepestScreen;
 
 /* screensHaveSeparateSpaces returns YES if each screen has its own set of spaces.  This is a system  setting and does not necessarily imply that there are multiple screens, nor that there are multiple spaces on any one screen 
 */
-+ (BOOL)screensHaveSeparateSpaces NS_AVAILABLE_MAC(10_9);
+@property (class, readonly) BOOL screensHaveSeparateSpaces NS_AVAILABLE_MAC(10_9);
 
 @property (readonly) NSWindowDepth depth;
 @property (readonly) NSRect frame;
 @property (readonly) NSRect visibleFrame;
-@property (readonly, copy) NSDictionary<NSString *, id> *deviceDescription;
+@property (readonly, copy) NSDictionary<NSDeviceDescriptionKey, id> *deviceDescription;
 @property (nullable, readonly, strong) NSColorSpace *colorSpace NS_AVAILABLE_MAC(10_6);
 
 @property (readonly) const NSWindowDepth *supportedWindowDepths NS_RETURNS_INNER_POINTER; /* 0 terminated */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrollView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSScrollView.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 #import <Foundation/NSDate.h>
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
@@ -1,7 +1,7 @@
 /*
 	NSScroller.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -107,7 +107,7 @@
 - It can deal with the fact that scroller arrows no longer exist, and -rectForPart: returns empty rects for them.
 - It can accommodate the potentially different size and layout metrics used by Overlay scrollers.
 */
-+ (BOOL)isCompatibleWithOverlayScrollers NS_AVAILABLE_MAC(10_7);
+@property (class, readonly, getter=isCompatibleWithOverlayScrollers) BOOL compatibleWithOverlayScrollers NS_AVAILABLE_MAC(10_7);
 
 /* Returns the with for scrollers of the receiving class, given the specified controlSize and scrollerStyle.  This method should be used in preference to +scrollerWidthForControlSize:, which assumes a scrollerStyle of NSScrollerStyleLegacy, and +scrollerWidth:, which assumes that and a controlSize of NSRegularControlSize.
 */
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchFieldCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchFieldCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchFieldCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSearchFieldCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,27 +1,27 @@
 /*
 	NSSearchFieldCell.h
 	Application Kit
-	Copyright (c) 2003-2016, Apple Inc.
+	Copyright (c) 2003-2017, Apple Inc.
 	All rights reserved.
  */
 
 #import <Foundation/NSArray.h>
 #import <AppKit/NSTextFieldCell.h>
-
+#import <AppKit/NSSearchField.h>
 
 // Search menu template tags. Special items in the search menu are tagged so when the actual dynamic search menu is constructed, we know which items to show or hide.
 
-#define	NSSearchFieldRecentsTitleMenuItemTag     1000
 // Title of recents menu group. Hidden if no recents. Also use for separators that my go away with recents
+static const NSInteger NSSearchFieldRecentsTitleMenuItemTag = 1000;
 
-#define	NSSearchFieldRecentsMenuItemTag          1001
 // Recent items have this tag. Use to indicate location of recents in custom menu if no title specified
+static const NSInteger NSSearchFieldRecentsMenuItemTag = 1001;
 
-#define	NSSearchFieldClearRecentsMenuItemTag     1002
 // The 'Clear Recents' item has this tag. Hidden if no recents
+static const NSInteger NSSearchFieldClearRecentsMenuItemTag = 1002;
 
-#define	NSSearchFieldNoRecentsMenuItemTag        1003
 // The item describing a lack of recents uses this tag. Hidden if recents
+static const NSInteger NSSearchFieldNoRecentsMenuItemTag = 1003;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -93,7 +93,7 @@
 @property (null_resettable, copy) NSArray<NSString *> *recentSearches;
     // if app wants to do custom search lists. will return empty array if no searches
 
-@property (nullable, copy) NSString *recentsAutosaveName;
+@property (nullable, copy) NSSearchFieldRecentsAutosaveName recentsAutosaveName;
     // must be set to use. default is nil which means no autosave.
 
 @property BOOL sendsSearchStringImmediately;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSecureTextField.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSSecureTextField.h
         Application Kit
-        Copyright (c) 1995-2016, Apple Inc.
+        Copyright (c) 1995-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSSegmentedCell.h
     Application Kit
-    Copyright (c) 2003-2016, Apple Inc.
+    Copyright (c) 2003-2017, Apple Inc.
     All rights reserved.
 */
 
@@ -32,9 +32,8 @@
         unsigned int flatMinX:1;
         unsigned int flatMaxX:1;
         unsigned int segmentedSeparated:1;
-        unsigned int hidesUnselectedLabelsWhenNecessary:1;
-        unsigned int animating:1;
-        unsigned int reserved:8;
+        unsigned int animateNextLayout:1;
+        unsigned int reserved:9;
     } _seFlags;
     id           _segmentTrackingInfo;
     id           _menuUniquer;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2016-11-28 23:51:07.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,12 +1,13 @@
 /*
 	NSSegmentedControl.h
 	Application Kit
-	Copyright (c) 2003-2016, Apple Inc.
+	Copyright (c) 2003-2017, Apple Inc.
 	All rights reserved.
 */
 
 #import <AppKit/NSControl.h>
 #import <AppKit/NSCell.h>
+#import <AppKit/NSUserInterfaceCompression.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -27,12 +28,27 @@
     NSSegmentStyleSmallSquare = 6,
     NSSegmentStyleSeparated NS_ENUM_AVAILABLE_MAC(10_10) = 8,
     
-    /* In Mac OS X 10.7, the following styles have artwork identical to NSSegmentStyleTexturedSquare, and their usage is discouraged.  Use NSSegmentStyleTexturedSquare instead because it has the correct metrics for this artwork. */
+    /* In Mac OS X 10.10 and later, the following styles have identical artwork */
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
@@ -52,11 +68,9 @@
 - (void)setImage:(nullable NSImage *)image forSegment:(NSInteger)segment;
 - (nullable NSImage *)imageForSegment:(NSInteger)segment;
 
-
 - (void)setImageScaling:(NSImageScaling)scaling forSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_5);
 - (NSImageScaling)imageScalingForSegment:(NSInteger)segment NS_AVAILABLE_MAC(10_5);
 
-
 - (void)setLabel:(NSString *)label forSegment:(NSInteger)segment;
 - (nullable NSString *)labelForSegment:(NSInteger)segment;
 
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSShadow.h
         Application Kit
-	Copyright (c) 2002-2016, Apple Inc.
+	Copyright (c) 2002-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingService.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  NSSharingService.h
  Application Kit
- Copyright (c) 2011-2016, Apple Inc.
+ Copyright (c) 2011-2017, Apple Inc.
  All rights reserved.
  */
 
@@ -12,8 +12,6 @@
 #import <Foundation/NSObject.h>
 #import <Foundation/NSArray.h>
 
-#define NS_SHARING_SERVICE_DELEGATE_TRANSITION_IMAGE_FOR_SHARE_ITEM_DECLARES_NULLABILITY (1)
-
 @class NSString, NSImage, NSView, NSError, NSWindow;
 @class CKShare, CKContainer;
 
@@ -23,33 +21,35 @@
 /* NSSharing can be used to share items to different kinds of local and remote services. Items are objects which respond to the NSPasteboardWriting protocol, like NSURL, NSImage or NSString. If an NSURL is a file URL (point to a video for example), then the content of the file will be shared. If the URL is remote, then the URL itself will be shared. 
  */
 
+typedef NSString * NSSharingServiceName NS_EXTENSIBLE_STRING_ENUM;
+
 /* built-in sharing services
  */
-APPKIT_EXTERN NSString * const NSSharingServiceNamePostOnFacebook NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNamePostOnTwitter NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNamePostOnSinaWeibo NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNamePostOnTencentWeibo NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSString * const NSSharingServiceNamePostOnLinkedIn NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSString * const NSSharingServiceNameComposeEmail NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNameComposeMessage NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNameSendViaAirDrop NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNameAddToSafariReadingList NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNameAddToIPhoto NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNameAddToAperture NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNameUseAsTwitterProfileImage NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNameUseAsFacebookProfileImage NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSString * const NSSharingServiceNameUseAsLinkedInProfileImage NS_AVAILABLE_MAC(10_9);
-APPKIT_EXTERN NSString * const NSSharingServiceNameUseAsDesktopPicture NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNamePostImageOnFlickr NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNamePostVideoOnVimeo NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNamePostVideoOnYouku NS_AVAILABLE_MAC(10_8);
-APPKIT_EXTERN NSString * const NSSharingServiceNamePostVideoOnTudou NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnFacebook NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnTwitter NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnSinaWeibo NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnTencentWeibo NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostOnLinkedIn NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameComposeEmail NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameComposeMessage NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameSendViaAirDrop NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameAddToSafariReadingList NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameAddToIPhoto NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameAddToAperture NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsTwitterProfileImage NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsFacebookProfileImage NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsLinkedInProfileImage NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameUseAsDesktopPicture NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostImageOnFlickr NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnVimeo NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnYouku NS_AVAILABLE_MAC(10_8);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNamePostVideoOnTudou NS_AVAILABLE_MAC(10_8);
 
 /* This service differs from other NSSharingServices in that it allows the user to establishes a persistent sharing session for the specified items with potentially many participants, instead of sending a copy of the items. You can invoke this service with an NSItemProvider that has registered a CKShare & CKContainer via either -registerCloudKitShare:container: or -registerCloudKitShareWithPreparationHandler:. (Registering other types on the same provider to enable other sharing services is allowed.)
  
 When performed, this service gives the user the opportunity to invite participants and start sharing. If the content is already shared it instead allows the user to view or modify participation or stop sharing. To detect changes the service makes to the CKShare, implement -sharingService:didSaveShare: and -sharingService:didStopSharing:.
  */
-APPKIT_EXTERN NSString * const NSSharingServiceNameCloudSharing NS_AVAILABLE_MAC(10_12);
+APPKIT_EXTERN NSSharingServiceName const NSSharingServiceNameCloudSharing NS_AVAILABLE_MAC(10_12);
 
 
 @protocol NSSharingServiceDelegate;
@@ -59,7 +59,7 @@
 @private
     id _reserved;
 }
-@property (nullable, assign) id <NSSharingServiceDelegate> delegate;
+@property (nullable, weak) id <NSSharingServiceDelegate> delegate;
 @property (readonly, copy) NSString *title;
 @property (readonly, strong) NSImage *image;
 @property (nullable, readonly, strong) NSImage *alternateImage;
@@ -86,14 +86,14 @@
 
 
 /* Returns a list of NSSharingServices which could share all the provided items together. sharingServicesForItems can be used to build a custom UI, or to populate a contextual NSMenu. 
-   The items represent the objects to be shared and must conform to the <NSPasteboardWriting> protocol or be an NSItemProvider. (e.g. NSString, NSImage, NSURL, etc.)
+   The items represent the objects to be shared and must conform to the <NSPasteboardWriting> protocol or be an NSItemProvider or an NSDocument. (e.g. NSString, NSImage, NSURL, etc.)
  */
 + (NSArray<NSSharingService *> *)sharingServicesForItems:(NSArray *)items;
 
 
 /* Returns an NSSharingService representing one of the built-in services. 
  */
-+ (nullable NSSharingService *)sharingServiceNamed:(NSString *)serviceName;
++ (nullable NSSharingService *)sharingServiceNamed:(NSSharingServiceName)serviceName;
 
 
 /* Creates a custom NSSharingService object. Custom sharing services can be added to the NSSharingServicePicker with the sharingServicePicker:sharingServicesForItems:proposedSharingServices: delegate method.
@@ -105,13 +105,13 @@
 - (instancetype)init NS_UNAVAILABLE;
 
 /* Returns whether a service can do something with all the provided items. This can be used to validate a custom UI such as a dedicated Twitter button. If items is nil, the method will return YES when the service is configured. Therefore you could call it once at launch time with nil items to check whether to display the button or not, and then with real items to enable and disable the button depending on the context or selection.
-   The items represent the objects to be shared and must conform to the <NSPasteboardWriting> protocol or be an NSItemProvider. (e.g. NSString, NSImage, NSURL, etc.)
+   The items represent the objects to be shared and must conform to the <NSPasteboardWriting> protocol or be an NSItemProvider or an NSDocument. (e.g. NSString, NSImage, NSURL, etc.)
  */
 - (BOOL)canPerformWithItems:(nullable NSArray *)items;
 
 
 /* Manually performs the service on the provided items. In most cases this will display a sharing window.
-   The items represent the objects to be shared and must conform to the <NSPasteboardWriting> protocol or be an NSItemProvider. (e.g. NSString, NSImage, NSURL, etc.)
+   The items represent the objects to be shared and must conform to the <NSPasteboardWriting> protocol or be an NSItemProvider or an NSDocument. (e.g. NSString, NSImage, NSURL, etc.)
  */
 - (void)performWithItems:(NSArray *)items;
 
@@ -141,13 +141,9 @@
 /* The following methods are invoked when the service is performed and the sharing window pops up, to present a transition between the original items and the sharing window.
  */
 - (NSRect)sharingService:(NSSharingService *)sharingService sourceFrameOnScreenForShareItem:(id)item;
-#if NS_SHARING_SERVICE_DELEGATE_TRANSITION_IMAGE_FOR_SHARE_ITEM_DECLARES_NULLABILITY
 /* When non-nil, the image returned would be used for the transitioning animation. When nil, the transitioning animation is disabled.
  */
 - (nullable NSImage *)sharingService:(NSSharingService *)sharingService transitionImageForShareItem:(id)item contentRect:(NSRect *)contentRect;
-#else
-- (NSImage *)sharingService:(NSSharingService *)sharingService transitionImageForShareItem:(id)item contentRect:(NSRect *)contentRect;
-#endif
 - (nullable NSWindow *)sharingService:(NSSharingService *)sharingService sourceWindowForShareItems:(NSArray *)items sharingContentScope:(NSSharingContentScope *)sharingContentScope;
 
 /* The following method is invoked when the service is performed and wants to display its contents in a popover. The delegate should return the view that will act as the anchor of the popover, along with the target rectangle within the bounds of that view and preferred edge of that rectangle for the popover to appear. The delegate may also return nil, indicating that there is no anchoring view currently available, in which case the service may attempt to display the service via some other means.
@@ -223,9 +219,9 @@
     id _reserved;
 }
 
-@property (nullable, assign) id <NSSharingServicePickerDelegate> delegate;
+@property (nullable, weak) id <NSSharingServicePickerDelegate> delegate;
 
-/*  Returns a new picker. The items represent the objects to be shared and must conform to the <NSPasteboardWriting> protocol or be an NSItemProvider. (e.g. NSString, NSImage, NSURL, etc.)
+/*  Returns a new picker. The items represent the objects to be shared and must conform to the <NSPasteboardWriting> protocol or be an NSItemProvider or an NSDocument. (e.g. NSString, NSImage, NSURL, etc.)
  */
 - (instancetype)initWithItems:(NSArray *)items NS_DESIGNATED_INITIALIZER;
 
@@ -252,7 +248,7 @@
                                            }] autorelease];
         [sharingServices addObject:customService];
         return [sharingServices autorelease];
-  The items represent the objects to be shared and must conform to the <NSPasteboardWriting> protocol or be an NSItemProvider. (e.g. NSString, NSImage, NSURL, etc.)
+  The items represent the objects to be shared and must conform to the <NSPasteboardWriting> protocol or be an NSItemProvider or an NSDocument. (e.g. NSString, NSImage, NSURL, etc.)
  */
 - (NSArray<NSSharingService *> *)sharingServicePicker:(NSSharingServicePicker *)sharingServicePicker sharingServicesForItems:(NSArray *)items proposedSharingServices:(NSArray<NSSharingService *> *)proposedServices;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingServicePickerTouchBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingServicePickerTouchBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingServicePickerTouchBarItem.h	2016-11-28 23:51:09.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSharingServicePickerTouchBarItem.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSSharingServicePickerTouchBarItem.h
     Application Kit
-    Copyright (c) 2016, Apple Inc.
+    Copyright (c) 2016-2017, Apple Inc.
     All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,6 +1,6 @@
 /* 
     NSSimpleHorizontalTypesetter.h
-    Copyright (c) 1993-2016, Apple Inc.
+    Copyright (c) 1993-2017, Apple Inc.
     All rights reserved. 
  
     A concrete class to lay glyphs out in horizontal boxes.
@@ -213,8 +213,6 @@
 - (void)breakLineAtIndex:(NSUInteger)location;
 - (NSUInteger)glyphIndexToBreakLineByHyphenatingWordAtIndex:(NSUInteger)charIndex;
 - (NSUInteger)glyphIndexToBreakLineByWordWrappingAtIndex:(NSUInteger)charIndex;
-- (void)layoutTab;
-- (NSLayoutStatus)layoutControlGlyphForLineFragment:(NSRect)lineFrag;
 
 - (void)fullJustifyLineAtGlyphIndex:(NSUInteger)glyphIndexForLineBreak;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSlider.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSlider.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSlider.h	2016-11-28 23:51:07.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSlider.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSSlider.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSSliderAccessory.h
     Application Kit
-    Copyright (c) 2016-2016, Apple Inc.
+    Copyright (c) 2016-2017, Apple Inc.
     All rights reserved.
  */
 
@@ -41,14 +41,14 @@
 NS_CLASS_AVAILABLE_MAC(10_12)
 @interface NSSliderAccessoryBehavior : NSObject <NSCoding, NSCopying>
 
-/// The behavior is automatically picked to be the system standard for the slider's current context, e.g. touch bars have `.valueStep` behavior.
-@property (class, readonly, copy) NSSliderAccessoryBehavior *automaticBehavior  NS_SWIFT_NAME(automatic);
+/// The behavior is automatically picked to be the system standard for the slider's current context, e.g. NSTouchBarItems have `.valueStep` behavior.
+@property (class, readonly, copy) NSSliderAccessoryBehavior *automaticBehavior;
 
 /// The value of the slider moves towards the associated value for the accessory with by a delta of the slider's `altIncrementValue`.
-@property (class, readonly, copy) NSSliderAccessoryBehavior *valueStepBehavior NS_SWIFT_NAME(valueStep);
+@property (class, readonly, copy) NSSliderAccessoryBehavior *valueStepBehavior;
 
 /// The value of the slider is reset to the associated value for the accessory.
-@property (class, readonly, copy) NSSliderAccessoryBehavior *valueResetBehavior NS_SWIFT_NAME(valueReset);
+@property (class, readonly, copy) NSSliderAccessoryBehavior *valueResetBehavior;
 
 /// The action is sent to the target on interaction. The optional first parameter is an NSSliderAccessory.
 + (NSSliderAccessoryBehavior *)behaviorWithTarget:(nullable id)target action:(SEL)action;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderCell.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSSliderCell.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -49,7 +49,7 @@
     } _scFlags;
 }
 
-+ (BOOL)prefersTrackingUntilMouseUp;
+@property (class, readonly) BOOL prefersTrackingUntilMouseUp;
 
 @property double minValue;
 @property double maxValue;
@@ -122,10 +122,10 @@
 - (void)setKnobThickness:(CGFloat)thickness NS_DEPRECATED_MAC(10_0, 10_9);
 @end
 
-static const NSTickMarkPosition NSTickMarkBelow API_DEPRECATED_WITH_REPLACEMENT("NSTickMarkPositionBelow", macosx(10.0, 10.12)) = NSTickMarkPositionBelow;
-static const NSTickMarkPosition NSTickMarkAbove API_DEPRECATED_WITH_REPLACEMENT("NSTickMarkPositionAbove", macosx(10.0, 10.12)) = NSTickMarkPositionAbove;
-static const NSTickMarkPosition NSTickMarkLeft API_DEPRECATED_WITH_REPLACEMENT("NSTickMarkPositionLeading", macosx(10.0, 10.12)) = NSTickMarkPositionLeading;
-static const NSTickMarkPosition NSTickMarkRight API_DEPRECATED_WITH_REPLACEMENT("NSTickMarkPositionTrailing", macosx(10.0, 10.12)) = NSTickMarkPositionTrailing;
+static const NSTickMarkPosition NSTickMarkBelow NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionBelow", 10.0, 10.12) = NSTickMarkPositionBelow;
+static const NSTickMarkPosition NSTickMarkAbove NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionAbove", 10.0, 10.12) = NSTickMarkPositionAbove;
+static const NSTickMarkPosition NSTickMarkLeft NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionLeading", 10.0, 10.12) = NSTickMarkPositionLeading;
+static const NSTickMarkPosition NSTickMarkRight NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSTickMarkPositionTrailing", 10.0, 10.12) = NSTickMarkPositionTrailing;
 
-static const NSSliderType NSLinearSlider API_DEPRECATED_WITH_REPLACEMENT("NSSliderTypeLinear", macosx(10.0, 10.12)) = NSSliderTypeLinear;
-static const NSSliderType NSCircularSlider API_DEPRECATED_WITH_REPLACEMENT("NSSliderTypeCircular", macosx(10.0, 10.12)) = NSSliderTypeCircular;
+static const NSSliderType NSLinearSlider NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSSliderTypeLinear", 10.0, 10.12) = NSSliderTypeLinear;
+static const NSSliderType NSCircularSlider NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSSliderTypeCircular", 10.0, 10.12) = NSSliderTypeCircular;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h	2016-11-28 23:51:09.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h	2017-05-25 22:46:19.000000000 -0400
@@ -1,7 +1,7 @@
 /*
  NSSliderTouchBarItem.h
  Application Kit
- Copyright (c) 2016-2016, Apple Inc.
+ Copyright (c) 2016-2017, Apple Inc.
  All rights reserved.
  */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSound.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSSound.h
 	Application Kit
-	Copyright (c) 1997-2016, Apple Inc.
+	Copyright (c) 1997-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -16,12 +16,15 @@
 @class NSData, NSURL;
 @protocol NSSoundDelegate;
 
-APPKIT_EXTERN NSString * const NSSoundPboardType;
+APPKIT_EXTERN NSPasteboardType const NSSoundPboardType;
+
+typedef NSString * NSSoundName NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * NSSoundPlaybackDeviceIdentifier NS_EXTENSIBLE_STRING_ENUM;
 
 @interface NSSound : NSObject <NSCopying, NSCoding, NSPasteboardReading, NSPasteboardWriting>
 {
 @private
-    id _delegate;
+    __weak id<NSSoundDelegate> _delegate;
     id _info;
     id _reserved[6];
     uint32_t _sFlags;
@@ -29,7 +32,7 @@
 
 /* If this finds & creates the sound, only name is saved when archived.
 */
-+ (nullable NSSound *)soundNamed:(NSString *)name;
++ (nullable NSSound *)soundNamed:(NSSoundName)name;
 
 /* When archived, byref ? saves url : saves contents.
 */
@@ -42,12 +45,12 @@
 */
 - (nullable instancetype)initWithData:(NSData *)data;
 
-- (BOOL)setName:(nullable NSString *)string;
-@property (nullable, readonly, copy) NSString *name;
+- (BOOL)setName:(nullable NSSoundName)string;
+@property (nullable, readonly, copy) NSSoundName name;
 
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
@@ -82,7 +85,7 @@
 /* Setter: Set the UID of the audio device where playback will occur.  Pass nil to play on the default output device.
    Getter: Get the UID of the audio device where playback will occur.  Returns nil if playback tracks the default device, which is the default.
 */
-@property (nullable, copy) NSString *playbackDeviceIdentifier NS_AVAILABLE_MAC(10_5);
+@property (nullable, copy) NSSoundPlaybackDeviceIdentifier playbackDeviceIdentifier NS_AVAILABLE_MAC(10_5);
 
 /* Set the channel mapping for the sound.  Pass an array of NSNumbers, which maps sound channels to device channels.  Pass -1 to indicate that a particular sound channel should be ignored.  For any channel, instead of an NSNumber, you may also pass an NSArray of NSNumbers to map a single sound channel to multiple device channels.
 */
@@ -115,7 +118,7 @@
 
 /* May return nil if no file found
 */
-- (nullable NSString *)pathForSoundResource:(NSString *)name;
+- (nullable NSString *)pathForSoundResource:(NSSoundName)name;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechRecognizer.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSSpeechRecognizer.h
 	Application Kit
-	Copyright (c) 2003-2016, Apple Inc.
+	Copyright (c) 2003-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -25,7 +25,7 @@
 - (void)startListening;
 - (void)stopListening;
 
-@property (nullable, assign) id<NSSpeechRecognizerDelegate> delegate;
+@property (nullable, weak) id<NSSpeechRecognizerDelegate> delegate;
 
 @property (nullable, copy) NSArray<NSString *> *commands;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechSynthesizer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechSynthesizer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechSynthesizer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpeechSynthesizer.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSSpeechSynthesizer.h
 	Application Kit
-	Copyright (c) 2003-2016, Apple Inc.
+	Copyright (c) 2003-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -16,22 +16,55 @@
 @class NSString, NSURL, NSError;
 @protocol NSSpeechSynthesizerDelegate;
 
-APPKIT_EXTERN NSString * const NSVoiceName;
-APPKIT_EXTERN NSString * const NSVoiceIdentifier;
-APPKIT_EXTERN NSString * const NSVoiceAge;
-APPKIT_EXTERN NSString * const NSVoiceGender;
-APPKIT_EXTERN NSString * const NSVoiceDemoText;
-APPKIT_EXTERN NSString * const NSVoiceLocaleIdentifier NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSVoiceSupportedCharacters NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSVoiceIndividuallySpokenCharacters NS_AVAILABLE_MAC(10_5);
+typedef NSString * NSSpeechSynthesizerVoiceName NS_STRING_ENUM;
+
+typedef NSString * NSVoiceAttributeKey NS_STRING_ENUM;
+APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceName;
+APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceIdentifier;
+APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceAge;
+APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceGender;
+APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceDemoText;
+APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceLocaleIdentifier NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceSupportedCharacters NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceIndividuallySpokenCharacters NS_AVAILABLE_MAC(10_5);
+
+// Use with addSpeechDictionary:
+typedef NSString * NSSpeechDictionaryKey NS_STRING_ENUM;
+APPKIT_EXTERN NSSpeechDictionaryKey const NSSpeechDictionaryLocaleIdentifier NS_AVAILABLE_MAC(10_5);  // NSString
+APPKIT_EXTERN NSSpeechDictionaryKey const NSSpeechDictionaryModificationDate NS_AVAILABLE_MAC(10_5);  // NSString
+APPKIT_EXTERN NSSpeechDictionaryKey const NSSpeechDictionaryPronunciations NS_AVAILABLE_MAC(10_5);  // NSArray
+APPKIT_EXTERN NSSpeechDictionaryKey const NSSpeechDictionaryAbbreviations NS_AVAILABLE_MAC(10_5);  // NSArray
+APPKIT_EXTERN NSSpeechDictionaryKey const NSSpeechDictionaryEntrySpelling NS_AVAILABLE_MAC(10_5);  // NSString
+APPKIT_EXTERN NSSpeechDictionaryKey const NSSpeechDictionaryEntryPhonemes NS_AVAILABLE_MAC(10_5);  // NSString
 
 // Values for NSVoiceGender voice attribute
-APPKIT_EXTERN NSString * const NSVoiceGenderNeuter;
-APPKIT_EXTERN NSString * const NSVoiceGenderMale;
-APPKIT_EXTERN NSString * const NSVoiceGenderFemale;
+typedef NSString * NSVoiceGenderName NS_STRING_ENUM;
+APPKIT_EXTERN NSVoiceGenderName const NSVoiceGenderNeuter;
+APPKIT_EXTERN NSVoiceGenderName const NSVoiceGenderMale;
+APPKIT_EXTERN NSVoiceGenderName const NSVoiceGenderFemale;
+
+// Synthesizer Properties (including object type)
+typedef NSString * NSSpeechPropertyKey NS_STRING_ENUM;
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechStatusProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechErrorsProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechInputModeProperty NS_AVAILABLE_MAC(10_5);  // NSString: NSSpeechModeTextProperty or NSSpeechModePhonemeProperty
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechCharacterModeProperty NS_AVAILABLE_MAC(10_5); // NSString: NSSpeechModeNormalProperty or NSSpeechModeLiteralProperty
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechNumberModeProperty NS_AVAILABLE_MAC(10_5); // NSString: NSSpeechModeNormalProperty or NSSpeechModeLiteralProperty
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechRateProperty NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechPitchBaseProperty NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechPitchModProperty NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechVolumeProperty NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechSynthesizerInfoProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechRecentSyncProperty NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechPhonemeSymbolsProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechCurrentVoiceProperty NS_AVAILABLE_MAC(10_5);  // NSString
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechCommandDelimiterProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechResetProperty NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSSpeechPropertyKey const NSSpeechOutputToFileURLProperty NS_AVAILABLE_MAC(10_5);  // NSURL
+
 
 // NSVoiceLanguage has been replaced by NSVoiceLocaleIdentifier
-APPKIT_EXTERN NSString * const NSVoiceLanguage NS_DEPRECATED_MAC(10_0, 10_5);
+APPKIT_EXTERN NSVoiceAttributeKey const NSVoiceLanguage NS_DEPRECATED_MAC(10_0, 10_5);
 
 // Values for NSSpeechBoundary
 typedef NS_ENUM(NSUInteger, NSSpeechBoundary) {
@@ -46,7 +79,7 @@
     id	_privateNSSpeechSynthesizerVars;
 }
 
-- (nullable instancetype)initWithVoice:(nullable NSString *)voice;
+- (nullable instancetype)initWithVoice:(nullable NSSpeechSynthesizerVoiceName)voice;
 
 - (BOOL)startSpeakingString:(NSString *)string;
 - (BOOL)startSpeakingString:(NSString *)string toURL:(NSURL *)url;
@@ -57,23 +90,23 @@
 - (void)pauseSpeakingAtBoundary:(NSSpeechBoundary)boundary NS_AVAILABLE_MAC(10_5);
 - (void)continueSpeaking NS_AVAILABLE_MAC(10_5);
 
-@property (nullable, assign) id<NSSpeechSynthesizerDelegate> delegate;
-- (nullable NSString *)voice;
-- (BOOL)setVoice:(nullable NSString *)voice;
+@property (nullable, weak) id<NSSpeechSynthesizerDelegate> delegate;
+- (nullable NSSpeechSynthesizerVoiceName)voice;
+- (BOOL)setVoice:(nullable NSSpeechSynthesizerVoiceName)voice;
 @property float rate NS_AVAILABLE_MAC(10_5);
 @property float volume NS_AVAILABLE_MAC(10_5);
 @property BOOL usesFeedbackWindow;
 
-- (void)addSpeechDictionary:(NSDictionary<NSString *, id> *)speechDictionary NS_AVAILABLE_MAC(10_5);
+- (void)addSpeechDictionary:(NSDictionary<NSSpeechDictionaryKey, id> *)speechDictionary NS_AVAILABLE_MAC(10_5);
 - (NSString *)phonemesFromText:(NSString *)text NS_AVAILABLE_MAC(10_5);
 
-- (nullable id)objectForProperty:(NSString *)property error:(NSError **)outError NS_AVAILABLE_MAC(10_5);
-- (BOOL)setObject:(nullable id)object forProperty:(NSString *)property error:(NSError **)outError NS_AVAILABLE_MAC(10_5);
+- (nullable id)objectForProperty:(NSSpeechPropertyKey)property error:(NSError **)outError NS_AVAILABLE_MAC(10_5);
+- (BOOL)setObject:(nullable id)object forProperty:(NSSpeechPropertyKey)property error:(NSError **)outError NS_AVAILABLE_MAC(10_5);
 
-+ (BOOL)isAnyApplicationSpeaking;
-+ (NSString *)defaultVoice;
-+ (NSArray<NSString *> *)availableVoices;
-+ (NSDictionary<NSString *, id> *)attributesForVoice:(NSString *)voice;
+@property (class, readonly, getter=isAnyApplicationSpeaking) BOOL anyApplicationSpeaking;
+@property (class, readonly, copy) NSSpeechSynthesizerVoiceName defaultVoice;
+@property (class, readonly, copy) NSArray<NSSpeechSynthesizerVoiceName> *availableVoices;
++ (NSDictionary<NSVoiceAttributeKey, id> *)attributesForVoice:(NSSpeechSynthesizerVoiceName)voice;
 
 @end
 
@@ -86,67 +119,46 @@
 - (void)speechSynthesizer:(NSSpeechSynthesizer *)sender didEncounterSyncMessage:(NSString *)message NS_AVAILABLE_MAC(10_5);
 @end
 
-// Synthesizer Properties (including object type)
-APPKIT_EXTERN NSString * const NSSpeechStatusProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
-APPKIT_EXTERN NSString * const NSSpeechErrorsProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
-APPKIT_EXTERN NSString * const NSSpeechInputModeProperty NS_AVAILABLE_MAC(10_5);  // NSString: NSSpeechModeTextProperty or NSSpeechModePhonemeProperty
-APPKIT_EXTERN NSString * const NSSpeechCharacterModeProperty NS_AVAILABLE_MAC(10_5); // NSString: NSSpeechModeNormalProperty or NSSpeechModeLiteralProperty
-APPKIT_EXTERN NSString * const NSSpeechNumberModeProperty NS_AVAILABLE_MAC(10_5); // NSString: NSSpeechModeNormalProperty or NSSpeechModeLiteralProperty
-APPKIT_EXTERN NSString * const NSSpeechRateProperty NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechPitchBaseProperty NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechPitchModProperty NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechVolumeProperty NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechSynthesizerInfoProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
-APPKIT_EXTERN NSString * const NSSpeechRecentSyncProperty NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechPhonemeSymbolsProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
-APPKIT_EXTERN NSString * const NSSpeechCurrentVoiceProperty NS_AVAILABLE_MAC(10_5);  // NSString
-APPKIT_EXTERN NSString * const NSSpeechCommandDelimiterProperty NS_AVAILABLE_MAC(10_5);  // NSDictionary, see keys below
-APPKIT_EXTERN NSString * const NSSpeechResetProperty NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSSpeechOutputToFileURLProperty NS_AVAILABLE_MAC(10_5);  // NSURL
-
+typedef NSString * NSSpeechMode NS_STRING_ENUM;
 // Speaking Modes for NSSpeechInputModeProperty
-APPKIT_EXTERN NSString * const NSSpeechModeText NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSSpeechModePhoneme NS_AVAILABLE_MAC(10_5);
-
+APPKIT_EXTERN NSSpeechMode const NSSpeechModeText NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSSpeechMode const NSSpeechModePhoneme NS_AVAILABLE_MAC(10_5);
 // Speaking Modes for NSSpeechInputModeProperty and NSSpeechNumberModeProperty
-APPKIT_EXTERN NSString * const NSSpeechModeNormal NS_AVAILABLE_MAC(10_5);
-APPKIT_EXTERN NSString * const NSSpeechModeLiteral NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSSpeechMode const NSSpeechModeNormal NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSSpeechMode const NSSpeechModeLiteral NS_AVAILABLE_MAC(10_5);
 
 // Dictionary keys returned by NSSpeechStatusProperty
-APPKIT_EXTERN NSString * const NSSpeechStatusOutputBusy NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechStatusOutputPaused NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechStatusNumberOfCharactersLeft NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechStatusPhonemeCode NS_AVAILABLE_MAC(10_5);  // NSNumber
+typedef NSString * NSSpeechStatusKey NS_STRING_ENUM;
+APPKIT_EXTERN NSSpeechStatusKey const NSSpeechStatusOutputBusy NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechStatusKey const NSSpeechStatusOutputPaused NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechStatusKey const NSSpeechStatusNumberOfCharactersLeft NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechStatusKey const NSSpeechStatusPhonemeCode NS_AVAILABLE_MAC(10_5);  // NSNumber
 
 // Dictionary keys returned by NSSpeechErrorProperty
-APPKIT_EXTERN NSString * const NSSpeechErrorCount NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechErrorOldestCode NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechErrorOldestCharacterOffset NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechErrorNewestCode NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechErrorNewestCharacterOffset NS_AVAILABLE_MAC(10_5);  // NSNumber
+typedef NSString * NSSpeechErrorKey NS_STRING_ENUM;
+APPKIT_EXTERN NSSpeechErrorKey const NSSpeechErrorCount NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechErrorKey const NSSpeechErrorOldestCode NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechErrorKey const NSSpeechErrorOldestCharacterOffset NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechErrorKey const NSSpeechErrorNewestCode NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechErrorKey const NSSpeechErrorNewestCharacterOffset NS_AVAILABLE_MAC(10_5);  // NSNumber
 
 // Dictionary keys returned by NSSpeechSynthesizerInfoProperty
-APPKIT_EXTERN NSString * const NSSpeechSynthesizerInfoIdentifier NS_AVAILABLE_MAC(10_5);  // NSString
-APPKIT_EXTERN NSString * const NSSpeechSynthesizerInfoVersion NS_AVAILABLE_MAC(10_5);  // NSString
+typedef NSString * NSSpeechSynthesizerInfoKey NS_STRING_ENUM;
+APPKIT_EXTERN NSSpeechSynthesizerInfoKey const NSSpeechSynthesizerInfoIdentifier NS_AVAILABLE_MAC(10_5);  // NSString
+APPKIT_EXTERN NSSpeechSynthesizerInfoKey const NSSpeechSynthesizerInfoVersion NS_AVAILABLE_MAC(10_5);  // NSString
 
 // Dictionary keys returned by NSSpeechPhonemeSymbolsProperty
-APPKIT_EXTERN NSString * const NSSpeechPhonemeInfoOpcode NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechPhonemeInfoSymbol NS_AVAILABLE_MAC(10_5);  // NSString
-APPKIT_EXTERN NSString * const NSSpeechPhonemeInfoExample NS_AVAILABLE_MAC(10_5);  // NSString
-APPKIT_EXTERN NSString * const NSSpeechPhonemeInfoHiliteStart NS_AVAILABLE_MAC(10_5);  // NSNumber
-APPKIT_EXTERN NSString * const NSSpeechPhonemeInfoHiliteEnd NS_AVAILABLE_MAC(10_5);  // NSNumber
+typedef NSString * NSSpeechPhonemeInfoKey NS_STRING_ENUM;
+APPKIT_EXTERN NSSpeechPhonemeInfoKey const NSSpeechPhonemeInfoOpcode NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechPhonemeInfoKey const NSSpeechPhonemeInfoSymbol NS_AVAILABLE_MAC(10_5);  // NSString
+APPKIT_EXTERN NSSpeechPhonemeInfoKey const NSSpeechPhonemeInfoExample NS_AVAILABLE_MAC(10_5);  // NSString
+APPKIT_EXTERN NSSpeechPhonemeInfoKey const NSSpeechPhonemeInfoHiliteStart NS_AVAILABLE_MAC(10_5);  // NSNumber
+APPKIT_EXTERN NSSpeechPhonemeInfoKey const NSSpeechPhonemeInfoHiliteEnd NS_AVAILABLE_MAC(10_5);  // NSNumber
 
 // Dictionary keys returned by NSSpeechCommandDelimiterProperty
-APPKIT_EXTERN NSString * const NSSpeechCommandPrefix NS_AVAILABLE_MAC(10_5);  // NSString
-APPKIT_EXTERN NSString * const NSSpeechCommandSuffix NS_AVAILABLE_MAC(10_5);  // NSString
-
-// Use with addSpeechDictionary:
-APPKIT_EXTERN NSString * const NSSpeechDictionaryLocaleIdentifier NS_AVAILABLE_MAC(10_5);  // NSString
-APPKIT_EXTERN NSString * const NSSpeechDictionaryModificationDate NS_AVAILABLE_MAC(10_5);  // NSString
-APPKIT_EXTERN NSString * const NSSpeechDictionaryPronunciations NS_AVAILABLE_MAC(10_5);  // NSArray
-APPKIT_EXTERN NSString * const NSSpeechDictionaryAbbreviations NS_AVAILABLE_MAC(10_5);  // NSArray
-APPKIT_EXTERN NSString * const NSSpeechDictionaryEntrySpelling NS_AVAILABLE_MAC(10_5);  // NSString
-APPKIT_EXTERN NSString * const NSSpeechDictionaryEntryPhonemes NS_AVAILABLE_MAC(10_5);  // NSString
+typedef NSString * NSSpeechCommandDelimiterKey NS_STRING_ENUM;
+APPKIT_EXTERN NSSpeechCommandDelimiterKey const NSSpeechCommandPrefix NS_AVAILABLE_MAC(10_5);  // NSString
+APPKIT_EXTERN NSSpeechCommandDelimiterKey const NSSpeechCommandSuffix NS_AVAILABLE_MAC(10_5);  // NSString
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h	2016-11-28 23:51:07.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellChecker.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSSpellChecker.h
         Application Kit
-        Copyright (c) 1990-2016, Apple Inc.
+        Copyright (c) 1990-2017, Apple Inc.
         All rights reserved.
 */
 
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
-+ (BOOL)sharedSpellCheckerExists;
+@property (class, readonly, strong) NSSpellChecker *sharedSpellChecker;
+@property (class, readonly) BOOL sharedSpellCheckerExists;
 
 /* Returns a guaranteed unique tag to use as the spell document tag for a document.  You should use this method to generate tags, if possible, to avoid collisions with other objects that can be spell checked. */
 + (NSInteger)uniqueSpellDocumentTag;
@@ -94,29 +108,16 @@
 - (NSRange)checkGrammarOfString:(NSString *)stringToCheck startingAt:(NSInteger)startingOffset language:(nullable NSString *)language wrap:(BOOL)wrapFlag inSpellDocumentWithTag:(NSInteger)tag details:(NSArray<NSDictionary<NSString *, id> *> * __nullable * __nullable)details NS_AVAILABLE_MAC(10_5);
 
 /* Requests unified text checking for the given range of the given string.  The checkingTypes should be a bitmask of checking types from NSTextCheckingResult.h, describing which types of checking are desired.  The options dictionary allows clients to pass in options for certain types of checking.  The orthography and wordCount arguments will return by reference these two attributes of the range as a whole, while the return value is an array of NSTextCheckingResult objects describing particular items found during checking and their individual ranges, sorted by range origin, then range end, then result type. */  
-- (NSArray<NSTextCheckingResult *> *)checkString:(NSString *)stringToCheck range:(NSRange)range types:(NSTextCheckingTypes)checkingTypes options:(nullable NSDictionary<NSString *, id> *)options inSpellDocumentWithTag:(NSInteger)tag orthography:(NSOrthography * __nullable * __nullable)orthography wordCount:(nullable NSInteger *)wordCount NS_AVAILABLE_MAC(10_6);
+- (NSArray<NSTextCheckingResult *> *)checkString:(NSString *)stringToCheck range:(NSRange)range types:(NSTextCheckingTypes)checkingTypes options:(nullable NSDictionary<NSTextCheckingOptionKey, id> *)options inSpellDocumentWithTag:(NSInteger)tag orthography:(NSOrthography * __nullable * __nullable)orthography wordCount:(nullable NSInteger *)wordCount NS_AVAILABLE_MAC(10_6);
 
 /* Requests unified text checking in the background.  The return value is a monotonically increasing sequence number that can be used to keep track of requests in flight.  The completion handler will be called (in an arbitrary context) when results are available, with the sequence number and results.  The arguments and results are otherwise the same as for the previous method. */
-- (NSInteger)requestCheckingOfString:(NSString *)stringToCheck range:(NSRange)range types:(NSTextCheckingTypes)checkingTypes options:(nullable NSDictionary<NSString *, id> *)options inSpellDocumentWithTag:(NSInteger)tag completionHandler:(void (^ __nullable)(NSInteger sequenceNumber, NSArray<NSTextCheckingResult *> *results, NSOrthography *orthography, NSInteger wordCount))completionHandler NS_AVAILABLE_MAC(10_6);
+- (NSInteger)requestCheckingOfString:(NSString *)stringToCheck range:(NSRange)range types:(NSTextCheckingTypes)checkingTypes options:(nullable NSDictionary<NSTextCheckingOptionKey, id> *)options inSpellDocumentWithTag:(NSInteger)tag completionHandler:(void (^ __nullable)(NSInteger sequenceNumber, NSArray<NSTextCheckingResult *> *results, NSOrthography *orthography, NSInteger wordCount))completionHandler NS_AVAILABLE_MAC(10_6);
 
 /* Requests candidate generation in the background.  The return value is a monotonically increasing sequence number that can be used to keep track of requests in flight.  The completion handler will be called (in an arbitrary context) when results are available, with the sequence number and results. */
-- (NSInteger)requestCandidatesForSelectedRange:(NSRange)selectedRange inString:(NSString *)stringToCheck types:(NSTextCheckingTypes)checkingTypes options:(nullable NSDictionary<NSString *, id> *)options inSpellDocumentWithTag:(NSInteger)tag completionHandler:(void (^ __nullable)(NSInteger sequenceNumber, NSArray<NSTextCheckingResult *> *candidates))completionHandler NS_AVAILABLE_MAC(10_12_2);
+- (NSInteger)requestCandidatesForSelectedRange:(NSRange)selectedRange inString:(NSString *)stringToCheck types:(NSTextCheckingTypes)checkingTypes options:(nullable NSDictionary<NSTextCheckingOptionKey, id> *)options inSpellDocumentWithTag:(NSInteger)tag completionHandler:(void (^ __nullable)(NSInteger sequenceNumber, NSArray<NSTextCheckingResult *> *candidates))completionHandler NS_AVAILABLE_MAC(10_12_2);
 
 /* Provides a menu containing contextual menu items suitable for certain kinds of detected results (notably date/time/address results).  The options dictionary allows clients to pass in information associated with the document.  */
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
@@ -203,13 +204,13 @@
 - (void)unlearnWord:(NSString *)word NS_AVAILABLE_MAC(10_5);
 
 /* These methods allow clients to determine the global user preference settings for automatic text replacement, spelling correction, quote substitution, dash substitution, autocapitalization, and double-space-to-period substitution.  Text views by default will follow these automatically, but clients may override that by programmatically setting the values on the text view.  These methods will be useful for non-text view clients and others who wish to keep track of the settings.  Notifications are available (see below) when the settings change. */
-+ (BOOL)isAutomaticTextReplacementEnabled NS_AVAILABLE_MAC(10_7);
-+ (BOOL)isAutomaticSpellingCorrectionEnabled NS_AVAILABLE_MAC(10_7);
-+ (BOOL)isAutomaticQuoteSubstitutionEnabled NS_AVAILABLE_MAC(10_9);
-+ (BOOL)isAutomaticDashSubstitutionEnabled NS_AVAILABLE_MAC(10_9);
-+ (BOOL)isAutomaticCapitalizationEnabled NS_AVAILABLE_MAC(10_12);
-+ (BOOL)isAutomaticPeriodSubstitutionEnabled NS_AVAILABLE_MAC(10_12);
-+ (BOOL)isAutomaticTextCompletionEnabled NS_AVAILABLE_MAC(10_12_2);
+@property (class, readonly, getter=isAutomaticTextReplacementEnabled) BOOL automaticTextReplacementEnabled NS_AVAILABLE_MAC(10_7);
+@property (class, readonly, getter=isAutomaticSpellingCorrectionEnabled) BOOL automaticSpellingCorrectionEnabled NS_AVAILABLE_MAC(10_7);
+@property (class, readonly, getter=isAutomaticQuoteSubstitutionEnabled) BOOL automaticQuoteSubstitutionEnabled NS_AVAILABLE_MAC(10_9);
+@property (class, readonly, getter=isAutomaticDashSubstitutionEnabled) BOOL automaticDashSubstitutionEnabled NS_AVAILABLE_MAC(10_9);
+@property (class, readonly, getter=isAutomaticCapitalizationEnabled) BOOL automaticCapitalizationEnabled NS_AVAILABLE_MAC(10_12);
+@property (class, readonly, getter=isAutomaticPeriodSubstitutionEnabled) BOOL automaticPeriodSubstitutionEnabled NS_AVAILABLE_MAC(10_12);
+@property (class, readonly, getter=isAutomaticTextCompletionEnabled) BOOL automaticTextCompletionEnabled NS_AVAILABLE_MAC(10_12_2);
 
 /* Use of the following methods is discouraged; ordinarily language identification should be allowed to take place automatically, or else a specific language should be passed in to the methods that take such an argument, if the language is known in advance.  -setLanguage: allows programmatic setting of the language to spell-check in, for compatibility use if other methods are called with no language specified.  -setLanguage: accepts any of the language formats used by NSBundle, and tries to find the closest match among the available languages.  If -setLanguage: has been called, then -language will return that match; otherwise, it will return Multilingual if there is more than one element in -userPreferredLanguages, or the one element in that array if there is only one.  */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellProtocol.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellProtocol.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellProtocol.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellProtocol.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSSpellProtocol.h
         Application Kit
-        Copyright (c) 1990-2016, Apple Inc.
+        Copyright (c) 1990-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellServer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellServer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellServer.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSpellServer.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
         NSSpellServer.h
         Application Kit
-        Copyright (c) 1990-2016, Apple Inc.
+        Copyright (c) 1990-2017, Apple Inc.
         All rights reserved.
 */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitView.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
 	NSSplitView.h
 	Application Kit
-	Copyright (c) 1994-2016, Apple Inc.
+	Copyright (c) 1994-2017, Apple Inc.
 	All rights reserved.
 */
 
@@ -10,6 +10,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString * NSSplitViewAutosaveName NS_EXTENSIBLE_STRING_ENUM;
+
 @class NSNotification;
 @protocol NSSplitViewDelegate;
 
@@ -36,7 +38,7 @@
 
 /* The name to use when autosaving the positions of dividers, and whether or not subviews are collapsed, to preferences. If this value is nil or the string is empty no autosaving is done.
 */
-@property (nullable, copy) NSString *autosaveName NS_AVAILABLE_MAC(10_5);
+@property (nullable, copy) NSSplitViewAutosaveName autosaveName NS_AVAILABLE_MAC(10_5);
 
 
 /* Set or get the delegate of the split view. The delegate will be sent NSSplitViewDelegate messages to which it responds. 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewController.h	2017-05-25 22:46:18.000000000 -0400
@@ -1,7 +1,7 @@
 /*
     NSSplitViewController.h
     Application Kit
-    Copyright (c) 2014-2016, Apple Inc.
+    Copyright (c) 2014-2017, Apple Inc.
     All rights reserved.
 */
 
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
@@ -1,7 +1,7 @@
 /*
 	NSTokenField.h
 	Application Kit
-	Copyright (c) 2004-2016, Apple Inc.
+	Copyright (c) 2004-2017, Apple Inc.
 	All rights reserved.
 */
 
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
