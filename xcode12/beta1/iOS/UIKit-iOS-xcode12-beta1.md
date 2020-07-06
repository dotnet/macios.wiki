#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/8992

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDiffableDataSourceSectionSnapshot.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDiffableDataSourceSectionSnapshot.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDiffableDataSourceSectionSnapshot.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDiffableDataSourceSectionSnapshot.h	2020-06-18 10:42:11.000000000 -0400
@@ -0,0 +1,158 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/NSDiffableDataSourceSectionSnapshot.h>)
+//
+//  NSDiffableDataSourceSectionSnapshot.h
+//  UIKit
+//
+//  Copyright © 2018-2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0),tvos(14.0),watchos(7.0))
+@interface NSDiffableDataSourceSectionSnapshot<ItemIdentifierType> : NSObject<NSCopying>
+
+// creates an empty snapshot
+- (instancetype)init;
+
+// append items to Root
+- (void)appendItems:(NSArray<ItemIdentifierType>*)items;
+
+// append items into parent (creating a new Parent+Child relationship if not present; appends to existing children if present)
+- (void)appendItems:(NSArray<ItemIdentifierType>*)items intoParentItem:(nullable ItemIdentifierType)parentItem;
+
+
+// Insert Before will always match the level of the destination item.
+//
+//   Examples:
+//
+//                       +---------+
+//                       |    0    |
+//   +---------+         +-+-------+-+
+//   |    0    |           |   INS   |
+//   +-+-------+-+         +---------+
+//     |    1    |         |    1    |
+//     +---------+         +---------+
+//     |    2    |         |    2    |
+//   +-+-------+-+       +-+-------+-+
+//   |    3    |         |    3    |
+//   +---------+         +---------+
+//
+//  +--------------------------------+
+//  |        insertBefore(1)         |
+//  +--------------------------------+
+//
+//                       +---------+
+//                       |   INS   |
+//   +---------+         +---------+
+//   |    0    |         |    0    |
+//   +-+-------+-+       +-+-------+-+
+//     |    1    |         |    1    |
+//     +---------+         +---------+
+//     |    2    |         |    2    |
+//   +-+-------+-+       +-+-------+-+
+//   |    3    |         |    3    |
+//   +---------+         +---------+
+//
+//  +--------------------------------+
+//  |        insertBefore(0)         |
+//  +--------------------------------+
+
+- (void)insertItems:(NSArray<ItemIdentifierType>*)items beforeItem:(ItemIdentifierType)beforeIdentifier;
+
+// Insert After: respect any destination item's children and inserts the new items after them
+//               at the same level as the destination item.
+//
+//
+//                       +---------+
+//                       |    0    |
+//   +---------+         +-+-------+-+
+//   |    0    |           |    1    |
+//   +-+-------+-+         +---------+
+//     |    1    |         |    2    |
+//     +---------+       +-+-------+-+
+//     |    2    |       |   INS   |
+//   +-+-------+-+       +---------+
+//   |    3    |         |    3    |
+//   +---------+         +---------+
+//
+//  +--------------------------------+
+//  | insertAfter(INS, after:0)      |
+//  +--------------------------------+
+//
+//                     +---------+
+//                     |    0    |
+//   +---------+       +-+-------+-+
+//   |    0    |         |    1    |
+//   +-+-------+-+       +---------+
+//     |    1    |       |    2    |
+//     +---------+       +-+-------+-+
+//     |    2    |         |    3    |
+//     +-+-------+-+     +-+-------+-+
+//       |    3    |     |   INS   |
+//   +---+-----+---+   +-+-------+-+
+//   |    4    |       |    4    |
+//   +---------+       +---------+
+//
+//  +--------------------------------+
+//  | insertAfter(INS, after:2)      |
+//  +--------------------------------+
+
+- (void)insertItems:(NSArray<ItemIdentifierType>*)items afterItem:(ItemIdentifierType)afterIdentifier;
+
+- (void)deleteItems:(NSArray<ItemIdentifierType>*)items;          // will also delete children
+- (void)deleteAllItems;
+
+// Expand / Collapse state does not require children and persists along with the snapshot
+//   This allows for simple restoration of visual state along with animating multiple expand/collapse updates per apply() call
+
+- (void)expandItems:(NSArray<ItemIdentifierType>*)items;          // will log if item is not found
+- (void)collapseItems:(NSArray<ItemIdentifierType>*)items;        // will log if item is not found
+
+- (void)replaceChildrenOfParentItem:(ItemIdentifierType)parentItem withSnapshot:(NSDiffableDataSourceSectionSnapshot<ItemIdentifierType>*)snapshot;
+
+// insert a subtree -- represented by a snapshot -- before/after a destination item
+- (void)insertSnapshot:(NSDiffableDataSourceSectionSnapshot<ItemIdentifierType>*)snapshot beforeItem:(ItemIdentifierType)item;
+- (ItemIdentifierType)insertSnapshot:(NSDiffableDataSourceSectionSnapshot<ItemIdentifierType>*)snapshot afterItem:(ItemIdentifierType)item;
+
+// these methods are all O(1)
+- (BOOL)isExpanded:(ItemIdentifierType)item;
+- (BOOL)isVisible:(ItemIdentifierType)item;
+
+- (BOOL)containsItem:(ItemIdentifierType)item;
+- (NSInteger)levelOfItem:(ItemIdentifierType)item;   // NSNotFound if not present
+- (NSInteger)indexOfItem:(ItemIdentifierType)item;
+
+- (NSArray<ItemIdentifierType>*)items;
+- (NSArray<ItemIdentifierType>*)expandedItems;
+
+- (nullable ItemIdentifierType)parentOfChildItem:(ItemIdentifierType)childItem;  // nil == root node
+
+// Returned snapshot represents the children of the specified item (recursively)
+//   1. If item has no children, the snapshot is empty.
+//   2. Level starts at 0
+- (NSDiffableDataSourceSectionSnapshot<ItemIdentifierType>*)snapshotOfParentItem:(ItemIdentifierType)parentItem;        // snapshot will not include parentItem
+- (NSDiffableDataSourceSectionSnapshot<ItemIdentifierType>*)snapshotOfParentItem:(ItemIdentifierType)parentItem includingParentItem:(BOOL)includingParentItem;
+
+@property(nonatomic,readonly,strong) NSArray<ItemIdentifierType> *items;
+@property(nonatomic,readonly,strong) NSArray<ItemIdentifierType> *rootItems;
+@property(nonatomic,readonly,strong) NSArray<ItemIdentifierType> *visibleItems;
+
+// debugging; displays hierarchy
+//    legend:
+//       * == visible
+//       + == expanded
+//       - == collapsed
+- (NSString*)visualDescription;
+
+
+@end
+
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSDiffableDataSourceSectionSnapshot.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h	2020-05-02 22:40:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h	2020-06-18 10:43:31.000000000 -0400
@@ -28,7 +28,7 @@
 // Estimated presentation size, in points. CGSizeZero value indicates this information is not available.
 @property (nonatomic) CGSize preferredPresentationSize API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
-@property (nonatomic) UIPreferredPresentationStyle preferredPresentationStyle;
+@property (nonatomic) UIPreferredPresentationStyle preferredPresentationStyle API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h	2020-03-07 02:32:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h	2020-06-12 22:52:51.000000000 -0400
@@ -103,13 +103,12 @@
  where the value of the system space is determined from information available from the anchors.
  The constraint affects how far the receiver will be positioned trailing 'anchor', per the effective user interface layout direction.
  */
-- (NSLayoutConstraint *)constraintEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
-- (NSLayoutConstraint *)constraintGreaterThanOrEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
-- (NSLayoutConstraint *)constraintLessThanOrEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
+- (NSLayoutConstraint *)constraintEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(macos(10.16),ios(11.0),tvos(11.0));
+- (NSLayoutConstraint *)constraintGreaterThanOrEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(macos(10.16),ios(11.0),tvos(11.0));
+- (NSLayoutConstraint *)constraintLessThanOrEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(macos(10.16),ios(11.0),tvos(11.0));
 
 @end
 
-
 @interface NSLayoutYAxisAnchor (UIViewDynamicSystemSpacingSupport)
 /* Constraints of the form,
  receiver [= | ≥ | ≤] 'anchor' + 'multiplier' * system space, 
@@ -118,9 +117,9 @@
  If either the receiver or 'anchor' is the firstBaselineAnchor or lastBaselineAnchor of a view with text content
  then the spacing will depend on the fonts involved and will change when those do.
  */
-- (NSLayoutConstraint *)constraintEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
-- (NSLayoutConstraint *)constraintGreaterThanOrEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
-- (NSLayoutConstraint *)constraintLessThanOrEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
+- (NSLayoutConstraint *)constraintEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(macos(10.16),ios(11.0),tvos(11.0));
+- (NSLayoutConstraint *)constraintGreaterThanOrEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(macos(10.16),ios(11.0),tvos(11.0));
+- (NSLayoutConstraint *)constraintLessThanOrEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(macos(10.16),ios(11.0),tvos(11.0));
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2020-05-02 22:41:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2020-06-18 10:43:29.000000000 -0400
@@ -21,11 +21,27 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+UIKIT_EXTERN NSToolbarItemIdentifier NSToolbarPrimarySidebarTrackingSeparatorItemIdentifier API_AVAILABLE(ios(14.0));
+UIKIT_EXTERN NSToolbarItemIdentifier NSToolbarSupplementarySidebarTrackingSeparatorItemIdentifier API_AVAILABLE(ios(14.0));
+
 typedef NS_ENUM(NSInteger, UITitlebarTitleVisibility) {
     UITitlebarTitleVisibilityVisible,   // The title will be visible on top of the toolbar if there is one
     UITitlebarTitleVisibilityHidden     // No title will be visible. Window chrome will only appear if there is a toolbar
 } API_AVAILABLE(macCatalyst(13.0));
 
+typedef NS_ENUM(NSInteger, UITitlebarToolbarStyle) {
+    // The default value. The style will be determined by the window's given configuration
+    UITitlebarToolbarStyleAutomatic,
+    // The toolbar will appear below the window title
+    UITitlebarToolbarStyleExpanded,
+    // The toolbar will appear below the window title and the items in the toolbar will attempt to have equal widths when possible
+    UITitlebarToolbarStylePreference,
+    // The window title will appear inline with the toolbar when visible
+    UITitlebarToolbarStyleUnified,
+    // Same as NSWindowToolbarStyleUnified, but with reduced margins in the toolbar allowing more focus to be on the contents of the window
+    UITitlebarToolbarStyleUnifiedCompact
+} API_AVAILABLE(macCatalyst(14.0));
+
 @interface UIWindowScene (NSToolbarAdditions)
 @property (nonatomic, readonly, nullable) UITitlebar *titlebar API_AVAILABLE(macCatalyst(13.0));
 @end
@@ -41,6 +57,11 @@
 @property UITitlebarTitleVisibility titleVisibility;
 
 /*
+ Specifies how the titlebar area of the window should appear when the window displays an NSToolbar
+ */
+@property (nonatomic) UITitlebarToolbarStyle toolbarStyle API_AVAILABLE(macCatalyst(14.0));
+
+/*
  Sets and gets the NSToolbar displayed at the top of the NSWindow associated with this scene
  */
 @property (nonatomic, nullable, strong) NSToolbar *toolbar;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h	2020-03-07 02:32:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibility.h	2020-06-18 10:42:13.000000000 -0400
@@ -439,6 +439,10 @@
 UIKIT_EXTERN BOOL UIAccessibilityIsBoldTextEnabled(void) API_AVAILABLE(ios(8.0));
 UIKIT_EXTERN NSNotificationName const UIAccessibilityBoldTextStatusDidChangeNotification API_AVAILABLE(ios(8.0));
 
+// Returns whether the system preference for button shapes is enabled
+UIKIT_EXTERN BOOL UIAccessibilityButtonShapesEnabled(void) API_AVAILABLE(ios(14.0), tvos(14.0));
+UIKIT_EXTERN NSNotificationName const UIAccessibilityButtonShapesEnabledStatusDidChangeNotification API_AVAILABLE(ios(14.0), tvos(14.0));
+
 // Returns whether the system preference for grayscale is enabled
 UIKIT_EXTERN BOOL UIAccessibilityIsGrayscaleEnabled(void) API_AVAILABLE(ios(8.0));
 UIKIT_EXTERN NSNotificationName const UIAccessibilityGrayscaleStatusDidChangeNotification API_AVAILABLE(ios(8.0));
@@ -451,6 +455,10 @@
 UIKIT_EXTERN BOOL UIAccessibilityIsReduceMotionEnabled(void) API_AVAILABLE(ios(8.0));
 UIKIT_EXTERN NSNotificationName const UIAccessibilityReduceMotionStatusDidChangeNotification API_AVAILABLE(ios(8.0));
 
+// Returns whether the system preference for redcue motion: prefer cross-fade transitions is enabled
+UIKIT_EXTERN BOOL UIAccessibilityPrefersCrossFadeTransitions(void) API_AVAILABLE(ios(14.0), tvos(14.0));
+UIKIT_EXTERN NSNotificationName const UIAccessibilityPrefersCrossFadeTransitionsStatusDidChangeNotification API_AVAILABLE(ios(14.0), tvos(14.0));
+
 // Returns whether the system preference for auto-play videos is enabled
 UIKIT_EXTERN BOOL UIAccessibilityIsVideoAutoplayEnabled(void) API_AVAILABLE(ios(13.0), tvos(13.0));
 UIKIT_EXTERN NSNotificationName const UIAccessibilityVideoAutoplayStatusDidChangeNotification API_AVAILABLE(ios(13.0), tvos(13.0));
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h	2020-05-02 22:40:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityAdditions.h	2020-06-18 10:43:31.000000000 -0400
@@ -63,6 +63,10 @@
 @property(nonatomic) BOOL accessibilityIgnoresInvertColors API_AVAILABLE(ios(11_0), tvos(11_0));
 @end
 
+@interface UIColor (UIAccessibility)
+// Provides an accessible name for the UIColor for use in accessibility attribute APIs, such as when using accessibilityLabel.
+@property (nonatomic, readonly) NSString *accessibilityName API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0), macos(10.16));
+@end
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityIdentification.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityIdentification.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityIdentification.h	2020-05-02 22:40:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityIdentification.h	2020-06-18 10:43:28.000000000 -0400
@@ -10,6 +10,7 @@
 #import <UIKit/UIView.h>
 #import <UIKit/UIImage.h>
 #import <UIKit/UIBarItem.h>
+#import <UIKit/UIAlertController.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -30,6 +31,12 @@
 @interface UIBarItem (UIAccessibility) <UIAccessibilityIdentification>
 @end
 
+@interface UIAlertAction (UIAccessibility) <UIAccessibilityIdentification>
+@end
+
+@interface UIMenuElement (UIAccessibility) <UIAccessibilityIdentification>
+@end
+
 /*
  Defaults to the filename of the image, if available.
  The default identifier for a UIImageView will be the identifier of its UIImage.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h	2020-05-02 22:40:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h	2020-06-18 10:43:30.000000000 -0400
@@ -37,6 +37,9 @@
 /// State that can appear next to this action.
 @property (nonatomic) UIMenuElementState state;
 
+/// If available, the object on behalf of which the actionHandler is called.
+@property (nonatomic, readonly, nullable) id sender API_AVAILABLE(ios(14.0));
+
 /*!
  * @abstract Creates a UIAction with the given arguments.
  *
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController+UIActivityItemsConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController+UIActivityItemsConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController+UIActivityItemsConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController+UIActivityItemsConfiguration.h	2020-06-18 10:43:30.000000000 -0400
@@ -0,0 +1,25 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIActivityViewController+UIActivityItemsConfiguration.h>)
+//
+//  UIActivityViewController+UIActivityItemsConfiguration.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/ShareSheet.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol UIActivityItemsConfigurationReading;
+
+@interface UIActivityViewController (UIActivityItemsConfiguration)
+
+- (instancetype)initWithActivityItemsConfiguration:(id<UIActivityItemsConfigurationReading>)activityItemsConfiguration API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIActivityViewController+UIActivityItemsConfiguration.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2020-03-07 02:32:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2020-06-18 10:47:20.000000000 -0400
@@ -81,9 +81,9 @@
 } API_AVAILABLE(ios(7.0));
 
 typedef NS_ENUM(NSInteger, UIBackgroundRefreshStatus) {
-    UIBackgroundRefreshStatusRestricted, //< unavailable on this system due to device configuration; the user cannot enable the feature
-    UIBackgroundRefreshStatusDenied,     //< explicitly disabled by the user for this application
-    UIBackgroundRefreshStatusAvailable   //< enabled for this application
+    UIBackgroundRefreshStatusRestricted, // unavailable on this system due to device configuration; the user cannot enable the feature
+    UIBackgroundRefreshStatusDenied,     // explicitly disabled by the user for this application
+    UIBackgroundRefreshStatusAvailable   // enabled for this application
 } API_AVAILABLE(ios(7.0), tvos(11.0));
     
 typedef NS_ENUM(NSInteger, UIApplicationState) {
@@ -380,7 +380,9 @@
 
 - (void)applicationShouldRequestHealthAuthorization:(UIApplication *)application API_AVAILABLE(ios(9.0));
 
-- (void)application:(UIApplication *)application handleIntent:(INIntent *)intent completionHandler:(void(^)(INIntentResponse *intentResponse))completionHandler API_AVAILABLE(ios(11.0));
+- (nullable id)application:(UIApplication *)application handlerForIntent:(INIntent *)intent API_AVAILABLE(ios(14.0));
+
+- (void)application:(UIApplication *)application handleIntent:(INIntent *)intent completionHandler:(void(^)(INIntentResponse *intentResponse))completionHandler API_DEPRECATED("Use application:handlerForIntent: instead", ios(11.0, 14.0));
 
 - (void)applicationDidEnterBackground:(UIApplication *)application API_AVAILABLE(ios(4.0));
 - (void)applicationWillEnterForeground:(UIApplication *)application API_AVAILABLE(ios(4.0));
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h	2020-06-12 22:52:49.000000000 -0400
@@ -0,0 +1,96 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIBackgroundConfiguration.h>)
+//
+//  UIBackgroundConfiguration.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIGeometry.h>
+#import <UIKit/UIConfigurationColorTransformer.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol UIConfigurationState;
+@class UITraitCollection;
+@class UIColor;
+@class UIVisualEffect;
+@class UIView;
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UIBackgroundConfiguration : NSObject <NSCopying, NSSecureCoding>
+
+/// Returns a clear configuration, with no default styling.
++ (instancetype)clearConfiguration;
+
+/// Returns the default configuration for a plain list cell.
++ (instancetype)listPlainCellConfiguration;
+/// Returns the default configuration for a plain list header or footer.
++ (instancetype)listPlainHeaderFooterConfiguration;
+/// Returns the default configuration for a grouped list cell.
++ (instancetype)listGroupedCellConfiguration;
+/// Returns the default configuration for a grouped list header or footer.
++ (instancetype)listGroupedHeaderFooterConfiguration;
+
+/// Returns the default configuration for a sidebar list header.
++ (instancetype)listSidebarHeaderConfiguration;
+/// Returns the default configuration for a sidebar list cell.
++ (instancetype)listSidebarCellConfiguration;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// Returns a copy of the configuration updated for the specified state, by applying the configuration's default values for that state to any properties that have not been customized.
+- (instancetype)updatedConfigurationForState:(id<UIConfigurationState>)state;
+
+
+/// A custom view for the background. The custom view must have translatesAutoresizingMaskIntoConstraints
+/// enabled, but may use auto layout constraints internally for layout of subviews.
+@property (nonatomic, strong, nullable) UIView *customView;
+
+/// The preferred corner radius (using a continuous corner curve) for the background and stroke. Does not apply to any custom view. Default is 0.
+/// If the view is too small to fit the requested radius, the corner curve and radius will be adjusted to fit.
+@property (nonatomic) CGFloat cornerRadius;
+
+/// Insets (or outsets, if negative) for the background and stroke, relative to the edges of the containing view. These also apply to the custom view. Default is NSDirectionalEdgeInsetsZero.
+@property (nonatomic) NSDirectionalEdgeInsets backgroundInsets;
+/// The edges on which the containing view's layout margins are added to the `backgroundInsets`, effectively making the `backgroundInsets` values relative
+/// to the containing view's layout margins for these edges. Default is NSDirectionalRectEdgeNone.
+@property (nonatomic) NSDirectionalRectEdge edgesAddingLayoutMarginsToBackgroundInsets;
+
+// Background (Fill)
+
+/// Configures the color of the background. A nil value uses the view's tint color; use `clearColor` for no color (transparent).
+@property (nonatomic, strong, nullable) UIColor *backgroundColor;
+/// Optional color transformer that is used to resolve the background color. A nil value means the `backgroundColor` is used as-is.
+@property (nonatomic, copy, nullable) UIConfigurationColorTransformer backgroundColorTransformer;
+/// Returns the resolved background color for the specified tint color, based on the `backgroundColor` and `backgroundColorTransformer`.
+- (UIColor *)resolvedBackgroundColorForTintColor:(UIColor *)tintColor;
+
+/// The visual effect to apply to the background. Default is nil.
+@property (nonatomic, copy, nullable) UIVisualEffect *visualEffect;
+
+// Stroke
+
+/// Configures the color of the stroke. A nil value uses the view's tint color; use `clearColor` for no color (transparent).
+@property (nonatomic, strong, nullable) UIColor *strokeColor;
+/// Optional color transformer that is used to resolve the stroke color. A nil value means the `strokeColor` is used as-is.
+@property (nonatomic, copy, nullable) UIConfigurationColorTransformer strokeColorTransformer;
+/// Returns the resolved stroke color for the specified tint color, based on the `strokeColor` and `strokeColorTransformer`.
+- (UIColor *)resolvedStrokeColorForTintColor:(UIColor *)tintColor;
+
+/// The width of the stroke. Default is 0.
+@property (nonatomic) CGFloat strokeWidth;
+
+/// Outset (or inset, if negative) for the stroke, relative to the background (including any backgroundInsets). Default is 0.
+/// The corner radius of the stroke is adjusted for any outset to remain concentric with the background.
+@property (nonatomic) CGFloat strokeOutset;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIBackgroundConfiguration.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h	2020-03-06 13:48:24.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h	2020-06-18 10:47:20.000000000 -0400
@@ -63,12 +63,39 @@
 - (instancetype)initWithBarButtonSystemItem:(UIBarButtonSystemItem)systemItem target:(nullable id)target action:(nullable SEL)action;
 - (instancetype)initWithCustomView:(UIView *)customView;
 
-@property(nonatomic)         UIBarButtonItemStyle style;            // default is UIBarButtonItemStylePlain
-@property(nonatomic)         CGFloat              width;            // default is 0.0
-@property(nullable, nonatomic,copy)    NSSet<NSString *>   *possibleTitles;   // default is nil
-@property(nullable, nonatomic,strong)  __kindof UIView     *customView;       // default is nil
-@property(nullable, nonatomic)         SEL                  action;           // default is NULL
-@property(nullable, nonatomic,weak)    id                   target;           // default is nil
+/// Creates a bar button item for the given systemItem. The primaryAction is copied, and its title & image are ignored.
+- (instancetype)initWithBarButtonSystemItem:(UIBarButtonSystemItem)systemItem primaryAction:(nullable UIAction *)primaryAction API_AVAILABLE(ios(14.0));
+
+/// Creates a plain-style bar button item from the properties of primaryAction. primaryAction is copied.
+- (instancetype)initWithPrimaryAction:(nullable UIAction *)primaryAction API_AVAILABLE(ios(14.0));
+
+/// Creates a bar button item for the given systemItem. The constructed item will present the menu immediately when touched.
+- (instancetype)initWithBarButtonSystemItem:(UIBarButtonSystemItem)systemItem menu:(nullable UIMenu *)menu API_AVAILABLE(ios(14.0));
+
+/// Creates a plain-style bar button item with the given title. The constructed item will present the menu immediately when touched.
+- (instancetype)initWithTitle:(nullable NSString *)title menu:(nullable UIMenu *)menu API_AVAILABLE(ios(14.0));
+
+/// Creates a plain-style bar button item with the given item. The constructed item will present the menu immediately when touched.
+- (instancetype)initWithImage:(nullable UIImage *)image menu:(nullable UIMenu *)menu API_AVAILABLE(ios(14.0));
+
+/// Construct a new fixed space item with the given width.
++ (instancetype)fixedSpaceItemOfWidth:(CGFloat)width API_AVAILABLE(ios(14.0));
+
+/// Construct a new flexible space item.
++ (instancetype)flexibleSpaceItem API_AVAILABLE(ios(14.0));
+
+@property (nonatomic, readwrite, assign) UIBarButtonItemStyle style;            // default is UIBarButtonItemStylePlain
+@property (nonatomic, readwrite, assign) CGFloat              width;            // default is 0.0
+@property (nonatomic, readwrite, copy  , nullable) NSSet<NSString *>   *possibleTitles;   // default is nil
+@property (nonatomic, readwrite, strong, nullable) __kindof UIView     *customView;       // default is nil
+@property (nonatomic, readwrite, assign, nullable) SEL                  action;           // default is NULL
+@property (nonatomic, readwrite, weak  , nullable) id                   target;           // default is nil
+
+/// Set the primaryAction on this item, updating the title & image of the item if appropriate (primaryAction is non-nil, and this is not a system item). When primaryAction is non-nil, the target & action properties are ignored. If primaryAction is set to nil, the title & image properties are left unchanged.
+@property (nonatomic, readwrite, copy, nullable) UIAction *primaryAction API_AVAILABLE(ios(14.0));
+
+/// When non-nil the menu is presented, the gesture used to trigger the menu is based on if the bar button item would normally trigger an action when tapped.
+@property (nonatomic, readwrite, copy, nullable) UIMenu *menu API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 //
 // Appearance modifiers
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h	2020-05-02 22:40:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h	2020-06-18 10:43:29.000000000 -0400
@@ -10,7 +10,7 @@
 #import <CoreGraphics/CoreGraphics.h>
 #import <UIKit/UIKitDefines.h>
 
-#import "UIGeometry.h"
+#import <UIKit/UIGeometry.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2020-03-07 02:32:24.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2020-06-18 10:42:11.000000000 -0400
@@ -33,13 +33,30 @@
     UIButtonTypeRoundedRect = UIButtonTypeSystem   // Deprecated, use UIButtonTypeSystem instead
 };
 
+typedef NS_ENUM(NSInteger, UIButtonRole) {
+    UIButtonRoleNormal,
+    UIButtonRolePrimary,
+    UIButtonRoleCancel,
+    UIButtonRoleDestructive
+} API_AVAILABLE(ios(14.0));
+
 @class UIButton, UIPointerStyle, UIPointerEffect, UIPointerShape;
 typedef UIPointerStyle *_Nullable(^UIButtonPointerStyleProvider)(UIButton *button, UIPointerEffect *proposedEffect, UIPointerShape *proposedShape) API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos);
 
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) @interface UIButton : UIControl <NSCoding>
 
+- (instancetype)initWithFrame:(CGRect)frame NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
+/// Initializes a custom button, registers primaryAction for the UIControlEventPrimaryActionTriggered control event, and uses primaryAction's title & image as the button's title & image.
+- (instancetype)initWithFrame:(CGRect)frame primaryAction:(nullable UIAction *)primaryAction API_AVAILABLE(ios(14.0));
+
 + (instancetype)buttonWithType:(UIButtonType)buttonType;
 + (instancetype)systemButtonWithImage:(UIImage *)image target:(nullable id)target action:(nullable SEL)action API_AVAILABLE(ios(13.0), tvos(13.0), watchos(6.0));
+/// Creates a system button, registers primaryAction for the UIControlEventPrimaryActionTriggered control event, and uses primaryAction's title & image as the button's title & image.
++ (instancetype)systemButtonWithPrimaryAction:(nullable UIAction *)primaryAction API_AVAILABLE(ios(14.0));
+/// Creates a button of the given type, registers primaryAction for the UIControlEventPrimaryActionTriggered control event, and if appropriate uses primaryAction's title & image as the button's title & image.
++ (instancetype)buttonWithType:(UIButtonType)buttonType primaryAction:(nullable UIAction *)primaryAction API_AVAILABLE(ios(14.0));
 
 @property(nonatomic)          UIEdgeInsets contentEdgeInsets UI_APPEARANCE_SELECTOR; // default is UIEdgeInsetsZero. On tvOS 10 or later, default is nonzero except for custom buttons.
 @property(nonatomic)          UIEdgeInsets titleEdgeInsets;                // default is UIEdgeInsetsZero
@@ -51,6 +68,7 @@
 @property(null_resettable, nonatomic,strong)   UIColor     *tintColor API_AVAILABLE(ios(5.0)); // The tintColor is inherited through the superview hierarchy. See UIView for more information.
 @property(nonatomic,readonly) UIButtonType buttonType;
 
+@property (nonatomic) UIButtonRole role API_AVAILABLE(ios(14.0));   // default is UIButtonRoleNormal. 
 
 /// Enables this button's built-in pointer interaction.
 @property (nonatomic, readwrite, assign, getter = isPointerInteractionEnabled) BOOL pointerInteractionEnabled API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos);
@@ -62,6 +80,8 @@
  */
 @property (nonatomic, readwrite, copy, nullable) UIButtonPointerStyleProvider pointerStyleProvider API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(watchos, tvos) NS_REFINED_FOR_SWIFT;
 
