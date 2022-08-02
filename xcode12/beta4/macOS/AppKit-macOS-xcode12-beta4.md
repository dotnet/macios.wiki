#AppKit.framework
https://github.com/xamarin/xamarin-macios/pull/9287

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2020-07-17 02:24:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2020-07-30 04:40:40.000000000 -0400
@@ -3612,6 +3612,8 @@
     SwiftName: NSToolbarShowColorsItemIdentifier
   - Name: NSToolbarShowFontsItemIdentifier
     SwiftName: NSToolbarShowFontsItemIdentifier
+  - Name: NSToolbarSidebarTrackingSeparatorItemIdentifier
+    SwiftName: NSToolbarSidebarTrackingSeparatorItemIdentifier
   - Name: NSToolbarSpaceItemIdentifier
     SwiftName: NSToolbarSpaceItemIdentifier
   - Name: NSToolbarToggleSidebarItemIdentifier
@@ -5552,28 +5554,6 @@
   - Selector: "constraintLessThanOrEqualToAnchor:constant:"
     MethodKind: Instance
     SwiftName: constraint(lessThanOrEqualTo:constant:)
-- Name: NSLayoutXAxisAnchor
-  Methods:
-  - Selector: 'constraintEqualToSystemSpacingAfterAnchor:multiplier:'
-    SwiftName: constraint(equalToSystemSpacingAfter:multiplier:)
-    MethodKind: Instance
-  - Selector: 'constraintGreaterThanOrEqualToSystemSpacingAfterAnchor:multiplier:'
-    SwiftName: constraint(greaterThanOrEqualToSystemSpacingAfter:multiplier:)
-    MethodKind: Instance
-  - Selector: 'constraintLessThanOrEqualToSystemSpacingAfterAnchor:multiplier:'
-    SwiftName: constraint(lessThanOrEqualToSystemSpacingAfter:multiplier:)
-    MethodKind: Instance
-- Name: NSLayoutYAxisAnchor
-  Methods:
-  - Selector: 'constraintEqualToSystemSpacingBelowAnchor:multiplier:'
-    SwiftName: constraint(equalToSystemSpacingBelow:multiplier:)
-    MethodKind: Instance
-  - Selector: 'constraintGreaterThanOrEqualToSystemSpacingBelowAnchor:multiplier:'
-    SwiftName: constraint(greaterThanOrEqualToSystemSpacingBelow:multiplier:)
-    MethodKind: Instance
-  - Selector: 'constraintLessThanOrEqualToSystemSpacingBelowAnchor:multiplier:'
-    SwiftName: constraint(lessThanOrEqualToSystemSpacingBelow:multiplier:)
-    MethodKind: Instance
 - Name: NSLayoutDimension
   Methods:
   - Selector: "constraintEqualToAnchor:multiplier:"
@@ -5656,6 +5636,28 @@
   - Selector: init
     MethodKind: Instance
     DesignatedInit: true
+- Name: NSLayoutXAxisAnchor
+  Methods:
+  - Selector: "constraintEqualToSystemSpacingAfterAnchor:multiplier:"
+    MethodKind: Instance
+    SwiftName: constraint(equalToSystemSpacingAfter:multiplier:)
+  - Selector: "constraintGreaterThanOrEqualToSystemSpacingAfterAnchor:multiplier:"
+    MethodKind: Instance
+    SwiftName: constraint(greaterThanOrEqualToSystemSpacingAfter:multiplier:)
+  - Selector: "constraintLessThanOrEqualToSystemSpacingAfterAnchor:multiplier:"
+    MethodKind: Instance
+    SwiftName: constraint(lessThanOrEqualToSystemSpacingAfter:multiplier:)
+- Name: NSLayoutYAxisAnchor
+  Methods:
+  - Selector: "constraintEqualToSystemSpacingBelowAnchor:multiplier:"
+    MethodKind: Instance
+    SwiftName: constraint(equalToSystemSpacingBelow:multiplier:)
+  - Selector: "constraintGreaterThanOrEqualToSystemSpacingBelowAnchor:multiplier:"
+    MethodKind: Instance
+    SwiftName: constraint(greaterThanOrEqualToSystemSpacingBelow:multiplier:)
+  - Selector: "constraintLessThanOrEqualToSystemSpacingBelowAnchor:multiplier:"
+    MethodKind: Instance
+    SwiftName: constraint(lessThanOrEqualToSystemSpacingBelow:multiplier:)
 - Name: NSMatrix
   Methods:
   - Selector: "acceptsFirstMouse:"
