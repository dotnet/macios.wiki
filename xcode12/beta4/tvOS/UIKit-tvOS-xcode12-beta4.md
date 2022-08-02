#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/9331

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h	2020-07-17 21:40:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSParagraphStyle.h	2020-07-30 08:16:33.000000000 -0400
@@ -25,6 +25,20 @@
     NSLineBreakByTruncatingTail,    // Truncate at tail of line: "abcd..."
     NSLineBreakByTruncatingMiddle    // Truncate middle of line:  "ab...yz"
 } API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));
+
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
 #endif // !__NSPARAGRAPH_STYLE_SHARED_SECTION__
 
 // NSTextTab
@@ -78,6 +92,9 @@
 @property (readonly, NS_NONATOMIC_IOSONLY) CGFloat defaultTabInterval API_AVAILABLE(macos(10.0), ios(7.0)); // The default tab interval used for locations beyond the last element in tabStops
 
 @property (readonly, NS_NONATOMIC_IOSONLY) BOOL allowsDefaultTighteningForTruncation API_AVAILABLE(macos(10.11), ios(9.0)); // Tightens inter-character spacing in attempt to fit lines wider than the available space if the line break mode is one of the truncation modes before starting to truncate. NO by default. The maximum amount of tightening performed is determined by the system based on contexts such as font, line width, etc.
+
+@property (readonly, NS_NONATOMIC_IOSONLY) NSLineBreakStrategy lineBreakStrategy API_AVAILABLE(macos(10.11), ios(9.0)); // Specifies the line break strategies that may be used for laying out the paragraph.  The default value is NSLineBreakStrategyNone.
+
 @end
 
 
@@ -99,6 +116,7 @@
 @property (null_resettable, copy, NS_NONATOMIC_IOSONLY) NSArray<NSTextTab *> *tabStops API_AVAILABLE(macos(10.0), ios(7.0));
 @property (NS_NONATOMIC_IOSONLY) CGFloat defaultTabInterval API_AVAILABLE(macos(10.0), ios(7.0));
 @property (NS_NONATOMIC_IOSONLY) BOOL allowsDefaultTighteningForTruncation API_AVAILABLE(macos(10.11), ios(9.0));
+@property (NS_NONATOMIC_IOSONLY) NSLineBreakStrategy lineBreakStrategy API_AVAILABLE(macos(10.11), ios(9.0));
 
 - (void)addTabStop:(NSTextTab *)anObject API_AVAILABLE(macos(10.0), ios(9.0));
 - (void)removeTabStop:(NSTextTab *)anObject API_AVAILABLE(macos(10.0), ios(9.0));
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController+UIActivityItemsConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController+UIActivityItemsConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController+UIActivityItemsConfiguration.h	2020-07-16 19:34:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController+UIActivityItemsConfiguration.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,25 +0,0 @@
-#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIActivityViewController+UIActivityItemsConfiguration.h>)
-//
-//  UIActivityViewController+UIActivityItemsConfiguration.h
-//  UIKit
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <UIKit/ShareSheet.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@protocol UIActivityItemsConfigurationReading;
-
-@interface UIActivityViewController (UIActivityItemsConfiguration)
-
-- (instancetype)initWithActivityItemsConfiguration:(id<UIActivityItemsConfigurationReading>)activityItemsConfiguration API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
-
-@end
-
-NS_ASSUME_NONNULL_END
-
-#else
-#import <UIKitCore/UIActivityViewController+UIActivityItemsConfiguration.h>
-#endif
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController.h	2020-07-16 19:34:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController.h	2020-07-30 18:54:20.000000000 -0400
@@ -13,6 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@protocol UIActivityItemsConfigurationReading;
+
 typedef void (^UIActivityViewControllerCompletionHandler)(UIActivityType __nullable activityType, BOOL completed);
 typedef void (^UIActivityViewControllerCompletionWithItemsHandler)(UIActivityType __nullable activityType, BOOL completed, NSArray * __nullable returnedItems, NSError * __nullable activityError);
 
