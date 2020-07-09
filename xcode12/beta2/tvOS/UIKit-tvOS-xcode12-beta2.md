#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/8992

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h	2020-06-18 10:47:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityCustomAction.h	2020-07-01 15:08:56.000000000 -0400
@@ -8,6 +8,7 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
+#import "UIImage.h"
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -15,10 +16,16 @@
 
 - (instancetype)initWithName:(NSString *)name target:(nullable id)target selector:(SEL)selector;
 - (instancetype)initWithAttributedName:(NSAttributedString *)attributedName target:(nullable id)target selector:(SEL)selector API_AVAILABLE(ios(11.0), tvos(11.0));
+- (instancetype)initWithName:(NSString *)name image:(nullable UIImage *)image target:(nullable id)target selector:(SEL)selector API_AVAILABLE(ios(14.0), tvos(14.0));
+- (instancetype)initWithAttributedName:(NSAttributedString *)attributedName image:(nullable UIImage *)image target:(nullable id)target selector:(SEL)selector API_AVAILABLE(ios(14.0), tvos(14.0));
+
 
 typedef BOOL(^UIAccessibilityCustomActionHandler)(UIAccessibilityCustomAction *customAction);
 - (instancetype)initWithName:(NSString *)name actionHandler:(UIAccessibilityCustomActionHandler)actionHandler API_AVAILABLE(ios(13.0), tvos(13.0));
 - (instancetype)initWithAttributedName:(NSAttributedString *)attributedName actionHandler:(UIAccessibilityCustomActionHandler)actionHandler API_AVAILABLE(ios(13.0), tvos(13.0));
+- (instancetype)initWithName:(NSString *)name image:(nullable UIImage *)image actionHandler:(UIAccessibilityCustomActionHandler)actionHandler API_AVAILABLE(ios(14.0), tvos(14.0));
+- (instancetype)initWithAttributedName:(NSAttributedString *)attributedName image:(nullable UIImage *)image actionHandler:(UIAccessibilityCustomActionHandler)actionHandler API_AVAILABLE(ios(14.0), tvos(14.0));
+
 
 /*
  A localized name that describes the action.
@@ -26,6 +33,11 @@
 @property (nonatomic, copy) NSString *name;
 
 /*
+ An image representing the action to be shown with some assistive technologies such as Switch Control.
+ */
+@property (nullable, nonatomic, strong) UIImage *image;
+
+/*
  Underlying attributed version of the "name" property. Setting this property will change the
  value of the "name" property and vice-versa.
  */
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h	2020-06-18 10:47:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h	2020-07-01 15:08:59.000000000 -0400
@@ -10,7 +10,7 @@
 #import <UIKit/UICollectionViewCompositionalLayout.h>
 #import <UIKit/UIKitDefines.h>
 
-@class UIColor;
+@class UIColor, UISwipeActionsConfiguration;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -34,6 +34,9 @@
 } API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
 
 
+typedef UISwipeActionsConfiguration *_Nullable (^UICollectionLayoutListSwipeActionsConfigurationProvider)(NSIndexPath *indexPath) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(tvos);
+
+
 /// A list configuration can be used to layout a section inside a UICollectionViewCompositionalLayout as a list.
 UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
 @interface UICollectionLayoutListConfiguration : NSObject <NSCopying>
@@ -54,7 +57,18 @@
 
 /// The background color of the section.
 /// Defaults to nil, indicating the system background color for the specified appearance is used.
-@property (nonatomic, nullable) UIColor *backgroundColor;
+@property (nonatomic, nullable, strong) UIColor *backgroundColor;
+
+
+// swipe actions:
+
+/// Called when list is about to show leading swipe actions for a particular index path.
+/// Return either a UISwipeActionsConfiguration object or nil if this index path does not show swipe actions.
+@property (nonatomic, copy, nullable) UICollectionLayoutListSwipeActionsConfigurationProvider leadingSwipeActionsConfigurationProvider API_UNAVAILABLE(tvos);
+
+/// Called when list is about to show trailing swipe actions for a particular index path.
+/// Return either a UISwipeActionsConfiguration object or nil if this index path does not show swipe actions.
+@property (nonatomic, copy, nullable) UICollectionLayoutListSwipeActionsConfigurationProvider trailingSwipeActionsConfigurationProvider API_UNAVAILABLE(tvos);
 
 
 // headers & footers:
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewListCell.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewListCell.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewListCell.h	2020-06-18 10:47:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewListCell.h	2020-07-01 15:08:59.000000000 -0400
@@ -50,17 +50,6 @@
 /// @see UICollectionLayoutListConfiguration
 @property (nonatomic, readonly) UILayoutGuide *separatorLayoutGuide API_UNAVAILABLE(tvos);
 