+/// An optional menu for the button to display. The button will automatically enable or disable its contextMenuInteraction when a non-nil or nil menu is set. Defaults to nil.
+@property (nonatomic, readwrite, copy, nullable) UIMenu *menu API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 // you can set the image, title color, title shadow color, and background image to use for each state. you can specify data
 // for a combined state by using the flags added together. in general, you should specify a value for the normal state to be used
@@ -84,7 +104,7 @@
 - (nullable NSAttributedString *)attributedTitleForState:(UIControlState)state API_AVAILABLE(ios(6.0));
 
 // these are the values that will be used for the current state. you can also use these for overrides. a heuristic will be used to
-// determine what image to choose based on the explict states set. For example, the 'normal' state value will be used for all states
+// determine what image to choose based on the explicit states set. For example, the 'normal' state value will be used for all states
 // that don't have their own image defined.
 
 @property(nullable, nonatomic,readonly,strong) NSString *currentTitle;             // normal/highlighted/selected/disabled. can return nil
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellAccessory.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellAccessory.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellAccessory.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellAccessory.h	2020-06-18 10:42:13.000000000 -0400
@@ -0,0 +1,204 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICellAccessory.h>)
+//
+//  UICellAccessory.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIView;
+@class UIImage;
+@class UIColor;
+@class UIFont;
+
+typedef NS_ENUM(NSInteger, UICellAccessoryDisplayedState) {
+    /// The accessory is always displayed.
+    UICellAccessoryDisplayedAlways,
+    /// The accessory is displayed only when the cell is editing.
+    UICellAccessoryDisplayedWhenEditing,
+    /// The accessory is displayed only when the cell is not editing.
+    UICellAccessoryDisplayedWhenNotEditing
+} API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// A special constant that can be set to the `reservedLayoutWidth` property. This requests the
+/// system standard layout width.
+UIKIT_EXTERN const CGFloat UICellAccessoryStandardDimension API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+
+/// Abstract base class. Do not instantiate directly.
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellAccessory : NSObject <NSCopying, NSSecureCoding>
+
+/// The state(s) for which the accessory should be displayed.
+@property (nonatomic) UICellAccessoryDisplayedState displayedState;
+
+/// The layout width that is reserved for the accessory, inside which the accessory will be centered.
+/// This is used to ensure horizontal alignment of different accessories in adjacent cells, even when
+/// the actual accessory view width varies slightly. A value of 0 means the actual width of the
+/// accessory will be used. Use UICellAccessoryStandardDimension to request the standard width.
+@property (nonatomic) CGFloat reservedLayoutWidth;
+
+/// The tint color to apply to the accessory. Default value is nil, which uses the system default.
+@property (nonatomic, strong, nullable) UIColor *tintColor;
+
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+@end
+
+
+/// A disclosure chevron that points in the trailing direction.
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellAccessoryDisclosureIndicator : UICellAccessory
+@end
+
+
+/// A checkmark with default green color.
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellAccessoryCheckmark : UICellAccessory
+@end
+
+
+/// A delete control (minus sign inside a circle) with default red color.
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellAccessoryDelete : UICellAccessory
+
+/// An optional handler to call when the delete accessory is tapped. If nil, a tap will reveal any trailing swipe actions for the cell.
+@property (nonatomic, copy, nullable) void (^actionHandler)(void);
+
+@end
+
+
+/// An insert control (plus sign inside a circle) with default green color.
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellAccessoryInsert : UICellAccessory
+
+/// An optional handler to call when the insert accessory is tapped. If nil, taps on the accessory are ignored.
+@property (nonatomic, copy, nullable) void (^actionHandler)(void);
+
+@end
+
+
+/// A reorder control (three horizontal lines) with default gray color that automatically initiates interactive
+/// reordering on the collection view when dragged (if supported).
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellAccessoryReorder : UICellAccessory
+
+/// Whether a vertical separator is displayed before the accessory when it is placed after another accessory. Default is YES.
+@property (nonatomic) BOOL showsVerticalSeparator;
+
+@end
+
+
+/// A two-state control whose appearance follows the selection state of the cell (empty circle when deselected,
+/// filled circle with checkmark when selected). The inherited tintColor property affects the deselected state.
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellAccessoryMultiselect : UICellAccessory
+
+/// The tint color to apply to the selected state (filled circle with checkmark). Default is nil, which uses system default.
+@property (nonatomic, strong, nullable) UIColor *selectedTintColor;
+
+@end
+
+
+typedef NS_ENUM(NSInteger, UICellAccessoryOutlineDisclosureStyle) {
+    /// The style will be automatically determined based on whether the cell is configured to be a section header or not.
+    UICellAccessoryOutlineDisclosureStyleAutomatic,
+    /// A style appropriate for a section header, where a tap anywhere in the header will toggle the expansion state
+    /// of the item (the cell cannot be selected).
+    UICellAccessoryOutlineDisclosureStyleHeader,
+    /// A style appropriate for a cell which can be selected itself and also has nested children, where only taps on the
+    /// outline disclosure will toggle the expansion state of the item; taps on the cell will select the item as normal.
+    UICellAccessoryOutlineDisclosureStyleCell
+}  API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// A rotating disclosure chevron for use with outlines, used to indicate and toggle the expanded/collapsed state of the item.
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellAccessoryOutlineDisclosure : UICellAccessory
+
+/// The style of the outline disclosure accessory. Default is automatic.
+@property (nonatomic) UICellAccessoryOutlineDisclosureStyle style;
+
+/// The tint color to apply when the containing cell is selected. Default is nil, which uses system default.
+@property (nonatomic, strong, nullable) UIColor *selectedTintColor;
+
+/// An optional handler to call when the outline disclosure accessory is tapped. If nil, the default behavior when using
+/// a NSDiffableDataSourceSectionSnapshot is to toggle the expand/collapse state of the item in the section snapshot.
+@property (nonatomic, copy, nullable) void (^actionHandler)(void);
+
+@end
+
+
+/// A label displaying a short string of text, typically a small number such as a count for the associated item.
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellAccessoryLabel : UICellAccessory
+
+/// Creates a new label accessory using the provided text.
+- (instancetype)initWithText:(NSString *)text NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, copy, readonly) NSString *text;
+
+/// The font used for the label. Default is the preferred font for UIFontTextStyleBody.
+@property (nonatomic, strong) UIFont *font;
+
+/// Whether the label automatically adjusts its font based on the content size category. Default is YES.
+@property (nonatomic) BOOL adjustsFontForContentSizeCategory;
+
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+
+typedef NS_ENUM(NSInteger, UICellAccessoryPlacement) {
+    /// Accessory placed on the leading edge.
+    UICellAccessoryPlacementLeading,
+    /// Accessory placed on the trailing edge.
+    UICellAccessoryPlacementTrailing
+} API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Return an index to insert the accessory at, given an array of the existing accessories on the edge (in leading to trailing order).
+typedef NSUInteger (^UICellAccessoryPosition)(NSArray<__kindof UICellAccessory *> *accessories) API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Positions the accessory before the accessory matching the class specified, or at the beginning if not found.
+UIKIT_EXTERN UICellAccessoryPosition UICellAccessoryPositionBeforeAccessoryOfClass(Class accessoryClass) API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+/// Positions the accessory after the accessory matching the class specified, or at the end if not found.
+UIKIT_EXTERN UICellAccessoryPosition UICellAccessoryPositionAfterAccessoryOfClass(Class accessoryClass) API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+
+/// An accessory using a custom view.
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellAccessoryCustomView : UICellAccessory
+
+/// Creates a new custom view accessory using the provided view and specified placement. The custom view must have translatesAutoresizingMaskIntoConstraints
+/// enabled, but may use auto layout constraints internally for layout of subviews and/or to indicate its preferred size.
+- (instancetype)initWithCustomView:(UIView *)customView placement:(UICellAccessoryPlacement)placement NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, strong, readonly) UIView *customView;
+@property (nonatomic, readonly) UICellAccessoryPlacement placement;
+
+/// Whether the current frame size of the view is preserved (YES), or whether it is sized during layout of accessories (NO). Default is NO.
+@property (nonatomic) BOOL maintainsFixedSize;
+
+/// Allows customizing the relative position of the accessory amongst any other accessories displayed on the same edge.
+/// The default is to insert the acccessory at a position closest to the inside of the cell.
+@property (nonatomic, copy, null_resettable) UICellAccessoryPosition position;
+
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICellAccessory.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellConfigurationState.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellConfigurationState.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellConfigurationState.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellConfigurationState.h	2020-06-18 10:43:29.000000000 -0400
@@ -0,0 +1,49 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICellConfigurationState.h>)
+//
+//  UICellConfigurationState.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIViewConfigurationState.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, UICellConfigurationDragState) {
+    /// The cell is not associated with a drag session.
+    UICellConfigurationDragStateNone,
+    /// The cell is being lifted, before has joined a drag session.
+    UICellConfigurationDragStateLifting,
+    /// The cell is part of an active drag session.
+    UICellConfigurationDragStateDragging
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+
+typedef NS_ENUM(NSInteger, UICellConfigurationDropState) {
+    /// The cell is not associated with a drag session.
+    UICellConfigurationDropStateNone,
+    /// A drag session is active and may perform a drop in the cell's container, but the cell itself
+    /// is not the drop target.
+    UICellConfigurationDropStateNotTargeted,
+    /// The cell is the drop target for a drag session.
+    UICellConfigurationDropStateTargeted
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICellConfigurationState : UIViewConfigurationState
+
+@property (nonatomic, getter=isEditing) BOOL editing;
+@property (nonatomic, getter=isExpanded) BOOL expanded;
+@property (nonatomic, getter=isSwiped) BOOL swiped;
+
+@property (nonatomic) UICellConfigurationDragState cellDragState API_UNAVAILABLE(tvos, watchos);
+@property (nonatomic) UICellConfigurationDropState cellDropState API_UNAVAILABLE(tvos, watchos);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICellConfigurationState.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h	2020-06-18 10:43:30.000000000 -0400
@@ -0,0 +1,89 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICollectionLayoutList.h>)
+//
+//  UICollectionLayoutList.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UICollectionViewCompositionalLayout.h>
+#import <UIKit/UIKitDefines.h>
+
+@class UIColor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, UICollectionLayoutListAppearance) {
+    UICollectionLayoutListAppearancePlain,
+    UICollectionLayoutListAppearanceGrouped,
+    UICollectionLayoutListAppearanceInsetGrouped API_UNAVAILABLE(tvos),
+    UICollectionLayoutListAppearanceSidebar API_UNAVAILABLE(tvos),
+    UICollectionLayoutListAppearanceSidebarPlain API_UNAVAILABLE(tvos),
+} API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+typedef NS_ENUM(NSInteger, UICollectionLayoutListHeaderMode) {
+    UICollectionLayoutListHeaderModeNone, /// No headers are shown
+    UICollectionLayoutListHeaderModeSupplementary, /// Uses supplementary views of kind UICollectionElementKindSectionHeader to show headers
+    UICollectionLayoutListHeaderModeFirstItemInSection, /// Styles the first item in a section as a header. This is especially useful when using hierarchical data sources to be able to expand and collapse the header.
+} API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+typedef NS_ENUM(NSInteger, UICollectionLayoutListFooterMode) {
+    UICollectionLayoutListFooterModeNone, /// No footers are shown
+    UICollectionLayoutListFooterModeSupplementary, /// Uses supplementary views of kind UICollectionElementKindSectionFooter to show footers
+} API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+
+/// A list configuration can be used to layout a section inside a UICollectionViewCompositionalLayout as a list.
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UICollectionLayoutListConfiguration : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithAppearance:(UICollectionLayoutListAppearance)appearance NS_DESIGNATED_INITIALIZER;
+
+
+// appearance:
+
+/// The overall appearance of the section.
+@property (nonatomic, readonly) UICollectionLayoutListAppearance appearance;
+
+/// Whether this section shows separators or not.
+@property (nonatomic) BOOL showsSeparators API_UNAVAILABLE(tvos);
+
+/// The background color of the section.
+/// Defaults to nil, indicating the system background color for the specified appearance is used.
+@property (nonatomic, nullable) UIColor *backgroundColor;
+
+
+// headers & footers:
+
+/// Definies whether the section has a header. Defaults to UICollectionLayoutListHeaderModeNone.
+@property (nonatomic) UICollectionLayoutListHeaderMode headerMode;
+/// Definies whether the section has a footer. Defaults to UICollectionLayoutListFooterModeNone.
+@property (nonatomic) UICollectionLayoutListFooterMode footerMode;
+
+@end
+
+
+@interface NSCollectionLayoutSection (UICollectionLayoutListSection)
+
+/// Creates a list section using the specified configuration. You should pass the layoutEnvironment from inside the UICollectionViewCompositionalLayoutSectionProvider.
++ (instancetype)sectionWithListConfiguration:(UICollectionLayoutListConfiguration *)configuration layoutEnvironment:(id<NSCollectionLayoutEnvironment>)layoutEnvironment API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+@end
+
+
+@interface UICollectionViewCompositionalLayout (UICollectionLayoutListSection)
+
+/// Creates a compositional layout containing only list sections of the specified configuration.
++ (instancetype)layoutWithListConfiguration:(UICollectionLayoutListConfiguration *)configuration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICollectionLayoutList.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2020-03-07 02:32:26.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2020-06-12 22:52:51.000000000 -0400
@@ -13,6 +13,7 @@
 #import <UIKit/UIDataSourceTranslating.h>
 #import <UIKit/UIDropInteraction.h>
 #import <UIKit/UISpringLoadedInteractionSupporting.h>
+#import <UIKit/UIContextMenuInteraction.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -41,8 +42,7 @@
 @class UICollectionView, UICollectionReusableView, UICollectionViewCell, UICollectionViewLayout, UICollectionViewTransitionLayout, UICollectionViewLayoutAttributes, UITouch, UINib;
 @class UIDragItem, UIDragPreviewParameters, UIDragPreviewTarget;
 @class UICollectionViewDropProposal, UICollectionViewPlaceholder, UICollectionViewDropPlaceholder;
-@class UIContextMenuConfiguration, UITargetedPreview;
-@protocol UIContextMenuInteractionCommitAnimating;
+@class UICollectionViewCellRegistration, UICollectionViewSupplementaryRegistration;
 @protocol UIDataSourceTranslating, UISpringLoadedInteractionContext;
 @protocol UIDragSession, UIDropSession;
 @protocol UICollectionViewDragDelegate, UICollectionViewDropDelegate, UICollectionViewDropCoordinator, UICollectionViewDropItem, UICollectionViewDropPlaceholderContext;
@@ -142,6 +142,16 @@
 
 - (CGPoint)collectionView:(UICollectionView *)collectionView targetContentOffsetForProposedContentOffset:(CGPoint)proposedContentOffset API_AVAILABLE(ios(9.0)); // customize the content offset to be applied during transition or update animations
 
+// Editing
+/* Asks the delegate to verify that the given item is editable.
+ *
+ * @param collectionView The collection view object requesting this information.
+ * @param indexPath An index path locating an item in `collectionView`.
+ *
+ * @return `YES` if the item is editable; otherwise, `NO`. Defaults to `YES`.
+ */
+- (BOOL)collectionView:(UICollectionView *)collectionView canEditItemAtIndexPath:(NSIndexPath *)indexPath API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
 // Spring Loading
 
 /* Allows opting-out of spring loading for an particular item.
@@ -224,6 +234,24 @@
  */
 - (void)collectionView:(UICollectionView *)collectionView willPerformPreviewActionForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
 
+/*!
+ * @abstract Called when the collection view is about to display a menu.
+ *
+ * @param collectionView  This UICollectionView.
+ * @param configuration   The configuration of the menu about to be displayed.
+ * @param animator        Appearance animator. Add animations to run them alongside the appearance transition.
+ */
+- (void)collectionView:(UICollectionView *)collectionView willDisplayContextMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(nullable id<UIContextMenuInteractionAnimating>)animator API_AVAILABLE(ios(13.2)) API_UNAVAILABLE(watchos, tvos);
+
+/*!
+ * @abstract Called when the collection view's context menu interaction is about to end.
+ *
+ * @param collectionView  This UICollectionView.
+ * @param configuration   Ending configuration.
+ * @param animator        Disappearance animator. Add animations to run them alongside the disappearance transition.
+ */
+- (void)collectionView:(UICollectionView *)collectionView willEndContextMenuInteractionWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(nullable id<UIContextMenuInteractionAnimating>)animator API_AVAILABLE(ios(13.2)) API_UNAVAILABLE(watchos, tvos);
+
 @end
 
 UIKIT_EXTERN API_AVAILABLE(ios(6.0)) @interface UICollectionView : UIScrollView <UIDataSourceTranslating>
@@ -248,6 +276,8 @@
  */
 @property (nonatomic) BOOL dragInteractionEnabled API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
 
+@property (nonatomic, readonly, nullable) UIContextMenuInteraction *contextMenuInteraction API_UNAVAILABLE(ios) API_UNAVAILABLE(watchos, tvos);
+
 /* Reordering cadence affects how easily reordering occurs while dragging around a reorder-capable drop destination.
  * Default is UICollectionViewReorderingCadenceImmediate.
  */
@@ -267,6 +297,9 @@
 - (__kindof UICollectionViewCell *)dequeueReusableCellWithReuseIdentifier:(NSString *)identifier forIndexPath:(NSIndexPath *)indexPath;
 - (__kindof UICollectionReusableView *)dequeueReusableSupplementaryViewOfKind:(NSString *)elementKind withReuseIdentifier:(NSString *)identifier forIndexPath:(NSIndexPath *)indexPath;
 
+- (__kindof UICollectionViewCell *)dequeueConfiguredReusableCellWithRegistration:(UICollectionViewCellRegistration*)registration forIndexPath:(NSIndexPath*)indexPath item:(id)item API_AVAILABLE(ios(14.0),tvos(14.0));
+- (__kindof UICollectionReusableView *)dequeueConfiguredReusableSupplementaryViewWithRegistration:(UICollectionViewSupplementaryRegistration*)registration forIndexPath:(NSIndexPath *)indexPath API_AVAILABLE(ios(14.0),tvos(14.0));
+
 // These properties control whether items can be selected, and if so, whether multiple items can be simultaneously selected.
 @property (nonatomic) BOOL allowsSelection; // default is YES
 @property (nonatomic) BOOL allowsMultipleSelection; // default is NO
@@ -333,6 +366,9 @@
 // Support for Focus
 @property (nonatomic) BOOL remembersLastFocusedIndexPath API_AVAILABLE(ios(9.0)); // defaults to NO. If YES, when focusing on a collection view the last focused index path is focused automatically. If the collection view has never been focused, then the preferred focused index path is used.
 
+// When enabled, the collection view ensures that selection is automatically triggered when focus moves to a cell.
+@property (nonatomic) BOOL selectionFollowsFocus API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+
 // Drag & Drop
 
 /* YES if a drag session is currently active. A drag session begins after items are "lifted" from the collection view.
@@ -343,6 +379,23 @@
  */
 @property (nonatomic, readonly) BOOL hasActiveDrop API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
 
+// Editing
+
+/* Controls the editing state for the receiver.
+ */
+@property (nonatomic, getter=isEditing) BOOL editing API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/* Controls whether an item can be selected when the receiver is editing.
+ * Defaults to NO.
+ */
+@property (nonatomic) BOOL allowsSelectionDuringEditing API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+
+/* Controls whether multiple item selection can occur when the receiver is editing.
+ * Defaults to NO.
+ */
+@property (nonatomic) BOOL allowsMultipleSelectionDuringEditing API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
 @end
 
 // _______________________________________________________________________________________________________________
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h	2020-05-02 22:40:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCell.h	2020-06-18 10:48:49.000000000 -0400
@@ -16,6 +16,9 @@
 @class UICollectionView;
 @class UICollectionViewLayoutAttributes;
 @class UILongPressGestureRecognizer;
+@class UICellConfigurationState;
+@class UIBackgroundConfiguration;
+@protocol UIContentConfiguration;
 
 typedef NS_ENUM(NSInteger, UICollectionViewCellDragState) {
     UICollectionViewCellDragStateNone,
@@ -55,6 +58,28 @@
 
 UIKIT_EXTERN API_AVAILABLE(ios(6.0)) @interface UICollectionViewCell : UICollectionReusableView
 
+/// Returns the current configuration state for the cell.
+/// To add your own custom state(s), override the getter and call super to obtain an instance with the
+/// system properties set, then set your own custom states as desired.
+@property (nonatomic, readonly) UICellConfigurationState *configurationState API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Requests the cell update its configuration for its current state. This method is called automatically
+/// when the cell's `configurationState` may have changed, as well as in other circumstances where an
+/// update may be required. Multiple requests may be coalesced into a single update at the appropriate time.
+- (void)setNeedsUpdateConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Subclasses should override this method and update the cell's configuration using the state provided.
+/// This method should not be called directly, use `setNeedsUpdateConfiguration` to request an update.
+- (void)updateConfigurationUsingState:(UICellConfigurationState *)state API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Setting a content configuration replaces the existing contentView of the cell with a new content view instance from the configuration,
+/// or directly applies the configuration to the existing content view if the configuration is compatible with the existing content view type.
+/// The default value is nil. After a configuration has been set, setting this property to nil will replace the current content view with a new content view.
+@property (nonatomic, copy, nullable) id<UIContentConfiguration> contentConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+/// When YES, the cell will automatically call -updatedConfigurationForState: on its `contentConfiguration` when the cell's
+/// configuration state changes, and apply the updated configuration back to the cell. The default value is YES.
+@property (nonatomic) BOOL automaticallyUpdatesContentConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
 @property (nonatomic, readonly) UIView *contentView; // add custom subviews to the cell's contentView
 
 // Cells become highlighted when the user touches them.
@@ -71,6 +96,13 @@
 //
 - (void)dragStateDidChange:(UICollectionViewCellDragState)dragState API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos, watchos);
 
+/// Setting a background configuration supersedes the cell's backgroundView and selectedBackgroundView. The default value is nil.
+@property (nonatomic, copy, nullable) UIBackgroundConfiguration *backgroundConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+/// When YES, the cell will automatically call -updatedConfigurationForState: on its `backgroundConfiguration` when the cell's
+/// configuration state changes, and apply the updated configuration back to the cell. The default value is YES.
+@property (nonatomic) BOOL automaticallyUpdatesBackgroundConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+// These properties are always nil when a non-nil `backgroundConfiguration` is set.
 // The background view is a subview behind all other views.
 // If selectedBackgroundView is different than backgroundView, it will be placed above the background view and animated in on selection.
 @property (nonatomic, strong, nullable) UIView *backgroundView;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCompositionalLayout.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCompositionalLayout.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCompositionalLayout.h	2020-03-06 13:49:56.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCompositionalLayout.h	2020-06-12 22:52:49.000000000 -0400
@@ -28,12 +28,21 @@
 @protocol NSCollectionLayoutContainer;
 @protocol NSCollectionLayoutVisibleItem;
 
+typedef NS_ENUM(NSInteger, UIContentInsetsReference) {
+    UIContentInsetsReferenceAutomatic,               // use system defined default
+    UIContentInsetsReferenceNone,                    // no additional insets
+    UIContentInsetsReferenceSafeArea,                // honor safe area
+    UIContentInsetsReferenceLayoutMargins,           // honor layout margins
+    UIContentInsetsReferenceReadableContent,         // honor readable content
+} API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
 
 UIKIT_EXTERN API_AVAILABLE(ios(13.0), tvos(13.0), watchos(6.0))
 @interface UICollectionViewCompositionalLayoutConfiguration : NSObject<NSCopying>
