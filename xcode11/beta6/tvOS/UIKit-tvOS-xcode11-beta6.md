#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6807

``` diff
diff -ruN /tmp/343-10916/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h
--- /tmp/343-10916/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2019-08-19 19:27:32.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2019-08-06 21:06:30.000000000 -0400
@@ -12,7 +12,10 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIWindowScene.h>
+#import <UIKit/UIActivityItemsConfigurationReading.h>
 #import <AppKit/NSToolbarItem.h>
+#import <AppKit/NSMenuToolbarItem.h>
+#import <AppKit/NSSharingServicePickerToolbarItem.h>
 
 @class UITitlebar, NSToolbar, UIBarButtonItem;
 
@@ -63,6 +66,28 @@
  UIBarButtonItems with a UIBarButtonSystemItem will be appropriately configured as well.
  */
 + (instancetype)itemWithItemIdentifier:(NSToolbarItemIdentifier)itemIdentifier barButtonItem:(UIBarButtonItem *)barButtonItem API_AVAILABLE(macCatalyst(13.0));
+
+/*
+ When the window is too small to display an item, it will be clipped but remain accessible from a "clipped items" menu containing the menu item returned here.
+ Singleton menu items will be clickable, while submenu items will be represented as a pull down.
+ By default, this method returns a singleton menu item with item label as the title. For standard items, the target, action is set.
+ */
+@property (nonatomic, nullable, copy) UIMenuElement *itemMenuFormRepresentation API_AVAILABLE(macCatalyst(13.0));
+@end
+
+@interface NSMenuToolbarItem (NSToolbarAdditions)
+/*
+ The menu presented to the user from the item.
+ If the item has an action, an arrow will be shown to the user next to the button to access the menu.
+ This will also be shown as the actionMenuFormRepresentation unless otherwise set.
+ */
+@property (nonatomic, copy) UIMenu *itemMenu API_AVAILABLE(macCatalyst(13.0));
+@end
+
+@interface NSSharingServicePickerToolbarItem (UIActivityItemsConfiguration)
+
+@property (nonatomic, strong, nullable) id<UIActivityItemsConfigurationReading> activityItemsConfiguration API_AVAILABLE(macCatalyst(13.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/343-10916/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h
--- /tmp/343-10916/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h	2019-08-19 19:27:30.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h	2019-08-06 21:06:26.000000000 -0400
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
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UIAction.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h
--- /tmp/343-10916/UIKit.framework/Headers/UIAction.h	2019-08-19 19:27:30.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h	2019-08-06 21:04:03.000000000 -0400
@@ -50,7 +50,8 @@
 + (instancetype)actionWithTitle:(NSString *)title
                           image:(nullable UIImage *)image
                      identifier:(nullable UIActionIdentifier)identifier
-                        handler:(UIActionHandler)handler NS_REFINED_FOR_SWIFT;
+                        handler:(UIActionHandler)handler
+    NS_SWIFT_UNAVAILABLE("Use init(title:image:identifier:discoverabilityTitle:attributes:state:handler:) instead.");
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UICollectionView.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h
--- /tmp/343-10916/UIKit.framework/Headers/UICollectionView.h	2019-08-19 19:27:32.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2019-08-06 20:56:31.000000000 -0400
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
 
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UICommand.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h
--- /tmp/343-10916/UIKit.framework/Headers/UICommand.h	2019-08-19 19:27:30.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h	2019-08-06 21:03:58.000000000 -0400
@@ -93,7 +93,8 @@
 + (instancetype)commandWithTitle:(NSString *)title
                            image:(nullable UIImage *)image
                           action:(SEL)action
-                    propertyList:(nullable id)propertyList NS_REFINED_FOR_SWIFT;
+                    propertyList:(nullable id)propertyList
+    NS_SWIFT_UNAVAILABLE("Use init(title:image:action:propertyList:alternates:discoverabilityTitle:attributes:state:) instead.");
 
 /// Initializes a keyless command with alternates.
 ///
@@ -107,7 +108,8 @@
                            image:(nullable UIImage *)image
                           action:(SEL)action
                     propertyList:(nullable id)propertyList
-                      alternates:(NSArray<UICommandAlternate *> *)alternates NS_REFINED_FOR_SWIFT;
+                      alternates:(NSArray<UICommandAlternate *> *)alternates
+    NS_SWIFT_UNAVAILABLE("Use init(title:image:action:propertyList:alternates:discoverabilityTitle:attributes:state:) instead.");
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
@@ -116,147 +118,6 @@
 
 @end
 
-/// -- Group identifiers for top-level menus
-
-/// Application menu top-level command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuApplication API_AVAILABLE(ios(13.0));
-
-/// File menu top-level command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuFile API_AVAILABLE(ios(13.0));
-
-/// Edit menu top-level command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuEdit API_AVAILABLE(ios(13.0));
-
-/// View menu top-level command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuView API_AVAILABLE(ios(13.0));
-
-/// Window menu top-level command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuWindow API_AVAILABLE(ios(13.0));
-
-/// Help menu top-level command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuHelp API_AVAILABLE(ios(13.0));
-
-/// -- Group identifiers for Application menu sections
-
-/// About command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuAbout API_AVAILABLE(ios(13.0));
-
-/// Preferences command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuPreferences API_AVAILABLE(ios(13.0));
-
-/// Services command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuServices API_AVAILABLE(ios(13.0));
-
-/// Hide, Hide Others, Show All command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuHide API_AVAILABLE(ios(13.0));
-
-/// Quit command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuQuit API_AVAILABLE(ios(13.0));
-
-/// -- Group identifiers for File menu sections
-
-/// New scene group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuNewScene API_AVAILABLE(ios(13.0));
-
-/// Close group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuClose API_AVAILABLE(ios(13.0));
-
-/// Print group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuPrint API_AVAILABLE(ios(13.0));
-
-/// -- Group identifiers for Edit menu sections
-
-/// Undo, Redo group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuUndoRedo API_AVAILABLE(ios(13.0));
-
-/// Cut, Copy, Paste, Delete, Select, Select All command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuStandardEdit API_AVAILABLE(ios(13.0));
-
-// Find command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuFind API_AVAILABLE(ios(13.0));
-
-/// Replace..., Transliterate Chinese command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuReplace API_AVAILABLE(ios(13.0));
-
-/// Share command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuShare API_AVAILABLE(ios(13.0));
-
-/// Bold, Italics, Underline inline command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuTextStyle API_AVAILABLE(ios(13.0));
-
-/// Spelling command group contained within Edit group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuSpelling API_AVAILABLE(ios(13.0));
-
-/// Show Spelling, Check Document Now command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuSpellingPanel API_AVAILABLE(ios(13.0));
-
-/// Check Spelling While Typing and other spelling and grammar-checking options command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuSpellingOptions API_AVAILABLE(ios(13.0));
-
-/// Substitutions command group contained within Edit group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuSubstitutions API_AVAILABLE(ios(13.0));
-
-// Show Substitutions command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuSubstitutionsPanel API_AVAILABLE(ios(13.0));
-
-/// Smart Copy, Smart Paste, Smart Quotes, and other substitution options command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuSubstitutionOptions API_AVAILABLE(ios(13.0));
-
-/// Transformations command group contained within Edit menu (contains Make Uppercase, Make Lowercase, Capitalize)
-UIKIT_EXTERN const UIMenuIdentifier UIMenuTransformations API_AVAILABLE(ios(13.0));
-
-/// Speech command group contained within Edit menu (contains Speak, Speak..., Pause)
-UIKIT_EXTERN const UIMenuIdentifier UIMenuSpeech API_AVAILABLE(ios(13.0));
-
-/// Lookup command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuLookup API_AVAILABLE(ios(13.0));
-
-/// Learn command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuLearn API_AVAILABLE(ios(13.0));
-
-/// Format top-level command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuFormat API_AVAILABLE(ios(13.0));
-
-/// Font command group contained within Format menu (contains UIMenuTextStyle)
-UIKIT_EXTERN const UIMenuIdentifier UIMenuFont API_AVAILABLE(ios(13.0));
-
-/// Bigger and Smaller command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuTextSize API_AVAILABLE(ios(13.0));
-
-/// Show Colors command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuTextColor API_AVAILABLE(ios(13.0));
-
-/// Copy Style and Paste Style command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuTextStylePasteboard API_AVAILABLE(ios(13.0));
-
-/// Text command group contained within Format menu (contains UIMenuAlignment and UIMenuWritingDirection)
-UIKIT_EXTERN const UIMenuIdentifier UIMenuText API_AVAILABLE(ios(13.0));
-
-/// Default, Right to Left, Left to Right command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuWritingDirection API_AVAILABLE(ios(13.0));
-
-/// Align Left, Center, Justify, Align Right command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuAlignment API_AVAILABLE(ios(13.0));
-
-/// -- Group identifiers for View menu sections
-
-/// Show/Hide and Customize Toolbar group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuToolbar API_AVAILABLE(ios(13.0));
-
-/// Fullscreen command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuFullscreen API_AVAILABLE(ios(13.0));
-
-/// -- Group identifiers for Window menu sections
-
-/// Minimize, Zoom command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuMinimizeAndZoom API_AVAILABLE(ios(13.0));
-
-/// Bring All to Front, Arrange in Front command group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuBringAllToFront API_AVAILABLE(ios(13.0));
-
-// Root-level group
-UIKIT_EXTERN const UIMenuIdentifier UIMenuRoot API_AVAILABLE(ios(13.0));
-
 // UICommand.propertyList value to indicate that a command is a Sharing menu item. Such an item automatically receives a standard Share submenu.
 UIKIT_EXTERN NSString *const UICommandTagShare API_AVAILABLE(ios(13.0));
 
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UIContextMenuConfiguration.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuConfiguration.h
--- /tmp/343-10916/UIKit.framework/Headers/UIContextMenuConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuConfiguration.h	2019-08-06 21:03:58.000000000 -0400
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
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UIContextMenuInteraction.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h
--- /tmp/343-10916/UIKit.framework/Headers/UIContextMenuInteraction.h	2019-08-19 19:27:31.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h	2019-08-06 21:03:57.000000000 -0400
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
 
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UIKeyCommand.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h
--- /tmp/343-10916/UIKit.framework/Headers/UIKeyCommand.h	2019-08-19 19:27:30.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h	2019-08-06 21:04:02.000000000 -0400
@@ -61,7 +61,8 @@
                           action:(SEL)action
                            input:(NSString *)input
                    modifierFlags:(UIKeyModifierFlags)modifierFlags
-                    propertyList:(nullable id)propertyList NS_REFINED_FOR_SWIFT;
+                    propertyList:(nullable id)propertyList
+    NS_SWIFT_UNAVAILABLE("Use init(title:image:action:input:modifierFlags:propertyList:alternates:discoverabilityTitle:attributes:state:) instead.");
 
 /// Initializes a key command with alternates.
 ///
@@ -79,7 +80,8 @@
                            input:(NSString *)input
                    modifierFlags:(UIKeyModifierFlags)modifierFlags
                     propertyList:(nullable id)propertyList
-                      alternates:(NSArray<UICommandAlternate *> *)alternates NS_REFINED_FOR_SWIFT;
+                      alternates:(NSArray<UICommandAlternate *> *)alternates
+    NS_SWIFT_UNAVAILABLE("Use init(title:image:action:input:modifierFlags:propertyList:alternates:discoverabilityTitle:attributes:state:) instead.");
 
 // The action for UIKeyCommands should accept a single (id)sender, as do the UIResponderStandardEditActions above
 
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /tmp/343-10916/UIKit.framework/Headers/UIKit.apinotes	2019-07-23 02:26:28.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-08-08 00:46:28.000000000 -0400
@@ -1383,8 +1383,6 @@
   Availability: nonswift
 - Name: UISceneWillConnectNotification
   SwiftName: UIScene.willConnectNotification
-- Name: UISceneDidConnectNotification
-  SwiftName: UIScene.didConnectNotification
 - Name: UISceneWillDisconnectNotification
   SwiftName: UIScene.willDisconnectNotification
 - Name: UISceneDidDisconnectNotification
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /tmp/343-10916/UIKit.framework/Headers/UIKitCore.h	2019-08-19 19:27:32.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-08-08 04:09:19.000000000 -0400
@@ -26,6 +26,9 @@
 #import <UIKit/UIActivityViewController.h>
 #import <UIKit/UIDocumentInteractionController.h>
 #endif
+
+#import <UIKit/NSToolbar+UIKitAdditions.h>
+#import <UIKit/NSTouchBar+UIKitAdditions.h>
 #endif
 
 #if __has_include(<UIKit/UIActivityIndicatorView.h>)
@@ -450,6 +453,7 @@
 
 #if __has_include(<UIKit/UIContextMenuInteraction.h>)
 #import <UIKit/UIContextMenuInteraction.h>
+#import <UIKit/UIContextMenuConfiguration.h>
 #endif
 
 #if __has_include(<UIKit/UITextFormattingCoordinator.h>)
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UIMenu.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h
--- /tmp/343-10916/UIKit.framework/Headers/UIMenu.h	2019-08-19 19:27:30.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h	2019-08-06 21:04:01.000000000 -0400
@@ -59,7 +59,7 @@
                     image:(nullable UIImage *)image
                identifier:(nullable UIMenuIdentifier)identifier
                   options:(UIMenuOptions)options
-                 children:(NSArray<UIMenuElement *> *)children NS_REFINED_FOR_SWIFT;
+                 children:(NSArray<UIMenuElement *> *)children NS_SWIFT_UNAVAILABLE("Use init(title:image:identifier:options:children:) instead");
 
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
@@ -77,6 +77,147 @@
 
 @end
 
+/// -- Identifiers for top-level menus
+
+/// Application menu top-level menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuApplication API_AVAILABLE(ios(13.0));
+
+/// File menu top-level menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuFile API_AVAILABLE(ios(13.0));
+
+/// Edit menu top-level menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuEdit API_AVAILABLE(ios(13.0));
+
+/// View menu top-level menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuView API_AVAILABLE(ios(13.0));
+
+/// Window menu top-level menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuWindow API_AVAILABLE(ios(13.0));
+
+/// Help menu top-level menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuHelp API_AVAILABLE(ios(13.0));
+
+/// -- Identifiers for Application submenus
+
+/// About menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuAbout API_AVAILABLE(ios(13.0));
+
+/// Preferences menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuPreferences API_AVAILABLE(ios(13.0));
+
+/// Services menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuServices API_AVAILABLE(ios(13.0));
+
+/// Hide, Hide Others, Show All menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuHide API_AVAILABLE(ios(13.0));
+
+/// Quit menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuQuit API_AVAILABLE(ios(13.0));
+
+/// -- Identifiers for File submenus
+
+/// New scene menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuNewScene API_AVAILABLE(ios(13.0));
+
+/// Close menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuClose API_AVAILABLE(ios(13.0));
+
+/// Print menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuPrint API_AVAILABLE(ios(13.0));
+
+/// -- Identifiers for Edit submenus
+
+/// Undo, Redo menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuUndoRedo API_AVAILABLE(ios(13.0));
+
+/// Cut, Copy, Paste, Delete, Select, Select All menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuStandardEdit API_AVAILABLE(ios(13.0));
+
+/// Find menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuFind API_AVAILABLE(ios(13.0));
+
+/// Replace..., Transliterate Chinese menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuReplace API_AVAILABLE(ios(13.0));
+
+/// Share menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuShare API_AVAILABLE(ios(13.0));
+
+/// Bold, Italics, Underline  menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuTextStyle API_AVAILABLE(ios(13.0));
+
+/// Spelling menu contained within Edit menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuSpelling API_AVAILABLE(ios(13.0));
+
+/// Show Spelling, Check Document Now menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuSpellingPanel API_AVAILABLE(ios(13.0));
+
+/// Check Spelling While Typing and other spelling and grammar-checking options menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuSpellingOptions API_AVAILABLE(ios(13.0));
+
+/// Substitutions menu contained within Edit menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuSubstitutions API_AVAILABLE(ios(13.0));
+
+// Show Substitutions menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuSubstitutionsPanel API_AVAILABLE(ios(13.0));
+
+/// Smart Copy, Smart Paste, Smart Quotes, and other substitution options menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuSubstitutionOptions API_AVAILABLE(ios(13.0));
+
+/// Transformations menu contained within Edit menu (contains Make Uppercase, Make Lowercase, Capitalize)
+UIKIT_EXTERN const UIMenuIdentifier UIMenuTransformations API_AVAILABLE(ios(13.0));
+
+/// Speech menu contained within Edit menu (contains Speak, Speak..., Pause)
+UIKIT_EXTERN const UIMenuIdentifier UIMenuSpeech API_AVAILABLE(ios(13.0));
+
+/// Lookup menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuLookup API_AVAILABLE(ios(13.0));
+
+/// Learn menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuLearn API_AVAILABLE(ios(13.0));
+
+/// Format top-level menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuFormat API_AVAILABLE(ios(13.0));
+
+/// Font menu contained within Format menu (contains UIMenuTextStyle)
+UIKIT_EXTERN const UIMenuIdentifier UIMenuFont API_AVAILABLE(ios(13.0));
+
+/// Bigger and Smaller menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuTextSize API_AVAILABLE(ios(13.0));
+
+/// Show Colors menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuTextColor API_AVAILABLE(ios(13.0));
+
+/// Copy Style and Paste Style menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuTextStylePasteboard API_AVAILABLE(ios(13.0));
+
+/// Text menu contained within Format menu (contains UIMenuAlignment and UIMenuWritingDirection)
+UIKIT_EXTERN const UIMenuIdentifier UIMenuText API_AVAILABLE(ios(13.0));
+
+/// Default, Right to Left, Left to Right menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuWritingDirection API_AVAILABLE(ios(13.0));
+
+/// Align Left, Center, Justify, Align Right menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuAlignment API_AVAILABLE(ios(13.0));
+
+/// -- Identifiers for View submenus
+
+/// Show/Hide and Customize Toolbar menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuToolbar API_AVAILABLE(ios(13.0));
+
+/// Fullscreen menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuFullscreen API_AVAILABLE(ios(13.0));
+
+/// -- Identifiers for Window submenus
+
+/// Minimize, Zoom menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuMinimizeAndZoom API_AVAILABLE(ios(13.0));
+
+/// Bring All to Front, Arrange in Front menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuBringAllToFront API_AVAILABLE(ios(13.0));
+
+/// Root-level menu
+UIKIT_EXTERN const UIMenuIdentifier UIMenuRoot API_AVAILABLE(ios(13.0));
+
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UIMenuBuilder.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h
--- /tmp/343-10916/UIKit.framework/Headers/UIMenuBuilder.h	2019-08-19 19:27:30.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h	2019-08-06 21:03:56.000000000 -0400
@@ -16,7 +16,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-/// Encapsulates access and mutation for a command group hierarchy.
+/// Encapsulates access and mutation for a menu hierarchy.
 API_AVAILABLE(ios(13.0)) @protocol UIMenuBuilder
 
 /// Which system we are building for.
diff -ruN /tmp/343-10916/UIKit.framework/Headers/UITableView.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h
--- /tmp/343-10916/UIKit.framework/Headers/UITableView.h	2019-08-19 19:27:32.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2019-08-06 20:58:21.000000000 -0400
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