-
-// swipe actions:
-
-/// When used in a section that supports swipe actions, configures swipe actions displayed on the leading edge of the cell.
-/// You can override the getter for this property if you wish to return the configuration lazily when a swipe begins.
-@property (nonatomic, strong, nullable) UISwipeActionsConfiguration *leadingSwipeActionsConfiguration API_UNAVAILABLE(tvos);
-
-/// When used in a section that supports swipe actions, configures swipe actions displayed on the trailing edge of the cell.
-/// You can override the getter for this property if you wish to return the configuration lazily when a swipe begins.
-@property (nonatomic, strong, nullable) UISwipeActionsConfiguration *trailingSwipeActionsConfiguration API_UNAVAILABLE(tvos);
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorPickerViewController.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorPickerViewController.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorPickerViewController.h	2020-06-18 10:47:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorPickerViewController.h	2020-07-01 15:09:00.000000000 -0400
@@ -7,7 +7,7 @@
 //
 
 #import <Foundation/Foundation.h>
-#import <UIKit/UIKitCore.h>
+#import <UIKit/UIViewController.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorWell.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorWell.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorWell.h	2020-06-18 10:47:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColorWell.h	2020-07-01 15:08:59.000000000 -0400
@@ -6,7 +6,7 @@
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
-#import <UIKit/UIKitCore.h>
+#import <UIKit/UIControl.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationColorTransformer.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationColorTransformer.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationColorTransformer.h	2020-06-18 10:47:18.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIConfigurationColorTransformer.h	2020-07-01 15:08:54.000000000 -0400
@@ -20,6 +20,16 @@
 /// A color transformer that returns a grayscale version of the color.
 UIKIT_EXTERN const UIConfigurationColorTransformer UIConfigurationColorTransformerGrayscale API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
 
+/// A color transformer that either passes the original color through, or replaces it with the system accent color.
+/// - When the system accent color is set to Multicolor: Returns the original color.
+/// - When the system accent color is configured to any other color:  Returns that color.
+/// - On platforms without a system accent color: Returns the original color.
+UIKIT_EXTERN const UIConfigurationColorTransformer UIConfigurationColorTransformerPreferredTint API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
+/// A color transformer that gives the color a monochrome tint. Use this to deemphasize the tinted item.
+/// It remains monochrome regardless of the system accent color (if the platform has one).
+UIKIT_EXTERN const UIConfigurationColorTransformer UIConfigurationColorTransformerMonochromeTint API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2020-06-18 10:47:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2020-07-01 15:08:57.000000000 -0400
@@ -55,10 +55,10 @@
    
 /// Initializes the picker for exporting local documents to an external location. The new locations will be returned using `didPickDocumentAtURLs:`.
 /// @param asCopy if true, a copy will be exported to the destination, otherwise the original document will be moved to the destination. For performance reasons and to avoid copies, we recommand you set `asCopy` to false.
-- (instancetype)initForExportingURLs:(NSArray <NSURL *> *)urls asCopy:(BOOL)asCopy NS_DESIGNATED_INITIALIZER NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
+- (instancetype)initForExportingURLs:(NSArray <NSURL *> *)urls asCopy:(BOOL)asCopy NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
 
 /// Initializes the picker for exporting local documents to an external location. The new locations will be returned using `didPickDocumentAtURLs:`. The original document will be moved to the destination.
-- (instancetype)initForExportingURLs:(NSArray <NSURL *> *)urls NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
+- (instancetype)initForExportingURLs:(NSArray <NSURL *> *)urls API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos);
                      
 @property (nullable, nonatomic, weak) id<UIDocumentPickerDelegate> delegate;
 @property (nonatomic, assign, readonly) UIDocumentPickerMode documentPickerMode API_DEPRECATED("Use appropriate initializers instead",ios(8.0,14.0));
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h	2020-06-18 10:48:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h	2020-07-01 15:10:05.000000000 -0400
@@ -34,14 +34,14 @@
 /// The preferred focus environments define where to search for the default focused item in an environment, such as when focus updates programmatically.
 /// Starting from the target environment, each preferred focus environment is recursively searched in the order of the array until an eligible, focusable item is found.
 /// Preferred focus environments can include focusable and non-focusable items, in addition to non-item environments. Returning an empty array is equivalent to returning an array containing only 'self'.
-@property (nonatomic, copy, readonly) NSArray<id<UIFocusEnvironment>> *preferredFocusEnvironments;
+@property (nonatomic, readonly, copy) NSArray<id<UIFocusEnvironment>> *preferredFocusEnvironments;
 
 /// The parent focus environment of this environment, or nil if no parent exists.
 /// NOTE: If you implement this method, you must return a non-nil value for parent focus environment, otherwise your focus environment will not participate in focus interactions.
 @property (nonatomic, weak, readonly, nullable) id<UIFocusEnvironment> parentFocusEnvironment NS_SWIFT_NAME(parentFocusEnvironment) API_AVAILABLE(tvos(12.0), ios(12.0));
 
 /// The container of any child focus items in this focus environment, or nil if no container exists.