-@property(nonatomic) UICollectionViewScrollDirection scrollDirection;           // default is UICollectionViewScrollDirectionVertical
-@property(nonatomic) CGFloat interSectionSpacing;                               // default is 0
+@property(nonatomic) UICollectionViewScrollDirection scrollDirection;                                                       // default is UICollectionViewScrollDirectionVertical
+@property(nonatomic) CGFloat interSectionSpacing;                                                                           // default is 0
 @property(nonatomic,copy) NSArray<NSCollectionLayoutBoundarySupplementaryItem*> *boundarySupplementaryItems;
+@property(nonatomic) UIContentInsetsReference contentInsetsReference API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));    // default is UIContentInsetsReferenceSafeArea
 @end
 
 typedef NSCollectionLayoutSection * _Nullable (^UICollectionViewCompositionalLayoutSectionProvider)(NSInteger section, id<NSCollectionLayoutEnvironment>);
@@ -87,6 +96,9 @@
 @property(nonatomic) NSDirectionalEdgeInsets contentInsets;
 @property(nonatomic) CGFloat interGroupSpacing;
 
+// default is UIContentInsetsReferenceAutomatic i.e. following the layout configuration's contentInsetsReference
+@property(nonatomic) UIContentInsetsReference contentInsetsReference API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
 // default is .none
 @property(nonatomic) UICollectionLayoutSectionOrthogonalScrollingBehavior orthogonalScrollingBehavior;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewFlowLayout.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewFlowLayout.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewFlowLayout.h	2020-05-02 22:40:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewFlowLayout.h	2020-06-18 10:47:23.000000000 -0400
@@ -13,8 +13,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-UIKIT_EXTERN NSString *const UICollectionElementKindSectionHeader API_AVAILABLE(ios(6.0));
-UIKIT_EXTERN NSString *const UICollectionElementKindSectionFooter API_AVAILABLE(ios(6.0));
 UIKIT_EXTERN const CGSize UICollectionViewFlowLayoutAutomaticSize API_AVAILABLE(ios(10.0));
 
 typedef NS_ENUM(NSInteger, UICollectionViewFlowLayoutSectionInsetReference) {
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewItemRegistration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewItemRegistration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewItemRegistration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewItemRegistration.h	2020-06-18 10:43:31.000000000 -0400
@@ -0,0 +1,51 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICollectionViewItemRegistration.h>)
+//
+//  UICollectionViewItemRegistration.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+#import <UIKit/UIKitDefines.h>
+
+@class UINib, UICollectionViewCell, UICollectionReusableView;
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef void(^UICollectionViewCellRegistrationConfigurationHandler)(__kindof UICollectionViewCell * _Nonnull cell, NSIndexPath * _Nonnull indexPath, id _Nonnull item);
+
+// Cell Registration
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0),tvos(14.0))
+@interface UICollectionViewCellRegistration : NSObject
+
++ (instancetype)registrationWithCellClass:(Class)cellClass configurationHandler:(UICollectionViewCellRegistrationConfigurationHandler)configurationHandler;
++ (instancetype)registrationWithCellNib:(UINib*)cellNib configurationHandler:(UICollectionViewCellRegistrationConfigurationHandler)configurationHandler;
+
+@property(nonatomic,readonly,nullable) Class cellClass;
+@property(nonatomic,readonly,nullable) UINib *cellNib;
+@property(nonatomic,readonly) UICollectionViewCellRegistrationConfigurationHandler configurationHandler;
+
+@end
+
+// Supplementary Registration
+
+typedef void(^UICollectionViewSupplementaryRegistrationConfigurationHandler)(__kindof UICollectionReusableView * _Nonnull supplementaryView, NSString * _Nonnull elementKind, NSIndexPath * _Nonnull indexPath);
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0),tvos(14.0))
+@interface UICollectionViewSupplementaryRegistration : NSObject
+
++ (instancetype)registrationWithSupplementaryClass:(Class)supplementaryClass elementKind:(NSString*)elementKind  configurationHandler:(UICollectionViewSupplementaryRegistrationConfigurationHandler)configurationHandler;
++ (instancetype)registrationWithSupplementaryNib:(UINib*)supplementaryNib elementKind:(NSString*)elementKind configurationHandler:(UICollectionViewSupplementaryRegistrationConfigurationHandler)configurationHandler;
+
+@property(nonatomic,readonly,nullable) Class supplementaryClass;
+@property(nonatomic,readonly,nullable) UINib *supplementaryNib;
+@property(nonatomic,readonly) NSString *elementKind;
+@property(nonatomic,readonly) UICollectionViewSupplementaryRegistrationConfigurationHandler configurationHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICollectionViewItemRegistration.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h	2020-03-06 13:50:05.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h	2020-06-18 10:42:16.000000000 -0400
@@ -18,6 +18,9 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+UIKIT_EXTERN NSString *const UICollectionElementKindSectionHeader API_AVAILABLE(ios(6.0));
+UIKIT_EXTERN NSString *const UICollectionElementKindSectionFooter API_AVAILABLE(ios(6.0));
+
 typedef NS_ENUM(NSInteger, UICollectionViewScrollDirection) {
     UICollectionViewScrollDirectionVertical,
     UICollectionViewScrollDirectionHorizontal
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewListCell.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewListCell.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewListCell.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewListCell.h	2020-06-18 10:43:31.000000000 -0400
@@ -0,0 +1,70 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICollectionViewListCell.h>)
+//
+//  UICollectionViewListCell.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UICollectionViewCell.h>
+
+@class UIListContentConfiguration, UICellAccessory, UILayoutGuide, UISwipeActionsConfiguration;
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(14_0), tvos(14.0), watchos(7.0))
+@interface UICollectionViewListCell : UICollectionViewCell
+
+/// Returns a default list content configuration for the cell's style.
+- (UIListContentConfiguration *)defaultContentConfiguration;
+
+
+// indentation:
+
+/// Defines the level of indentation for this cell. This is set automatically when using a hierarchical data source.
+@property (nonatomic) NSInteger indentationLevel;
+
+/// The width of an indentation level. The overall indentation will be indentationWidth * indentationLevel.
+@property (nonatomic) CGFloat indentationWidth;
+
+/// Defines whether accessories on the leading side are indented as well. If NO, only the content view will be indented.
+/// Defaults to YES.
+@property (nonatomic) BOOL indentsAccessories;
+
+
+// accessories:
+
+/// All the accessories that should be decorating the cell. The order and whether an accessory is
+/// rendered on the leading or trailing side of the cell is defined by the system.
+@property (nonatomic, copy) NSArray<UICellAccessory *> *accessories;
+
+
+// separators:
+
+/// When used in a section that supports separators, this guide can be used to adjust the preferred
+/// insets of the separators. To align the separators to your content, add constraints to the leading
+/// or trailing anchors of this layout guide. When a system-provided content configuration is applied
+/// to the cell, the separator will be automatically aligned to the primary text in the content view.
+/// @see UICollectionLayoutListConfiguration
+@property (nonatomic, readonly) UILayoutGuide *separatorLayoutGuide API_UNAVAILABLE(tvos);
+
+
+// swipe actions:
+
+/// When used in a section that supports swipe actions, configures swipe actions displayed on the leading edge of the cell.
+/// You can override the getter for this property if you wish to return the configuration lazily when a swipe begins.
+@property (nonatomic, strong, nullable) UISwipeActionsConfiguration *leadingSwipeActionsConfiguration API_UNAVAILABLE(tvos);
+
+/// When used in a section that supports swipe actions, configures swipe actions displayed on the trailing edge of the cell.
+/// You can override the getter for this property if you wish to return the configuration lazily when a swipe begins.
+@property (nonatomic, strong, nullable) UISwipeActionsConfiguration *trailingSwipeActionsConfiguration API_UNAVAILABLE(tvos);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICollectionViewListCell.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorPickerViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorPickerViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorPickerViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorPickerViewController.h	2020-06-18 10:43:31.000000000 -0400
@@ -0,0 +1,54 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIColorPickerViewController.h>)
+//
+//  UIColorPickerViewController.h
+//  UIKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitCore.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIColorPickerViewController;
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UIColorPickerViewControllerDelegate <NSObject>
+
+@optional
+
+/// Called when the `selectedColor` changes.
+- (void)colorPickerViewControllerDidSelectColor:(UIColorPickerViewController *)viewController;
+
+/// In presentations (except popovers) the color picker shows a close button. If the close button is tapped,
+/// the view controller is dismissed and `colorPickerViewControllerDidFinish:` is called. Can be used to
+/// animate alongside the dismissal.
+- (void)colorPickerViewControllerDidFinish:(UIColorPickerViewController *)viewController;
+
+@end
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos)
+@interface UIColorPickerViewController : UIViewController
+
+@property (nullable, weak, nonatomic) id<UIColorPickerViewControllerDelegate> delegate;
+
+/// Sets the selected color on the color picker and is updated when the user changes the selection.
+/// Does support KVO.
+@property (strong, nonatomic) UIColor *selectedColor;
+
+/// Controls whether the color picker shows an alpha slider or not.
+///
+/// If set to `NO` users are only able to pick fully opaque colors.
+@property (nonatomic) BOOL supportsAlpha;
+
+- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+@end
+NS_ASSUME_NONNULL_END
+
+
+#else
+#import <UIKitCore/UIColorPickerViewController.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorWell.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorWell.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorWell.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorWell.h	2020-06-18 10:43:31.000000000 -0400
@@ -0,0 +1,36 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIColorWell.h>)
+//
+//  UIColorWell.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKitCore.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos)
+@interface UIColorWell : UIControl
+
+/// Title for the color picker.
+///
+/// Should explain what kind of color to pick. Example values are "Stroke Color" or "Fill Color".
+@property (nullable, nonatomic, copy) NSString *title;
+
+/// Controls whether alpha is supported or not.
+///
+/// If set to `NO` users are only able to pick fully opaque colors.
+@property (nonatomic) BOOL supportsAlpha;
+
+/// Sets the selected color on the color picker and is updated when the user changes the selection.
+/// Does support KVO and does send `UIControlEventValueChanged`.
+@property (nullable, nonatomic, strong) UIColor *selectedColor;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIColorWell.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationColorTransformer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationColorTransformer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationColorTransformer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationColorTransformer.h	2020-06-18 10:43:26.000000000 -0400
@@ -0,0 +1,27 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIConfigurationColorTransformer.h>)
+//
+//  UIConfigurationColorTransformer.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIColor;
+
+/// A color transformer returns a modified output color based on an input color.
+typedef UIColor *_Nonnull (^UIConfigurationColorTransformer)(UIColor *color) API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+
+/// A color transformer that returns a grayscale version of the color.
+UIKIT_EXTERN const UIConfigurationColorTransformer UIConfigurationColorTransformerGrayscale API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIConfigurationColorTransformer.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationState.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationState.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationState.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationState.h	2020-06-18 10:43:28.000000000 -0400
@@ -0,0 +1,40 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIConfigurationState.h>)
+//
+//  UIConfigurationState.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UITraitCollection;
+
+typedef NSString * UIConfigurationStateCustomKey NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@protocol UIConfigurationState <NSObject, NSCopying, NSSecureCoding>
+
+/// Returns a new instance with the specified trait collection.
+- (instancetype)initWithTraitCollection:(UITraitCollection *)traitCollection;
+
+@property (nonatomic, strong) UITraitCollection *traitCollection;
+
+/// Returns the custom state for the specified key.
+- (nullable id)customStateForKey:(UIConfigurationStateCustomKey)key;
+/// Sets the custom state for the specified key.
+- (void)setCustomState:(nullable id)customState forKey:(UIConfigurationStateCustomKey)key;
+
+- (nullable id)objectForKeyedSubscript:(UIConfigurationStateCustomKey)key;
+- (void)setObject:(nullable id)obj forKeyedSubscript:(UIConfigurationStateCustomKey)key;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIConfigurationState.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContentConfiguration.h	2020-06-18 10:43:27.000000000 -0400
@@ -0,0 +1,43 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIContentConfiguration.h>)
+//
+//  UIContentConfiguration.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol UIConfigurationState;
+@class UIView;
+@class UITraitCollection;
+@protocol UIContentView;
+
+API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@protocol UIContentConfiguration <NSObject, NSCopying>
+
+/// Initializes and returns a new instance of the content view using this configuration.
+- (__kindof UIView<UIContentView> *)makeContentView;
+
+/// Returns a copy of the configuration updated for the specified state, by applying the configuration's default values for that state to any properties that have not been customized.
+- (instancetype)updatedConfigurationForState:(id<UIConfigurationState>)state;
+
+@end
+
+
+API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@protocol UIContentView <NSObject>
+
+/// Returns the current configuration of the view. Setting this property applies the new configuration to the view.
+@property (nonatomic, copy) id<UIContentConfiguration> configuration;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIContentConfiguration.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h	2020-03-06 13:48:21.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h	2020-06-18 10:48:44.000000000 -0400
@@ -22,13 +22,21 @@
     UIContextMenuInteractionCommitStylePop,
 } API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
 
-
+typedef NS_ENUM(NSInteger, UIContextMenuInteractionAppearance) {
+    UIContextMenuInteractionAppearanceUnknown = 0,
+    UIContextMenuInteractionAppearanceRich,            // Modal "rich" menu with optional preview.
+    UIContextMenuInteractionAppearanceCompact,         // Non-modal, compact menu with no preview.
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 UIKIT_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) @interface UIContextMenuInteraction : NSObject <UIInteraction>
 
 /// The interaction's delegate.
 @property (nonatomic, weak, readonly) id<UIContextMenuInteractionDelegate> delegate;
 
+/// Appearance of the menu this interaction has presented or is about to present. Since it may be
+/// dependent on the user's input method, the appearance is only known while the interaction is active.
+@property (nonatomic, readonly) UIContextMenuInteractionAppearance menuAppearance API_AVAILABLE(ios(14.0));
+
 - (instancetype)initWithDelegate:(id<UIContextMenuInteractionDelegate>)delegate NS_DESIGNATED_INITIALIZER;
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -41,6 +49,19 @@
  */
 - (CGPoint)locationInView:(nullable UIView *)view;
 
+/*!
+ * @abstract Call to update the currently visible menu. This method does nothing if called before a menu is presented.
+ *
+ * @param block  Called with the a mutable copy of the currently visible menu. Modify and return this menu (or an entirely
+ *               new one) to change the currently visible menu items.
+ */
+- (void)updateVisibleMenuWithBlock:(UIMenu *(NS_NOESCAPE ^)(UIMenu *visibleMenu))block API_AVAILABLE(ios(14.0));
+
+/*!
+ * @abstract Dismisses the currently presented menu (if there is one).
+ */
+- (void)dismissMenu;
+
 @end
 
 
@@ -93,6 +114,9 @@
  *
  * @param interaction    The UIContextMenuInteraction requesting a dismissal preview.
  * @param configuration  The configuration of the menu displayed by this interaction.
+ *
+ * @return Return a UITargetedPreview describing the desired dismissal target. Return nil to cause the menu to
+ *         animate away without morphing into a specific view.
  */
 - (nullable UITargetedPreview *)contextMenuInteraction:(UIContextMenuInteraction *)interaction previewForDismissingMenuWithConfiguration:(UIContextMenuConfiguration *)configuration;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h	2020-03-06 13:48:30.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIControl.h	2020-06-18 10:48:49.000000000 -0400
@@ -9,6 +9,7 @@
 #import <Foundation/Foundation.h>
 #import <UIKit/UIView.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UIContextMenuInteraction.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -24,7 +25,8 @@
     UIControlEventTouchCancel                                       = 1 <<  8,
 
     UIControlEventValueChanged                                      = 1 << 12,     // sliders, etc.
-    UIControlEventPrimaryActionTriggered API_AVAILABLE(ios(9.0)) = 1 << 13,     // semantic action: for buttons, etc.
+    UIControlEventPrimaryActionTriggered API_AVAILABLE(ios(9.0))    = 1 << 13,     // semantic action: for buttons, etc.
+    UIControlEventMenuActionTriggered API_AVAILABLE(ios(14.0))      = 1 << 14,     // triggered when the menu gesture fires but before the menu presents
 
     UIControlEventEditingDidBegin                                   = 1 << 16,     // UITextField
     UIControlEventEditingChanged                                    = 1 << 17,
@@ -71,6 +73,11 @@
 
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) @interface UIControl : UIView
 
+- (instancetype)initWithFrame:(CGRect)frame NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
+/// Initializes the control and adds primaryAction for the UIControlEventPrimaryActionTriggered control event. Subclasses of UIControl may alter or add behaviors around the usage of primaryAction, see subclass documentation of this initializer for additional information.
+- (instancetype)initWithFrame:(CGRect)frame primaryAction:(nullable UIAction *)primaryAction API_AVAILABLE(ios(14.0));
 
 @property(nonatomic,getter=isEnabled) BOOL enabled;                                  // default is YES. if NO, ignores touch events and subclasses may draw differently
 @property(nonatomic,getter=isSelected) BOOL selected;                                // default is NO may be used by some subclasses or by application
@@ -96,18 +103,66 @@
 // remove the target/action for a set of events. pass in NULL for the action to remove all actions for that target
 - (void)removeTarget:(nullable id)target action:(nullable SEL)action forControlEvents:(UIControlEvents)controlEvents;
 
+/// Adds the UIAction to a given event. UIActions are uniqued based on their identifier, and subsequent actions with the same identifier replace previously added actions. You may add multiple UIActions for corresponding controlEvents, and you may add the same action to multiple controlEvents.
+- (void)addAction:(UIAction *)action forControlEvents:(UIControlEvents)controlEvents API_AVAILABLE(ios(14.0));
+/// Removes the action from the set of passed control events.
+- (void)removeAction:(UIAction *)action forControlEvents:(UIControlEvents)controlEvents API_AVAILABLE(ios(14.0));
+/// Removes the action with the provided identifier from the set of passed control events.
+- (void)removeActionForIdentifier:(UIActionIdentifier)actionIdentifier forControlEvents:(UIControlEvents)controlEvents API_AVAILABLE(ios(14.0));
+
 // get info about target & actions. this makes it possible to enumerate all target/actions by checking for each event kind
 @property(nonatomic,readonly) NSSet *allTargets;                                           // set may include NSNull to indicate at least one nil target
 @property(nonatomic,readonly) UIControlEvents allControlEvents;                            // list of all events that have at least one action
 
 - (nullable NSArray<NSString *> *)actionsForTarget:(nullable id)target forControlEvent:(UIControlEvents)controlEvent;    // single event. returns NSArray of NSString selector names. returns nil if none
 
-// send the action. the first method is called for the event and is a point at which you can observe or override behavior. it is called repeately by the second.
+/// Iterate over the event handlers installed on this control at the time this method is called. For each call, either actionHandler or action will be non-nil. controlEvents is always non-zero. Setting *stop to YES will terminate the enumeration early. It is legal to manipulate the control's event handlers within the block.
+- (void)enumerateEventHandlers:(void (NS_NOESCAPE ^)(UIAction * _Nullable actionHandler, id _Nullable target, SEL _Nullable action, UIControlEvents controlEvents, BOOL *stop))iterator API_AVAILABLE(ios(14.0));
+
+/// Dispatch the target-action pair. This method is called repeatedly by -sendActionsForControlEvents: and is a point at which you can observe or override behavior.
 - (void)sendAction:(SEL)action to:(nullable id)target forEvent:(nullable UIEvent *)event;
-- (void)sendActionsForControlEvents:(UIControlEvents)controlEvents;                        // send all actions associated with events
+/// Like -sendAction:to:forEvent:, this method is called by -sendActionsForControlEvents:. You may override this method to observe or modify behavior. If you override this method, you should call super precisely once to dispatch the action, or not call super to suppress sending that action.
+- (void)sendAction:(UIAction *)action API_AVAILABLE(ios(14.0));
+/// send all actions associated with the given control events
+- (void)sendActionsForControlEvents:(UIControlEvents)controlEvents;
+
+/// Returns a UIContextMenuInteraction with this control set as its delegate. Before constructing the UIContextMenuInteraction, UIControl verifies 'self' is a viable delegate. See 'Implementing UIControl Menus' below for more details.
+@property (nonatomic, readonly, strong, nullable) UIContextMenuInteraction *contextMenuInteraction API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+/// Specifies if the context menu interaction is enabled. NO by default.
+@property (nonatomic, readwrite, assign, getter = isContextMenuInteractionEnabled) BOOL contextMenuInteractionEnabled API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+/// If the contextMenuInteraction is the primary action of the control, invoked on touch-down. NO by default.
+@property (nonatomic, readwrite, assign) BOOL showsMenuAsPrimaryAction API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
+#if TARGET_OS_IOS
+
+/// Implementing UIControl Menus
+/// UIControl will only create a UIContextMenuInteraction if you've created a subclass of UIControl with a minimum viable delegate implementation. UIControl extends the contract of UIContextMenuInteractionDelegate for these methods, see each method for more detail.
+@interface UIControl() <UIContextMenuInteractionDelegate>
+
+/// An override is required for UIControl to create a UIContextMenuInteraction. Direct UIControl subclasses do not need to call super.
+- (nullable UIContextMenuConfiguration *)contextMenuInteraction:(UIContextMenuInteraction *)interaction configurationForMenuAtLocation:(CGPoint)location;
+
+/// Direct UIControl subclasses do not need to call super.
+- (nullable UITargetedPreview *)contextMenuInteraction:(UIContextMenuInteraction *)interaction previewForHighlightingMenuWithConfiguration:(UIContextMenuConfiguration *)configuration;
+
+/// Direct UIControl subclasses do not need to call super.
+- (nullable UITargetedPreview *)contextMenuInteraction:(UIContextMenuInteraction *)interaction previewForDismissingMenuWithConfiguration:(UIContextMenuConfiguration *)configuration;
+
+/// UIControl subclasses should always call super.
+- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willDisplayMenuForConfiguration:(UIContextMenuConfiguration *)configuration animator:(nullable id<UIContextMenuInteractionAnimating>)animator NS_REQUIRES_SUPER;
+
+/// UIControl subclasses should always call super.
+- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willEndForConfiguration:(UIContextMenuConfiguration *)configuration animator:(nullable id<UIContextMenuInteractionAnimating>)animator NS_REQUIRES_SUPER;
+
+/// UIControl based menus do not display previews, so this method will not be called even if implemented. UIControl does not have an implementation.
+- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willPerformPreviewActionForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(id<UIContextMenuInteractionCommitAnimating>)animator NS_UNAVAILABLE;
+
+@end
+
+#endif
+
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h	2020-05-02 22:40:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDatePicker.h	2020-06-18 10:43:30.000000000 -0400
@@ -22,10 +22,12 @@
 typedef NS_ENUM(NSInteger, UIDatePickerStyle) {
     /// Automatically pick the best style available for the current platform & mode.
     UIDatePickerStyleAutomatic,
-    /// Use the wheels (UIPickerView) style.
+    /// Use the wheels (UIPickerView) style. Editing occurs inline.
     UIDatePickerStyleWheels,
     /// Use a compact style for the date picker. Editing occurs in an overlay.
     UIDatePickerStyleCompact,
+    /// Use a style for the date picker that allows editing in place.
+    UIDatePickerStyleInline API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos),
 } API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(tvos, watchos);
 
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) API_UNAVAILABLE(tvos) @interface UIDatePicker : UIControl <NSCoding>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDeferredMenuElement.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDeferredMenuElement.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDeferredMenuElement.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDeferredMenuElement.h	2020-06-18 10:43:30.000000000 -0400
@@ -0,0 +1,32 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIDeferredMenuElement.h>)
+//
+//  UIDeferredMenuElement.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIMenuElement.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0)) @interface UIDeferredMenuElement : UIMenuElement
+
+/*!
+ * @abstract Returns a placeholder menu element that is replaced with the result of the block's
+ *           completion handler. A loading UI takes the place of the element in the menu
+ *           until it is fulfilled. While the element may be stored and re-used across menus, its block is
+ *           called only once, when the element is first encountered in a menu.
+ *
+ * @param elementProvider  Called by the system to request the deferred menu items when the containing menu is presented.
+ *                         Call this block's completion handler when the menu items are available.
+ */
++ (instancetype)elementWithProvider:(void(^)(void(^completion)(NSArray<UIMenuElement *> *elements)))elementProvider;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIDeferredMenuElement.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h	2020-03-07 02:32:26.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDevice.h	2020-06-18 10:48:47.000000000 -0400
@@ -34,6 +34,7 @@
     UIUserInterfaceIdiomPad API_AVAILABLE(ios(3.2)), // iPad style UI
     UIUserInterfaceIdiomTV API_AVAILABLE(ios(9.0)), // Apple TV style UI
     UIUserInterfaceIdiomCarPlay API_AVAILABLE(ios(9.0)), // CarPlay style UI