@@ -6429,15 +6431,15 @@
   - Selector: "absolutePathForAppBundleWithIdentifier:"
     MethodKind: Instance
     SwiftName: absolutePathForApplication(withBundleIdentifier:)
+  - Selector: "iconForContentType:"
+    MethodKind: Instance
+    SwiftName: "icon(for:)"
   - Selector: "launchAppWithBundleIdentifier:options:additionalEventParamDescriptor:launchIdentifier:"
     MethodKind: Instance
     SwiftName: launchApplication(withBundleIdentifier:options:additionalEventParamDescriptor:launchIdentifier:)
   - Selector: "requestAuthorizationOfType:completionHandler:"
     MethodKind: Instance
     SwiftName: "requestAuthorization(to:completionHandler:)"
-  - Selector: "iconForContentType:"
-    MethodKind: Instance
-    SwiftName: "icon(for:)"
 - Name: NSWorkspaceAuthorization
   SwiftName: NSWorkspace.Authorization
 - Name: NSWorkspaceOpenConfiguration
@@ -6703,6 +6705,8 @@
   SwiftName: NSLevelIndicator.Style
 - Name: NSLineBreakMode
   SwiftName: NSLineBreakMode
+- Name: NSLineBreakStrategy
+  SwiftName: NSParagraphStyle.LineBreakStrategy
 - Name: NSLineCapStyle
   SwiftName: NSBezierPath.LineCapStyle
 - Name: NSLineJoinStyle
@@ -10185,6 +10189,8 @@
   SwiftName: showColors
 - Name: NSToolbarShowFontsItemIdentifier
   SwiftName: showFonts
+- Name: NSToolbarSidebarTrackingSeparatorItemIdentifier
+  SwiftName: sidebarTrackingSeparator
 - Name: NSToolbarSpaceItemIdentifier
   SwiftName: space
 - Name: NSToolbarToggleSidebarItemIdentifier
@@ -10197,6 +10203,8 @@
   SwiftName: tornOffMenu
 - Name: NSTouchEventSubtype
   Availability: nonswift
+- Name: NSTrackingAttributeName
+  SwiftName: tracking
 - Name: NSTransparentBinding
   SwiftName: transparent
 - Name: NSURLPboardType
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h	2020-07-17 06:23:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAlert.h	2020-07-30 08:15:06.000000000 -0400
@@ -85,7 +85,7 @@
  */
 @property (nullable, weak) id<NSAlertDelegate> delegate;
 
-/* -setShowsSuppressionButton: indicates whether or not the alert should contain a suppression checkbox.  The default is NO.  This checkbox is typically used to give the user an option to not show this alert again.  If shown, the suppression button will have a default localized title similar to @"Do not show this message again".  You can customize this title using [[alert suppressionButton] setTitle:].  When the alert is dismissed, you can get the state of the suppression button, using [[alert suppressionButton] state] and store the result in user defaults, for example.  This setting can then be checked before showing the alert again.  By default, the suppression button is positioned below the informative text, and above the accessory view (if any) and the alert buttons, and left-aligned with the informative text.  However do not count on the placement of this button, since it might be moved if the alert panel user interface is changed in the future. If you need a checkbox for purposes other than suppression text, it is recommended you create your own using an accessory view.
+/* -setShowsSuppressionButton: indicates whether or not the alert should contain a suppression checkbox.  The default is NO.  This checkbox is typically used to give the user an option to not show this alert again.  If shown, the suppression button will have a default localized title similar to @"Do not show this message again" (single-button alert) or @"Don't ask again" (multi-button alert).  You can customize this title using [[alert suppressionButton] setTitle:].  When the alert is dismissed, you can get the state of the suppression button, using [[alert suppressionButton] state] and store the result in user defaults, for example.  This setting can then be checked before showing the alert again.  By default, the suppression button is positioned below the informative text, and above the accessory view (if any) and the alert buttons, and left-aligned with the informative text.  However do not count on the placement of this button, since it might be moved if the alert panel user interface is changed in the future. If you need a checkbox for purposes other than suppression text, it is recommended you create your own using an accessory view.
 */
 @property BOOL showsSuppressionButton API_AVAILABLE(macos(10.5));
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2020-07-17 06:23:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSAttributedString.h	2020-07-30 08:15:08.000000000 -0400
@@ -29,6 +29,7 @@
 APPKIT_EXTERN NSAttributedStringKey  NSBackgroundColorAttributeName API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));     // NSColor, default nil: no background
 APPKIT_EXTERN NSAttributedStringKey  NSLigatureAttributeName API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));            // NSNumber containing integer, default 1: default ligatures, 0: no ligatures
 APPKIT_EXTERN NSAttributedStringKey  NSKernAttributeName API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));                // NSNumber containing floating point value, in points; amount to modify default kerning. 0 means kerning is disabled.