-@property (nonatomic, readonly, nullable) id<UIFocusItemContainer> focusItemContainer API_AVAILABLE(tvos(12.0), ios(12.0));
+@property (nonatomic, readonly, nullable, strong) id<UIFocusItemContainer> focusItemContainer API_AVAILABLE(tvos(12.0), ios(12.0));
 
 /// Marks this environment as needing a focus update, which if accepted will attempt to reset focus to this environment, or one of its preferred focus environments, on the next update cycle. If this environment does not currently contain the focused item, then calling this method has no effect. If a parent of this environment is also requesting focus, then this environment's request is rejected in favor of the parent's.
 /// NOTE: If you provide your own implementation, it must call `[[UIFocusSystem focusSystemForEnvironment:self] requestFocusUpdateToEnvironment:self]`;
@@ -68,7 +68,7 @@
 @property (nonatomic, weak, readonly, nullable) UIView *preferredFocusedView API_DEPRECATED_WITH_REPLACEMENT("preferredFocusEnvironments", ios(9.0, 10.0));
 
 /// The identifier of the focus group that this view belongs to. If this is nil, subviews inherit their superview's focus group.
- @property (nonatomic, readonly, nullable) NSString *focusGroupIdentifier API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+ @property (nonatomic, readonly, nullable, copy) NSString *focusGroupIdentifier API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
 
 @end
 
@@ -100,7 +100,7 @@
 /// If you are implementing this protocol, you may find it convenient to return the UIScreen as your coordinate space, and ensure that your contained items report their frames in screen space.
 /// Similarly, you might find that your focus items' containing UIView or UIWindow is the most convenient coordinate space to use.
 /// You may also choose to implement your own object that conforms to UICoordinateSpace, if that is the most natural solution for your architecture.
-@property (nonatomic, readonly) id<UICoordinateSpace> coordinateSpace;
+@property (nonatomic, readonly, strong) id<UICoordinateSpace> coordinateSpace;
 
 /// Returns an array of all focus items within this container that intersect with the provided rect. `rect` is expressed in `coordinateSpace`.
 - (NSArray<id<UIFocusItem>> *)focusItemsInRect:(CGRect)rect;
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccess.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccess.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccess.h	2020-06-12 22:52:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGuidedAccess.h	2020-07-01 15:14:21.000000000 -0400
@@ -86,7 +86,7 @@
     UIGuidedAccessAccessibilityFeatureGrayscaleDisplay = 1 << 4,
 } API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(watchos, tvos);
 
-UIKIT_EXTERN void UIGuidedAccessConfigureAccessibilityFeatures(UIGuidedAccessAccessibilityFeature features, BOOL enabled, void (^completion)(BOOL success, NSError *error)) API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(watchos, tvos);
+UIKIT_EXTERN void UIGuidedAccessConfigureAccessibilityFeatures(UIGuidedAccessAccessibilityFeature features, BOOL enabled, void (^completion)(BOOL success, NSError * _Nullable error)) API_AVAILABLE(ios(12.2)) API_UNAVAILABLE(watchos, tvos);
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h	2020-06-18 10:47:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h	2020-07-01 15:08:56.000000000 -0400
@@ -1,6 +1,6 @@
 #if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIImageSymbolConfiguration.h>)
 //
-//  UIImageSymbolConfiguration_Private.h
+//  UIImageSymbolConfiguration.h
 //  UIKit
 //
 //  Copyright © 2019 Apple Inc. All rights reserved.
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-06-18 04:00:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-07-01 03:41:57.000000000 -0400
@@ -1009,6 +1009,8 @@
   SwiftPrivate: true
 - Name: UIListContentTextAlignment
   SwiftPrivate: true
+- Name: UIListContentTextTransform
+  SwiftPrivate: true
 - Name: NSTextLayoutOrientation
   SwiftName: NSLayoutManager.TextLayoutOrientation
 - Name: NSGlyphProperty
@@ -1307,6 +1309,8 @@
   SwiftPrivate: true
 - Name: UICollectionViewSupplementaryRegistrationConfigurationHandler
   SwiftPrivate: true
+- Name: UICollectionLayoutListSwipeActionsConfigurationProvider
+  SwiftPrivate: true
 - Name: UITableViewDiffableDataSourceCellProvider
   SwiftName: UITableViewDiffableDataSourceReferenceCellProvider
 - Name: UICollectionViewDiffableDataSourceSupplementaryViewProvider