@@ -30,6 +32,12 @@
 
 @end
 
+@interface UIActivityViewController (UIActivityItemsConfiguration)
+
+- (instancetype)initWithActivityItemsConfiguration:(id<UIActivityItemsConfigurationReading>)activityItemsConfiguration API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+
+@end
+
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h	2020-07-16 19:36:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h	2020-07-30 08:16:25.000000000 -0400
@@ -37,6 +37,8 @@
 + (instancetype)listSidebarHeaderConfiguration API_UNAVAILABLE(tvos, watchos);
 /// Returns the default configuration for a sidebar list cell.
 + (instancetype)listSidebarCellConfiguration API_UNAVAILABLE(tvos, watchos);
+/// Returns the default configuration for an accompanied sidebar list cell.
++ (instancetype)listAccompaniedSidebarCellConfiguration API_UNAVAILABLE(tvos, watchos);
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellAccessory.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellAccessory.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellAccessory.h	2020-07-16 19:36:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellAccessory.h	2020-07-30 18:55:50.000000000 -0400
@@ -38,6 +38,10 @@
 /// The state(s) for which the accessory should be displayed.
 @property (nonatomic) UICellAccessoryDisplayedState displayedState;
 
+/// Hidden accessories take up space in the layout, but are not visible and do not provide any behaviors.
+/// Use this property to achieve a consistent layout across cells when some show the accessory and others do not.
+@property (nonatomic, getter=isHidden) BOOL hidden;
+
 /// The layout width that is reserved for the accessory, inside which the accessory will be centered.
 /// This is used to ensure horizontal alignment of different accessories in adjacent cells, even when
 /// the actual accessory view width varies slightly. A value of 0 means the actual width of the
@@ -69,6 +73,9 @@
 UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
 @interface UICellAccessoryDelete : UICellAccessory
 
+/// The background color to apply to the accessory. Default value is nil, which uses the system default.
+@property (nonatomic, strong, nullable) UIColor *backgroundColor;
+
 /// An optional handler to call when the delete accessory is tapped. If nil, a tap will reveal any trailing swipe actions for the cell.
 @property (nonatomic, copy, nullable) void (^actionHandler)(void);
 
@@ -79,6 +86,9 @@
 UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
 @interface UICellAccessoryInsert : UICellAccessory
 
+/// The background color to apply to the accessory. Default value is nil, which uses the system default.
+@property (nonatomic, strong, nullable) UIColor *backgroundColor;
+
 /// An optional handler to call when the insert accessory is tapped. If nil, taps on the accessory are ignored.
 @property (nonatomic, copy, nullable) void (^actionHandler)(void);
 
@@ -97,12 +107,12 @@
 
 
 /// A two-state control whose appearance follows the selection state of the cell (empty circle when deselected,
-/// filled circle with checkmark when selected). The inherited tintColor property affects the deselected state.
+/// filled circle with checkmark when selected).
 UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
 @interface UICellAccessoryMultiselect : UICellAccessory
 
-/// The tint color to apply to the selected state (filled circle with checkmark). Default is nil, which uses system default.
-@property (nonatomic, strong, nullable) UIColor *selectedTintColor;
+/// The background color to apply to the accessory. Default value is nil, which uses the system default.
+@property (nonatomic, strong, nullable) UIColor *backgroundColor;
 
 @end
 
@@ -125,9 +135,6 @@
 /// The style of the outline disclosure accessory. Default is automatic.
 @property (nonatomic) UICellAccessoryOutlineDisclosureStyle style;
 