+APPKIT_EXTERN NSAttributedStringKey  NSTrackingAttributeName API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));         // NSNumber containing floating point value, in points; amount to modify default tracking. 0 means tracking is disabled.
 APPKIT_EXTERN NSAttributedStringKey  NSStrikethroughStyleAttributeName API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));  // NSNumber containing integer, default 0: no strikethrough
 APPKIT_EXTERN NSAttributedStringKey  NSUnderlineStyleAttributeName API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));      // NSNumber containing integer, default 0: no underline
 APPKIT_EXTERN NSAttributedStringKey  NSStrokeColorAttributeName API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));         // NSColor, default nil: same as foreground color
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h	2020-07-17 06:23:43.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButton.h	2020-07-30 08:15:03.000000000 -0400
@@ -14,7 +14,7 @@
 NS_ASSUME_NONNULL_BEGIN
 APPKIT_API_UNAVAILABLE_BEGIN_MACCATALYST
 
-@class NSSound;
+@class NSSound, NSImageSymbolConfiguration;
 
 @interface NSButton : NSControl <NSUserInterfaceValidations, NSAccessibilityButton, NSUserInterfaceCompression>
 
@@ -130,6 +130,11 @@
 /*! A Boolean value that determines how the button's image and title are positioned together within the button bezel. If false, the image is positioned according to the imagePosition property at the edge of the button bezel, and the title is positioned within the remaining space. If true, the button’s image is positioned directly adjacent to the title based on the imagePosition property, and the image and title are positioned within the button bezel as a single unit. */
 @property BOOL imageHugsTitle API_AVAILABLE(macos(10.12));
 
+/*!
+ Specifies a combination of point size, weight, and scale to use when sizing and displaying symbol images. If a symbol configuration isn't provided, the symbol is matched to the button's `font` property. The default value is nil.
+ */
+@property (nullable, copy) NSImageSymbolConfiguration *symbolConfiguration API_AVAILABLE(macos(11));
+
 /*! Applies a custom color to the button's bezel, in appearances that support it. A nil value indicates an unmodified button appearance. The default value is nil. */
 @property (nullable, copy) NSColor *bezelColor API_AVAILABLE(macos(10.12.2));
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2020-07-17 06:23:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFont.h	2020-07-30 08:15:00.000000000 -0400
@@ -174,6 +174,9 @@
 @property (readonly, copy) NSFont *screenFont;
 - (NSFont *)screenFontWithRenderingMode:(NSFontRenderingMode)renderingMode;
 @property (readonly) NSFontRenderingMode renderingMode;
+
+// Use instead of -[NSFontManager convertFont:toSize:].
+- (NSFont *)fontWithSize:(CGFloat)fontSize;
 @end
 
 @interface NSFont (NSFont_TextStyles)
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2020-07-17 06:23:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImage.h	2020-07-30 08:15:07.000000000 -0400
@@ -490,11 +490,12 @@
 } NS_SWIFT_NAME(NSImage.SymbolScale) API_AVAILABLE(macos(11.0));
 
 API_AVAILABLE(macos(11.0)) NS_SWIFT_NAME(NSImage.SymbolConfiguration)