+    UIUserInterfaceIdiomMac API_AVAILABLE(ios(14.0)) = 5, // Optimized for Mac UI
 };
 
 static inline BOOL UIDeviceOrientationIsPortrait(UIDeviceOrientation orientation)  API_UNAVAILABLE(tvos) {
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h	2020-03-07 02:32:27.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h	2020-06-18 10:43:31.000000000 -0400
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <UIKit/UICollectionView.h>
 #import <UIKit/UITableView.h>
+#import <UIKit/NSDiffableDataSourceSectionSnapshot.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -79,6 +80,40 @@
 typedef UICollectionViewCell * _Nullable (^UICollectionViewDiffableDataSourceCellProvider)(UICollectionView * _Nonnull,NSIndexPath * _Nonnull, id _Nonnull);
 typedef UICollectionReusableView * _Nullable (^UICollectionViewDiffableDataSourceSupplementaryViewProvider)(UICollectionView* _Nonnull, NSString * _Nonnull, NSIndexPath * _Nonnull);
 
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0),tvos(14.0))
+@interface NSDiffableDataSourceSectionTransaction<SectionIdentifierType, ItemIdentifierType> : NSObject
+@property(nonatomic,readonly) SectionIdentifierType sectionIdentifier;
+@property(nonatomic,readonly) NSDiffableDataSourceSectionSnapshot<ItemIdentifierType> *initialSnapshot;
+@property(nonatomic,readonly) NSDiffableDataSourceSectionSnapshot<ItemIdentifierType> *finalSnapshot;
+@property(nonatomic,readonly) NSOrderedCollectionDifference<ItemIdentifierType> *difference;
+@end
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0),tvos(14.0))
+@interface NSDiffableDataSourceTransaction<SectionIdentifierType, ItemIdentifierType> : NSObject
+@property(nonatomic,readonly) NSDiffableDataSourceSnapshot<SectionIdentifierType, ItemIdentifierType> *initialSnapshot;
+@property(nonatomic,readonly) NSDiffableDataSourceSnapshot<SectionIdentifierType, ItemIdentifierType> *finalSnapshot;
+@property(nonatomic,readonly) NSOrderedCollectionDifference<ItemIdentifierType> *difference;
+@property(nonatomic,readonly) NSArray<NSDiffableDataSourceSectionTransaction<SectionIdentifierType, ItemIdentifierType>*> *sectionTransactions;
+@end
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0),tvos(14.0))
+@interface UICollectionViewDiffableDataSourceReorderingHandlers<SectionType,ItemType> : NSObject<NSCopying>
+@property(nonatomic,copy,nullable) BOOL(^canReorderItemHandler)(ItemType);
+@property(nonatomic,copy,nullable) void(^willReorderHandler)(NSDiffableDataSourceTransaction<SectionType, ItemType> *);
+@property(nonatomic,copy,nullable) void(^didReorderHandler)(NSDiffableDataSourceTransaction<SectionType, ItemType> *);
+@end
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0),tvos(14.0))
+@interface UICollectionViewDiffableDataSourceSectionSnapshotHandlers<ItemType> : NSObject<NSCopying>
+@property(nonatomic,copy,nullable) BOOL(^shouldExpandItemHandler)(ItemType);
+@property(nonatomic,copy,nullable) void(^willExpandItemHandler)(ItemType);
+@property(nonatomic,copy,nullable) BOOL(^shouldCollapseItemHandler)(ItemType);
+@property(nonatomic,copy,nullable) void(^willCollapseItemHandler)(ItemType);
+@property(nonatomic,copy,nullable) NSDiffableDataSourceSectionSnapshot<ItemType>*(^snapshotForExpandingParentItemHandler)(ItemType, NSDiffableDataSourceSectionSnapshot<ItemType>*);
+@end
+
+
 UIKIT_EXTERN API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0))
 @interface UICollectionViewDiffableDataSource<SectionIdentifierType,ItemIdentifierType> : NSObject<UICollectionViewDataSource>
 
@@ -113,6 +148,18 @@
 - (nullable ItemIdentifierType)itemIdentifierForIndexPath:(NSIndexPath*)indexPath;
 - (nullable NSIndexPath*)indexPathForItemIdentifier:(ItemIdentifierType)identifier;
 
+// Reordering Support
+
+@property(nonatomic,copy) UICollectionViewDiffableDataSourceReorderingHandlers<SectionIdentifierType, ItemIdentifierType> *reorderingHandlers API_AVAILABLE(ios(14.0),tvos(14.0));
+
+// Section Snapshot Support
+
+- (void)applySnapshot:(NSDiffableDataSourceSectionSnapshot<ItemIdentifierType>*)snapshot toSection:(SectionIdentifierType)sectionIdentifier animatingDifferences:(BOOL)animatingDifferences API_AVAILABLE(ios(14.0),tvos(14.0));
+- (void)applySnapshot:(NSDiffableDataSourceSectionSnapshot<ItemIdentifierType>*)snapshot toSection:(SectionIdentifierType)sectionIdentifier animatingDifferences:(BOOL)animatingDifferences completion:(void (^ _Nullable)(void))completion API_AVAILABLE(ios(14.0),tvos(14.0));
+- (NSDiffableDataSourceSectionSnapshot<ItemIdentifierType>*)snapshotForSection:(SectionIdentifierType)section API_AVAILABLE(ios(14.0),tvos(14.0));
+
+@property(nonatomic,copy) UICollectionViewDiffableDataSourceSectionSnapshotHandlers<ItemIdentifierType> *sectionSnapshotHandlers API_AVAILABLE(ios(14.0),tvos(14.0));
+
 @end
 
 typedef UITableViewCell * _Nullable (^UITableViewDiffableDataSourceCellProvider)(UITableView * _Nonnull, NSIndexPath * _Nonnull, id _Nonnull);
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserViewController.h	2020-02-29 05:49:15.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserViewController.h	2020-06-18 10:43:26.000000000 -0400
@@ -13,7 +13,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @protocol UIDocumentBrowserViewControllerDelegate;
-@class UIImage, UIColor, UIActivity, UIActivityViewController, UIDocumentBrowserAction, UIDocumentBrowserTransitionController;
+@class UIImage, UIColor, UIActivity, UTType, UIActivityViewController, UIDocumentBrowserAction, UIDocumentBrowserTransitionController;
 
 extern NSErrorDomain const UIDocumentBrowserErrorDomain API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos,tvos);
 typedef NS_ERROR_ENUM(UIDocumentBrowserErrorDomain, UIDocumentBrowserErrorCode) {
@@ -41,7 +41,10 @@
 @interface UIDocumentBrowserViewController : UIViewController <NSCoding>
 
 /// @param allowedContentTypes  The document types that the user should be able to open. If nil, the types specified via the CFBundleDocumentTypes key in the application plist will be used instead.
-- (instancetype)initForOpeningFilesWithContentTypes:(nullable NSArray <NSString *> *)allowedContentTypes NS_DESIGNATED_INITIALIZER;
+- (instancetype)initForOpeningFilesWithContentTypes:(nullable NSArray <NSString *> *)allowedContentTypes NS_DESIGNATED_INITIALIZER API_DEPRECATED_WITH_REPLACEMENT("use initForOpeningContentTypes: instead", ios(11.0,14.0));
+
+/// @param contentTypes  The content types that the user should be able to open. If nil, the types specified via the CFBundleDocumentTypes key in the application plist will be used instead.
+- (instancetype)initForOpeningContentTypes:(nullable NSArray <UTType *> *)contentTypes NS_DESIGNATED_INITIALIZER NS_SWIFT_NAME(init(forOpening:)) API_AVAILABLE(ios(14.0));
 
 /// Please use the designated initializers above instead.
 - (instancetype)initWithNibName:(nullable NSString *)nibName bundle:(nullable NSBundle *)bundle NS_UNAVAILABLE;
@@ -57,13 +60,19 @@
 /// Defaults to NO
 @property (assign, nonatomic) BOOL allowsPickingMultipleItems;
 
-@property (readonly, copy, nonatomic) NSArray<NSString *> *allowedContentTypes;
+@property (readonly, copy, nonatomic) NSArray<NSString *> *allowedContentTypes API_DEPRECATED("allowedContentTypes is no longer supported", ios(11.0, 14.0));
 
 /// Array of content types supported for Recents documents.
 /// Default is same as allowedContentTypes.
 /// Can be defined via the 'UIDocumentBrowserRecentDocumentContentTypes' key in the app Info.plist.
 /// Note that the recentDocumentsContentTypes must be a subset conforming to the types declared in allowedContentTypes.
-@property (readonly, copy, nonatomic) NSArray<NSString *> *recentDocumentsContentTypes API_AVAILABLE(ios(13.0));
+@property (readonly, copy, nonatomic) NSArray<NSString *> *recentDocumentsContentTypes API_DEPRECATED_WITH_REPLACEMENT("use contentTypesForRecentDocuments instead", ios(11.0,14.0));
+
+/// Array of content types supported for Recents documents.
+/// Default is same as content types passed in the designated initializer or as CFBundleDocumentTypes  in the app Info.plist.
+/// Can be defined via the 'UIDocumentBrowserRecentDocumentContentTypes' key in the app Info.plist.
+/// Note that the contentTypesForRecentDocuments must be a subset conforming to the types passed in the initializer or Info.plist.
+@property (readonly, copy, nonatomic) NSArray<UTType *> *contentTypesForRecentDocuments API_AVAILABLE(ios(14.0));
 
 /// Force the display of file extensions (default: NO).
 @property (assign, nonatomic) BOOL shouldShowFileExtensions API_AVAILABLE(ios(13.0));
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerExtensionViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerExtensionViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerExtensionViewController.h	2020-05-02 22:40:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerExtensionViewController.h	2020-06-18 10:43:26.000000000 -0400
@@ -13,7 +13,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-UIKIT_EXTERN API_AVAILABLE(ios(8.0))  API_UNAVAILABLE(tvos) @interface UIDocumentPickerExtensionViewController : UIViewController
+UIKIT_EXTERN API_DEPRECATED("Use enumeration based NSFileProviderExtension instead", ios(8.0, 14.0))  API_UNAVAILABLE(tvos) @interface UIDocumentPickerExtensionViewController : UIViewController
 
 // The preconditions for the URL passed to dismissGrantingAccessToURL: vary depending on the document picker mode.
 // In Import mode, any URL that the extension has access to is valid.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2020-05-02 22:40:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2020-06-18 10:47:21.000000000 -0400
@@ -12,7 +12,7 @@
 	
 NS_ASSUME_NONNULL_BEGIN
 
-@class UIDocumentPickerViewController, UIDocumentMenuViewController;
+@class UIDocumentPickerViewController, UIDocumentMenuViewController, UTType;
 
 API_UNAVAILABLE(tvos) @protocol UIDocumentPickerDelegate <NSObject>
 
@@ -31,22 +31,37 @@
     UIDocumentPickerModeOpen,
     UIDocumentPickerModeExportToService,
     UIDocumentPickerModeMoveToService
-} API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos);
+} API_DEPRECATED("Use appropriate initializers instead",ios(8.0,14.0)) API_UNAVAILABLE(tvos);
 
 UIKIT_EXTERN API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(tvos) @interface UIDocumentPickerViewController : UIViewController
 
 // Initializes the picker instance for selecting a document in a remote location. The valid modes are Import and Open.
-- (instancetype)initWithDocumentTypes:(NSArray <NSString *>*)allowedUTIs inMode:(UIDocumentPickerMode)mode NS_DESIGNATED_INITIALIZER;
-- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
-
-// Initializes the picker for exporting a local file to an external location. The valid modes are Export and Move. The new location will be returned using didPickDocumentAtURL:
-- (instancetype)initWithURL:(NSURL *)url inMode:(UIDocumentPickerMode)mode NS_DESIGNATED_INITIALIZER; // This method will be deprecated in a future release and should be avoided. Instead, use initWithURLs:inMode:.
-
-// Initializes the picker for exporting local files to an external location. The valid modes are Export and Move. The new locations will be returned using didPickDocumentAtURLs:
-- (instancetype)initWithURLs:(NSArray <NSURL *> *)urls inMode:(UIDocumentPickerMode)mode NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(11.0));
+- (instancetype)initWithDocumentTypes:(NSArray <NSString *>*)allowedUTIs inMode:(UIDocumentPickerMode)mode NS_DESIGNATED_INITIALIZER API_DEPRECATED_WITH_REPLACEMENT("use initForOpeningContentTypes:asCopy: or initForOpeningContentTypes: instead", ios(8.0, 14.0)) API_UNAVAILABLE(tvos);
 
+/// Initializes the picker instance for selecting a document in a remote location.
+/// @param asCopy if true, the picker will give you access to a local copy of the document, otherwise you will have access to the original document
+- (instancetype)initForOpeningContentTypes:(NSArray <UTType *>*)contentTypes asCopy:(BOOL)asCopy NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
+
+/// Initializes the picker instance for selecting a document in a remote location, giving you access to the original document.
+- (instancetype)initForOpeningContentTypes:(NSArray <UTType *>*)contentTypes API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
+              
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+             
+// Initializes the picker for exporting a local file to an external location. The valid modes are Export and Move. The new location will be returned using `didPickDocumentAtURL:`.
+- (instancetype)initWithURL:(NSURL *)url inMode:(UIDocumentPickerMode)mode NS_DESIGNATED_INITIALIZER API_DEPRECATED_WITH_REPLACEMENT("use initForExportingURLs:asCopy: or initForExportingURLs: instead", ios(8.0, 14.0)) API_UNAVAILABLE(tvos);
+
+// Initializes the picker for exporting local files to an external location. The valid modes are Export and Move. The new locations will be returned using `didPickDocumentAtURLs:`.
+- (instancetype)initWithURLs:(NSArray <NSURL *> *)urls inMode:(UIDocumentPickerMode)mode NS_DESIGNATED_INITIALIZER API_DEPRECATED_WITH_REPLACEMENT("use initForExportinitForExportingURLsingURLs:asCopy: or initForExportingURLs: instead", ios(11.0, 14.0)) API_UNAVAILABLE(tvos);
+   
+/// Initializes the picker for exporting local documents to an external location. The new locations will be returned using `didPickDocumentAtURLs:`.
+/// @param asCopy if true, a copy will be exported to the destination, otherwise the original document will be moved to the destination. For performance reasons and to avoid copies, we recommand you set `asCopy` to false.
+- (instancetype)initForExportingURLs:(NSArray <NSURL *> *)urls asCopy:(BOOL)asCopy NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
+
+/// Initializes the picker for exporting local documents to an external location. The new locations will be returned using `didPickDocumentAtURLs:`. The original document will be moved to the destination.
+- (instancetype)initForExportingURLs:(NSArray <NSURL *> *)urls NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
+                     
 @property (nullable, nonatomic, weak) id<UIDocumentPickerDelegate> delegate;
-@property (nonatomic, assign, readonly) UIDocumentPickerMode documentPickerMode;
+@property (nonatomic, assign, readonly) UIDocumentPickerMode documentPickerMode API_DEPRECATED("Use appropriate initializers instead",ios(8.0,14.0));
 @property (nonatomic, assign) BOOL allowsMultipleSelection API_AVAILABLE(ios(11.0));
 
 /// Force the display of supported file extensions (default: NO).
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFeedbackGenerator.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFeedbackGenerator.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFeedbackGenerator.h	2020-05-02 22:40:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFeedbackGenerator.h	2020-06-18 10:43:29.000000000 -0400
@@ -11,7 +11,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // UIFeedbackGenerator is an abstract class that should not be used directly
-UIKIT_CLASS_AVAILABLE_IOS_ONLY(10_0) @interface UIFeedbackGenerator : NSObject
+UIKIT_EXTERN API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(tvos, watchos) @interface UIFeedbackGenerator : NSObject
 
 /// informs self that it will likely receive events soon, so that it can ensure minimal latency for any feedback generated
 /// safe to call more than once before the generator receives an event, if events are still imminently possible
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h	2020-05-02 22:37:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h	2020-06-18 10:48:44.000000000 -0400
@@ -67,6 +67,9 @@
 
 @property (nonatomic, weak, readonly, nullable) UIView *preferredFocusedView API_DEPRECATED_WITH_REPLACEMENT("preferredFocusEnvironments", ios(9.0, 10.0));
 
+/// The identifier of the focus group that this view belongs to. If this is nil, subviews inherit their superview's focus group.
+ @property (nonatomic, readonly, nullable) NSString *focusGroupIdentifier API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+
 @end
 
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2020-03-09 19:13:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2020-06-18 10:47:21.000000000 -0400
@@ -56,8 +56,8 @@
 typedef NSString * UIFontDescriptorSystemDesign NS_TYPED_ENUM;
 UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignDefault API_AVAILABLE(ios(13.0), watchos(5.2), tvos(13.0));
 UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignRounded API_AVAILABLE(ios(13.0), watchos(5.2), tvos(13.0));
-UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignSerif API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
-UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignMonospaced API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
+UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignSerif API_AVAILABLE(ios(13.0), watchos(7.0), tvos(13.0));
+UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignMonospaced API_AVAILABLE(ios(13.0), watchos(7.0), tvos(13.0));
 
 @class NSMutableDictionary, NSDictionary, NSArray, NSSet, UITraitCollection;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h	2020-05-02 22:40:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImagePickerController.h	2020-06-18 10:42:12.000000000 -0400
@@ -16,9 +16,9 @@
 @protocol UIImagePickerControllerDelegate;
 
 typedef NS_ENUM(NSInteger, UIImagePickerControllerSourceType) {
-    UIImagePickerControllerSourceTypePhotoLibrary,
+    UIImagePickerControllerSourceTypePhotoLibrary API_DEPRECATED("Will be removed in a future release, use PHPicker.", ios(2, API_TO_BE_DEPRECATED)),
     UIImagePickerControllerSourceTypeCamera,
-    UIImagePickerControllerSourceTypeSavedPhotosAlbum
+    UIImagePickerControllerSourceTypeSavedPhotosAlbum API_DEPRECATED("Will be removed in a future release, use PHPicker.", ios(2, API_TO_BE_DEPRECATED)),
 } API_UNAVAILABLE(tvos);
 
 typedef NS_ENUM(NSInteger, UIImagePickerControllerQualityType) {
@@ -49,7 +49,7 @@
 typedef NS_ENUM(NSInteger, UIImagePickerControllerImageURLExportPreset) {
     UIImagePickerControllerImageURLExportPresetCompatible = 0,
     UIImagePickerControllerImageURLExportPresetCurrent
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
+} API_DEPRECATED("Will be removed in a future release, use PHPicker.", ios(11, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos);
 
 typedef NSString * UIImagePickerControllerInfoKey NS_TYPED_ENUM;
 
@@ -59,10 +59,10 @@
 UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerEditedImage API_UNAVAILABLE(tvos);    // a UIImage
 UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerCropRect API_UNAVAILABLE(tvos);       // an NSValue (CGRect)
 UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerMediaURL API_UNAVAILABLE(tvos);       // an NSURL
-UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerReferenceURL        API_DEPRECATED_WITH_REPLACEMENT("UIImagePickerControllerPHAsset", ios(4.1, 11.0)) API_UNAVAILABLE(tvos);  // an NSURL that references an asset in the AssetsLibrary framework
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerReferenceURL API_DEPRECATED("Will be removed in a future release, use PHPicker.", ios(4.1, 11.0)) API_UNAVAILABLE(tvos); // an NSURL that references an asset in the AssetsLibrary framework
 UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerMediaMetadata       API_AVAILABLE(ios(4.1)) API_UNAVAILABLE(tvos);  // an NSDictionary containing metadata from a captured photo
 UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerLivePhoto API_AVAILABLE(ios(9.1)) API_UNAVAILABLE(tvos);  // a PHLivePhoto
-UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerPHAsset API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);  // a PHAsset
+UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerPHAsset API_DEPRECATED("Will be removed in a future release, use PHPicker.", ios(11.0, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(tvos); // a PHAsset
 UIKIT_EXTERN UIImagePickerControllerInfoKey const UIImagePickerControllerImageURL API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);  // an NSURL
 
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) API_UNAVAILABLE(tvos) @interface UIImagePickerController : UINavigationController <NSCoding>
@@ -81,12 +81,12 @@
     // default value is an array containing kUTTypeImage.
 @property(nonatomic)           BOOL                                  allowsEditing API_AVAILABLE(ios(3.1));     // replacement for -allowsImageEditing; default value is NO.
 @property(nonatomic)           BOOL                                  allowsImageEditing API_DEPRECATED("", ios(2.0, 3.1));
-@property(nonatomic)           UIImagePickerControllerImageURLExportPreset imageExportPreset API_AVAILABLE(ios(11.0));   // default value is UIImagePickerControllerImageExportPresetCompatible.
+@property(nonatomic)           UIImagePickerControllerImageURLExportPreset imageExportPreset API_DEPRECATED("Will be removed in a future release, use PHPicker.", ios(11.0, API_TO_BE_DEPRECATED));  // default value is UIImagePickerControllerImageExportPresetCompatible.
 
 // video properties apply only if mediaTypes includes kUTTypeMovie
 @property(nonatomic)           NSTimeInterval                        videoMaximumDuration API_AVAILABLE(ios(3.1)); // default value is 10 minutes.
 @property(nonatomic)           UIImagePickerControllerQualityType    videoQuality API_AVAILABLE(ios(3.1));         // default value is UIImagePickerControllerQualityTypeMedium. If the cameraDevice does not support the videoQuality, it will use the default value.
-@property(nonatomic, copy)     NSString                              *videoExportPreset API_AVAILABLE(ios(11.0));  // videoExportPreset can be used to specify the transcoding quality for videos (via a AVAssetExportPreset* string). If the value is nil (the default) then the transcodeQuality is determined by videoQuality instead. Not valid if the source type is UIImagePickerControllerSourceTypeCamera
+@property(nonatomic, copy)     NSString                              *videoExportPreset API_DEPRECATED("Will be removed in a future release, use PHPicker.", ios(11.0, API_TO_BE_DEPRECATED));  // videoExportPreset can be used to specify the transcoding quality for videos (via a AVAssetExportPreset* string). If the value is nil (the default) then the transcodeQuality is determined by videoQuality instead. Not valid if the source type is UIImagePickerControllerSourceTypeCamera
 
 
 // camera additions available only if sourceType is UIImagePickerControllerSourceTypeCamera.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImpactFeedbackGenerator.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImpactFeedbackGenerator.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImpactFeedbackGenerator.h	2020-05-02 22:40:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImpactFeedbackGenerator.h	2020-06-18 10:43:27.000000000 -0400
@@ -21,7 +21,7 @@
 };
 
 // UIImpactFeedbackGenerator is used to give user feedback when an impact between UI elements occurs
-UIKIT_CLASS_AVAILABLE_IOS_ONLY(10_0) @interface UIImpactFeedbackGenerator : UIFeedbackGenerator
+UIKIT_EXTERN API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(tvos, watchos) @interface UIImpactFeedbackGenerator : UIFeedbackGenerator
 
 - (instancetype)initWithStyle:(UIImpactFeedbackStyle)style;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIIndirectScribbleInteraction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIIndirectScribbleInteraction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIIndirectScribbleInteraction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIIndirectScribbleInteraction.h	2020-06-18 10:47:19.000000000 -0400
@@ -0,0 +1,115 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIIndirectScribbleInteraction.h>)
+//
+//  UIIndirectScribbleInteraction.h
+//  UIKit
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <UIKit/UIInteraction.h>
+#import <UIKit/UITextInput.h>
+
+@protocol UIIndirectScribbleInteractionDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+    @abstract An interaction that allows using Scribble to enter text by handwriting on a view that is not formally a text input. Use UIIndirectScribbleInteraction if your app has a view that looks to the user as a text input but does not implement UITextInput. It makes the view act as a container of one or more virtual "Text Input Elements", each of which defines an area the user can write into without having to tap first.
+    Some examples of when UIIndirectScribbleInteraction can be used:
+      - A view that looks like a search field or a text field that in reality is a button, but installs a real text field when tapped
+      - A view that contains multiple virtual text fields which the user can normally tap and type into, but are not full blown text fields all the time
+ */
+UIKIT_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos) NS_REFINED_FOR_SWIFT @interface UIIndirectScribbleInteraction : NSObject <UIInteraction>
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)initWithDelegate:(id<UIIndirectScribbleInteractionDelegate>)delegate NS_DESIGNATED_INITIALIZER;
+
+/*!
+    @abstract The delegate for the interaction, to supply and customize writable elements in the interaction's view.
+ */
+@property (nonatomic, weak, nullable, readonly) id<UIIndirectScribbleInteractionDelegate> delegate;
+
+/*!
+    @abstract: Indicates if the user is actively writing. It will be set to YES in between calls to -indirectScribbleInteraction:willBeginWritingInElement: and -indirectScribbleInteraction:didFinishWritingInElement: calls.
+*/
+@property (nonatomic, readonly, getter=isHandlingWriting) BOOL handlingWriting;
+
+@end
+
+/*!
+    @abstract Element identifiers are used to identify writable elements in the interaction's view, and will be supplied in every delegate callback. Any object that conforms to NSCopying and that can be compared for equality can be used. It is recommended to use simple immutable values, like NSString, NSNumber, or NSUUID.
+ */
+typedef id<NSCopying, NSObject> UIScribbleElementIdentifier NS_REFINED_FOR_SWIFT; 
+
+/*!
+    @abstract The protocol to be implemented by the delegate of UIIndirectScribbleInteraction. It will be responsible for supplying a list of writable elements, focusing them, and ultimately providing a real UITextInput that will handle text editing operations.
+ */
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos) NS_REFINED_FOR_SWIFT @protocol UIIndirectScribbleInteractionDelegate <NSObject>
+
+/*!
+    @abstract This method will be called to request the text input elements in a certain rect of the view, each of which represents an area where the user can start writing even if it's not a text input field itself.
+    @param interaction The interaction asking for the elements.
+    @param rect The rect around the area where the user is trying to write, in the interaction's view coordinate system. Only elements intersecting this rect should be returned.
+    @param completion  You must call the completion handler, synchronously or asynchronously, with an array of identifiers of the available elements, or an empty array if no elements are available.
+ */
+- (void)indirectScribbleInteraction:(UIIndirectScribbleInteraction *)interaction requestElementsInRect:(CGRect)rect completion:(void(^)(NSArray<UIScribbleElementIdentifier> *elements))completion;
+
+/*!
+    @abstract Asks the delegate if an element is currently focused, according to the internal state of the interaction's view.
+    @param interaction The interaction asking for the focused state.
+    @param elementIdentifier The identifier of the element the interaction is asking about.
+    @return Return YES if the element is the one currently focused.
+ */
+- (BOOL)indirectScribbleInteraction:(UIIndirectScribbleInteraction *)interaction isElementFocused:(UIScribbleElementIdentifier)elementIdentifier;
+
+/*!
+    @abstract Asks the delegate to provide the frame of an element.
+    @param interaction The interaction asking for the element's frame.
+    @param elementIdentifier The identifier of the element the interaction is asking about.
+    @return Frame for the element, in the interactions's view coordinate system.
+ */
+- (CGRect)indirectScribbleInteraction:(UIIndirectScribbleInteraction *)interaction frameForElement:(UIScribbleElementIdentifier)elementIdentifier;
+
+/*!
+    @abstract Asks the delegate to focus an element to handle text edits. In response, it should make the element the currently focused one, and make the corresponding UITextInput become first responder.
+    If the element was not focused already, text selection should be set to the character location closest to focusReferencePoint, to avoid any scrolling or shifting of content.
+    If the element was focused already, no changes in selection should be made and this call can be ignored, but you must still call the completion handler with a reference to the text input.
+    @param interaction The interaction that is requesting to focus an element.
+    @param elementIdentifier The identifier of the element that should be focused.
+    @param completion You must always call the completion handler, either synchronously or asynchronously. On success, the first parameter should be the text input that became first responder and that will handle text operations for this element. On failure, call the completion with a nil parameter.
+*/
+ - (void)indirectScribbleInteraction:(UIIndirectScribbleInteraction *)interaction focusElementIfNeeded:(UIScribbleElementIdentifier)elementIdentifier referencePoint:(CGPoint)focusReferencePoint completion:(void(^)(UIResponder<UITextInput> * _Nullable focusedInput))completion;
+
+@optional
+
+/*!
+    @abstract Allow the delegate to delay focusing an element. Normally, Scribble will focus the element as soon as the user begins writing, but if you return YES from this callback, it will wait until the user makes a brief pause. This is useful in cases where the element's frame will shift or transform when becoming focused, which can be disruptive to a user trying to handwrite into it.
+    Wherever possible it is preferable to adjust the UI behavior to avoid the layout changes, and only use delayed focus as a last resort, since transcription will happen all at once instead of incrementally.
+    @param interaction The interaction asking about delaying focus.
+    @param elementIdentifier The identifier of the element the interaction is asking about.
+    @return Return YES to delay focusing the element.
+ */
+- (BOOL)indirectScribbleInteraction:(UIIndirectScribbleInteraction *)interaction shouldDelayFocusForElement:(UIScribbleElementIdentifier)elementIdentifier;
+
+/*!
+    @abstract Will be called when the user begins writing into an element. This call will always be paired with a corresponding call to indirectScribbleInteraction:didFinishWritingInElement:. It is recommended to use this call to hide custom placeholders or other UI elements that can interfere with writing.
+    @param interaction The interaction notifying about writing state changes.
+    @param elementIdentifier The identifier of the element the user is writing into.
+ */
+- (void)indirectScribbleInteraction:(UIIndirectScribbleInteraction *)interaction willBeginWritingInElement:(UIScribbleElementIdentifier)elementIdentifier;
+
+/*!
+    @abstract Will be called when the user finished writing into an element, after the last word has been transcribed and committed.
+    @param interaction The interaction notifying about writing state changes.
+    @param elementIdentifier The identifier of the element the user finished writing into.
+*/
+- (void)indirectScribbleInteraction:(UIIndirectScribbleInteraction *)interaction didFinishWritingInElement:(UIScribbleElementIdentifier)elementIdentifier;
+@end
+
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIIndirectScribbleInteraction.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInterface.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInterface.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInterface.h	2020-03-06 13:48:26.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInterface.h	2020-06-18 10:43:29.000000000 -0400
@@ -75,6 +75,12 @@
     UIUserInterfaceLevelElevated
 } API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos);
 