-/// The tint color to apply when the containing cell is selected. Default is nil, which uses system default.
-@property (nonatomic, strong, nullable) UIColor *selectedTintColor;
-
 /// An optional handler to call when the outline disclosure accessory is tapped. If nil, the default behavior when using
 /// a NSDiffableDataSourceSectionSnapshot is to toggle the expand/collapse state of the item in the section snapshot.
 @property (nonatomic, copy, nullable) void (^actionHandler)(void);
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h	2020-07-17 06:25:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h	2020-07-31 13:13:09.000000000 -0400
@@ -40,7 +40,7 @@
 // Override point.
 // Called by the collection view before the instance is returned from the reuse queue.
 // Subclassers must call super.
-- (void)prepareForReuse;
+- (void)prepareForReuse NS_REQUIRES_SUPER;
 
 // Classes that want to support custom layout attributes specific to a given UICollectionViewLayout subclass can apply them here.
 // This allows the view to work in conjunction with a layout class that returns a custom subclass of UICollectionViewLayoutAttributes from -layoutAttributesForItem: or the corresponding layoutAttributesForHeader/Footer methods.
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-07-17 19:07:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-07-31 03:18:49.000000000 -0400
@@ -1017,6 +1017,8 @@
   SwiftName: NSLayoutManager.GlyphProperty
 - Name: NSControlCharacterAction
   SwiftName: NSLayoutManager.ControlCharacterAction
+- Name: NSLineBreakStrategy
+  SwiftName: NSParagraphStyle.LineBreakStrategy
 - Name: NSTypesetterBehavior
   SwiftName: NSLayoutManager.TypesetterBehavior
 - Name: UIGraphicsImageRendererFormatRange
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h	2020-07-17 21:42:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UILabel.h	2020-07-30 18:55:56.000000000 -0400
@@ -56,6 +56,11 @@
 // The maximum amount of tightening performed is determined by the system based on contexts such as font, line width, etc.
 @property(nonatomic) BOOL allowsDefaultTighteningForTruncation API_AVAILABLE(ios(9.0)); // default is NO
 
+// Specifies the line break strategies that may be used for laying out the text in this label.
+// If this property is not set, the default value is NSLineBreakStrategyStandard.
+// If the label contains an attributed text with paragraph style(s) that specify a set of line break strategies, the set of strategies in the paragraph style(s) will be used instead of the set of strategies defined by this property.
+@property(nonatomic) NSLineBreakStrategy lineBreakStrategy;
+
 // override points. can adjust rect before calling super.
 // label has default content mode of UIViewContentModeRedraw
 
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h	2020-07-16 19:36:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h	2020-07-30 18:55:48.000000000 -0400
@@ -37,6 +37,10 @@
 + (instancetype)sidebarCellConfiguration API_UNAVAILABLE(tvos, watchos);
 /// Returns the default configuration for a sidebar list cell with subtitle text.
 + (instancetype)sidebarSubtitleCellConfiguration API_UNAVAILABLE(tvos, watchos);
+/// Returns the default configuration for an accompanied sidebar list cell.
++ (instancetype)accompaniedSidebarCellConfiguration API_UNAVAILABLE(tvos, watchos);
+/// Returns the default configuration for an accompanied sidebar list cell with subtitle text.
++ (instancetype)accompaniedSidebarSubtitleCellConfiguration API_UNAVAILABLE(tvos, watchos);
 
 /// Returns the default configuration for a sidebar list header.
 + (instancetype)sidebarHeaderConfiguration API_UNAVAILABLE(tvos, watchos);
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentImageProperties.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentImageProperties.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentImageProperties.h	2020-07-16 19:34:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentImageProperties.h	2020-07-30 18:54:21.000000000 -0400
@@ -58,6 +58,9 @@
 /// Dynamic Type layout where text wraps around the image.
 @property (nonatomic) CGSize reservedLayoutSize;
 
+/// Prevents the image from inverting its colors when the accessibility setting is enabled.
+@property (nonatomic) BOOL accessibilityIgnoresInvertColors;
+
 @end
 
 /// A special constant that can be set to the `reservedLayoutSize` width or height. This

```