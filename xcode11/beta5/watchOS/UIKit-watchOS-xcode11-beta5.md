#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6717

``` diff
diff -ruN /tmp/24068-27779/UIKit.framework/Headers/NSShadow.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSShadow.h
--- /tmp/24068-27779/UIKit.framework/Headers/NSShadow.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSShadow.h	2019-07-25 17:39:45.000000000 -0400
@@ -0,0 +1,35 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/NSShadow.h>)
+//
+//  NSShadow.h
+//  UIKit
+//
+//  Copyright (c) 2002-2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <CoreGraphics/CoreGraphics.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ NSShadow stores the properties of a drop shadow for drawing text.
+ To set a shadow on an NSAttributedString use it as a value for NSShadowAttributeName.
+ */
+
+UIKIT_EXTERN API_AVAILABLE(ios(6.0)) @interface NSShadow : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, assign) CGSize shadowOffset;      // offset in user space of the shadow from the original drawing
+@property (nonatomic, assign) CGFloat shadowBlurRadius; // blur radius of the shadow in default user space units
+@property (nullable, nonatomic, strong) id shadowColor;           // color used for the shadow (default is black with an alpha value of 1/3)
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/NSShadow.h>
+#endif
diff -ruN /tmp/24068-27779/UIKit.framework/Headers/UIImage.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /tmp/24068-27779/UIKit.framework/Headers/UIImage.h	2019-07-29 14:47:57.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2019-07-25 17:38:40.000000000 -0400
@@ -65,11 +65,14 @@
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) @interface UIImage : NSObject <NSSecureCoding> 
 
 /*
- * Retrieve a system symbol image with the specified name.
- * This will only return system symbol images. If you want a custom
- * symbol image as defined in your own catalogs, you should use -imageNamed:.
+ * Retrieve a system-provided image with the specified name.
+ * This will only return system-provided images. If you want a custom
+ * image as defined in your own catalogs, you should use +imageNamed:.
  *
- * Returns nil if an image with specified name doesnt' exist.
+ * UIKit applications on macOS may pass NSImageName values (defined in
+ * <AppKit/NSImage.h>) for the name to access macOS system images.
+ *
+ * Returns nil if an image with specified name doesn't exist.
  */
 + (nullable UIImage *)systemImageNamed:(NSString *)name API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
 + (nullable UIImage *)systemImageNamed:(NSString *)name withConfiguration:(nullable UIImageConfiguration *)configuration API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
@@ -252,19 +255,18 @@
 - (nullable UIImage *)imageByApplyingSymbolConfiguration:(UIImageSymbolConfiguration *)configuration API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
 
 
-- (UIImage *)imageWithTintColor:(UIColor *)color;
-- (UIImage *)imageWithTintColor:(UIColor *)color renderingMode:(UIImageRenderingMode)renderingMode;
+- (UIImage *)imageWithTintColor:(UIColor *)color API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
+- (UIImage *)imageWithTintColor:(UIColor *)color renderingMode:(UIImageRenderingMode)renderingMode API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
 
 @end
 
 @interface UIImage (PreconfiguredSystemImages)
 
-@property (class, readonly, strong) UIImage *actionsImage; // currently: white ellipsis on tinted filled circle
-@property (class, readonly, strong) UIImage *addImage; // currently: white + on green filled cirlce
-@property (class, readonly, strong) UIImage *closeImage; // currently: x-mark
-@property (class, readonly, strong) UIImage *removeImage; // currently: white - on red filled circle
-@property (class, readonly, strong) UIImage *checkmarkImage; // currently: white ✓ on tinted filled circle
-@property (class, readonly, strong) UIImage *strokedCheckmarkImage; // currently: white ✓ on tinted filled and white stroked circle
+@property (class, readonly, strong) UIImage *actionsImage API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0)); // currently: white ellipsis on tinted filled circle
+@property (class, readonly, strong) UIImage *addImage API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0)); // currently: white + on green filled cirlce
+@property (class, readonly, strong) UIImage *removeImage API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0)); // currently: white - on red filled circle
+@property (class, readonly, strong) UIImage *checkmarkImage API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0)); // currently: white ✓ on tinted filled circle
+@property (class, readonly, strong) UIImage *strokedCheckmarkImage API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0)); // currently: white ✓ on tinted filled and white stroked circle
 
 @end
 
@@ -279,7 +281,7 @@
 #if __has_include(<UIKit/NSTextAttachment.h>)
 @interface NSTextAttachment (UIImage)
 
-+ (NSTextAttachment *)textAttachmentWithImage:(UIImage *)image;
++ (NSTextAttachment *)textAttachmentWithImage:(UIImage *)image API_AVAILABLE(ios(13.0),tvos(13.0));
 
 @end
 #endif
diff -ruN /tmp/24068-27779/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /tmp/24068-27779/UIKit.framework/Headers/UIKit.apinotes	2019-07-09 21:45:16.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-07-23 02:26:28.000000000 -0400
@@ -1,3 +1,5 @@
+# This file is a superset of the apinotes containing UIKitCore and UIKitCore Clients (Sharing and DocumentManager)
+# Any changes not involving a UIKitCore clients API should be mirrored in UIKitCore.apinotes.
 #
 # Swift 3 specific notes are at the end of the file.
 # The following are notes applicable to Swift 3 and Swift 4.
@@ -14,12 +16,6 @@
 - Name: UITableViewDiffableDataSource
   SwiftName: UITableViewDiffableDataSourceReference
   SwiftImportAsNonGeneric: true
-- Name: UITableViewDiffableDataSourceCellProvider
-  SwiftName: UITableViewDiffableDataSourceReferenceCellProvider
-- Name: UICollectionViewDiffableDataSourceSupplementaryViewProvider
-  SwiftName: UICollectionViewDiffableDataSourceReferenceSupplementaryViewProvider
-- Name: UICollectionViewDiffableDataSourceCellProvider
-  SwiftName: UICollectionViewDiffableDataSourceReferenceCellProvider
 - Name: NSCollectionLayoutDimension
   Methods:
   - Selector: "fractionalWidthDimension:"
@@ -299,6 +295,11 @@
   - Selector: 'unregisterImageWithTraitCollection:'
     SwiftName: unregister(imageWith:)
     MethodKind: Instance
+- Name: UIImpactFeedbackGenerator
+  Methods:
+  - Selector: 'impactOccurredWithIntensity:'
+    SwiftName: impactOccurred(intensity:)
+    MethodKind: Instance
 - Name: UILocalizedIndexedCollation
   Methods:
   - Selector: 'sectionForSectionIndexTitleAtIndex:'
@@ -536,6 +537,8 @@
   - Selector: 'hasDifferentColorAppearanceComparedToTraitCollection:'
     MethodKind: Instance
     SwiftName: 'hasDifferentColorAppearance(comparedTo:)'
+- Name: UIFontPickerViewControllerConfiguration
+  SwiftName: UIFontPickerViewController.Configuration
 - Name: UIImage
   Methods:
   - Selector: 'imageNamed:'
@@ -735,6 +738,36 @@
   - Selector: 'textDraggableView:willAnimateLiftWithAnimator:session:'
     SwiftName: 'textDraggableView(_:willAnimateLiftWith:session:)'
     MethodKind: Instance
+- Name: UICollectionViewDelegate
+  Methods:
+  - Selector: 'collectionView:contextMenuConfigurationForItemAtIndexPath:'
+    SwiftName: 'collectionView(_:contextMenuConfigurationForItemAtIndexPath:)'
+    MethodKind: Instance
+  - Selector: 'collectionView:previewForHighlightingContextMenuWithConfiguration:'
+    SwiftName: 'collectionView(_:previewForHighlightingContextMenuWithConfiguration:)'
+    MethodKind: Instance
+  - Selector: 'collectionView:previewForDismissingContextMenuWithConfiguration:'
+    SwiftName: 'collectionView(_:previewForDismissingContextMenuWithConfiguration:)'
+    MethodKind: Instance
+- Name: UITableViewDelegate
+  Methods:
+  - Selector: 'tableView:contextMenuConfigurationForRowAtIndexPath:'
+    SwiftName: 'tableView(_:contextMenuConfigurationForRowAtIndexPath:)'
+    MethodKind: Instance
+  - Selector: 'tableView:previewForHighlightingContextMenuWithConfiguration:'
+    SwiftName: 'tableView(_:previewForHighlightingContextMenuWithConfiguration:)'
+    MethodKind: Instance
+  - Selector: 'tableView:previewForDismissingContextMenuWithConfiguration:'
+    SwiftName: 'tableView(_:previewForDismissingContextMenuWithConfiguration:)'
+    MethodKind: Instance
+- Name: UIContextMenuInteractionDelegate
+  Methods:
+  - Selector: 'contextMenuInteraction:previewForHighlightingMenuWithConfiguration:'
+    SwiftName: 'contextMenuInteraction(_:previewForHighlightingMenuWithConfiguration:)'
+    MethodKind: Instance
+  - Selector: 'contextMenuInteraction:previewForDismissingMenuWithConfiguration:'
+    SwiftName: 'contextMenuInteraction(_:previewForDismissingMenuWithConfiguration:)'
+    MethodKind: Instance
 Tags:
 - Name: NSTextLayoutOrientation
   SwiftName: NSLayoutManager.TextLayoutOrientation
@@ -873,6 +906,8 @@
   SwiftName: UIBarButtonItem.SystemItem
 - Name: UIBarButtonItemStyle
   SwiftName: UIBarButtonItem.Style
+- Name: UITabBarItemAppearanceStyle
+  SwiftName: UITabBarItemAppearance.Style
 - Name: UISearchBarIcon
   SwiftName: UISearchBar.Icon
 - Name: UISearchBarStyle
@@ -1009,11 +1044,11 @@
   SwiftName: UIWindowScene.DismissalAnimation
 Typedefs:
 - Name: UITableViewDiffableDataSourceCellProvider
-  SwiftName: UITableViewDiffableDataSourceReference.CellProvider
+  SwiftName: UITableViewDiffableDataSourceReferenceCellProvider
 - Name: UICollectionViewDiffableDataSourceSupplementaryViewProvider
-  SwiftName: UICollectionViewDiffableDataSourceReference.SupplementaryViewProvider
+  SwiftName: UICollectionViewDiffableDataSourceReferenceSupplementaryViewProvider
 - Name: UICollectionViewDiffableDataSourceCellProvider
-  SwiftName: UICollectionViewDiffableDataSourceReference.CellProvider
+  SwiftName: UICollectionViewDiffableDataSourceReferenceCellProvider
 - Name: NSAttributedStringDocumentAttributeKey
   SwiftName: NSAttributedString.DocumentAttributeKey
 - Name: NSAttributedStringDocumentReadingOptionKey
@@ -1503,8 +1538,8 @@
   SwiftName: UIAccessibility.invertColorsStatusDidChangeNotification
 - Name: UIAccessibilityMonoAudioStatusDidChangeNotification
   SwiftName: UIAccessibility.monoAudioStatusDidChangeNotification
-- Name: UIAccessibilityOnOffLabelsDidChangeNotification
-  SwiftName: UIAccessibility.onOffLabelsDidChangeNotification
+- Name: UIAccessibilityOnOffSwitchLabelsDidChangeNotification
+  SwiftName: UIAccessibility.onOffSwitchLabelsDidChangeNotification
 - Name: UIAccessibilityReduceMotionStatusDidChangeNotification
   SwiftName: UIAccessibility.reduceMotionStatusDidChangeNotification
 - Name: UIAccessibilityVideoAutoplayStatusDidChangeNotification
@@ -1645,6 +1680,8 @@
   SwiftName: accessibilitySpeechQueueAnnouncement
 - Name: UIAccessibilitySpeechAttributeIPANotation
   SwiftName: accessibilitySpeechIPANotation
+- Name: UIAccessibilitySpeechAttributeSpellOut
+  SwiftName: accessibilitySpeechSpellOut
 - Name: UIAccessibilityTextAttributeHeadingLevel
   SwiftName: accessibilityTextHeadingLevel
 - Name: UIAccessibilityTextAttributeCustom
@@ -1876,6 +1913,9 @@
     - Selector: "scopeBarButtonTitleTextAttributesForState:"
       MethodKind: Instance
       ResultType: "NSDictionary<NSString *, id> * _Nullable"
+    - Selector: "setShowsScopeBar:animated:"
+      SwiftName: setShowsScopeBar(_:animated:)
+      MethodKind: Instance
   - Name: UITextView
     Properties:
     - Name: typingAttributes
diff -ruN /tmp/24068-27779/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /tmp/24068-27779/UIKit.framework/Headers/UIKitCore.h	2019-07-29 14:47:57.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-07-25 17:47:39.000000000 -0400
@@ -19,7 +19,7 @@
 #import <UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>
 #endif
 
-#if TARGET_OS_UIKITFORMAC
+#if TARGET_OS_MACCATALYST
 #if __has_include(<UIKit/UIActivity.h>)
 #import <UIKit/UIActivity.h>
 #import <UIKit/UIActivityItemProvider.h>
@@ -233,6 +233,10 @@
 #import <UIKit/UIToolbarAppearance.h>
 #import <UIKit/UITabBarAppearance.h>
 
+#import <UIKit/UIActivityItemsConfigurationReading.h>
+#import <UIKit/UIActivityItemsConfiguration.h>
+#import <UIKit/UIResponder+UIActivityItemsConfiguration.h>
+
 #endif
 
 #import <UIKit/NSAttributedString.h>

```