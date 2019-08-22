#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6807

``` diff
diff -ruN /tmp/91619-30413/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h
--- /tmp/91619-30413/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2019-08-19 19:25:19.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2019-08-06 20:59:27.000000000 -0400
@@ -12,7 +12,9 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIWindowScene.h>
+#import <UIKit/UIActivityItemsConfigurationReading.h>
 #import <AppKit/NSToolbarItem.h>
+#import <AppKit/NSSharingServicePickerToolbarItem.h>
 
 @class UITitlebar, NSToolbar, UIBarButtonItem;
 
@@ -65,6 +67,12 @@
 + (instancetype)itemWithItemIdentifier:(NSToolbarItemIdentifier)itemIdentifier barButtonItem:(UIBarButtonItem *)barButtonItem API_AVAILABLE(macCatalyst(13.0));
 @end
 
+@interface NSSharingServicePickerToolbarItem (UIActivityItemsConfiguration)
+
+@property (nonatomic, strong, nullable) id<UIActivityItemsConfigurationReading> activityItemsConfiguration API_AVAILABLE(macCatalyst(13.0));
+
+@end
+
 NS_ASSUME_NONNULL_END
 
 #endif
diff -ruN /tmp/91619-30413/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h
--- /tmp/91619-30413/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h	2019-08-19 19:25:16.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h	2019-08-06 20:59:27.000000000 -0400
@@ -14,7 +14,9 @@
 #import <UIKit/UIKitDefines.h>
 #import <UIKit/UIResponder.h>
 #import <UIKit/UIViewController.h>
+#import <UIKit/UIActivityItemsConfigurationReading.h>
 #import <AppKit/NSTouchBar.h>
+#import <AppKit/NSSharingServicePickerTouchBarItem.h>
 
 @class UIResponder, UIViewController;
 
@@ -44,6 +46,14 @@
 
 @end
 
+@interface NSSharingServicePickerTouchBarItem (UIActivityItemsConfiguration)
+/*
+ Expresses the payload of what should be shared.
+ If nil or the activityItemsConfiguration contains no valid data, the item will be disabled.
+ */
+@property (nonatomic, nullable, strong) id<UIActivityItemsConfigurationReading> activityItemsConfiguration;
+@end
+
 NS_ASSUME_NONNULL_END
 
 #endif
diff -ruN /tmp/91619-30413/UIKit.framework/Headers/UICollectionView.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h
--- /tmp/91619-30413/UIKit.framework/Headers/UICollectionView.h	2019-08-19 19:25:18.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2019-08-06 20:56:31.000000000 -0400
@@ -219,9 +219,14 @@
  * @abstract Called when the interaction is about to "commit" in response to the user tapping the preview.
  *
  * @param collectionView  This UICollectionView.
+ * @param configuration   Configuration of the currently displayed menu.
  * @param animator        Commit animator. Add animations to this object to run them alongside the commit transition.
  */
-- (void)collectionView:(UICollectionView *)collectionView willCommitMenuWithAnimator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)collectionView:(UICollectionView *)collectionView willPerformPreviewActionForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
+
+
+/// This method is deprecated and will be removed in a future seed. Please use its replacement.
+- (void)collectionView:(UICollectionView *)collectionView willCommitMenuWithAnimator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) API_DEPRECATED_WITH_REPLACEMENT("collectionView:willPerformPreviewActionForMenuWithConfiguration:animator:", ios(13.0, 13.0));
 
 @end
 
diff -ruN /tmp/91619-30413/UIKit.framework/Headers/UIContextMenuConfiguration.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuConfiguration.h
--- /tmp/91619-30413/UIKit.framework/Headers/UIContextMenuConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuConfiguration.h	2019-08-06 20:58:20.000000000 -0400
@@ -0,0 +1,53 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIContextMenuConfiguration.h>)
+//
+//  UIContextMenuConfiguration.h
+//  UIKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIAction.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIViewController;
+
+/*!
+ * @abstract Return a UIAction-based UIMenu describing the desired action hierarchy.
+ *
+ * @param suggestedActions  An array of suggested actions gathered from the UIResponder chain. You may choose to include
+ *                          some of these actions in the hierarchy returned from this block to display them in the resulting menu.
+ */
+typedef UIMenu * _Nullable (^UIContextMenuActionProvider)(NSArray<UIMenuElement *> *suggestedActions);
+
+/*!
+ * @abstract Return a UIViewController to be displayed as this menu's preview component.
+ */
+typedef UIViewController * _Nullable (^UIContextMenuContentPreviewProvider)(void);
+
+
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) @interface UIContextMenuConfiguration : NSObject
+
+@property (nonatomic, readonly) id<NSCopying> identifier;
+
+/*!
+ * @abstract Returns a UIContextMenuConfiguration.
+ *
+ * @param identifier       Optional unique identifier. If omitted, an NSUUID will be generated. May be used to
+ *                         identify this configuration throughout the interaction's lifecycle.
+ * @param previewProvider  Optional preview view controller provider block, called when the menu is about to be presented.
+ * @param actionProvider   Optional action provider block, called when the menu is about to be presented.
+ */
++ (instancetype)configurationWithIdentifier:(nullable id<NSCopying>)identifier
+                            previewProvider:(nullable UIContextMenuContentPreviewProvider)previewProvider
+                             actionProvider:(nullable UIContextMenuActionProvider)actionProvider;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIContextMenuConfiguration.h>
+#endif
diff -ruN /tmp/91619-30413/UIKit.framework/Headers/UIContextMenuInteraction.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h
--- /tmp/91619-30413/UIKit.framework/Headers/UIContextMenuInteraction.h	2019-08-19 19:25:17.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h	2019-08-06 21:03:57.000000000 -0400
@@ -10,44 +10,18 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIInteraction.h>
-#import <UIKit/UIAction.h>
+#import <UIKit/UIContextMenuConfiguration.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 @class UITargetedPreview;
 @protocol UIContextMenuInteractionDelegate;
 
-/*!
- * @abstract Return a UIAction-based UIMenu describing the desired action hierarchy.
- *
- * @param suggestedActions  An array of suggested actions gathered from the UIResponder chain. You may choose to include
- *                          some of these actions in the hierarchy returned from this block to display them in the resulting menu.
- */
-typedef UIMenu * _Nullable (^UIContextMenuActionProvider)(NSArray<UIMenuElement *> *suggestedActions);
-
-/*!
- * @abstract Return a UIViewController to be displayed as this menu's preview component.
- */
-typedef UIViewController * _Nullable (^UIContextMenuContentPreviewProvider)(void);
-
-
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) @interface UIContextMenuConfiguration : NSObject
-
-@property (nonatomic, readonly) id<NSCopying> identifier;
-
-/*!
- * @abstract Returns a UIContextMenuConfiguration.
- *
- * @param identifier       Optional unique identifier. If omitted, an NSUUID will be generated. May be used to
- *                         identify this configuration throughout the interaction's lifecycle.
- * @param previewProvider  Optional preview view controller provider block, called when the menu is about to be presented.
- * @param actionProvider   Optional action provider block, called when the menu is about to be presented.
- */
-+ (instancetype)configurationWithIdentifier:(nullable id<NSCopying>)identifier
-                            previewProvider:(nullable UIContextMenuContentPreviewProvider)previewProvider
-                             actionProvider:(nullable UIContextMenuActionProvider)actionProvider;
+typedef NS_ENUM(NSInteger, UIContextMenuInteractionCommitStyle) {
+    UIContextMenuInteractionCommitStyleDismiss = 0,
+    UIContextMenuInteractionCommitStylePop,
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
 
-@end
 
 
 UIKIT_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) @interface UIContextMenuInteraction : NSObject <UIInteraction>
@@ -69,14 +43,10 @@
 
 @end
 
-typedef NS_ENUM(NSInteger, UIContextMenuInteractionCommitStyle) {
-    UIContextMenuInteractionCommitStyleDismiss = 0,
-    UIContextMenuInteractionCommitStylePop,
-} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
 
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIContextMenuInteractionCommitAnimating <NSObject>
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIContextMenuInteractionAnimating <NSObject>
 
-@property (nonatomic) UIContextMenuInteractionCommitStyle preferredCommitStyle;
+/// Displayed preview view controller.
 @property (nonatomic, readonly, nullable) UIViewController *previewViewController;
 
 - (void)addAnimations:(void (^)(void))animations;
@@ -84,6 +54,14 @@
 
 @end
 
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIContextMenuInteractionCommitAnimating <UIContextMenuInteractionAnimating>
+
+/// Preferred animation style for the menu's commit action. Triggered when the user taps the preview.
+@property (nonatomic) UIContextMenuInteractionCommitStyle preferredCommitStyle;
+
+@end
+
+
 UIKIT_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) @protocol UIContextMenuInteractionDelegate <NSObject>
 
 /*!
@@ -121,24 +99,39 @@
 /*!
  * @abstract Called when the interaction is about to "commit" in response to the user tapping the preview.
  *
- * @param interaction  The UIContextMenuInteraction.
- * @param animator     Commit animator. Add animations to this object to run them alongside the commit transition.
+ * @param interaction    The UIContextMenuInteraction.
+ * @param configuration  Configuration of the currently displayed menu.
+ * @param animator       Commit animator. Add animations to this object to run them alongside the commit transition.
  */
-- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willCommitWithAnimator:(id<UIContextMenuInteractionCommitAnimating>)animator;
+- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willPerformPreviewActionForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(id<UIContextMenuInteractionCommitAnimating>)animator;
 
 /*!
- * @abstract Called when the interaction is about to present.
+ * @abstract Called when the interaction is about to display a menu.
  *
- * @param interaction The UIContextMenuInteraction.
+ * @param interaction    The UIContextMenuInteraction.
+ * @param configuration  The configuration of the menu about to be displayed by this interaction.
+ * @param animator       Appearance animator. Add animations to run them alongside the appearance transition.
  */
-- (void)contextMenuInteractionWillPresent:(UIContextMenuInteraction *)interaction;
+- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willDisplayMenuForConfiguration:(UIContextMenuConfiguration *)configuration animator:(nullable id<UIContextMenuInteractionAnimating>)animator;
 
 /*!
- * @abstract Called when the interaction ends.
+ * @abstract Called when the interaction is about to end.
  *
- * @param interaction The UIContextMenuInteraction.
+ * @param interaction    The UIContextMenuInteraction.
+ * @param configuration  Ending configuration.
+ * @param animator       Disappearance animator. Add animations to run them alongside the disappearance transition.
  */
-- (void)contextMenuInteractionDidEnd:(UIContextMenuInteraction *)interaction;
+- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willEndForConfiguration:(UIContextMenuConfiguration *)configuration animator:(nullable id<UIContextMenuInteractionAnimating>)animator;
+
+
+
+
+
+- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willCommitWithAnimator:(id<UIContextMenuInteractionCommitAnimating>)animator API_DEPRECATED_WITH_REPLACEMENT("contextMenuInteraction:willPerformPreviewActionForMenuWithConfiguration:animator:", ios(13.0, 13.0));
+
+- (void)contextMenuInteractionWillPresent:(UIContextMenuInteraction *)interaction API_DEPRECATED_WITH_REPLACEMENT("contextMenuInteraction:willDisplayMenuForConfiguration:animator:", ios(13.0, 13.0));
+
+- (void)contextMenuInteractionDidEnd:(UIContextMenuInteraction *)interaction API_DEPRECATED_WITH_REPLACEMENT("contextMenuInteraction:willEndForConfiguration:animator:", ios(13.0, 13.0));
 
 @end
 
diff -ruN /tmp/91619-30413/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /tmp/91619-30413/UIKit.framework/Headers/UIKitCore.h	2019-08-19 19:25:19.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-08-06 20:59:27.000000000 -0400
@@ -450,6 +450,7 @@
 
 #if __has_include(<UIKit/UIContextMenuInteraction.h>)
 #import <UIKit/UIContextMenuInteraction.h>
+#import <UIKit/UIContextMenuConfiguration.h>
 #endif
 
 #if __has_include(<UIKit/UITextFormattingCoordinator.h>)
diff -ruN /tmp/91619-30413/UIKit.framework/Headers/UITableView.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h
--- /tmp/91619-30413/UIKit.framework/Headers/UITableView.h	2019-08-19 19:25:19.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2019-08-06 20:58:21.000000000 -0400
@@ -251,10 +251,15 @@
 /*!
  * @abstract Called when the interaction is about to "commit" in response to the user tapping the preview.
  *
- * @param tableView  This UITableView.
- * @param animator   Commit animator. Add animations to this object to run them alongside the commit transition.
+ * @param tableView      This UITableView.
+ * @param configuration  Configuration of the currently displayed menu.
+ * @param animator       Commit animator. Add animations to this object to run them alongside the commit transition.
  */
-- (void)tableView:(UITableView *)tableView willCommitMenuWithAnimator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)tableView:(UITableView *)tableView willPerformPreviewActionForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
+
+
+/// This method is deprecated and will be removed in a future seed. Please use its replacement.
+- (void)tableView:(UITableView *)tableView willCommitMenuWithAnimator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) API_DEPRECATED_WITH_REPLACEMENT("tableView:willPerformPreviewActionForMenuWithConfiguration:animator:", ios(13.0, 13.0));
 
 @end
 

```