-@interface NSImageSymbolConfiguration : NSObject
+@interface NSImageSymbolConfiguration : NSObject <NSCopying>
 + (NSImageSymbolConfiguration *)configurationWithPointSize:(CGFloat)pointSize weight:(NSFontWeight)weight scale:(NSImageSymbolScale)scale;
 + (NSImageSymbolConfiguration *)configurationWithPointSize:(CGFloat)pointSize weight:(NSFontWeight)weight;
 + (NSImageSymbolConfiguration *)configurationWithTextStyle:(NSFontTextStyle)style scale:(NSImageSymbolScale)scale;
 + (NSImageSymbolConfiguration *)configurationWithTextStyle:(NSFontTextStyle)style;
++ (NSImageSymbolConfiguration *)configurationWithScale:(NSImageSymbolScale)scale;
 @end
 
 API_UNAVAILABLE_END
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h	2020-07-17 06:23:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSImageView.h	2020-07-30 08:15:04.000000000 -0400
@@ -13,17 +13,33 @@
 NS_ASSUME_NONNULL_BEGIN
 APPKIT_API_UNAVAILABLE_BEGIN_MACCATALYST
 
+@class NSImageSymbolConfiguration;
+
 @interface NSImageView : NSControl <NSAccessibilityImage, NSMenuItemValidation>
 
+/*!
+ Creates a non-editable image view containing the provided image. The image is scaled proportionally down to fit the view, and is centered within the view.
+ @param image The image to display within the view.
+ @return An initialized image view.
+ */
++ (instancetype)imageViewWithImage:(NSImage *)image API_AVAILABLE(macos(10.12));
+
 @property (nullable, strong) NSImage *image;
 
+@property (getter=isEditable) BOOL editable;
+
 @property NSImageAlignment imageAlignment;
 @property NSImageScaling imageScaling;
 @property NSImageFrameStyle imageFrameStyle;
 
-@property (getter=isEditable) BOOL editable;
+/*!
+ Specifies a combination of point size, weight, and scale to use when sizing and displaying symbol images. If a symbol configuration isn't provided, the image view uses a default size, weight, and scale provided by the system. The default value is `nil`.
+ */
+@property (nullable, copy) NSImageSymbolConfiguration *symbolConfiguration API_AVAILABLE(macos(11));
 
-/*! A tint color to be used when rendering template image content. This color may be combined with other effects to produce a theme-appropriate rendition of the template image. A nil value indicates the standard set of effects without color modification. The default value is nil. */
+/*!
+ A tint color to be used when rendering template image content. This color may be combined with other effects to produce a theme-appropriate rendition of the template image. A nil value indicates the standard set of effects without color modification. The default value is nil.
+ */
 @property (nullable, copy) NSColor *contentTintColor API_AVAILABLE(macos(10.14));
 
 @property BOOL animates;
@@ -32,17 +48,6 @@
 
 @end
 
-@interface NSImageView(NSImageViewConvenience)
-
-/*!
- Creates a non-editable image view containing the provided image. The image is scaled proportionally down to fit the view, and is centered within the view.
- @param image The image to display within the view.
- @return An initialized image view.
- */
-+ (instancetype)imageViewWithImage:(NSImage *)image API_AVAILABLE(macos(10.12));
-
-@end
-
 API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2020-07-17 06:23:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2020-07-30 08:15:08.000000000 -0400
@@ -26,6 +26,22 @@
     NSLineBreakByTruncatingMiddle    // Truncate middle of line:  "ab...yz"
 } API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));
 