@@ -1471,6 +1475,10 @@
 Globals:
 - Name: UIConfigurationColorTransformerGrayscale
   SwiftPrivate: true
+- Name: UIConfigurationColorTransformerPreferredTint
+  SwiftPrivate: true
+- Name: UIConfigurationColorTransformerMonochromeTint
+  SwiftPrivate: true
 - Name: UICellAccessoryStandardDimension
   SwiftPrivate: true
 - Name: UIListContentImageStandardDimension
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-06-18 10:42:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-07-01 15:14:19.000000000 -0400
@@ -8,23 +8,32 @@
 #import <TargetConditionals.h>
 #import <UIKit/UIKitDefines.h>
 
-#if __has_include(<UIKit/UIAccelerometer.h>)
-#import <UIKit/UIAccelerometer.h>
-#import <UIKit/UIAccessibility.h>
-#endif
-
 #import <UIKit/UIAccessibilityConstants.h>
+#import <UIKit/UIBezierPath.h>
+#import <UIKit/UIColor.h>
+#import <UIKit/UIFont.h>
+#import <UIKit/UIFontDescriptor.h>
+#import <UIKit/UIFontMetrics.h>
+#import <UIKit/UIGeometry.h>
+#import <UIKit/UIGraphics.h>
+#import <UIKit/UIImage.h>
+#import <UIKit/UIImageConfiguration.h>
+#import <UIKit/UIImageSymbolConfiguration.h>
+#import <UIKit/NSDataAsset.h>
+#import <UIKit/UILocalNotification.h>
+#import <UIKit/NSAttributedString.h>
+#import <UIKit/NSItemProvider+UIKitAdditions.h>
+#import <UIKit/NSParagraphStyle.h>
+#import <UIKit/NSShadow.h>
+#import <UIKit/NSStringDrawing.h>
+#import <UIKit/NSText.h>
 
-#if __has_include(<UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>)
+#if !TARGET_OS_WATCH || __has_include(<QuartzCore/QuartzCore.h>)
+#import <UIKit/UIAccelerometer.h>
+#import <UIKit/UIAccessibility.h>
 #import <UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>
-#endif
-
-#if __has_include(<UIKit/NSToolbar+UIKitAdditions.h>)
 #import <UIKit/NSToolbar+UIKitAdditions.h>
 #import <UIKit/NSTouchBar+UIKitAdditions.h>
-#endif
-
-#if __has_include(<UIKit/UIActivityIndicatorView.h>)
 #import <UIKit/UIActivityIndicatorView.h>
 #import <UIKit/UIActionSheet.h>
 #import <UIKit/UIAlertController.h>
@@ -34,12 +43,6 @@
 #import <UIKit/UIBarButtonItem.h>
 #import <UIKit/UIBarButtonItemGroup.h>
 #import <UIKit/UIBarItem.h>
-#endif
-
-
-#import <UIKit/UIBezierPath.h>
-
-#if __has_include(<UIKit/UIButton.h>)
 #import <UIKit/UIButton.h>
 #import <UIKit/UICollectionView.h>
 #import <UIKit/UICollectionViewCell.h>
@@ -63,21 +66,10 @@
 #import <UIKit/UIListContentConfiguration.h>
 #import <UIKit/UIListContentImageProperties.h>
 #import <UIKit/UIListContentTextProperties.h>
-#endif
-
-#import <UIKit/UIColor.h>
-
-#if __has_include(<UIKit/UICommand.h>)
 #import <UIKit/UICommand.h>
 #import <UIKit/UIKeyCommand.h>
-#endif
-
-#if __has_include(<UIKit/UIKey.h>)
 #import <UIKit/UIKey.h>
 #import <UIKit/UIKeyConstants.h>
-#endif
-
-#if __has_include(<UIKit/UIContentSizeCategoryAdjusting.h>)
 #import <UIKit/UIContentSizeCategoryAdjusting.h>
 #import <UIKit/UIContentSizeCategory.h>
 #import <UIKit/UIControl.h>
@@ -95,36 +87,12 @@
 #import <UIKit/UIVibrancyEffect.h>
 #import <UIKit/UIVisualEffectView.h>
 #import <UIKit/UIEvent.h>
-#endif
-
-#import <UIKit/UIFont.h>
-#import <UIKit/UIFontDescriptor.h>
-#import <UIKit/UIFontMetrics.h>
-#import <UIKit/UIGeometry.h>
-
-#if __has_include(<UIKit/UIFontPickerViewController.h>)
 #import <UIKit/UIFontPickerViewController.h>
 #import <UIKit/UIFontPickerViewControllerConfiguration.h>
-#endif
-
-#if __has_include(<UIKit/UIGestureRecognizer.h>)
 #import <UIKit/UIGestureRecognizer.h>