+typedef NS_ENUM(NSInteger, UIUserInterfaceActiveAppearance) {
+    UIUserInterfaceActiveAppearanceUnspecified = -1,
+    UIUserInterfaceActiveAppearanceInactive,
+    UIUserInterfaceActiveAppearanceActive,
+} API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
 // System colors
 
 @interface UIColor (UIColorSystemColors)
@@ -218,6 +224,8 @@
 @property(class, nonatomic, readonly) CGFloat buttonFontSize API_UNAVAILABLE(tvos);
 @property(class, nonatomic, readonly) CGFloat smallSystemFontSize API_UNAVAILABLE(tvos);
 @property(class, nonatomic, readonly) CGFloat systemFontSize API_UNAVAILABLE(tvos);
+@property(class, nonatomic, readonly) CGFloat defaultFontSize API_UNAVAILABLE(macos, ios, tvos, watchos);
+@property(class, nonatomic, readonly) CGFloat systemMinimumFontSize API_UNAVAILABLE(macos, ios, tvos, watchos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-03-07 02:40:27.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-06-18 04:00:40.000000000 -0400
@@ -7,6 +7,60 @@
 ---
 Name: UIKit
 Classes:
+- Name: UICollectionViewCompositionalLayout
+  Methods:
+  - Selector: "layoutWithListConfiguration:"
+    MethodKind: Class
+    SwiftPrivate: true
+- Name: UICollectionLayoutListConfiguration
+  SwiftPrivate: true
+- Name: NSDiffableDataSourceSectionSnapshot
+  SwiftImportAsNonGeneric: true
+  SwiftName: NSDiffableDataSourceSectionSnapshotReference
+- Name: NSDiffableDataSourceTransaction
+  SwiftImportAsNonGeneric: true
+  SwiftPrivate: true
+- Name: NSDiffableDataSourceSectionTransaction
+  SwiftImportAsNonGeneric: true
+  SwiftPrivate: true
+- Name: UICollectionViewDiffableDataSourceReorderingHandlers
+  SwiftImportAsNonGeneric: true
+  SwiftPrivate: true
+- Name: UICollectionViewDiffableDataSourceSectionSnapshotHandlers
+  SwiftImportAsNonGeneric: true
+  SwiftPrivate: true
+- Name: UICellAccessory
+  SwiftPrivate: true
+- Name: UICellAccessoryDisclosureIndicator
+  SwiftPrivate: true
+- Name: UICellAccessoryCheckmark
+  SwiftPrivate: true
+- Name: UICellAccessoryDelete
+  SwiftPrivate: true
+- Name: UICellAccessoryInsert
+  SwiftPrivate: true
+- Name: UICellAccessoryReorder
+  SwiftPrivate: true
+- Name: UICellAccessoryMultiselect
+  SwiftPrivate: true
+- Name: UICellAccessoryOutlineDisclosure
+  SwiftPrivate: true
+- Name: UICellAccessoryLabel
+  SwiftPrivate: true
+- Name: UICellAccessoryCustomView
+  SwiftPrivate: true
+- Name: UICollectionView
+  Methods:
+  - Selector: "dequeueConfiguredReusableCellWithRegistration:forIndexPath:item:"
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: "dequeueConfiguredReusableSupplementaryViewWithRegistration:forIndexPath:"
+    MethodKind: Instance
+    SwiftPrivate: true
+- Name: UICollectionViewCellRegistration
+  SwiftPrivate: true
+- Name: UICollectionViewSupplementaryRegistration
+  SwiftPrivate: true
 - Name: NSDiffableDataSourceSnapshot
   SwiftName: NSDiffableDataSourceSnapshotReference
   SwiftImportAsNonGeneric: true
@@ -52,6 +106,9 @@
   - Selector: "sectionWithGroup:"
     MethodKind: Class
     SwiftName: init(group:)
+  - Selector: "sectionWithListConfiguration:layoutEnvironment:"
+    MethodKind: Class
+    SwiftPrivate: true
 - Name: NSCollectionLayoutSpacing
   Methods:
   - Selector: "flexibleSpacing:"
@@ -77,6 +134,87 @@
   - Selector: "backgroundDecorationItemWithElementKind:"
     MethodKind: Class
     SwiftName: background(elementKind:)
+- Name: UICollectionViewListCell
+  Methods:
+  - Selector: 'defaultContentConfiguration'
+    MethodKind: Instance
+    SwiftPrivate: true
+  Properties:
+  - Name: accessories
+    PropertyKind: Instance
+    SwiftPrivate: true
+- Name: UIViewConfigurationState
+  SwiftPrivate: true
+- Name: UICellConfigurationState
+  SwiftPrivate: true
+- Name: UIBackgroundConfiguration
+  SwiftPrivate: true
+- Name: UIListContentImageProperties
+  SwiftPrivate: true
+- Name: UIListContentTextProperties
+  SwiftPrivate: true
+- Name: UIListContentConfiguration
+  SwiftPrivate: true
+- Name: UIListContentView
+  Methods:
+  - Selector: 'initWithConfiguration:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  Properties:
+  - Name: 'configuration'
+    PropertyKind: Instance
+    SwiftPrivate: true
+- Name: UITableViewCell
+  Methods:
+  - Selector: 'updateConfigurationUsingState:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'defaultContentConfiguration'
+    MethodKind: Instance
+    SwiftPrivate: true
+  Properties:
+  - Name: 'configurationState'
+    PropertyKind: Instance
+    SwiftPrivate: true
+  - Name: 'backgroundConfiguration'
+    PropertyKind: Instance
+    SwiftPrivate: true
+  - Name: 'contentConfiguration'
+    PropertyKind: Instance
+    SwiftPrivate: true
+- Name: UITableViewHeaderFooterView
+  Methods:
+  - Selector: 'updateConfigurationUsingState:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'defaultContentConfiguration'
+    MethodKind: Instance
+    SwiftPrivate: true
+  Properties:
+  - Name: 'configurationState'
+    PropertyKind: Instance
+    SwiftPrivate: true
+  - Name: 'backgroundConfiguration'
+    PropertyKind: Instance
+    SwiftPrivate: true
+  - Name: 'contentConfiguration'
+    PropertyKind: Instance
+    SwiftPrivate: true
+- Name: UICollectionViewCell
+  Methods:
+  - Selector: 'updateConfigurationUsingState:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  Properties:
+  - Name: 'configurationState'
+    PropertyKind: Instance
+    SwiftPrivate: true
+  - Name: 'backgroundConfiguration'
+    PropertyKind: Instance
+    SwiftPrivate: true
+  - Name: 'contentConfiguration'
+    PropertyKind: Instance
+    SwiftPrivate: true
 - Name: UIActivityIndicatorView
   Methods:
   - Selector: "initWithActivityIndicatorStyle:"
@@ -265,6 +403,61 @@
   - Selector: 'endTrackingWithTouch:withEvent:'
     SwiftName: endTracking(_:with:)
     MethodKind: Instance
+  - Selector: 'sendAction:'
+    SwiftName: 'sendAction(_:)'
+    MethodKind: Instance
+  - Selector: 'addAction:forControlEvents:'
+    SwiftName: 'addAction(_:for:)'
+    MethodKind: Instance
+  - Selector: 'removeAction:forControlEvents:'
+    SwiftName: 'removeAction(_:for:)'
+    MethodKind: Instance
+  - Selector: 'removeActionForIdentifier:forControlEvents:'
+    SwiftName: 'removeAction(identifiedBy:for:)'
+    MethodKind: Instance
+  - Selector: 'enumerateEventHandlers:'
+    MethodKind: Instance
+    SwiftPrivate: true
+- Name: UIButton
+  Methods:
+  - Selector: 'systemButtonWithPrimaryAction:'
+    MethodKind: Class
+    Availability: nonswift
+    AvailabilityMsg: 'Prefer init(type:primaryAction:)'
+  - Selector: 'buttonWithType:primaryAction:'
+    MethodKind: Class
+    SwiftPrivate: true
+- Name: UIBarButtonItem
+  Methods:
+  - Selector: 'initWithBarButtonSystemItem:primaryAction:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'initWithPrimaryAction:'
+    MethodKind: Instance
+    SwiftPrivate: true
+  - Selector: 'initWithBarButtonSystemItem:menu:'
+    MethodKind: Instance
+    Availability: nonswift
+  - Selector: 'initWithTitle:menu:'
+    MethodKind: Instance
+    Availability: nonswift
+  - Selector: 'initWithImage:menu:'
+    MethodKind: Instance
+    Availability: nonswift
+  - Selector: 'fixedSpaceItemOfWidth:'
+    SwiftName: 'fixedSpace(width:)'
+    MethodKind: Class
+  - Selector: 'flexibleSpaceItem'
+    SwiftName: 'flexibleSpace()'
+    MethodKind: Class
+- Name: UISegmentedControl
+  Methods:
+  - Selector: 'insertSegmentWithAction:atIndex:animated:'
+    SwiftName: 'insertSegment(action:at:animated:)'
+    MethodKind: Instance
+  - Selector: 'segmentIndexForActionIdentifier:'
+    SwiftName: 'segmentIndex(identifiedBy:)'
+    MethodKind: Instance
 - Name: UIFieldBehavior
   Methods:
   - Selector: 'radialGravityFieldWithPosition:'
@@ -529,6 +722,8 @@
   SwiftName: UIScene.OpenExternalURLOptions
 - Name: UISceneActivationRequestOptions
   SwiftName: UIScene.ActivationRequestOptions
+- Name: UISceneCollectionJoinBehavior
+  SwiftName: UIScene.CollectionJoinBehavior
 - Name: UITraitCollection
   Methods:
   - Selector: 'performAsCurrentTraitCollection:'
@@ -557,7 +752,22 @@
   SwiftName: UIImage.Configuration
 - Name: UIImageSymbolConfiguration
   SwiftName: UIImage.SymbolConfiguration
+- Name: UIDeferredMenuElement
+  Methods:
+  - Selector: 'elementWithProvider:'
+    SwiftName: 'init(_:)'
+    MethodKind: Class
 Protocols:
+- Name: UIConfigurationState
+  SwiftPrivate: true
+- Name: UIContentConfiguration
+  SwiftPrivate: true
+- Name: UIContentView
+  SwiftPrivate: true
+  Properties:
+  - Name: 'configuration'
+    PropertyKind: Instance
+    SwiftPrivate: true
 - Name: UIAppearance
   Methods:
   - Selector: 'appearanceWhenContainedInInstancesOfClasses:'
@@ -749,6 +959,12 @@
   - Selector: 'collectionView:previewForDismissingContextMenuWithConfiguration:'
     SwiftName: 'collectionView(_:previewForDismissingContextMenuWithConfiguration:)'
     MethodKind: Instance
+  - Selector: 'collectionView:willDisplayContextMenuWithConfiguration:animator:'
+    SwiftName: 'collectionView(_:willDisplayContextMenu:animator:)'
+    MethodKind: Instance
+  - Selector: 'collectionView:willEndContextMenuInteractionWithConfiguration:animator:'
+    SwiftName: 'collectionView(_:willEndContextMenuInteraction:animator:)'
+    MethodKind: Instance
 - Name: UITableViewDelegate
   Methods:
   - Selector: 'tableView:contextMenuConfigurationForRowAtIndexPath:'
@@ -760,6 +976,12 @@
   - Selector: 'tableView:previewForDismissingContextMenuWithConfiguration:'
     SwiftName: 'tableView(_:previewForDismissingContextMenuWithConfiguration:)'
     MethodKind: Instance
+  - Selector: 'tableView:willDisplayContextMenuWithConfiguration:animator:'
+    SwiftName: 'tableView(_:willDisplayContextMenu:animator:)'
+    MethodKind: Instance
+  - Selector: 'tableView:willEndContextMenuInteractionWithConfiguration:animator:'
+    SwiftName: 'tableView(_:willEndContextMenuInteraction:animator:)'
+    MethodKind: Instance
 - Name: UIContextMenuInteractionDelegate
   Methods:
   - Selector: 'contextMenuInteraction:previewForHighlightingMenuWithConfiguration:'
@@ -769,6 +991,24 @@
     SwiftName: 'contextMenuInteraction(_:previewForDismissingMenuWithConfiguration:)'
     MethodKind: Instance
 Tags:
+- Name: UICollectionLayoutListAppearance
+  SwiftPrivate: true
+- Name: UICollectionLayoutListHeaderMode
+  SwiftPrivate: true
+- Name: UICollectionLayoutListFooterMode
+  SwiftPrivate: true
+- Name: UICellConfigurationDragState
+  SwiftPrivate: true
+- Name: UICellConfigurationDropState
+  SwiftPrivate: true
+- Name: UICellAccessoryDisplayedState
+  SwiftPrivate: true
+- Name: UICellAccessoryOutlineDisclosureStyle
+  SwiftPrivate: true
+- Name: UICellAccessoryPlacement
+  SwiftPrivate: true
+- Name: UIListContentTextAlignment
+  SwiftPrivate: true
 - Name: NSTextLayoutOrientation
   SwiftName: NSLayoutManager.TextLayoutOrientation
 - Name: NSGlyphProperty
@@ -779,6 +1019,8 @@
   SwiftName: NSLayoutManager.TypesetterBehavior
 - Name: UIGraphicsImageRendererFormatRange
   SwiftName: UIGraphicsImageRendererFormat.Range
+- Name: UIContextMenuInteractionAppearance
+  SwiftName: UIContextMenuInteraction.appearance
 # Swift 4.2 Renames
 - Name: UIApplicationState
   SwiftName: UIApplication.State
@@ -882,10 +1124,18 @@
   SwiftName: UIControl.Event
 - Name: UIControlState
   SwiftName: UIControl.State
+- Name: UIPageControlInteractionState
+  SwiftName: UIPageControl.InteractionState
+- Name: UIPageControlBackgroundStyle
+  SwiftName: UIPageControl.BackgroundStyle
 - Name: UIButtonType
   SwiftName: UIButton.ButtonType
+- Name: UIButtonRole
+  SwiftName: UIButton.Role
 - Name: UIDatePickerMode
   SwiftName: UIDatePicker.Mode
+- Name: UISwitchStyle
+  SwiftName: UISwitch.Style
 - Name: UISegmentedControlSegment
   SwiftName: UISegmentedControl.Segment
 - Name: UITextBorderStyle
@@ -920,8 +1170,14 @@
   SwiftName: UISplitViewController.PrimaryEdge
 - Name: UISplitViewControllerBackgroundStyle
   SwiftName: UISplitViewController.BackgroundStyle
+- Name: UISplitViewControllerStyle
+  SwiftName: UISplitViewController.Style
 - Name: UISplitViewControllerDisplayMode
   SwiftName: UISplitViewController.DisplayMode
+- Name: UISplitViewControllerColumn
+  SwiftName: UISplitViewController.Column
+- Name: UISplitViewControllerSplitBehavior
+  SwiftName: UISplitViewController.SplitBehavior
 - Name: UINavigationControllerOperation
   SwiftName: UINavigationController.Operation
 - Name: UIPageViewControllerNavigationOrientation
@@ -1043,6 +1299,14 @@
 - Name: UIWindowSceneDismissalAnimation
   SwiftName: UIWindowScene.DismissalAnimation
 Typedefs:
+- Name: UIConfigurationColorTransformer
+  SwiftPrivate: true
+- Name: UICellAccessoryPosition
+  SwiftPrivate: true
+- Name: UICollectionViewCellRegistrationConfigurationHandler
+  SwiftPrivate: true
+- Name: UICollectionViewSupplementaryRegistrationConfigurationHandler
+  SwiftPrivate: true
 - Name: UITableViewDiffableDataSourceCellProvider
   SwiftName: UITableViewDiffableDataSourceReferenceCellProvider
 - Name: UICollectionViewDiffableDataSourceSupplementaryViewProvider
@@ -1100,6 +1364,8 @@
   SwiftName: UIGraphicsImageRenderer.DrawingActions
 - Name: UIGraphicsPDFDrawingActions
   SwiftName: UIGraphicsPDFRenderer.DrawingActions
+- Name: UIPasteboardDetectionPattern
+  SwiftName: UIPasteboard.DetectionPattern
 - Name: UIPasteboardName
   SwiftName: UIPasteboard.Name
 - Name: UIPasteboardOption
@@ -1203,6 +1469,12 @@
 - Name: UIImageSymbolWeightBlack
   SwiftName: black
 Globals:
+- Name: UIConfigurationColorTransformerGrayscale
+  SwiftPrivate: true
+- Name: UICellAccessoryStandardDimension
+  SwiftPrivate: true
+- Name: UIListContentImageStandardDimension
+  SwiftPrivate: true
 - Name: UIEdgeInsetsZero
   SwiftName: UIEdgeInsets.zero
 - Name: NSDirectionalEdgeInsetsZero
@@ -1522,6 +1794,8 @@
   SwiftName: UIAccessibility.assistiveTouchStatusDidChangeNotification
 - Name: UIAccessibilityBoldTextStatusDidChangeNotification
   SwiftName: UIAccessibility.boldTextStatusDidChangeNotification
+- Name: UIAccessibilityButtonShapesEnabledStatusDidChangeNotification
+  SwiftName: UIAccessibility.buttonShapesEnabledStatusDidChangeNotification
 - Name: UIAccessibilityClosedCaptioningStatusDidChangeNotification
   SwiftName: UIAccessibility.closedCaptioningStatusDidChangeNotification
 - Name: UIAccessibilityDarkerSystemColorsStatusDidChangeNotification
@@ -1540,6 +1814,8 @@
   SwiftName: UIAccessibility.onOffSwitchLabelsDidChangeNotification
 - Name: UIAccessibilityReduceMotionStatusDidChangeNotification
   SwiftName: UIAccessibility.reduceMotionStatusDidChangeNotification
+- Name: UIAccessibilityPrefersCrossFadeTransitionsStatusDidChangeNotification
+  SwiftName: UIAccessibility.prefersCrossFadeTransitionsStatusDidChange
 - Name: UIAccessibilityVideoAutoplayStatusDidChangeNotification
   SwiftName: UIAccessibility.videoAutoplayStatusDidChangeNotification
 - Name: UIAccessibilityReduceTransparencyStatusDidChangeNotification
@@ -1606,6 +1882,8 @@
   SwiftName: UITableView.automaticDimension
 - Name: UISplitViewControllerAutomaticDimension
   SwiftName: UISplitViewController.automaticDimension
+- Name: UISplitViewControllerAutomaticSupplementaryFillDimension
+  SwiftName: UISplitViewController.automaticSupplementaryFillDimension
 - Name: UIFloatRangeZero
   SwiftName: UIFloatRange.zero
 - Name: UIFloatRangeInfinite
@@ -1769,6 +2047,10 @@
 - Name: UIGuidedAccessErrorDomain
   SwiftName: UIAccessibility.guidedAccessErrorDomain
 Functions:
+- Name: UICellAccessoryPositionBeforeAccessoryOfClass
+  SwiftPrivate: true
+- Name: UICellAccessoryPositionAfterAccessoryOfClass
+  SwiftPrivate: true
 - Name: UIFontWeightForImageSymbolWeight
   SwiftName: "UIImageSymbolWeight.fontWeight(self:)"
 - Name: UIImageSymbolWeightForFontWeight
@@ -1873,6 +2155,8 @@
   SwiftName: "getter:UIAccessibility.isClosedCaptioningEnabled()"
 - Name: UIAccessibilityIsBoldTextEnabled
   SwiftName: "getter:UIAccessibility.isBoldTextEnabled()"
+- Name: UIAccessibilityButtonShapesEnabled
+  SwiftName: "getter:UIAccessibility.buttonShapesEnabled()"
 - Name: UIAccessibilityDarkerSystemColorsEnabled
   SwiftName: "getter:UIAccessibility.isDarkerSystemColorsEnabled()"
 - Name: UIAccessibilityIsGrayscaleEnabled
@@ -1885,6 +2169,8 @@
   SwiftName: "getter:UIAccessibility.isMonoAudioEnabled()"
 - Name: UIAccessibilityIsReduceMotionEnabled
   SwiftName: "getter:UIAccessibility.isReduceMotionEnabled()"
+- Name: UIAccessibilityPrefersCrossFadeTransitions
+  SwiftName: "getter:UIAccessibility.prefersCrossFadeTransitions()"
 - Name: UIAccessibilityIsVideoAutoplayEnabled
   SwiftName: "getter:UIAccessibility.isVideoAutoplayEnabled()"
 - Name: UIAccessibilityIsReduceTransparencyEnabled
@@ -2819,6 +3105,8 @@
     SwiftName: UIAccessibilityTraitTabBar
   - Name: UITrackingRunLoopMode
     SwiftName: UITrackingRunLoopMode
+  - Name: UITitlebarToolbarStyle
+    SwiftName: UITitlebar.ToolbarStyle
   - Name: UIFontSymbolicTrait
     SwiftName: symbolic
     Type: "UIFontDescriptorAttributeName"
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-05-02 22:37:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-06-18 10:42:13.000000000 -0400
@@ -48,7 +48,21 @@
 #import <UIKit/UICollectionViewLayout.h>
 #import <UIKit/UICollectionViewTransitionLayout.h>
 #import <UIKit/UICollectionViewCompositionalLayout.h>
+#import <UIKit/UICellAccessory.h>
+#import <UIKit/UICollectionViewListCell.h>
 #import <UIKit/UIDiffableDataSource.h>
+#import <UIKit/UICollectionViewItemRegistration.h>
+#import <UIKit/UICollectionLayoutList.h>
+#import <UIKit/NSDiffableDataSourceSectionSnapshot.h>
+#import <UIKit/UIConfigurationState.h>
+#import <UIKit/UIViewConfigurationState.h>
+#import <UIKit/UICellConfigurationState.h>
+#import <UIKit/UIConfigurationColorTransformer.h>
+#import <UIKit/UIBackgroundConfiguration.h>
+#import <UIKit/UIContentConfiguration.h>
+#import <UIKit/UIListContentConfiguration.h>
+#import <UIKit/UIListContentImageProperties.h>
+#import <UIKit/UIListContentTextProperties.h>
 #endif
 
 #import <UIKit/UIColor.h>
@@ -238,6 +252,9 @@
 #import <UIKit/UIActivityItemsConfiguration.h>
 #import <UIKit/UIResponder+UIActivityItemsConfiguration.h>
 
+#import <UIKit/UISearchSuggestion.h>
+#import <UIKit/UIScribbleInteraction.h>
+#import <UIKit/UIIndirectScribbleInteraction.h>
 #endif
 
 #import <UIKit/NSAttributedString.h>
@@ -428,6 +445,7 @@
     #import <UIKit/UIOpenURLContext.h>
     #import <UIKit/UIStatusBarManager.h>
     #import <UIKit/UIScreenshotService.h>
+    #import <UIKit/UIPointerLockState.h>
 #endif
 
 #if __has_include(<UIKit/NSUserActivity+NSItemProvider.h>)
@@ -446,6 +464,7 @@
 #import <UIKit/UIMenu.h>
 #import <UIKit/UIMenuBuilder.h>
 #import <UIKit/UIMenuElement.h>
+#import <UIKit/UIDeferredMenuElement.h>
 #import <UIKit/UIMenuSystem.h>
 #endif
 
@@ -463,3 +482,9 @@
 #import <UIKit/UIPointerStyle.h>
 #import <UIKit/UIPointerRegion.h>
 #endif
+
+#if __has_include(<UIKit/UIColorPickerViewController.h>)
+#import <UIKit/UIColorWell.h>
+#import <UIKit/UIColorPickerViewController.h>
+#endif
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h	2020-06-12 22:52:49.000000000 -0400
@@ -0,0 +1,102 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIListContentConfiguration.h>)
+//
+//  UIListContentConfiguration.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIContentConfiguration.h>
+#import <UIKit/UIListContentImageProperties.h>
+#import <UIKit/UIListContentTextProperties.h>
+#import <UIKit/UIGeometry.h>
+#import <UIKit/UIView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UIListContentConfiguration : NSObject <UIContentConfiguration, NSSecureCoding>
+
+/// Returns the default configuration for a list cell.
++ (instancetype)cellConfiguration;
+/// Returns the default configuration for a list cell with subtitle text.
++ (instancetype)subtitleCellConfiguration;
+/// Returns the default configuration for a list cell with side-by-side value text.
++ (instancetype)valueCellConfiguration;
+
+/// Returns the default configuration for a plain list header.
++ (instancetype)plainHeaderConfiguration;
+/// Returns the default configuration for a plain list footer.
++ (instancetype)plainFooterConfiguration;
+/// Returns the default configuration for a grouped list header.
++ (instancetype)groupedHeaderConfiguration;
+/// Returns the default configuration for a grouped list footer.
++ (instancetype)groupedFooterConfiguration;
+
+/// Returns the default configuration for a sidebar list cell.
++ (instancetype)sidebarCellConfiguration;
+/// Returns the default configuration for a sidebar list cell with subtitle text.
++ (instancetype)sidebarSubtitleCellConfiguration;
+
+/// Returns the default configuration for a sidebar list header.
++ (instancetype)sidebarHeaderConfiguration;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// The image to display.
+@property (nonatomic, strong, nullable) UIImage *image;
+/// Additional properties to configure the image.
+@property (nonatomic, readonly) UIListContentImageProperties *imageProperties;
+
+/// The primary text.
+@property (nonatomic, copy, nullable) NSString *text;
+/// An attributed variant of the primary text, which supersedes the `text` and some properties of the `textConfiguration` if set.
+@property (nonatomic, copy, nullable) NSAttributedString *attributedText;
+/// Additional properties to configure the primary text.
+@property (nonatomic, readonly) UIListContentTextProperties *textProperties;
+
+/// The secondary text.
+@property (nonatomic, copy, nullable) NSString *secondaryText;
+/// An attributed variant of the secondary text, which supersedes the `secondaryText` and some properties of the `secondaryTextConfiguration` if set.
+@property (nonatomic, copy, nullable) NSAttributedString *secondaryAttributedText;
+/// Additional properties to configure the secondary text.
+@property (nonatomic, readonly) UIListContentTextProperties *secondaryTextProperties;
+
+/// Whether the content view will preserve inherited layout margins from its superview on the horizontal and/or vertical axes.
+@property (nonatomic) UIAxis axesPreservingSuperviewLayoutMargins;
+/// The margins for the content to the edges of the content view. (When preserving superview layout margins on one or both axes, these are just minimum margins, as inherited margins may be larger.)
+@property (nonatomic) NSDirectionalEdgeInsets directionalLayoutMargins;
+
+/// When YES, the text and secondary text will be positioned side-by-side if there is sufficient space. Otherwise, the text will be stacked in a vertical layout.
+@property (nonatomic) BOOL prefersSideBySideTextAndSecondaryText;
+
+/// Padding between the image and text. Only applies when there is both an image and text.
+@property (nonatomic) CGFloat imageToTextPadding;
+/// Horizontal (minimum) padding between the text and secondary text. Only applies when there is both text and secondary text, and they are in a side-by-side layout.
+@property (nonatomic) CGFloat textToSecondaryTextHorizontalPadding;
+/// Vertical padding between the text and secondary text. Only applies when there is both text and secondary text, and they are in a stacked layout.
+@property (nonatomic) CGFloat textToSecondaryTextVerticalPadding;
+
+@end
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UIListContentView : UIView <UIContentView>
+
+- (instancetype)initWithConfiguration:(UIListContentConfiguration *)configuration NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)initWithFrame:(CGRect)frame NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, copy) UIListContentConfiguration *configuration;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIListContentConfiguration.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentImageProperties.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentImageProperties.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentImageProperties.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentImageProperties.h	2020-06-18 10:43:28.000000000 -0400
@@ -0,0 +1,72 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIListContentImageProperties.h>)
+//
+//  UIListContentImageProperties.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <QuartzCore/QuartzCore.h>
+#import <UIKit/UIConfigurationColorTransformer.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIImage;
+@class UIImageSymbolConfiguration;
+@class UIColor;
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UIListContentImageProperties : NSObject <NSCopying, NSSecureCoding>
+
+/// The symbol configuration to use.
+@property (nonatomic, copy, nullable) UIImageSymbolConfiguration *preferredSymbolConfiguration;
+
+/// The tintColor to apply to the image view. Nil will use the image view's normal inherited tintColor.
+@property (nonatomic, strong, nullable) UIColor *tintColor;
+/// Optional color transformer that is used to resolve the tint color. A nil value means the `tintColor` is used as-is.
+@property (nonatomic, copy, nullable) UIConfigurationColorTransformer tintColorTransformer;
+/// Returns the resolved image tint color for the specified tint color of the view, based on the `tintColor` and `tintColorTransformer`.
+- (UIColor *)resolvedTintColorForTintColor:(UIColor *)tintColor;
+
+/// The preferred corner radius (using a continuous corner curve) for the image.
+/// Default is 0. If the image is too small to fit the requested radius, the corner curve
+/// and radius will be adjusted to fit.
+@property (nonatomic) CGFloat cornerRadius;
+
+/// Enforces a maximum size for the image. The default value is CGSizeZero. A zero width or
+/// height means the size is unconstrained on that dimension. If the image exceeds this size
+/// on either dimension, its size will be reduced proportionately (maintaining aspect ratio).
+@property (nonatomic) CGSize maximumSize;
+
+/// The layout size that is reserved for the image, inside which the image will be centered.
+/// The default value is CGSizeZero. The reservedLayoutSize width & height only affect the
+/// space reserved for the image and its positioning; they do not affect the image's size.
+/// A zero width or height means the default behavior is used for that dimension:
+///     * Symbol images will be centered inside a standard width/height that is scaled
+///       with the content size category.
+///     * Non-symbol images will use a reservedLayoutSize equal to the actual size of the
+///       displayed image.
+/// Use the UIListContentImageStandardDimension constant for the width and/or height to force
+/// the standard symbol image value to be used for that dimension, regardless of the image.
+/// This property is used to horizontally align images across adjacent content views (even
+/// when the actual image widths may vary slightly), and/or to ensure a consistent height is
+/// reserved for different images across different content views (so that the content view
+/// heights are consistent even when the actual image heights may vary slightly). The
+/// reservedLayoutSize.width is ignored by content views at Accessibility Dynamic Type
+/// sizes, and the reservedLayoutSize.height is ignored when using the special Accessibility
+/// Dynamic Type layout where text wraps around the image.
+@property (nonatomic) CGSize reservedLayoutSize;
+
+@end
+
+/// A special constant that can be set to the `reservedLayoutSize` width or height. This
+/// forces the system standard value that a symbol image would use for that dimension,
+/// even when the image is not a symbol image.
+UIKIT_EXTERN const CGFloat UIListContentImageStandardDimension API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIListContentImageProperties.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentTextProperties.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentTextProperties.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentTextProperties.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentTextProperties.h	2020-06-18 10:43:26.000000000 -0400
@@ -0,0 +1,60 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIListContentTextProperties.h>)
+//
+//  UIListContentTextProperties.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <QuartzCore/QuartzCore.h>
+#import <UIKit/UIConfigurationColorTransformer.h>
+#import <UIKit/NSParagraphStyle.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIFont;
+@class UIColor;
+
+typedef NS_ENUM(NSInteger, UIListContentTextAlignment) {
+    UIListContentTextAlignmentNatural,
+    UIListContentTextAlignmentCenter,
+    UIListContentTextAlignmentJustified
+} API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UIListContentTextProperties : NSObject <NSCopying, NSSecureCoding>
+
+/// The font used for the text.
+@property (nonatomic, strong) UIFont *font;
+
+/// The color of the text.
+@property (nonatomic, strong) UIColor *color;
+/// Optional color transformer that is used to resolve the color. A nil value means the `color` is used as-is.
+@property (nonatomic, copy, nullable) UIConfigurationColorTransformer colorTransformer;
+/// Returns the resolved color, based on the `color` and `colorTransformer`.
+- (UIColor *)resolvedColor;
+
+/// The alignment for the text.
+@property (nonatomic) UIListContentTextAlignment alignment;
+/// The line break mode to use for the text.
+@property (nonatomic) NSLineBreakMode lineBreakMode;
+
+/// The maximum number of lines for the text. 0 indicates the number of lines is unlimited.
+@property (nonatomic) NSInteger numberOfLines;
+/// Whether the font size of the text is automatically adjusted when necessary to fit in the available width.
+@property (nonatomic) BOOL adjustsFontSizeToFitWidth;
+/// When `adjustsFontSizeToFitWidth` is enabled, the smallest multiplier for the font size used to make the text fit.
+@property (nonatomic) CGFloat minimumScaleFactor;
+/// Whether the text is tightened before truncating.
+@property (nonatomic) BOOL allowsDefaultTighteningForTruncation;
+/// Whether the font is automatically updated when the content size category changes.
+@property (nonatomic) BOOL adjustsFontForContentSizeCategory;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIListContentTextProperties.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h	2020-03-06 13:48:27.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h	2020-06-18 10:48:48.000000000 -0400
@@ -18,6 +18,7 @@
 
     /// Indicates whether the menu should be rendered with a destructive appearance in its parent
     UIMenuOptionsDestructive    = 1 << 1,