+// Line break strategy describes a collection of options that can affect where line breaks are placed in a paragraph.
+// This is independent from line break mode, which describes what happens when text is too long to fit within its container.
+// These options won't have any effect when used with line break modes that don't support multiple lines, like clipping or truncating middle.
+typedef NS_OPTIONS(NSUInteger, NSLineBreakStrategy) {
+    // Don't use any line break strategies
+    NSLineBreakStrategyNone = 0,
+    // Use the push out line break strategy.
+    // This strategy allows the text system to "push out" individual lines by some number of words to avoid an orphan word on the last line of the paragraph.
+    // The current implementation usually pushes out the last line by a single word.
+    NSLineBreakStrategyPushOut API_AVAILABLE(macos(10.11), ios(9.0)) = 1 << 0,
+    // When specified, it prohibits breaking between Hangul characters. It is the preferable typesetting strategy for the modern Korean documents suitable for UI strings.
+    NSLineBreakStrategyHangulWordPriority API_AVAILABLE(macos(11.0), ios(14.0)) = 1 << 1,
+    // Use the same configuration of line break strategies that the system uses for standard UI labels. This set of line break strategies is optimized for displaying shorter strings that are common in UI labels and may not be suitable for large amounts of text.
+    NSLineBreakStrategyStandard API_AVAILABLE(macos(11.0), ios(14.0)) = 0xFFFF
+};
+
 // NSTextTab
 typedef NSString * NSTextTabOptionKey NS_TYPED_ENUM;
 APPKIT_EXTERN NSTextTabOptionKey  NSTabColumnTerminatorsAttributeName API_AVAILABLE(macos(10.0), ios(7.0), watchos(2.0), tvos(9.0)); // An attribute for NSTextTab options.  The value is NSCharacterSet.  The character set is used to determine the tab column terminating character.  The tab and newline characters are implied even if not included in the character set.
@@ -87,6 +103,9 @@
 
 // Specifies whether the paragraph is to be treated as a header for purposes of HTML generation.  Should be set to 0 (the default value) if the paragraph is not a header, or from 1 through 6 if the paragraph is to be treated as a header.
 @property (readonly) NSInteger headerLevel;
+
+// Specifies the line break strategies that may be used for laying out the paragraph.  The default value is NSLineBreakStrategyNone.
+@property (readonly) NSLineBreakStrategy lineBreakStrategy API_AVAILABLE(macos(10.11), ios(9.0));
 @end
 
 
@@ -118,6 +137,7 @@
 @property (copy) NSArray<__kindof NSTextBlock *> *textBlocks;
 @property (copy) NSArray<NSTextList *> *textLists;
 @property NSInteger headerLevel;
+@property NSLineBreakStrategy lineBreakStrategy API_AVAILABLE(macos(10.11), ios(9.0));
 @end
 
 /************************ Deprecated ************************/
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h	2020-07-17 06:23:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h	2020-07-30 08:15:05.000000000 -0400
@@ -27,12 +27,12 @@
 @property (strong) NSSlider *slider API_UNAVAILABLE(ios);
 
 /// The double value of the control
-@property double doubleValue API_UNAVAILABLE(ios);
+@property double doubleValue API_AVAILABLE(macos(10.15), ios(13.0));
 
 /// The width boundaries of the slider track of this item.
 /// The system defines the default minimum. The maximum defaults to MAXFLOAT
-@property CGFloat minimumSliderWidth API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
-@property CGFloat maximumSliderWidth API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+@property CGFloat minimumSliderWidth API_AVAILABLE(macos(10.15), ios(13.0));
+@property CGFloat maximumSliderWidth API_AVAILABLE(macos(10.15), ios(13.0));
 
 /// The text label displayed along with the slider. If set to nil, the label will not have space reserved in the item.
 @property (nullable, copy) NSString *label;
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h	2020-07-17 06:23:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextField.h	2020-07-30 08:15:02.000000000 -0400
@@ -10,6 +10,7 @@
 #import <AppKit/NSUserInterfaceValidation.h>
 #import <AppKit/AppKitDefines.h>
 #import <AppKit/NSTextContent.h>
+#import <AppKit/NSParagraphStyle.h>
 
 NS_ASSUME_NONNULL_BEGIN
 APPKIT_API_UNAVAILABLE_BEGIN_MACCATALYST
@@ -51,6 +52,11 @@
  */
 @property BOOL allowsDefaultTighteningForTruncation API_AVAILABLE(macos(10.11));
 
+#if !TARGET_OS_IPHONE
+/* Specifies the line break strategies that may be used for laying out the text in this text field.  If this property is not set, the default for non-editable and selectable text fields is NSLineBreakStrategyStandard and the default for editable text fields is NSLineBreakStrategyNone. If the text field contains an attributed string value with paragraph style(s) that specify a set of line break strategies, the set of strategies in the paragraph style(s) will be used instead of the set of strategies defined by this property. */
+@property NSLineBreakStrategy lineBreakStrategy API_AVAILABLE(macos(10.15));
+#endif
+
 @end
 
 #pragma mark NSTextField NSTouchBar Properties

```