-#endif
-
-#import <UIKit/UIGraphics.h>
-#import <UIKit/UIImage.h>
-#import <UIKit/UIImageConfiguration.h>
-#import <UIKit/UIImageSymbolConfiguration.h>
-
-#if __has_include(<UIKit/UIGraphicsRenderer.h>)
 #import <UIKit/UIGraphicsRenderer.h>
 #import <UIKit/UIGraphicsImageRenderer.h>
 #import <UIKit/UIGraphicsPDFRenderer.h>
-#endif
-
-#import <UIKit/NSDataAsset.h>
-
-#if __has_include(<UIKit/UIImageAsset.h>)
 #import <UIKit/UIImageAsset.h>
 #import <UIKit/UIImagePickerController.h>
 #import <UIKit/UIImageView.h>
@@ -133,16 +101,7 @@
 #import <UIKit/UIInterface.h>
 #import <UIKit/UILabel.h>
 #import <UIKit/UILexicon.h>
-#endif
-
-#if __has_include(<UIKit/UILargeContentViewer.h>)
 #import <UIKit/UILargeContentViewer.h>
-#endif
-
-#import <UIKit/UILocalNotification.h>
-
-#if __has_include(<UIKit/UIUserNotificationSettings.h>)
-
 #import <UIKit/UIApplicationShortcutItem.h>
 #import <UIKit/UIUserNotificationSettings.h>
 #import <UIKit/UIFocus.h>
@@ -228,7 +187,6 @@
 #import <UIKit/UIViewController.h>
 #import <UIKit/UIWebView.h>
 #import <UIKit/UIWindow.h>
-
 #import <UIKit/UIDragInteraction.h>
 #import <UIKit/UIDragItem.h>
 #import <UIKit/UIDragPreview.h>
@@ -241,47 +199,22 @@
 #import <UIKit/UISpringLoadedInteractionSupporting.h>
 #import <UIKit/UITargetedPreview.h>
 #import <UIKit/UIPreviewParameters.h>
-
 #import <UIKit/UIBarAppearance.h>
 #import <UIKit/UIBarButtonItemAppearance.h>
 #import <UIKit/UINavigationBarAppearance.h>
 #import <UIKit/UIToolbarAppearance.h>
 #import <UIKit/UITabBarAppearance.h>
-
 #import <UIKit/UIActivityItemsConfigurationReading.h>
 #import <UIKit/UIActivityItemsConfiguration.h>
 #import <UIKit/UIResponder+UIActivityItemsConfiguration.h>
-
 #import <UIKit/UISearchSuggestion.h>
 #import <UIKit/UIScribbleInteraction.h>
 #import <UIKit/UIIndirectScribbleInteraction.h>
-#endif
-
-#import <UIKit/NSAttributedString.h>
-
-#if __has_include(<UIKit/NSItemProvider+UIKitAdditions.h>)
-#import <UIKit/NSItemProvider+UIKitAdditions.h>
-#endif
-
-#if __has_include(<UIKit/NSLayoutConstraint.h>)
 #import <UIKit/NSLayoutConstraint.h>
 #import <UIKit/NSLayoutAnchor.h>
 #import <UIKit/UILayoutGuide.h>
 #import <UIKit/UIStackView.h>
 #import <UIKit/NSLayoutManager.h>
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
 #import <UIKit/NSTextAttachment.h>
 #import <UIKit/NSTextContainer.h>
 #import <UIKit/NSTextStorage.h>
@@ -301,190 +234,69 @@
 #import <UIKit/UIAttachmentBehavior.h>
 #import <UIKit/UICollisionBehavior.h>
 #import <UIKit/UIRegion.h>
-#endif
-
-#if __has_include(<UIKit/UITextDragging.h>)
 #import <UIKit/UITextDragging.h>
 #import <UIKit/UITextDropping.h>
 #import <UIKit/UITextDropProposal.h>
 #import <UIKit/UITextDragPreviewRenderer.h>
 #import <UIKit/UITextDragURLPreviews.h>
-#endif
-
-#if __has_include(<UIKit/UIViewPropertyAnimator.h>)
 #import <UIKit/UIViewPropertyAnimator.h>
-#endif
-
-#if __has_include(<UIKit/UIFeedbackGenerator.h>)
 #import <UIKit/UIFeedbackGenerator.h>
 #import <UIKit/UISelectionFeedbackGenerator.h>
 #import <UIKit/UIImpactFeedbackGenerator.h>
 #import <UIKit/UINotificationFeedbackGenerator.h>
-#endif
-
-#if __has_include(<UIKit/UITimingCurveProvider.h>)
 #import <UIKit/UITimingCurveProvider.h>
-#endif
-
-#if __has_include(<UIKit/NSIndexPath+UIKitAdditions.h>)
 #import <UIKit/NSIndexPath+UIKitAdditions.h>