+    
 } NS_SWIFT_NAME(UIMenu.Options) API_AVAILABLE(ios(13.0));
 
 NS_ASSUME_NONNULL_BEGIN
@@ -119,6 +120,9 @@
 /// New scene menu
 UIKIT_EXTERN const UIMenuIdentifier UIMenuNewScene API_AVAILABLE(ios(13.0));
 
+/// Open Recent menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuOpenRecent API_AVAILABLE(ios(14.0));
+
 /// Close menu
 UIKIT_EXTERN const UIMenuIdentifier UIMenuClose API_AVAILABLE(ios(13.0));
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h	2020-05-02 22:40:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationItem.h	2020-06-18 10:43:30.000000000 -0400
@@ -29,13 +29,18 @@
 - (instancetype)initWithTitle:(NSString *)title NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
-@property(nullable, nonatomic,copy)   NSString        *title;             // Title when topmost on the stack. default is nil
-@property(nullable, nonatomic,strong) UIView          *titleView;         // Custom view to use in lieu of a title. May be sized horizontally. Only used when item is topmost on the stack.
-
-@property(nullable,nonatomic,copy)   NSString *prompt API_UNAVAILABLE(tvos);     // Explanatory text to display above the navigation bar buttons.
-@property(nullable,nonatomic,strong) UIBarButtonItem *backBarButtonItem API_UNAVAILABLE(tvos); // Bar button item to use for the back button in the child navigation item.
-
-@property(nonatomic,assign) BOOL hidesBackButton API_UNAVAILABLE(tvos); // If YES, this navigation item will hide the back button when it's on top of the stack.
+/// Title when topmost on the stack. default is nil
+@property (nonatomic, readwrite, copy, nullable) NSString *title;
+/// Custom view to use in lieu of a title. May be sized horizontally. Only used when item is topmost on the stack.
+@property (nonatomic, readwrite, strong, nullable) UIView *titleView;
+/// Explanatory text to display above the navigation bar buttons.
+@property (nonatomic, readwrite, copy, nullable) NSString *prompt API_UNAVAILABLE(tvos);
+/// Bar button item to use for the back button when this item is the navigation bar's backItem.
+@property (nonatomic, readwrite, strong, nullable) UIBarButtonItem *backBarButtonItem API_UNAVAILABLE(tvos);
+/// Title to use when this item is the navigation bar's backItem. Default is nil. backBarButtonItem takes precedence if both are specified.
+@property (nonatomic, readwrite, copy, nullable) NSString *backButtonTitle API_AVAILABLE(ios(11.0));
+/// If YES, this navigation item will hide the back button when it's on top of the stack.
+@property (nonatomic, readwrite, assign) BOOL hidesBackButton API_UNAVAILABLE(tvos);
 - (void)setHidesBackButton:(BOOL)hidesBackButton animated:(BOOL)animated API_UNAVAILABLE(tvos);
 
 /* Use these properties to set multiple items in a navigation bar.
@@ -50,8 +55,8 @@
  rightBarButtonItems are placed right to left with the first item in the list at
  the right outside edge and right aligned.
  */
-@property(nullable,nonatomic,copy) NSArray<UIBarButtonItem *> *leftBarButtonItems API_AVAILABLE(ios(5.0));
-@property(nullable,nonatomic,copy) NSArray<UIBarButtonItem *> *rightBarButtonItems API_AVAILABLE(ios(5.0));
+@property (nonatomic, readwrite, copy, nullable) NSArray<UIBarButtonItem *> *leftBarButtonItems API_AVAILABLE(ios(5.0));
+@property (nonatomic, readwrite, copy, nullable) NSArray<UIBarButtonItem *> *rightBarButtonItems API_AVAILABLE(ios(5.0));
 - (void)setLeftBarButtonItems:(nullable NSArray<UIBarButtonItem *> *)items animated:(BOOL)animated API_AVAILABLE(ios(5.0));
 - (void)setRightBarButtonItems:(nullable NSArray<UIBarButtonItem *> *)items animated:(BOOL)animated API_AVAILABLE(ios(5.0));
 
@@ -60,23 +65,22 @@
  would like the left items to appear in addition to the back button (as opposed to instead of it)
  set leftItemsSupplementBackButton to YES.
  */
-@property(nonatomic) BOOL leftItemsSupplementBackButton API_AVAILABLE(ios(5.0)) API_UNAVAILABLE(tvos);
+@property (nonatomic, readwrite, assign) BOOL leftItemsSupplementBackButton API_AVAILABLE(ios(5.0)) API_UNAVAILABLE(tvos);
 
-// Some navigation items want to display a custom left or right item when they're on top of the stack.
-// A custom left item replaces the regular back button unless you set leftItemsSupplementBackButton to YES
-@property(nullable, nonatomic,strong) UIBarButtonItem *leftBarButtonItem;
-@property(nullable, nonatomic,strong) UIBarButtonItem *rightBarButtonItem;
+/// Some navigation items want to display a custom left or right item when they're on top of the stack. A custom left item replaces the regular back button unless you set leftItemsSupplementBackButton to YES
+@property(nonatomic, readwrite, strong, nullable) UIBarButtonItem *leftBarButtonItem;
+@property(nonatomic, readwrite, strong, nullable) UIBarButtonItem *rightBarButtonItem;
 - (void)setLeftBarButtonItem:(nullable UIBarButtonItem *)item animated:(BOOL)animated;
 - (void)setRightBarButtonItem:(nullable UIBarButtonItem *)item animated:(BOOL)animated;
 
 /// When UINavigationBar.prefersLargeTitles=YES, this property controls when the larger out-of-line title is displayed. If prefersLargeTitles=NO, this property has no effect. The default value is Automatic.
 @property (nonatomic, readwrite, assign) UINavigationItemLargeTitleDisplayMode largeTitleDisplayMode API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
 
-// A view controller that will be shown inside of a navigation controller can assign a UISearchController to this property to display the search controller’s search bar in its containing navigation controller’s navigation bar.
-@property (nonatomic, retain, nullable) UISearchController *searchController API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
+/// A view controller that will be shown inside of a navigation controller can assign a UISearchController to this property to display the search controller’s search bar in its containing navigation controller’s navigation bar.
+@property (nonatomic, readwrite, strong, nullable) UISearchController *searchController API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
 
-// If this property is true (the default), the searchController’s search bar will hide as the user scrolls in the top view controller’s scroll view. If false, the search bar will remain visible and pinned underneath the navigation bar.
-@property (nonatomic) BOOL hidesSearchBarWhenScrolling API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
+/// If this property is true (the default), the searchController’s search bar will hide as the user scrolls in the top view controller’s scroll view. If false, the search bar will remain visible and pinned underneath the navigation bar.
+@property (nonatomic, readwrite, assign) BOOL hidesSearchBarWhenScrolling API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
 
 ///  When set and this item is topmost, overrides the hosting navigation bar's standardAppearance. See UINavigationBar.standardAppearance for further details.
 @property (nonatomic, readwrite, copy, nullable) UINavigationBarAppearance *standardAppearance API_AVAILABLE(ios(13.0), tvos(13.0));
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINotificationFeedbackGenerator.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINotificationFeedbackGenerator.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINotificationFeedbackGenerator.h	2020-05-02 22:40:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINotificationFeedbackGenerator.h	2020-06-18 10:43:29.000000000 -0400
@@ -17,7 +17,7 @@
 };
 
 // UINotificationFeedbackGenerator is used to give user feedback when an notification is displayed
-UIKIT_CLASS_AVAILABLE_IOS_ONLY(10_0) @interface UINotificationFeedbackGenerator : UIFeedbackGenerator
+UIKIT_EXTERN API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(tvos, watchos) @interface UINotificationFeedbackGenerator : UIFeedbackGenerator
 
 /// call when a notification is displayed, passing the corresponding type
 - (void)notificationOccurred:(UINotificationFeedbackType)notificationType;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageControl.h	2020-05-02 22:40:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPageControl.h	2020-06-18 10:42:15.000000000 -0400
@@ -3,7 +3,7 @@
 //  UIPageControl.h
 //  UIKit
 //
-//  Copyright (c) 2008-2018 Apple Inc. All rights reserved.
+//  Copyright (c) 2008-2020 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -12,20 +12,74 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NS_ENUM(NSInteger, UIPageControlInteractionState) {
+    /// The default interaction state, where no interaction has occured.
+    UIPageControlInteractionStateNone        = 0,
+    /// The interaction state for which the page was changed via a single, discrete interaction.
+    UIPageControlInteractionStateDiscrete    = 1,
+    /// The interaction state for which the page was changed via a continuous interaction.
+    UIPageControlInteractionStateContinuous  = 2,
+} API_AVAILABLE(ios(14.0));
+
+typedef NS_ENUM(NSInteger, UIPageControlBackgroundStyle) {
+    /// The default background style that adapts based on the current interaction state.
+    UIPageControlBackgroundStyleAutomatic  = 0,
+    /// The background style that shows a full background regardless of the interaction
+    UIPageControlBackgroundStyleProminent  = 1,
+    /// The background style that shows a minimal background regardless of the interaction
+    UIPageControlBackgroundStyleMinimal    = 2,
+} API_AVAILABLE(ios(14.0));
+
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) @interface UIPageControl : UIControl 
 
-@property(nonatomic) NSInteger numberOfPages;          // default is 0
-@property(nonatomic) NSInteger currentPage;            // default is 0. value pinned to 0..numberOfPages-1
+/// default is 0
+@property (nonatomic, assign) NSInteger numberOfPages;
+
+/// default is 0. Value is pinned to 0..numberOfPages-1
+@property (nonatomic, assign) NSInteger currentPage;
+
+/// hides the indicator if there is only one page, default is NO
+@property (nonatomic) BOOL hidesForSinglePage;
+
+/// The tint color for non-selected indicators. Default is nil.
+@property (nullable, nonatomic, strong) UIColor *pageIndicatorTintColor API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
+
+/// The tint color for the currently-selected indicators. Default is nil.
+@property (nullable, nonatomic, strong) UIColor *currentPageIndicatorTintColor API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
+
+/// The preferred background style. Default is UIPageControlBackgroundStyleAutomatic on iOS, and UIPageControlBackgroundStyleProminent on tvOS.
+@property (nonatomic, assign) UIPageControlBackgroundStyle backgroundStyle API_AVAILABLE(ios(14.0));
+
+/// The current interaction state for when the current page changes. Default is UIPageControlInteractionStateNone
+@property (nonatomic, assign, readonly) UIPageControlInteractionState interactionState API_AVAILABLE(ios(14.0));
+
+/// Returns YES if the continuous interaction is enabled, NO otherwise. Default is YES.
+@property (nonatomic, assign) BOOL allowsContinuousInteraction API_AVAILABLE(ios(14.0));
+
+/// The preferred image for indicators. Symbol images are recommended. Default is nil.
+@property (nonatomic, strong, nullable) UIImage *preferredIndicatorImage API_AVAILABLE(ios(14.0));
+
+/*!
+ * @abstract Returns the override indicator image for the specific page, nil if no override image was set.
+ * @param page Must be in the range of 0..numberOfPages
+ */
+- (nullable UIImage *)indicatorImageForPage:(NSInteger)page API_AVAILABLE(ios(14.0));
 
-@property(nonatomic) BOOL hidesForSinglePage;          // hide the the indicator if there is only one page. default is NO
+/*!
+ * @abstract Override the indicator image for a specific page. Symbol images are recommended.
+ * @param image    The image for the indicator. Resets to the default if image is nil.
+ * @param page      Must be in the range of 0..numberOfPages
+ */
+- (void)setIndicatorImage:(nullable UIImage *)image forPage:(NSInteger)page API_AVAILABLE(ios(14.0));
 
-@property(nonatomic) BOOL defersCurrentPageDisplay;    // if set, clicking to a new page won't update the currently displayed page until -updateCurrentPageDisplay is called. default is NO
-- (void)updateCurrentPageDisplay;                      // update page display to match the currentPage. ignored if defersCurrentPageDisplay is NO. setting the page value directly will update immediately
+/// Returns the minimum size required to display indicators for the given page count. Can be used to size the control if the page count could change.
+- (CGSize)sizeForNumberOfPages:(NSInteger)pageCount;
 
-- (CGSize)sizeForNumberOfPages:(NSInteger)pageCount;   // returns minimum size required to display dots for given page count. can be used to size control if page count could change
+/// if set, tapping to a new page won't update the currently displayed page until -updateCurrentPageDisplay is called. default is NO
+@property (nonatomic) BOOL defersCurrentPageDisplay API_DEPRECATED("defersCurrentPageDisplay no longer does anything reasonable with the new interaction mode.", ios(2.0, 14.0));
 
-@property(nullable, nonatomic,strong) UIColor *pageIndicatorTintColor API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
-@property(nullable, nonatomic,strong) UIColor *currentPageIndicatorTintColor API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
+/// update page display to match the currentPage. ignored if defersCurrentPageDisplay is NO. setting the page value directly will update immediately
+- (void)updateCurrentPageDisplay API_DEPRECATED("updateCurrentPageDisplay no longer does anything reasonable with the new interaction mode.", ios(2.0, 14.0));
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h	2020-03-06 13:48:27.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h	2020-06-18 10:47:22.000000000 -0400
@@ -16,6 +16,14 @@
 UIKIT_EXTERN UIPasteboardName const UIPasteboardNameGeneral API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos);
 UIKIT_EXTERN NSString *const UIPasteboardNameFind API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos) API_DEPRECATED("The Find pasteboard is no longer available.", ios(3.0, 10.0));
 
+typedef NSString * UIPasteboardDetectionPattern NS_TYPED_ENUM API_AVAILABLE(ios(14.0));
+
+/// NSString value, suitable for implementing "Paste and Go"
+UIKIT_EXTERN UIPasteboardDetectionPattern const UIPasteboardDetectionPatternProbableWebURL API_AVAILABLE(ios(14.0));
+
+/// NSString value, suitable for implementing "Paste and Search"
+UIKIT_EXTERN UIPasteboardDetectionPattern const UIPasteboardDetectionPatternProbableWebSearch API_AVAILABLE(ios(14.0));
+
 @class UIColor, UIImage;
 
 UIKIT_EXTERN API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos) @interface UIPasteboard : NSObject
@@ -95,6 +103,46 @@
 @property (nonatomic, readonly) BOOL hasImages API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos) API_AVAILABLE(ios(10.0));
 @property (nonatomic, readonly) BOOL hasColors API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos) API_AVAILABLE(ios(10.0));
 
+// Detection
+
+/// Detects patterns in the first pasteboard item.
+///
+/// @param patterns Detect only these patterns.
+/// @param completionHandler Receives which patterns were detected, or an error.
+- (void)detectPatternsForPatterns:(NSSet<UIPasteboardDetectionPattern> *)patterns
+                completionHandler:(void(^)(NSSet<UIPasteboardDetectionPattern> * _Nullable,
+                                           NSError * _Nullable))completionHandler NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0));
+            
+/// Detects patterns in the specified pasteboard items.
+///
+/// @param patterns Detect only these patterns.
+/// @param itemSet Specifies which pasteboard items by their position. Nil means all items.
+/// @param completionHandler Receives which patterns were detected per item specified,
+///                          or an error.
+- (void)detectPatternsForPatterns:(NSSet<UIPasteboardDetectionPattern> *)patterns
+                        inItemSet:(NSIndexSet * _Nullable)itemSet
+                completionHandler:(void(^)(NSArray<NSSet<UIPasteboardDetectionPattern> *> * _Nullable,
+                                           NSError * _Nullable))completionHandler NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0));
+                 
+/// Detects patterns and corresponding values in the first pasteboard item.
+///
+/// @param patterns Detect only these patterns.
+/// @param completionHandler Receives which patterns and values were detected, or an error.
+- (void)detectValuesForPatterns:(NSSet<UIPasteboardDetectionPattern> *)patterns
+              completionHandler:(void(^)(NSDictionary<UIPasteboardDetectionPattern, id> * _Nullable,
+                                         NSError * _Nullable))completionHandler NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0));
+            
+/// Detects patterns and corresponding values in the specified pasteboard items.
+///
+/// @param patterns Detect only these patterns.
+/// @param itemSet Specifies which pasteboard items by their position. Nil means all items.
+/// @param completionHandler Receives which patterns and values were detected per item specified,
+///                          or an error.
+- (void)detectValuesForPatterns:(NSSet<UIPasteboardDetectionPattern> *)patterns
+                      inItemSet:(NSIndexSet * _Nullable)itemSet
+              completionHandler:(void(^)(NSArray<NSDictionary<UIPasteboardDetectionPattern, id> *> * _Nullable,
+                                         NSError * _Nullable))completionHandler NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0));
+
 @end
 
 // Notification
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPencilInteraction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPencilInteraction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPencilInteraction.h	2020-05-02 22:40:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPencilInteraction.h	2020-06-18 10:43:29.000000000 -0400
@@ -34,6 +34,7 @@
 UIKIT_EXTERN API_AVAILABLE(ios(12.1)) API_UNAVAILABLE(watchos, tvos) @interface UIPencilInteraction : NSObject <UIInteraction>
 
 @property (class, nonatomic, readonly) UIPencilPreferredAction preferredTapAction;
+@property (class, nonatomic, readonly) BOOL prefersPencilOnlyDrawing;
 
 @property (nonatomic, weak, nullable) id <UIPencilInteractionDelegate> delegate;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerInteraction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerInteraction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerInteraction.h	2020-05-02 22:40:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerInteraction.h	2020-06-18 10:43:30.000000000 -0400
@@ -6,7 +6,6 @@
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
-
 #import <Foundation/Foundation.h>
 #import <UIKit/UIInteraction.h>
 #import <UIKit/UIPointerRegion.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerLockState.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerLockState.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerLockState.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerLockState.h	2020-06-18 10:43:29.000000000 -0400