-#endif
-
-#if __has_include(<UIKit/UIPopoverSupport.h>)
 #import <UIKit/UIPopoverSupport.h>
-#endif
-
-#if __has_include(<UIKit/UITextInteraction.h>)
 #import <UIKit/UITextInteraction.h>
-#endif
-
-#if __has_include(<UIKit/UITextItemInteraction.h>)
 #import <UIKit/UITextItemInteraction.h>
-#endif
-
-#if __has_include(<UIKit/UIViewAnimating.h>)
 #import <UIKit/UIViewAnimating.h>
-#endif
-
-#if __has_include(<UIKit/UISwipeActionsConfiguration.h>)
 #import <UIKit/UISwipeActionsConfiguration.h>
-#endif
-
-#if __has_include(<UIKit/UIAccessibilityZoom.h>)
 #import <UIKit/UIAccessibilityZoom.h>
-#endif
-
-#if __has_include(<UIKit/UIAccessibilityCustomAction.h>)
 #import <UIKit/UIAccessibilityCustomAction.h>
-#endif
-
-#if __has_include(<UIKit/UIDataSourceTranslating.h>)
 #import <UIKit/UIDataSourceTranslating.h>
-#endif
-
-#if __has_include(<UIKit/UIAccessibilityElement.h>)
 #import <UIKit/UIAccessibilityElement.h>
-#endif
-
-#if __has_include(<UIKit/UITextPasteDelegate.h>)
 #import <UIKit/UITextPasteDelegate.h>
-#endif
-
-#if __has_include(<UIKit/UITextPasteConfigurationSupporting.h>)
 #import <UIKit/UITextPasteConfigurationSupporting.h>
-#endif
-
-#if __has_include(<UIKit/UIAlert.h>)
 #import <UIKit/UIAlert.h>
-#endif
-
-#if __has_include(<UIKit/UIAccessibilityLocationDescriptor.h>)
 #import <UIKit/UIAccessibilityLocationDescriptor.h>
-#endif
-
-#if __has_include(<UIKit/UINavigationItem.h>)
 #import <UIKit/UINavigationItem.h>
-#endif
-
-#if __has_include(<UIKit/UIAccessibilityAdditions.h>)
 #import <UIKit/UIAccessibilityAdditions.h>
-#endif
-
-#if __has_include(<UIKit/UITimingParameters.h>)
 #import <UIKit/UITimingParameters.h>
-#endif
-
-#if __has_include(<UIKit/UIBarCommon.h>)
 #import <UIKit/UIBarCommon.h>
-#endif
-
-#if __has_include(<UIKit/UIGuidedAccessRestrictions.h>)
 #import <UIKit/UIGuidedAccess.h>
 #import <UIKit/UIGuidedAccessRestrictions.h>
-#endif
-
-#if __has_include(<UIKit/UIAccessibilityCustomRotor.h>)
 #import <UIKit/UIAccessibilityCustomRotor.h>
-#endif
-
-#if __has_include(<UIKit/UIContextualAction.h>)
 #import <UIKit/UIContextualAction.h>
-#endif
-
-#if __has_include(<UIKit/UIAccessibilityContainer.h>)
 #import <UIKit/UIAccessibilityContainer.h>
-#endif
-
-#if __has_include(<UIKit/UIAccessibilityIdentification.h>)
 #import <UIKit/UIAccessibilityIdentification.h>
-#endif
-
-#if __has_include(<UIKit/UIGestureRecognizerSubclass.h>)
 #import <UIKit/UIGestureRecognizerSubclass.h>
-#endif
-
-#if __has_include(<UIKit/UIGraphicsRendererSubclass.h>)
 #import <UIKit/UIGraphicsRendererSubclass.h>
-#endif
-
-#if __has_include(<UIKit/UIFocusMovementHint.h>)
 #import <UIKit/UIFocusMovementHint.h>
-#endif
-
-#if __has_include(<UIKit/UIPencilInteraction.h>)
-    #import <UIKit/UIPencilInteraction.h>
-#endif
-
-#if __has_include(<UIKit/UIScene.h>)
-    #import <UIKit/UISceneDefinitions.h>
-    #import <UIKit/UISceneOptions.h>
-    #import <UIKit/UIScene.h>
-    #import <UIKit/UIWindowScene.h>
-    #import <UIKit/UISceneSession.h>
-    #import <UIKit/UISceneActivationConditions.h>
-    #import <UIKit/UIOpenURLContext.h>
-    #import <UIKit/UIStatusBarManager.h>
-    #import <UIKit/UIScreenshotService.h>
-    #import <UIKit/UIPointerLockState.h>
-#endif
-
-#if __has_include(<UIKit/NSUserActivity+NSItemProvider.h>)
-    #import <UIKit/NSUserActivity+NSItemProvider.h>
-#endif
-
-#if __has_include(<UIKit/UNNotificationResponse+UIKitAdditions.h>)
-    #import <UIKit/UNNotificationResponse+UIKitAdditions.h>
-#endif
-	
-#if __has_include(<UIKit/UIAction.h>)
+#import <UIKit/UIPencilInteraction.h>
+#import <UIKit/UISceneDefinitions.h>
+#import <UIKit/UISceneOptions.h>
+#import <UIKit/UIScene.h>
+#import <UIKit/UIWindowScene.h>
+#import <UIKit/UISceneSession.h>
+#import <UIKit/UISceneActivationConditions.h>
+#import <UIKit/UIOpenURLContext.h>
+#import <UIKit/UIStatusBarManager.h>
+#import <UIKit/UIScreenshotService.h>
+#import <UIKit/UIPointerLockState.h>
+#import <UIKit/NSUserActivity+NSItemProvider.h>
+#import <UIKit/UNNotificationResponse+UIKitAdditions.h>
 #import <UIKit/UIAction.h>
-#endif
-
-#if __has_include(<UIKit/UIMenu.h>)
 #import <UIKit/UIMenu.h>
 #import <UIKit/UIMenuBuilder.h>
 #import <UIKit/UIMenuElement.h>
 #import <UIKit/UIDeferredMenuElement.h>
 #import <UIKit/UIMenuSystem.h>
-#endif
-
-#if __has_include(<UIKit/UIContextMenuInteraction.h>)
 #import <UIKit/UIContextMenuInteraction.h>
 #import <UIKit/UIContextMenuConfiguration.h>
-#endif
-
-#if __has_include(<UIKit/UITextFormattingCoordinator.h>)
 #import <UIKit/UITextFormattingCoordinator.h>
-#endif
-
-#if __has_include(<UIKit/UIPointerInteraction.h>)
 #import <UIKit/UIPointerInteraction.h>
 #import <UIKit/UIPointerStyle.h>
 #import <UIKit/UIPointerRegion.h>
-#endif
-
-#if __has_include(<UIKit/UIColorPickerViewController.h>)
 #import <UIKit/UIColorWell.h>
 #import <UIKit/UIColorPickerViewController.h>
 #endif
-
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h	2020-06-12 22:52:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentConfiguration.h	2020-07-01 15:08:55.000000000 -0400
@@ -93,6 +93,24 @@
 
 @property (nonatomic, copy) UIListContentConfiguration *configuration;
 
+/// This guide reflects the positioning of the primary text rendered by this content view, if specified by the configuration.
+///
+/// Returns nil if there is no primary text. If a new configuration is applied that does not contain primary text, then this layout
+/// guide is removed from the view, and any constraints associated with it will be deactivated.
+@property (nonatomic, strong, readonly, nullable) UILayoutGuide *textLayoutGuide;
+
+/// This guide reflects the positioning of the secondary text rendered by this content view, if specified by the configuration.
+///
+/// Returns nil if there is no secondary text. If a new configuration is applied that does not contain secondary text, then this layout
+/// guide is removed from the view, and any constraints associated with it will be deactivated.
+@property (nonatomic, strong, readonly, nullable) UILayoutGuide *secondaryTextLayoutGuide;
+
+/// This guide reflects the positioning of the image rendered by this content view, if specified by the configuration.
+/// 
+/// Returns nil if there is no image. If a new configuration is applied that does contain an image, then this layout
+/// guide is removed from the view, and any constraints associated with it will be deactivated.
+@property (nonatomic, strong, readonly, nullable) UILayoutGuide *imageLayoutGuide;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentTextProperties.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentTextProperties.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentTextProperties.h	2020-06-18 10:47:18.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListContentTextProperties.h	2020-07-01 15:08:54.000000000 -0400
@@ -22,6 +22,13 @@
     UIListContentTextAlignmentJustified
 } API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
 
+typedef NS_ENUM(NSInteger, UIListContentTextTransform) {
+    UIListContentTextTransformNone,
+    UIListContentTextTransformUppercase,
+    UIListContentTextTransformLowercase,
+    UIListContentTextTransformCapitalized
+} API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
+
 UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
 @interface UIListContentTextProperties : NSObject <NSCopying, NSSecureCoding>
 
@@ -51,6 +58,9 @@
 /// Whether the font is automatically updated when the content size category changes.
 @property (nonatomic) BOOL adjustsFontForContentSizeCategory;
 