@@ -0,0 +1,45 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIPointerLockState.h>)
+//
+//  UIPointerLockState.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIScene.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos)
+@interface UIPointerLockState : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/*!
+ * @abstract The status of the pointer lock for this scene as determined by the system.
+ * The preferred pointer lock value specified by a view controller is only a request, which may or may not be honored.
+ * This property is key-value observable and UIPointerLockState.didChangeNotification is posted when it changes.
+ */
+@property (nonatomic, readonly, getter=isLocked) BOOL locked;
+
+@end
+
+@interface UIScene (PointerLockState)
+
+@property (nonatomic, readonly, nullable) UIPointerLockState *pointerLockState API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+
+@end
+
+/*!
+ * @abstract A notification that is posted when UIPointerLockState.locked changes values for a scene.
+ * It contains the related UIScene in the user info dictionary of the notification.
+ */
+UIKIT_EXTERN NSNotificationName const UIPointerLockStateDidChangeNotification NS_SWIFT_NAME(UIPointerLockState.didChangeNotification) API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+UIKIT_EXTERN NSString *const UIPointerLockStateSceneUserInfoKey NS_SWIFT_NAME(UIPointerLockState.sceneUserInfoKey)API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPointerLockState.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerRegion.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerRegion.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerRegion.h	2020-05-02 22:40:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerRegion.h	2020-06-18 10:43:28.000000000 -0400
@@ -6,7 +6,6 @@
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
-
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
 #import <CoreGraphics/CGGeometry.h>
@@ -32,7 +31,6 @@
 
 NS_ASSUME_NONNULL_END
 
-
 #else
 #import <UIKitCore/UIPointerRegion.h>
 #endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerStyle.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerStyle.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerStyle.h	2020-03-07 02:32:24.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPointerStyle.h	2020-06-18 10:43:27.000000000 -0400
@@ -6,7 +6,6 @@
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
-
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
 #import <UIKit/UIGeometry.h>
@@ -130,7 +129,6 @@
 
 NS_ASSUME_NONNULL_END
 
-
 #else
 #import <UIKitCore/UIPointerStyle.h>
 #endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPreviewParameters.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPreviewParameters.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPreviewParameters.h	2020-05-02 22:40:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPreviewParameters.h	2020-06-18 10:43:27.000000000 -0400
@@ -37,6 +37,10 @@
  */
 @property (nonatomic, copy, nullable) UIBezierPath *visiblePath;
 
+/* Bezier path to be used to draw the preview's shadow. If nil, the visiblePath is used.
+ */
+@property (nonatomic, copy, nullable) UIBezierPath *shadowPath API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+
 /* The background color that the preview draws behind the specified view.
  * Set this to `nil` to reset to the default value.
  */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInteractionController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInteractionController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInteractionController.h	2020-03-06 13:50:05.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintInteractionController.h	2020-06-18 10:43:30.000000000 -0400
@@ -49,8 +49,8 @@
 
 @property(nullable,nonatomic,strong) UIPrintPageRenderer *printPageRenderer;  // calls class to render each page
 @property(nullable,nonatomic,strong) UIPrintFormatter    *printFormatter;     // uses a single formatter to fill the pages
-@property(nullable,nonatomic,copy)   id                   printingItem;       // single NSData, NSURL, UIImage, ALAsset
-@property(nullable,nonatomic,copy)   NSArray             *printingItems;      // array of NSData, NSURL, UIImage, ALAsset. does not support page range
+@property(nullable,nonatomic,copy)   id                   printingItem;       // single NSData, NSURL, UIImage
+@property(nullable,nonatomic,copy)   NSArray             *printingItems;      // array of NSData, NSURL, UIImage. does not support page range
 
 - (BOOL)presentAnimated:(BOOL)animated completionHandler:(nullable UIPrintInteractionCompletionHandler)completion;                                                // iPhone
 - (BOOL)presentFromRect:(CGRect)rect inView:(UIView *)view animated:(BOOL)animated completionHandler:(nullable UIPrintInteractionCompletionHandler)completion;    // iPad
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneOptions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneOptions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneOptions.h	2020-03-06 13:48:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneOptions.h	2020-06-18 10:50:06.000000000 -0400
@@ -72,9 +72,20 @@
 
 #pragma mark - UISceneActivationRequestOptions
 // This object is created by your application and passed with a UISceneSession activation request
+
+typedef NS_ENUM(NSInteger, UISceneCollectionJoinBehavior) {
+    UISceneCollectionJoinBehaviorAutomatic, // The scene follows system preferences for joining collections.
+    UISceneCollectionJoinBehaviorPreferred, // If requestingScene is set, add the new scene to its collection and activate it. Otherwise attempt to join a compatible collection.
+    UISceneCollectionJoinBehaviorDisallowed, // Create a new collection for the scene, ignoring system preferences.
+    UISceneCollectionJoinBehaviorPreferredWithoutActivating, // If requestingScene is set, add the new scene without deactivating the requestingScene. Otherwise behaves the same as preferrred. For example, in Catalyst this could be used to open a link in a new tab in the background.
+}  API_AVAILABLE(macCatalyst(10.14)) API_UNAVAILABLE(ios, watchos, tvos);
+
 UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UISceneActivationRequestOptions : NSObject
 // Informs the system the interface instance the user interacted with to create the new interface for the purposes of system navigation.
 @property (nullable, nonatomic, readwrite, strong) UIScene *requestingScene;
+
+// A scene collection is a group of scenes that display together. In Catalyst, this is used to add windows to an NSWindowTabGroup.
+@property (nonatomic, readwrite) UISceneCollectionJoinBehavior collectionJoinBehavior  API_AVAILABLE(macCatalyst(10.14)) API_UNAVAILABLE(ios, watchos, tvos);
 @end
 
 #pragma mark - UISceneDestructionRequestOptions
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneSession.h	2020-05-02 22:40:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneSession.h	2020-06-18 10:43:31.000000000 -0400
@@ -18,7 +18,7 @@
 // creates a UISceneConfiguration instance from your Info.plist using the name & system type provided.
 // If nil is provided for the name, the first matching instance of the provided sessionType is used.
 // If no matching name is found, or no descriptions of the provided sessionType exist in your Info.plist,
-// then an instance with a nil canvasSubclass, delegateClass, and storyboard is returned.
+// then an instance with a nil sceneSubclass, delegateClass, and storyboard is returned.
 // The name parameter passed in is used to lookup a predefined configuration from your app's Info.plist.
 // the returned UISceneConfiguration instance is not guarenteed to share the value of the parameter.
 + (instancetype)configurationWithName:(nullable NSString *)name sessionRole:(UISceneSessionRole)sessionRole;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenEdgePanGestureRecognizer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenEdgePanGestureRecognizer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenEdgePanGestureRecognizer.h	2020-05-02 22:40:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreenEdgePanGestureRecognizer.h	2020-06-18 10:43:31.000000000 -0400
@@ -13,7 +13,7 @@
 /*! This subclass of UIPanGestureRecognizer only recognizes if the user slides their finger
     in from the bezel on the specified edge. */
 UIKIT_EXTERN API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(tvos) @interface UIScreenEdgePanGestureRecognizer : UIPanGestureRecognizer
-@property (readwrite, nonatomic, assign) UIRectEdge edges; //< The edges on which this gesture recognizes, relative to the current interface orientation
+@property (readwrite, nonatomic, assign) UIRectEdge edges; // The edges on which this gesture recognizes, relative to the current interface orientation
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScribbleInteraction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScribbleInteraction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScribbleInteraction.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScribbleInteraction.h	2020-06-18 10:48:47.000000000 -0400
@@ -0,0 +1,84 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIScribbleInteraction.h>)
+//
+//  UIScribbleInteraction.h
+//  UIKit
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <UIKit/UIInteraction.h>
+#import <UIKit/UITextInput.h>
+
+@protocol UIScribbleInteractionDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+    @abstract An interaction that allows customizing the behavior of Scribble on text input views, or suppress it entirely in specific cases.
+    By default, Scribble allows the user to enter text by handwriting directly into any view that implements UITextInput and is editable. In apps with customized text fields, you can use UIScribbleInteraction's delegate callbacks to optimize the UI for a better writing experience. For example, you might want to hide custom placeholders when writing begins, or request delaying focusing the field if it moves when gaining focus.
+    In some cases it is necessary to suppress Scribble, for example if a text view also supports drawing with Apple Pencil. You may also need to suppress Scribble in views that handle Pencil events directly, like a drawing canvas, since nearby text fields could take over the Pencil events for writing.
+ */
+UIKIT_EXTERN API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos) @interface UIScribbleInteraction : NSObject <UIInteraction>
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)initWithDelegate:(id<UIScribbleInteractionDelegate>)delegate NS_DESIGNATED_INITIALIZER;
+
+/*!
+    @abstract The delegate for the interaction, specified on init.
+ */
+@property (nonatomic, weak, nullable, readonly) id<UIScribbleInteractionDelegate> delegate;
+
+/*!
+    @abstract: Indicates if the user is actively writing. It will be set to YES in between calls to scribbleInteractionWillBeginWriting: and scribbleInteractionDidFinishWriting:
+*/
+@property (nonatomic, readonly, getter=isHandlingWriting) BOOL handlingWriting;
+
+/*!
+    @abstract A readonly class property that indicates the user is likely to use Apple Pencil and Scribble to enter text instead of the keyboard. In this case it is recommended to adjust the layout of UI elements that are not optimal for direct handwriting input. For example, small or resizable text fields that expect more than a few words could be made taller and reserve some whitespace at the bottom.
+ */
+@property (nonatomic, readonly, class, getter=isPencilInputExpected) BOOL pencilInputExpected;
+
+@end
+
+API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIScribbleInteractionDelegate <NSObject>
+
+@optional
+ 
+/*!
+    @abstract Allows the delegate to prevent Scribble from starting at a specific location in the view. If not implemented, defaults to YES.
+    You can use this callback to temporarily suppress Scribble in text input views if your app supports drawing over text or other special interaction when using Apple Pencil. In cases like this, it's recommended to provide a UI affordance for the user to toggle between drawing and handwriting.
+    This callback can also return NO for views that handle Pencil events directly, like a drawing canvas, since nearby text fields could take over the Pencil events for writing.
+    @param interaction The interaction asking if it can begin handling user input.
+    @param location The location in the interaction's view coordinate system.
+    @return Return NO to disallow writing at the specified location.
+ */
+- (BOOL)scribbleInteraction:(UIScribbleInteraction *)interaction shouldBeginAtLocation:(CGPoint)location NS_SWIFT_NAME(scribbleInteraction(_:shouldBeginAt:));
+
+/*!
+    @abstract Allow the delegate to delay focusing (making first responder) the text input view. Normally, Scribble will focus the target input as soon as the user begins writing, but if you return YES from this callback, it will wait until the user makes a brief pause. This is useful in cases where the text input view will shift or transform when becoming first responder, which can be disruptive to a user trying to handwrite into it.
+    Wherever possible it is preferable to adjust the UI behavior to avoid the layout changes, and only use delayed focus as a last resort, since transcription will happen all at once instead of incrementally.
+    @param interaction The interaction asking about delaying focus.
+    @return Return YES to delay focusing the text input.
+ */
+- (BOOL)scribbleInteractionShouldDelayFocus:(UIScribbleInteraction *)interaction;
+
+/*!
+    @abstract Will be called when the user begins writing into the interaction's view. This call will always be paired with a corresponding call to scribbleInteractionDidFinishWriting:. It is recommended to use this call to hide custom placeholders or other UI elements that can interfere with writing.
+    @param interaction The interaction notifying about writing state changes.
+ */
+- (void)scribbleInteractionWillBeginWriting:(UIScribbleInteraction *)interaction;
+
+/*!
+    @abstract Will be called when the user finished writing into the interaction's view, after the last word has been transcribed and committed.
+    @param interaction The interaction notifying about writing state changes.
+*/
+- (void)scribbleInteractionDidFinishWriting:(UIScribbleInteraction *)interaction;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIScribbleInteraction.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchController.h	2020-03-06 13:48:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchController.h	2020-06-18 10:48:44.000000000 -0400
@@ -27,10 +27,15 @@
 - (void)presentSearchController:(UISearchController *)searchController;
 @end
 
+@protocol UISearchSuggestion;
+
 @protocol UISearchResultsUpdating <NSObject>
 @required
 // Called when the search bar's text or scope has changed or when the search bar becomes first responder.
 - (void)updateSearchResultsForSearchController:(UISearchController *)searchController;
+@optional
+// Called when user selects one of the search suggestion buttons displayed under the keyboard on tvOS.
+- (void)updateSearchResultsForSearchController:(nonnull UISearchController *)searchController selectingSearchSuggestion:(nonnull id<UISearchSuggestion>)searchSuggestion API_AVAILABLE(tvos(14.0)) API_UNAVAILABLE(ios, watchos);
 @end
 
 UIKIT_EXTERN API_AVAILABLE(ios(8.0)) @interface UISearchController : UIViewController <UIViewControllerTransitioningDelegate, UIViewControllerAnimatedTransitioning>
@@ -84,6 +89,13 @@
  will change the UISearchController's automaticallyShowsScopeBar property to NO.
  */
 @property (nonatomic) BOOL automaticallyShowsScopeBar API_AVAILABLE(ios(13.0)); // Defaults to YES
+
+// List of search hint objects to be displayed under keyboard on tvOS. Assigning with new array immediately updates the list on screen. This becomes nil once user selects one of the hints.
+@property (nonatomic, copy, nullable) NSArray<id<UISearchSuggestion>> *searchSuggestions API_AVAILABLE(tvos(14.0)) API_UNAVAILABLE(ios, watchos);
+
+// A scroll view this search controller tracks to scroll its view elements with. Set this property to the full screen scroll view in your results view on the results view controller, if one exists. If search controller is embedded inside a tab controller, this will forward the scroll view to the tab controller as `tabBarObservedScrollView`.
+@property(nullable, nonatomic, strong) UIScrollView *searchControllerObservedScrollView API_AVAILABLE(tvos(14.0)) API_UNAVAILABLE(ios, watchos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchSuggestion.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchSuggestion.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchSuggestion.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISearchSuggestion.h	2020-06-18 10:43:30.000000000 -0400
@@ -0,0 +1,68 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UISearchSuggestion.h>)
+//
+//  UISearchSuggestion.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIImage;
+
+UIKIT_CLASS_AVAILABLE_TVOS_ONLY(14.0)
+@protocol UISearchSuggestion <NSObject>
+
+/// The localized suggestion that will be displayed as the search string
+@property (nonatomic, readonly, nullable) NSString *localizedSuggestion;
+
+@optional
+/// The localized description used as accessibility string
+@property (nonatomic, readonly, nullable) NSString *localizedDescription;
+
+/// Icon that represents this search suggestion item
+@property (nonatomic, readonly, nullable) UIImage *iconImage;
+
+@end
+
+/// A concrete container for search suggestion string and optional image and associated information for providing shortcuts in search experience on tvOS.
+UIKIT_CLASS_AVAILABLE_TVOS_ONLY(14.0)
+@interface UISearchSuggestionItem : NSObject <UISearchSuggestion>
+
+/// Returns a new search suggestion object with a specified suggestion string.
++ (instancetype)suggestionWithLocalizedSuggestion:(NSString *)suggestion NS_SWIFT_UNAVAILABLE("Use init(string suggestionString: String) instead.");
+
+/// Returns a new search suggestion object with a specified suggestion string and a description string.
++ (instancetype)suggestionWithLocalizedSuggestion:(NSString *)suggestion descriptionString:(nullable NSString *)description NS_SWIFT_UNAVAILABLE("Use init(string suggestionString: String, descriptionString: String?) instead.");
+
+/// Returns a new search suggestion object with a specified suggestion string, description string, and a search icon image.
++ (instancetype)suggestionWithLocalizedSuggestion:(NSString *)suggestion descriptionString:(nullable NSString *)description iconImage:(nullable UIImage *)iconImage NS_SWIFT_UNAVAILABLE("Use init(string suggestionString: String, descriptionString: String?, iconImage: UIImage?) instead.");
+
+/// Initializes a search suggestion object with a specified search suggestion string.
+- (instancetype)initWithLocalizedSuggestion:(NSString *)suggestion;
+
+/// Initializes a search suggestion object with a specified search suggestion string and a description string.
+- (instancetype)initWithLocalizedSuggestion:(NSString *)suggestion localizedDescription:(nullable NSString *)description;
+
+/// Initializes a search suggestion object with a specified search suggestion string, a description string, and a search icon image.
+- (instancetype)initWithLocalizedSuggestion:(NSString *)suggestion localizedDescription:(nullable NSString *)description iconImage:(nullable UIImage *)iconImage;
+
+/// The localized suggestion that will be displayed as the search string
+@property (nonatomic, readonly, nullable) NSString *localizedSuggestion;
+
+/// The localized description used as accessibility string
+@property (nonatomic, readonly, nullable) NSString *localizedDescription;
+
+/// Icon that represents this search suggestion item
+@property (nonatomic, readonly, nullable) UIImage *iconImage;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UISearchSuggestion.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h	2020-03-06 13:48:28.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h	2020-06-12 22:52:52.000000000 -0400
@@ -41,7 +41,23 @@
 
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) @interface UISegmentedControl : UIControl <NSCoding>
 
-- (instancetype)initWithItems:(nullable NSArray *)items; // items can be NSStrings or UIImages. control is automatically sized to fit content
+- (instancetype)initWithFrame:(CGRect)frame NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
+/// Initializes the segmented control with the given items. Items may be NSStrings, UIImages, or (as of iOS 14.0) UIActions. When constructing from a UIAction segments will prefer images over titles when both are provided. The segmented control is automatically sized to fit content.
+- (instancetype)initWithItems:(nullable NSArray *)items NS_DESIGNATED_INITIALIZER;
+
+/// Initializes the segmented control with the given frame and segments constructed from the given UIActions. Segments will prefer images over titles when both are provided. Selecting a segment calls UIAction.actionHandler as well as handlers for the ValueChanged and PrimaryActionTriggered control events.
+- (instancetype)initWithFrame:(CGRect)frame actions:(NSArray<UIAction *> *)actions API_AVAILABLE(ios(14.0));
+
+/// Insert a segment with the given action at the given index. Segments will prefer images over titles when both are provided. When the segment is selected UIAction.actionHandler is called. If a segment already exists with the action's identifier that segment will either be updated (if the index is the same) or it will be removed (if different).
+- (void)insertSegmentWithAction:(UIAction *)action atIndex:(NSUInteger)segment animated:(BOOL)animated API_AVAILABLE(ios(14.0));
+/// Reconfigures the given segment with this action. Segments will prefer images over titles when both are provided. When the segment is selected UIAction.actionHandler is called. UIAction.identifier must either match the action of the existing segment at this index, or be unique within all actions associated with the segmented control, or this method will assert.
+- (void)setAction:(UIAction *)action forSegmentAtIndex:(NSUInteger)segment API_AVAILABLE(ios(14.0));
+/// Fetch the action for the given segment, if one has been assigned to that segment
+- (nullable UIAction *)actionForSegmentAtIndex:(NSUInteger)segment API_AVAILABLE(ios(14.0));
+/// Returns the index of the segment associated with the given actionIdentifier, or NSNotFound if the identifier could not be found.
+- (NSInteger)segmentIndexForActionIdentifier:(UIActionIdentifier)actionIdentifier API_AVAILABLE(ios(14.0));
 
 @property(nonatomic) UISegmentedControlStyle segmentedControlStyle API_DEPRECATED("The segmentedControlStyle property no longer has any effect", ios(2.0, 7.0)) API_UNAVAILABLE(tvos);
 @property(nonatomic,getter=isMomentary) BOOL momentary;             // if set, then we don't keep showing selected state after tracking ends. default is NO
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISelectionFeedbackGenerator.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISelectionFeedbackGenerator.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISelectionFeedbackGenerator.h	2020-05-02 22:40:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISelectionFeedbackGenerator.h	2020-06-18 10:43:27.000000000 -0400
@@ -11,7 +11,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // UISelectionFeedbackGenerator is used to give user feedback when a selection changes
-UIKIT_CLASS_AVAILABLE_IOS_ONLY(10_0) @interface UISelectionFeedbackGenerator : UIFeedbackGenerator
+UIKIT_EXTERN API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(tvos, watchos) @interface UISelectionFeedbackGenerator : UIFeedbackGenerator
 
 /// call when the selection changes (not on initial selection)
 - (void)selectionChanged;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2020-05-02 22:40:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2020-06-12 22:52:52.000000000 -0400
@@ -15,9 +15,18 @@
 
 typedef NS_ENUM(NSInteger, UISplitViewControllerDisplayMode) {
     UISplitViewControllerDisplayModeAutomatic,
-    UISplitViewControllerDisplayModePrimaryHidden,
-    UISplitViewControllerDisplayModeAllVisible,
-    UISplitViewControllerDisplayModePrimaryOverlay,
+    UISplitViewControllerDisplayModeSecondaryOnly,
+    UISplitViewControllerDisplayModeOneBesideSecondary, // Two tiled columns. Leading will be UISplitViewControllerColumnSupplementary for UISplitViewControllerStyleTripleColumn, Primary otherwise
+    UISplitViewControllerDisplayModeOneOverSecondary, // Supplementary column overlaid on Secondary column for UISplitViewControllerStyleTripleColumn, Primary overlaid otherwise
+    
+    // For triple-column style only. Three different ways to lay out primary, supplementary, and secondary columns with the secondary more or less visible, and an additional layout that hides the secondary.
+    UISplitViewControllerDisplayModeTwoBesideSecondary NS_ENUM_AVAILABLE_IOS(14_0), // All three columns fully displayed side-by-side and interactive
+    UISplitViewControllerDisplayModeTwoOverSecondary NS_ENUM_AVAILABLE_IOS(14_0), // primary and supplementary columns side-by-side in overlay on top of partially visible detail column (detail column has dimming view). For widths too narrow to see much of the detail when the primary and supplementary columns are tiled.
+    UISplitViewControllerDisplayModeTwoDisplaceSecondary NS_ENUM_AVAILABLE_IOS(14_0), // primary, supplementary and detail columns side-by-side, but the dimmed, noninteractive detail has been displaced toward and cropped on the trailing edge. For wider widths than in TwoOverSecondary but still too narrow for TwoBesideSecondary
+
+    UISplitViewControllerDisplayModePrimaryHidden API_DEPRECATED_WITH_REPLACEMENT("UISplitViewControllerDisplayModeSecondaryOnly", ios(8.0, 14.0)) = UISplitViewControllerDisplayModeSecondaryOnly,
+    UISplitViewControllerDisplayModeAllVisible API_DEPRECATED_WITH_REPLACEMENT("UISplitViewControllerDisplayModeOneBesideSecondary", ios(8.0, 14.0)) = UISplitViewControllerDisplayModeOneBesideSecondary,
+    UISplitViewControllerDisplayModePrimaryOverlay API_DEPRECATED_WITH_REPLACEMENT("UISplitViewControllerDisplayModeOneOverSecondary", ios(8.0, 14.0)) = UISplitViewControllerDisplayModeOneOverSecondary,
 } API_AVAILABLE(ios(8.0));
 
 typedef NS_ENUM(NSInteger, UISplitViewControllerPrimaryEdge) {
@@ -30,14 +39,79 @@
     UISplitViewControllerBackgroundStyleSidebar,
 } API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos);
 
+typedef NS_ENUM(NSInteger, UISplitViewControllerStyle) {
+    UISplitViewControllerStyleUnspecified,
+    UISplitViewControllerStyleDoubleColumn,
+    UISplitViewControllerStyleTripleColumn,
+} API_AVAILABLE(ios(14.0));
+
+typedef NS_ENUM(NSInteger, UISplitViewControllerColumn) {
+    UISplitViewControllerColumnPrimary,
+    UISplitViewControllerColumnSupplementary, // Valid for UISplitViewControllerStyleTripleColumn only
+    UISplitViewControllerColumnSecondary,
+    UISplitViewControllerColumnCompact, // If a vc is set for this column, it will be used when the UISVC is collapsed, instead of stacking the vc’s for the Primary, Supplementary, and Secondary columns
+} API_AVAILABLE(ios(14.0));
+
+typedef NS_ENUM(NSInteger, UISplitViewControllerSplitBehavior) {
+    UISplitViewControllerSplitBehaviorAutomatic,
+    UISplitViewControllerSplitBehaviorTile,
+    UISplitViewControllerSplitBehaviorOverlay,
+    UISplitViewControllerSplitBehaviorDisplace,
+} API_AVAILABLE(ios(14.0));
+
+// Allowed displayModes depend on the splitBehavior
+// Tile behavior allows SecondaryOnly, OneBesideSecondary, and TwoBesideSecondary display modes
+// Overlay behavior allows SecondaryOnly, OneOverSecondary, and TwoOverSecondary display modes
+// Displace behavior allows SecondaryOnly, OneBesideSecondary, and TwoDisplaceSecondary display modes
 // This constant can be used with any sizing-related `UISplitViewController` properties to get the default system behavior.
 UIKIT_EXTERN CGFloat const UISplitViewControllerAutomaticDimension API_AVAILABLE(ios(8.0));
+UIKIT_EXTERN CGFloat const UISplitViewControllerAutomaticSupplementaryFillDimension API_AVAILABLE(ios(14.0)); // Use when you want the supplementary column to cover the secondary column. Only valid for preferredSupplementaryColumnWidthFraction
 
 UIKIT_EXTERN API_AVAILABLE(ios(3.2)) @interface UISplitViewController : UIViewController
 
-@property (nonatomic, copy) NSArray<__kindof UIViewController *> *viewControllers;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithStyle:(UISplitViewControllerStyle)style NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0));
+@property(nonatomic, readonly) UISplitViewControllerStyle style API_AVAILABLE(ios(14.0)); // For information only, will not be called from UIKit code
 @property (nullable, nonatomic, weak) id <UISplitViewControllerDelegate> delegate;
 