+/// A transform that is applied to the text before it is displayed.
+@property (nonatomic) UIListContentTextTransform transform;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h	2020-06-18 10:47:18.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h	2020-07-01 15:08:54.000000000 -0400
@@ -60,10 +60,10 @@
 /// @param siblingIdentifier The identifier of the sibling menu to insert before.
 - (void)insertSiblingMenu:(UIMenu *)siblingMenu beforeMenuForIdentifier:(UIMenuIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:beforeMenu:));
 
-/// Insert a sibling menu before an identified sibling menu.
+/// Insert a sibling menu after an identified sibling menu.
 ///
 /// @param siblingGroup The sibling menu to insert.
-/// @param siblingIdentifier The identifier of the sibling menu to insert before.
+/// @param siblingIdentifier The identifier of the sibling menu to insert after.
 - (void)insertSiblingMenu:(UIMenu *)siblingMenu afterMenuForIdentifier:(UIMenuIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:afterMenu:));
 
 /// Insert a child menu at the start of an identified parent menu.
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h	2020-06-18 10:47:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPasteboard.h	2020-07-01 15:08:58.000000000 -0400
@@ -24,6 +24,9 @@
 /// NSString value, suitable for implementing "Paste and Search"
 UIKIT_EXTERN UIPasteboardDetectionPattern const UIPasteboardDetectionPatternProbableWebSearch API_AVAILABLE(ios(14.0));
 
+/// NSNumber value
+UIKIT_EXTERN UIPasteboardDetectionPattern const UIPasteboardDetectionPatternNumber API_AVAILABLE(ios(14.0));
+
 @class UIColor, UIImage;
 
 UIKIT_EXTERN API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos) @interface UIPasteboard : NSObject
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2020-06-12 22:52:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2020-07-01 15:08:58.000000000 -0400
@@ -130,6 +130,10 @@
 // An animatable property that can be used to adjust the relative width of the primary view controller in the split view controller. This preferred width will be limited by the maximum and minimum properties (and potentially other system heuristics).
 @property(nonatomic, assign) CGFloat preferredPrimaryColumnWidthFraction API_AVAILABLE(ios(8.0)); // default: UISplitViewControllerAutomaticDimension
 
+// Allow setting the primary column width with point values. This is especially useful in Catalyst where the window may be resized more often.
+// If set to non-Automatic, takes precedence over preferredPrimaryColumnWidthFraction.
+@property(nonatomic, assign) CGFloat preferredPrimaryColumnWidth API_AVAILABLE(ios(14.0)); // default: UISplitViewControllerAutomaticDimension
+
 // An animatable property that can be used to adjust the minimum absolute width of the primary view controller in the split view controller.
 @property(nonatomic, assign) CGFloat minimumPrimaryColumnWidth API_AVAILABLE(ios(8.0)); // default: UISplitViewControllerAutomaticDimension
 
@@ -141,6 +145,7 @@
 
 // Same as the "Primary" versions but applying to the Supplementary column for the triple-column style UISplitViewController
 @property(nonatomic, assign) CGFloat preferredSupplementaryColumnWidthFraction API_AVAILABLE(ios(14.0));
+@property(nonatomic, assign) CGFloat preferredSupplementaryColumnWidth API_AVAILABLE(ios(14.0));
 @property(nonatomic, assign) CGFloat minimumSupplementaryColumnWidth API_AVAILABLE(ios(14.0));
 @property(nonatomic, assign) CGFloat maximumSupplementaryColumnWidth API_AVAILABLE(ios(14.0));
 
@@ -225,6 +230,8 @@
 - (void)splitViewControllerDidExpand:(UISplitViewController *)svc API_AVAILABLE(ios(14.0));
 - (void)splitViewController:(UISplitViewController *)svc willShowColumn:(UISplitViewControllerColumn)column API_AVAILABLE(ios(14.0));
 - (void)splitViewController:(UISplitViewController *)svc willHideColumn:(UISplitViewControllerColumn)column API_AVAILABLE(ios(14.0));
+- (void)splitViewControllerInteractivePresentationGestureWillBegin:(UISplitViewController *)svc API_AVAILABLE(ios(14.0));
+- (void)splitViewControllerInteractivePresentationGestureDidEnd:(UISplitViewController *)svc API_AVAILABLE(ios(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h	2020-06-18 10:42:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIView.h	2020-07-01 15:12:48.000000000 -0400
@@ -155,7 +155,7 @@
 @property (readonly, nonatomic, getter=isFocused) BOOL focused API_AVAILABLE(ios(9.0));
 
 /// The identifier of the focus group that this view belongs to. If this is nil, subviews inherit their superview's focus group.
- @property (nonatomic, readwrite, nullable) NSString *focusGroupIdentifier API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+@property (nonatomic, readwrite, nullable, copy) NSString *focusGroupIdentifier API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(tvos, watchos);
 
 @property (nonatomic) UISemanticContentAttribute semanticContentAttribute API_AVAILABLE(ios(9.0));
 

```