+// Default NO. The secondary-only shortcut button is applicable only for UISplitViewControllerStyleTripleColumn
+@property(nonatomic) BOOL showsSecondaryOnlyButton API_AVAILABLE(ios(14.0));
+
+// Controls allowed display modes
+@property(nonatomic) UISplitViewControllerSplitBehavior preferredSplitBehavior API_AVAILABLE(ios(14.0)); // default Automatic, actual behavior will be determined by width buckets and view aspect ration
+@property(nonatomic, readonly) UISplitViewControllerSplitBehavior splitBehavior API_AVAILABLE(ios(14.0));
+
+- (void)setViewController:(nullable UIViewController *)vc forColumn:(UISplitViewControllerColumn)column API_AVAILABLE(ios(14.0)); // If the vc is not a UINavigationController, one will be created, except for UISplitViewControllerColumnCompact.
+- (nullable __kindof UIViewController *)viewControllerForColumn:(UISplitViewControllerColumn)column API_AVAILABLE(ios(14.0));
+
+/*
+-hideColumn: and -showColumn: do not accept the Compact column
+Collapsed:
+   -hideColumn:
+       always ignored for the Primary column, or if the requested column is not on top;
+       otherwise the column is popped
+   -showColumn:
+       pushes the column (and any intervening columns) if the column is not in the stack;
+       does nothing if the column is on top;
+       pops any covering columns if the column is in the stack but not on top
+Expanded:
+   -hideColumn:
+       ignored for the Secondary column;
+       ignored when the column is not visible in the current displayMode;
+       otherwise animates to the nearest displayMode where the column is not visible
+   -showColumn:
+       ignored for the Secondary column;
+       ignored when the column is already visible in the current displayMode;
+       otherwise animates to the nearest displayMode where the column is visible
+
+If an animation is started due to -show/hideColumn:, the transitionCoordinator for the UISplitViewController is available following the -show/hideColumn: message.
+*/
+- (void)hideColumn:(UISplitViewControllerColumn)column API_AVAILABLE(ios(14.0));
+- (void)showColumn:(UISplitViewControllerColumn)column API_AVAILABLE(ios(14.0));
+
+@property (nonatomic, copy) NSArray<__kindof UIViewController *> *viewControllers; // -setViewController:forColumn:/-viewControllerForColumn: recommended for column-style UISplitViewController
+
 // If 'YES', hidden view can be presented and dismissed via a swipe gesture. Defaults to 'YES'.
 @property (nonatomic) BOOL presentsWithGesture API_AVAILABLE(ios(5.1));
 
@@ -65,6 +139,13 @@
 // The current primary view controller's column width.
 @property(nonatomic,readonly) CGFloat primaryColumnWidth API_AVAILABLE(ios(8.0));
 
+// Same as the "Primary" versions but applying to the Supplementary column for the triple-column style UISplitViewController
+@property(nonatomic, assign) CGFloat preferredSupplementaryColumnWidthFraction API_AVAILABLE(ios(14.0));
+@property(nonatomic, assign) CGFloat minimumSupplementaryColumnWidth API_AVAILABLE(ios(14.0));
+@property(nonatomic, assign) CGFloat maximumSupplementaryColumnWidth API_AVAILABLE(ios(14.0));
+
+@property(nonatomic, readonly) CGFloat supplementaryColumnWidth API_AVAILABLE(ios(14.0));
+
 // The edge of the UISplitViewController where the primary view controller should be positioned
 @property(nonatomic) UISplitViewControllerPrimaryEdge primaryEdge API_AVAILABLE(ios(11.0), tvos(11.0)); // default: UISplitViewControllerPrimaryEdgeLeading
 
@@ -138,6 +219,12 @@
 // (This method is only called on the leftmost view controller and only discriminates portrait from landscape.)
 - (BOOL)splitViewController:(UISplitViewController *)svc shouldHideViewController:(UIViewController *)vc inOrientation:(UIInterfaceOrientation)orientation  API_DEPRECATED_WITH_REPLACEMENT("preferredDisplayMode", ios(5.0, 8.0)) API_UNAVAILABLE(tvos);
 
+- (UISplitViewControllerColumn)splitViewController:(UISplitViewController *)svc topColumnForCollapsingToProposedTopColumn:(UISplitViewControllerColumn)proposedTopColumn API_AVAILABLE(ios(14.0));
+- (UISplitViewControllerDisplayMode)splitViewController:(UISplitViewController *)svc displayModeForExpandingToProposedDisplayMode:(UISplitViewControllerDisplayMode)proposedDisplayMode API_AVAILABLE(ios(14.0));
+- (void)splitViewControllerDidCollapse:(UISplitViewController *)svc API_AVAILABLE(ios(14.0));
+- (void)splitViewControllerDidExpand:(UISplitViewController *)svc API_AVAILABLE(ios(14.0));
+- (void)splitViewController:(UISplitViewController *)svc willShowColumn:(UISplitViewControllerColumn)column API_AVAILABLE(ios(14.0));
+- (void)splitViewController:(UISplitViewController *)svc willHideColumn:(UISplitViewControllerColumn)column API_AVAILABLE(ios(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h	2020-05-02 22:40:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h	2020-06-18 10:43:29.000000000 -0400
@@ -13,6 +13,12 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NS_ENUM(NSInteger, UISwitchStyle) {
+    UISwitchStyleAutomatic = 0,  // The style most appropriate to the current UIUserInterfaceIdiom
+    UISwitchStyleCheckbox,       // The AppKit-style checkbox — only supported for Catalyst in the Mac idiom
+    UISwitchStyleSliding         // The on/off sliding style switch — classic iOS appearance.
+} API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
+
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) API_UNAVAILABLE(tvos) @interface UISwitch : UIControl <NSCoding>
 
 @property(nullable, nonatomic, strong) UIColor *onTintColor API_AVAILABLE(ios(5.0)) UI_APPEARANCE_SELECTOR;
@@ -21,9 +27,20 @@
 @property(nullable, nonatomic, strong) UIImage *onImage API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
 @property(nullable, nonatomic, strong) UIImage *offImage API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
 
+/// The title displayed alongside the switch, positioned appropriately for the @c UIUserInterfaceIdiom.
+/// @note This property is only supported for Catalyst in the Mac idiom.
+@property(nullable, nonatomic, copy) NSString *title API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
+
+/// The switch's display style. This property always returns a concrete, resolved style (never UISwitchStyleAutomatic).
+@property(nonatomic, readonly) UISwitchStyle style API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
+
+/// Request a style for the switch. If the style changed, then the switch may resize.
+@property(nonatomic) UISwitchStyle preferredStyle API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
+
 @property(nonatomic,getter=isOn) BOOL on;
 
 - (instancetype)initWithFrame:(CGRect)frame NS_DESIGNATED_INITIALIZER;      // This class enforces a size appropriate for the control, and so the frame size is ignored.
+
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
 - (void)setOn:(BOOL)on animated:(BOOL)animated; // does not send action
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2020-05-02 22:37:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2020-06-12 22:52:51.000000000 -0400
@@ -17,6 +17,7 @@
 #import <UIKit/UIDataSourceTranslating.h>
 #import <UIKit/UISpringLoadedInteractionSupporting.h>
 #import <UIKit/UIDropInteraction.h>
+#import <UIKit/UIContextMenuInteraction.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -55,8 +56,6 @@
 @class UITableView, UINib, UITableViewHeaderFooterView, UIVisualEffect;
 @protocol UITableViewDataSource, UITableViewDataSourcePrefetching;
 @class UIDragItem, UIDragPreviewParameters, UIDragPreviewTarget, UITableViewDropProposal, UITableViewPlaceholder, UITableViewDropPlaceholder;
-@class UIContextMenuConfiguration, UITargetedPreview;
-@protocol UIContextMenuInteractionCommitAnimating;
 @protocol UISpringLoadedInteractionContext, UIDragSession, UIDropSession;
 @protocol UITableViewDragDelegate, UITableViewDropDelegate, UITableViewDropCoordinator, UITableViewDropItem, UITableViewDropPlaceholderContext;
 
@@ -257,6 +256,24 @@
  */
 - (void)tableView:(UITableView *)tableView willPerformPreviewActionForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
 
+/*!
+ * @abstract Called when the table view is about to display a menu.
+ *
+ * @param tableView       This UITableView.
+ * @param configuration   The configuration of the menu about to be displayed.
+ * @param animator        Appearance animator. Add animations to run them alongside the appearance transition.
+ */
+- (void)tableView:(UITableView *)tableView willDisplayContextMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(nullable id<UIContextMenuInteractionAnimating>)animator API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+
+/*!
+ * @abstract Called when the table view's context menu interaction is about to end.
+ *
+ * @param tableView       This UITableView.
+ * @param configuration   Ending configuration.
+ * @param animator        Disappearance animator. Add animations to run them alongside the disappearance transition.
+ */
+- (void)tableView:(UITableView *)tableView willEndContextMenuInteractionWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(nullable id<UIContextMenuInteractionAnimating>)animator API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+
 @end
 
 UIKIT_EXTERN NSNotificationName const UITableViewSelectionDidChangeNotification;
@@ -297,6 +314,8 @@
 
 @property (nonatomic, strong, nullable) UIView *backgroundView API_AVAILABLE(ios(3.2)); // the background view will be automatically resized to track the size of the table view.  this will be placed as a subview of the table view behind all cells and headers/footers.  default may be non-nil for some devices.
 
+@property (nonatomic, readonly, nullable) UIContextMenuInteraction *contextMenuInteraction API_UNAVAILABLE(ios) API_UNAVAILABLE(watchos, tvos);
+
 // Info
 
 @property (nonatomic, readonly) NSInteger numberOfSections;
@@ -402,6 +421,9 @@
 
 @property (nonatomic) BOOL remembersLastFocusedIndexPath API_AVAILABLE(ios(9.0)); // defaults to NO. If YES, when focusing on a table view the last focused index path is focused automatically. If the table view has never been focused, then the preferred focused index path is used.
 
+// When enabled, the table view ensures that selection is automatically triggered when focus moves to a cell.
+@property (nonatomic) BOOL selectionFollowsFocus API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+
 // Drag & Drop
 
 // To enable intra-app drags on iPhone, set this to YES.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h	2020-05-02 22:38:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewCell.h	2020-06-12 22:52:53.000000000 -0400
@@ -16,6 +16,10 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class UIImage, UIColor, UILabel, UIImageView, UIButton, UITextField, UITableView, UILongPressGestureRecognizer;
+@class UICellConfigurationState;
+@class UIBackgroundConfiguration;
+@protocol UIContentConfiguration;
+@class UIListContentConfiguration;
 
 typedef NS_ENUM(NSInteger, UITableViewCellStyle) {
     UITableViewCellStyleDefault,	// Simple cell with text label and optional image view (behavior of UITableViewCell in iPhoneOS 2.x)
@@ -76,22 +80,50 @@
 - (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(nullable NSString *)reuseIdentifier API_AVAILABLE(ios(3.0)) NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
-// Content.  These properties provide direct access to the internal label and image views used by the table view cell.  These should be used instead of the content properties below.
-@property (nonatomic, readonly, strong, nullable) UIImageView *imageView API_AVAILABLE(ios(3.0));   // default is nil.  image view will be created if necessary.
+/// Returns the current configuration state for the cell.
+/// To add your own custom state(s), override the getter and call super to obtain an instance with the
+/// system properties set, then set your own custom states as desired.
+@property (nonatomic, readonly) UICellConfigurationState *configurationState API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Requests the cell update its configuration for its current state. This method is called automatically
+/// when the cell's `configurationState` may have changed, as well as in other circumstances where an
+/// update may be required. Multiple requests may be coalesced into a single update at the appropriate time.
+- (void)setNeedsUpdateConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Subclasses should override this method and update the cell's configuration using the state provided.
+/// This method should not be called directly, use `setNeedsUpdateConfiguration` to request an update.
+- (void)updateConfigurationUsingState:(UICellConfigurationState *)state API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Returns a default list content configuration for the cell's style.
+- (UIListContentConfiguration *)defaultContentConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Setting a content configuration replaces the existing contentView of the cell with a new content view instance from the configuration,
+/// or directly applies the configuration to the existing content view if the configuration is compatible with the existing content view type.
+/// The default value is nil. After a configuration has been set, setting this property to nil will replace the current content view with a new content view.
+@property (nonatomic, copy, nullable) id<UIContentConfiguration> contentConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+/// When YES, the cell will automatically call -updatedConfigurationForState: on its `contentConfiguration` when the cell's
+/// configuration state changes, and apply the updated configuration back to the cell. The default value is YES.
+@property (nonatomic) BOOL automaticallyUpdatesContentConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
 
-@property (nonatomic, readonly, strong, nullable) UILabel *textLabel API_AVAILABLE(ios(3.0));   // default is nil.  label will be created if necessary.
-@property (nonatomic, readonly, strong, nullable) UILabel *detailTextLabel API_AVAILABLE(ios(3.0)); // default is nil.  label will be created if necessary (and the current style supports a detail label).
-
-// If you want to customize cells by simply adding additional views, you should add them to the content view so they will be positioned appropriately as the cell transitions into and out of editing mode.
+// Custom subviews should be added to the content view.
 @property (nonatomic, readonly, strong) UIView *contentView;
 
-// Default is nil for cells in UITableViewStylePlain, and non-nil for UITableViewStyleGrouped. The 'backgroundView' will be added as a subview behind all other views.
-@property (nonatomic, strong, nullable) UIView *backgroundView;
+// These properties will always return nil when a non-nil `contentConfiguration` is set.
+@property (nonatomic, readonly, strong, nullable) UIImageView *imageView API_DEPRECATED("Use UIListContentConfiguration instead, this property will be deprecated in a future release.", ios(3.0, API_TO_BE_DEPRECATED));   // default is nil.  image view will be created if necessary.
+@property (nonatomic, readonly, strong, nullable) UILabel *textLabel API_DEPRECATED("Use UIListContentConfiguration instead, this property will be deprecated in a future release.", ios(3.0, API_TO_BE_DEPRECATED)); // default is nil.  label will be created if necessary.
+@property (nonatomic, readonly, strong, nullable) UILabel *detailTextLabel API_DEPRECATED("Use UIListContentConfiguration instead, this property will be deprecated in a future release.", ios(3.0, API_TO_BE_DEPRECATED)); // default is nil.  label will be created if necessary (and the current style supports a detail label).
+
+/// Setting a background configuration supersedes the cell's backgroundView, selectedBackgroundView, and multipleSelectionBackgroundView. The default value is nil.
+@property (nonatomic, copy, nullable) UIBackgroundConfiguration *backgroundConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+/// When YES, the cell will automatically call -updatedConfigurationForState: on its `backgroundConfiguration` when the cell's
+/// configuration state changes, and apply the updated configuration back to the cell. The default value is YES.
+@property (nonatomic) BOOL automaticallyUpdatesBackgroundConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
 
-// Default is nil for cells in UITableViewStylePlain, and non-nil for UITableViewStyleGrouped. The 'selectedBackgroundView' will be added as a subview directly above the backgroundView if not nil, or behind all other views. It is added as a subview only when the cell is selected. Calling -setSelected:animated: will cause the 'selectedBackgroundView' to animate in and out with an alpha fade.
+// Always nil when a non-nil `backgroundConfiguration` is set. The 'backgroundView' will be added as a subview behind all other views.
+@property (nonatomic, strong, nullable) UIView *backgroundView;
+// Always nil when a non-nil `backgroundConfiguration` is set. The 'selectedBackgroundView' will be added as a subview directly above the backgroundView if not nil, or behind all other views. It is added as a subview only when the cell is selected. Calling -setSelected:animated: will cause the 'selectedBackgroundView' to animate in and out with an alpha fade.
 @property (nonatomic, strong, nullable) UIView *selectedBackgroundView;
-
-// If not nil, takes the place of the selectedBackgroundView when using multiple selection.
+// Always nil when a non-nil `backgroundConfiguration` is set. If not nil, takes the place of the selectedBackgroundView when using multiple selection.
 @property (nonatomic, strong, nullable) UIView *multipleSelectionBackgroundView API_AVAILABLE(ios(5.0));
 
 @property (nonatomic, readonly, copy, nullable) NSString *reuseIdentifier;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h	2020-05-02 22:40:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableViewHeaderFooterView.h	2020-06-18 10:43:31.000000000 -0400
@@ -11,18 +11,57 @@
 #import <UIKit/UIKitDefines.h>
 #import <UIKit/UITableView.h>
 
-// Either the header or footer for a section
 NS_ASSUME_NONNULL_BEGIN
 
-UIKIT_EXTERN API_AVAILABLE(ios(6.0)) @interface UITableViewHeaderFooterView : UIView
+@class UIViewConfigurationState;
+@class UIBackgroundConfiguration;
+@protocol UIContentConfiguration;
+@class UIListContentConfiguration;
+
+UIKIT_EXTERN API_AVAILABLE(ios(6.0))
+@interface UITableViewHeaderFooterView : UIView
 
 - (instancetype)initWithReuseIdentifier:(nullable NSString *)reuseIdentifier NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
-@property (nonatomic, readonly, strong, nullable) UILabel *textLabel;
-@property (nonatomic, readonly, strong, nullable) UILabel *detailTextLabel; // only supported for headers in grouped style
+/// Returns the current configuration state for the header/footer.
+/// To add your own custom state(s), override the getter and call super to obtain an instance with the
+/// system properties set, then set your own custom states as desired.
+@property (nonatomic, readonly) UIViewConfigurationState *configurationState API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Requests the view update its configuration for its current state. This method is called automatically
+/// when the view's `configurationState` may have changed, as well as in other circumstances where an
+/// update may be required. Multiple requests may be coalesced into a single update at the appropriate time.
+- (void)setNeedsUpdateConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Subclasses should override this method and update the view's configuration using the state provided.
+/// This method should not be called directly, use `setNeedsUpdateConfiguration` to request an update.
+- (void)updateConfigurationUsingState:(UIViewConfigurationState *)state API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Returns a default list content configuration for the header/footer view's style.
+- (UIListContentConfiguration *)defaultContentConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// Setting a content configuration replaces the existing contentView of the header/footer with a new content view instance from the configuration,
+/// or directly applies the configuration to the existing content view if the configuration is compatible with the existing content view type.
+/// The default value is nil. After a configuration has been set, setting this property to nil will replace the current content view with a new content view.
+@property (nonatomic, copy, nullable) id<UIContentConfiguration> contentConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+/// When YES, the header/footer will automatically call -updatedConfigurationForState: on its `contentConfiguration` when the header/footer's
+/// configuration state changes, and apply the updated configuration back to the header/footer. The default value is YES.
+@property (nonatomic) BOOL automaticallyUpdatesContentConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
 
 @property (nonatomic, readonly, strong) UIView *contentView;
+
+// These properties will always return nil when a non-nil `contentConfiguration` is set.
+@property (nonatomic, readonly, strong, nullable) UILabel *textLabel API_DEPRECATED("Use UIListContentConfiguration instead, this property will be deprecated in a future release.", ios(6.0, API_TO_BE_DEPRECATED));
+@property (nonatomic, readonly, strong, nullable) UILabel *detailTextLabel API_DEPRECATED("Use UIListContentConfiguration instead, this property will be deprecated in a future release.", ios(6.0, API_TO_BE_DEPRECATED)); // only supported for headers in grouped style
+
+/// Setting a background configuration supersedes the header/footer's backgroundView. The default value is nil.
+@property (nonatomic, copy, nullable) UIBackgroundConfiguration *backgroundConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+/// When YES, the header/footer will automatically call -updatedConfigurationForState: on its `backgroundConfiguration` when the header/footer's
+/// configuration state changes, and apply the updated configuration back to the header/footer. The default value is YES.
+@property (nonatomic) BOOL automaticallyUpdatesBackgroundConfiguration API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+// This property is always nil when a non-nil `backgroundConfiguration` is set.
 @property (nonatomic, strong, nullable) UIView *backgroundView;
 
 @property (nonatomic, readonly, copy, nullable) NSString *reuseIdentifier;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h	2020-03-06 13:50:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextField.h	2020-06-12 22:52:50.000000000 -0400
@@ -21,10 +21,6 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class UIImage, UIImageView, UILabel, UIColor, UIButton;
-@class UITextFieldAtomBackgroundView;
-@class UITextFieldBackgroundView;
-@class UITextFieldBorderView;
-@class UITextFieldLabel;
 @class UITextInputTraits;
 @class UITextSelectionView;
 @class UITextInteractionAssistant;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextFormattingCoordinator.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextFormattingCoordinator.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextFormattingCoordinator.h	2020-05-02 22:40:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextFormattingCoordinator.h	2020-06-18 10:43:30.000000000 -0400
@@ -38,7 +38,7 @@
 - (void)setSelectedAttributes:(NSDictionary<NSAttributedStringKey, id> *)attributes
                    isMultiple:(BOOL)flag;
 
-// iOS Mac only, toggle standard Font Panel visibility for macOS.
+// On macOS only, will toggle standard system Font Panel visibility.
 + (void)toggleFontPanel:(id)sender;
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h	2020-03-07 02:32:27.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h	2020-06-18 10:43:30.000000000 -0400
@@ -41,8 +41,8 @@
 - (BOOL)textView:(UITextView *)textView shouldInteractWithURL:(NSURL *)URL inRange:(NSRange)characterRange interaction:(UITextItemInteraction)interaction API_AVAILABLE(ios(10.0));
 - (BOOL)textView:(UITextView *)textView shouldInteractWithTextAttachment:(NSTextAttachment *)textAttachment inRange:(NSRange)characterRange interaction:(UITextItemInteraction)interaction API_AVAILABLE(ios(10.0));
 
-- (BOOL)textView:(UITextView *)textView shouldInteractWithURL:(NSURL *)URL inRange:(NSRange)characterRange API_DEPRECATED_WITH_REPLACEMENT("textView:shouldInteractWithURL:inRange:forInteractionType:", ios(7.0, 10.0));
-- (BOOL)textView:(UITextView *)textView shouldInteractWithTextAttachment:(NSTextAttachment *)textAttachment inRange:(NSRange)characterRange API_DEPRECATED_WITH_REPLACEMENT("textView:shouldInteractWithTextAttachment:inRange:forInteractionType:", ios(7.0, 10.0));
+- (BOOL)textView:(UITextView *)textView shouldInteractWithURL:(NSURL *)URL inRange:(NSRange)characterRange API_DEPRECATED_WITH_REPLACEMENT("textView:shouldInteractWithURL:inRange:interaction:", ios(7.0, 10.0));
+- (BOOL)textView:(UITextView *)textView shouldInteractWithTextAttachment:(NSTextAttachment *)textAttachment inRange:(NSRange)characterRange API_DEPRECATED_WITH_REPLACEMENT("textView:shouldInteractWithTextAttachment:inRange:interaction:", ios(7.0, 10.0));
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h	2020-03-07 02:32:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h	2020-06-18 10:43:28.000000000 -0400
@@ -65,6 +65,13 @@
 + (UITraitCollection *)traitCollectionWithLegibilityWeight:(UILegibilityWeight)legibilityWeight API_AVAILABLE(ios(13.0), tvos(13.0), watchos(6.0));
 @property (nonatomic, readonly) UILegibilityWeight legibilityWeight API_AVAILABLE(ios(13.0), tvos(13.0), watchos(6.0)); // unspecified: UILegibilityWeightUnspecified
 
+/* This trait indicates whether the UI should have an 'active' appearance.
+ * On macOS, this varies based on window activation state.
+ * On other platforms, this is always .active.
+ */
++ (UITraitCollection *)traitCollectionWithActiveAppearance:(UIUserInterfaceActiveAppearance)userInterfaceActiveAppearance API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+@property (nonatomic, readonly) UIUserInterfaceActiveAppearance activeAppearance API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));  // unspecified: UIUserInterfaceActiveAppearanceUnspecified
+
 @end
 
 /*! Trait environments expose a trait collection that describes their environment. */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h	2020-05-02 22:40:46.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h	2020-06-18 10:42:12.000000000 -0400
@@ -154,6 +154,9 @@
 @property(nonatomic,readonly) BOOL canBecomeFocused API_AVAILABLE(ios(9.0)); // NO by default
 @property (readonly, nonatomic, getter=isFocused) BOOL focused API_AVAILABLE(ios(9.0));
 
+/// The identifier of the focus group that this view belongs to. If this is nil, subviews inherit their superview's focus group.
+ @property (nonatomic, readwrite, nullable) NSString *focusGroupIdentifier API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+
 @property (nonatomic) UISemanticContentAttribute semanticContentAttribute API_AVAILABLE(ios(9.0));
 
 // This method returns the layout direction implied by the provided semantic content attribute relative to the application-wide layout direction (as returned by UIApplication.sharedApplication.userInterfaceLayoutDirection).
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewConfigurationState.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewConfigurationState.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewConfigurationState.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewConfigurationState.h	2020-06-18 10:43:30.000000000 -0400
@@ -0,0 +1,38 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIViewConfigurationState.h>)
+//
+//  UIViewConfigurationState.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIConfigurationState.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UITraitCollection;
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
+@interface UIViewConfigurationState : NSObject <UIConfigurationState>
+
+/// Returns a new instance with the specified trait collection.
+- (instancetype)initWithTraitCollection:(UITraitCollection *)traitCollection NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, strong) UITraitCollection *traitCollection;
+
+@property (nonatomic, getter=isDisabled) BOOL disabled;
+@property (nonatomic, getter=isHighlighted) BOOL highlighted;
+@property (nonatomic, getter=isSelected) BOOL selected;
+@property (nonatomic, getter=isFocused) BOOL focused;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIViewConfigurationState.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h	2020-05-02 22:38:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h	2020-06-12 22:52:54.000000000 -0400
@@ -13,6 +13,7 @@
 #import <UIKit/UIStateRestoration.h>
 #import <UIKit/UITraitCollection.h>
 #import <UIKit/UIFocus.h>
+#import <UIKit/UIPointerLockState.h>
 
 /*
   UIViewController is a generic controller base class that manages a view.  It has methods that are called
@@ -601,6 +602,21 @@
 @end
 
 
+@interface UIViewController (UIPointerLockSupport)
+
+// Override to return a child view controller or nil. If non-nil, that view controller's preferred pointer lock value will be used. If nil, self is used. Whenever the return value changes, setNeedsUpdateOfPrefersPointerLocked() should be called.
+@property (nonatomic, readonly, nullable) UIViewController *childViewControllerForPointerLock API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+
+// Whether the pointer should be locked to a given scene when this view controller is shown.
+// The default is NO. This preference may or may not be honored.
+// See UIPointerLockState.locked for the current pointer lock state as determined by the system.
+@property (nonatomic, readonly) BOOL prefersPointerLocked API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+
+// This should be called whenever the view controller's preferred pointer lock value has changed.
+- (void)setNeedsUpdateOfPrefersPointerLocked API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos);
+
+@end
+
 @protocol UIPreviewActionItem;
 
 @interface UIViewController ()

```