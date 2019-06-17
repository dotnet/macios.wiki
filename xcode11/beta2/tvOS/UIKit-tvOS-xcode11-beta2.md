#UIKit.framework

``` diff
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/NSText.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h
--- /tmp/67513-15552/UIKit.framework/Headers/NSText.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSText.h	2019-06-13 23:51:10.000000000 -0400
@@ -19,10 +19,10 @@
 /* Values for NSTextAlignment */
 typedef NS_ENUM(NSInteger, NSTextAlignment) {
     NSTextAlignmentLeft      = 0,    // Visually left aligned
-#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+#if TARGET_ABI_USES_IOS_VALUES
     NSTextAlignmentCenter    = 1,    // Visually centered
     NSTextAlignmentRight     = 2,    // Visually right aligned
-#else /* !TARGET_OS_IPHONE */
+#else /* !TARGET_ABI_USES_IOS_VALUES */
     NSTextAlignmentRight     = 1,    // Visually right aligned
     NSTextAlignmentCenter    = 2,    // Visually centered
 #endif
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h
--- /tmp/67513-15552/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2019-06-17 14:07:56.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2019-06-13 23:53:36.000000000 -0400
@@ -1,5 +1,4 @@
 #if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/NSToolbar+UIKitAdditions.h>)
-#if TARGET_OS_UIKITFORMAC
 //
 //  NSToolbar+UIKitAdditions.h
 //  UIKit
@@ -7,6 +6,11 @@
 //  Copyright © 2019 Apple Inc. All rights reserved.
 //
 
+#import <TargetConditionals.h>
+
+#if TARGET_OS_UIKITFORMAC
+
+#import <Foundation/Foundation.h>
 #import <UIKit/UIWindowScene.h>
 #import <AppKit/NSToolbarItem.h>
 
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h
--- /tmp/67513-15552/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h	2019-06-13 23:53:36.000000000 -0400
@@ -1,5 +1,4 @@
 #if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/NSTouchBar+UIKitAdditions.h>)
-#if TARGET_OS_UIKITFORMAC
 //
 //  NSTouchBar+UIKitAdditions.h
 //  UIKit
@@ -7,6 +6,11 @@
 //  Copyright © 2019 Apple Inc. All rights reserved.
 //
 
+#import <TargetConditionals.h>
+
+#if TARGET_OS_UIKITFORMAC
+
+#import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
 #import <UIKit/UIResponder.h>
 #import <UIKit/UIViewController.h>
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIAction.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIAction.h	2019-06-17 14:07:54.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h	2019-06-13 23:51:09.000000000 -0400
@@ -21,7 +21,7 @@
 
 typedef void (^UIActionHandler)(__kindof UIAction *action);
 
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIAction : UIMenuElement<UIAction *>
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIAction : UIMenuElement
 
 /// This action's options
 @property (nonatomic, readonly) UIActionOptions options;
@@ -46,39 +46,6 @@
 
 @end
 
-
-@interface UIMenu (UIAction)
-
-/*!
- * @abstract Creates a UIMenu with the given arguments.
- *
- * @param title       The menu's title.
- * @param children    The menu's action-based sub-elements and sub-menus.
- *
- * @return A new UIMenu.
- */
-+ (UIMenu<UIAction *> *)actionMenuWithTitle:(NSString *)title
-                                   children:(NSArray<UIMenuElement<UIAction *> *> *)children NS_SWIFT_NAME(create(title:children:));
-
-/*!
- * @abstract Creates a UIMenu with the given arguments.
- *
- * @param title       The menu's title.
- * @param image       Image to be displayed alongside the menu's title.
- * @param identifier  The menu's unique identifier. Pass nil to use an auto-generated identifier.
- * @param options     The menu's options.
- * @param children    The menu's action-based sub-elements and sub-menus.
- *
- * @return A new UIMenu.
- */
-+ (UIMenu<UIAction *> *)actionMenuWithTitle:(NSString *)title
-                                      image:(nullable UIImage *)image
-                                 identifier:(nullable UIMenuIdentifier)identifier
-                                    options:(UIMenuOptions)options
-                                   children:(NSArray<UIMenuElement<UIAction *> *> *)children NS_SWIFT_NAME(create(title:image:identifier:options:children:));
-
-@end
-
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UICommand.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h
--- /tmp/67513-15552/UIKit.framework/Headers/UICommand.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h	2019-06-10 22:42:19.000000000 -0400
@@ -74,7 +74,7 @@
 @end
 
 /// Represents an action to take.
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UICommand : UIMenuElement<UICommand *> <NSCopying, NSMutableCopying, NSSecureCoding>
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UICommand : UIMenuElement <NSCopying, NSMutableCopying, NSSecureCoding>
 
 /// Elaborated title, if any.
 @property (nullable, nonatomic, readonly) NSString *discoverabilityTitle;
@@ -221,31 +221,6 @@
 
 @end
 
-@interface UIMenu (UICommand)
-
-/// Creates a menu with the given arguments.
-///
-/// @param title  The menu's title.
-/// @param children The menu's action-based sub-elements and sub-menus.
-/// @return A new menu.
-+ (UIMenu<UICommand *> *)commandMenuWithTitle:(NSString *)title
-                                     children:(NSArray<UIMenuElement<UICommand *> *> *)children NS_SWIFT_NAME(create(title:children:));
-
-/// Creates a menu with the given arguments.
-///
-/// @param title The menu's title.
-/// @param image Image to be displayed alongside the menu's title.
-/// @param identifier The menu's unique identifier. Pass nil to use an auto-generated identifier.
-/// @param options The menu's options.
-/// @param children The menu's action-based sub-elements and sub-menus.
-+ (UIMenu<UICommand *> *)commandMenuWithTitle:(NSString *)title
-                                        image:(nullable UIImage *)image
-                                   identifier:(nullable UIMenuIdentifier)identifier
-                                      options:(UIMenuOptions)options
-                                     children:(NSArray<UIMenuElement<UICommand *> *> *)children NS_SWIFT_NAME(create(title:image:identifier:options:children:));
-
-@end
-
 /// -- Group identifiers for top-level menus
 
 /// Application menu top-level command group
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UICommandBuilder.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandBuilder.h
--- /tmp/67513-15552/UIKit.framework/Headers/UICommandBuilder.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandBuilder.h	2019-06-10 22:42:21.000000000 -0400
@@ -11,13 +11,15 @@
 #import <UIKit/UICommandGroup.h>
 #import <UIKit/UIMenu.h>
 
-@class UICommandSystem;
 @class UICommand;
+@class UICommandSystem;
 
 NS_ASSUME_NONNULL_BEGIN
 
+/** START OF V1 API, TO REMOVE **/
+
 /// Encapsulates access and mutation for a command group hierarchy.
-API_AVAILABLE(ios(13.0)) @protocol UICommandBuilder
+API_DEPRECATED_WITH_REPLACEMENT("UIMenuBuilder", ios(13.0, 13.0)) @protocol UICommandBuilder
 
 /// Which system we are building for.
 @property (nonatomic, readonly) UICommandSystem *system;
@@ -26,7 +28,7 @@
 ///
 /// @param identifier The identifier of the menu to fetch.
 /// @return The menu with the given identifier, or `nil` if no such menu.
-- (nullable UIMenu<UICommand *> *)menuForIdentifier:(UIMenuIdentifier)identifier NS_SWIFT_NAME(menu(for:));
+- (nullable UIMenu *)menuForIdentifier:(UIMenuIdentifier)identifier NS_SWIFT_NAME(menu(for:));
 
 /// Fetch the identified command.
 ///
@@ -39,110 +41,104 @@
 ///
 /// @param replacedIdentifier The identifier of the menu to be replaced.
 /// @param replacementGroup The replacement menu.
-- (void)replaceMenuForIdentifier:(UIMenuIdentifier)replacedIdentifier withMenu:(UIMenu<UICommand *> *)replacementMenu NS_SWIFT_NAME(replace(menu:with:));
+- (void)replaceMenuForIdentifier:(UIMenuIdentifier)replacedIdentifier withMenu:(UIMenu *)replacementMenu NS_SWIFT_NAME(replace(menu:with:));
 
 /// Replace the children of an identified parent menu.
 ///
 /// @param parentIdentifier The identifier of the parent menu.
 /// @param childrenBlock A block that returns the new children, given the old children.
 - (void)replaceChildrenOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier
-                         fromChildrenBlock:(NSArray<UIMenuElement<UICommand *> *> *(NS_NOESCAPE ^)(NSArray<UIMenuElement<UICommand *> *> *))childrenBlock NS_SWIFT_NAME(replaceChildren(ofMenu:from:));
+                         fromChildrenBlock:(NSArray<UIMenuElement *> *(NS_NOESCAPE ^)(NSArray<UIMenuElement *> *))childrenBlock NS_SWIFT_NAME(replaceChildren(ofMenu:from:));
 
 /// Insert a sibling menu before an identified sibling menu.
 ///
 /// @param siblingGroup The sibling menu to insert.
 /// @param siblingIdentifier The identifier of the sibling menu to insert before.
-- (void)insertSiblingMenu:(UIMenu<UICommand *> *)siblingMenu beforeMenuForIdentifier:(UIMenuIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:beforeMenu:));
+- (void)insertSiblingMenu:(UIMenu *)siblingMenu beforeMenuForIdentifier:(UIMenuIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:beforeMenu:));
 
 /// Insert a sibling menu before an identified sibling menu.
 ///
 /// @param siblingGroup The sibling menu to insert.
 /// @param siblingIdentifier The identifier of the sibling menu to insert before.
-- (void)insertSiblingMenu:(UIMenu<UICommand *> *)siblingMenu afterMenuForIdentifier:(UIMenuIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:afterMenu:));
+- (void)insertSiblingMenu:(UIMenu *)siblingMenu afterMenuForIdentifier:(UIMenuIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:afterMenu:));
 
 /// Insert a child menu at the start of an identified parent menu.
 ///
 /// @param childGroup The child menu to insert.
 /// @param parentIdentifier The identifier of the parent menu to insert at the start of.
-- (void)insertChildMenu:(UIMenu<UICommand *> *)childMenu atStartOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atStartOfMenu:));
+- (void)insertChildMenu:(UIMenu *)childMenu atStartOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atStartOfMenu:));
 
 /// Insert a child menu at the end of an identified parent menu.
 ///
 /// @param childGroup The child menu to insert.
 /// @param parentIdentifier The identifier of the parent menu to insert at the end of.
-- (void)insertChildMenu:(UIMenu<UICommand *> *)childMenu atEndOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atEndOfMenu:));
+- (void)insertChildMenu:(UIMenu *)childMenu atEndOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atEndOfMenu:));
 
 /// Remove an identified menu.
 ///
 /// @param removedIdentifier The menu to remove.
 - (void)removeMenuForIdentifier:(UIMenuIdentifier)removedIdentifier NS_SWIFT_NAME(remove(menu:));
 
-/** START OF V1 API, TO REMOVE **/
-
 /// Fetch the identified group.
 ///
 /// @param identifier The identifier of the group to fetch.
 /// @return The group with the given identifier, or `nil` if no such group.
-- (nullable UICommandGroup *)groupForIdentifier:(UICommandGroupIdentifier)identifier NS_SWIFT_NAME(group(_:)) API_DEPRECATED_WITH_REPLACEMENT("menuForIdentifier:", ios(13.0, 13.0));
+- (nullable UICommandGroup *)groupForIdentifier:(UICommandGroupIdentifier)identifier NS_SWIFT_NAME(group(_:));
 
 /// Replace an identified group with a group.
 ///
 /// @param replacedIdentifier The identifier of the group to be replaced.
 /// @param replacementGroup The replacement group.
-- (void)replaceGroupForIdentifier:(UICommandGroupIdentifier)replacedIdentifier withGroup:(UICommandGroup *)replacementGroup NS_SWIFT_NAME(replace(group:with:)) API_DEPRECATED_WITH_REPLACEMENT("replaceMenuForIdentifier:withMenu:", ios(13.0, 13.0));
+- (void)replaceGroupForIdentifier:(UICommandGroupIdentifier)replacedIdentifier withGroup:(UICommandGroup *)replacementGroup NS_SWIFT_NAME(replace(group:with:));
 
 /// Replace the children of an identified parent group.
 ///
 /// @param parentIdentifier The identifier of the parent group.
 /// @param childrenBlock A block that returns the new children, given the old children.
 - (void)replaceChildrenOfGroupForIdentifier:(UICommandGroupIdentifier)parentIdentifier
-                                  fromBlock:(NSArray<id<UICommandGroupable>> *(NS_NOESCAPE ^)(NSArray<id<UICommandGroupable>> *))childrenBlock NS_SWIFT_NAME(replaceChildren(ofGroup:from:))  API_DEPRECATED_WITH_REPLACEMENT("replaceChildrenOfMenuForIdentifier:fromChildrenBlock:", ios(13.0, 13.0));
+                                  fromBlock:(NSArray<id<UICommandGroupable>> *(NS_NOESCAPE ^)(NSArray<id<UICommandGroupable>> *))childrenBlock NS_SWIFT_NAME(replaceChildren(ofGroup:from:));
 
 /// Insert a sibling group before an identified sibling group.
 ///
 /// @param siblingGroup The sibling group to insert.
 /// @param siblingIdentifier The identifier of the sibling group to insert before.
-- (void)insertSiblingGroup:(UICommandGroup *)siblingGroup beforeGroupForIdentifier:(UICommandGroupIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:beforeGroup:)) API_DEPRECATED_WITH_REPLACEMENT("insertSiblingMenu:beforeMenuForIdentifier:", ios(13.0, 13.0));
+- (void)insertSiblingGroup:(UICommandGroup *)siblingGroup beforeGroupForIdentifier:(UICommandGroupIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:beforeGroup:));
 
 /// Insert a sibling group after an identified sibling group.
 ///
 /// @param siblingGroup The sibling group to insert.
 /// @param siblingIdentifier The identifier of the sibling group to insert after.
 /// @return Whether the insertion succeeded.
-- (void)insertSiblingGroup:(UICommandGroup *)siblingGroup afterGroupForIdentifier:(UICommandGroupIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:afterGroup:)) API_DEPRECATED_WITH_REPLACEMENT("insertSiblingMenu:afterMenuForIdentifier:", ios(13.0, 13.0));
+- (void)insertSiblingGroup:(UICommandGroup *)siblingGroup afterGroupForIdentifier:(UICommandGroupIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:afterGroup:));
 
 /// Insert a child group at the start of an identified parent group.
 ///
 /// @param childGroup The child group to insert.
 /// @param parentIdentifier The identifier of the parent group to insert at the start of.
-- (void)insertChildGroup:(UICommandGroup *)childGroup atStartOfGroupForIdentifier:(UICommandGroupIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atStartOfGroup:))  API_DEPRECATED_WITH_REPLACEMENT("insertChildMenu:atStartOfMenuForIdentifier:", ios(13.0, 13.0));
+- (void)insertChildGroup:(UICommandGroup *)childGroup atStartOfGroupForIdentifier:(UICommandGroupIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atStartOfGroup:));
 
 /// Insert a child group at the end of an identified parent group.
 ///
 /// @param childGroup The child group to insert.
 /// @param parentIdentifier The identifier of the parent group to insert at the end of.
-- (void)insertChildGroup:(UICommandGroup *)childGroup atEndOfGroupForIdentifier:(UICommandGroupIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atEndOfGroup:)) API_DEPRECATED_WITH_REPLACEMENT("insertChildMenu:atEndOfMenuForIdentifier:", ios(13.0, 13.0));;
+- (void)insertChildGroup:(UICommandGroup *)childGroup atEndOfGroupForIdentifier:(UICommandGroupIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atEndOfGroup:));
 
 /// Remove an identified group.
 ///
 /// @param removedIdentifier The group to remove.
-- (void)removeGroupForIdentifier:(UICommandGroupIdentifier)removedIdentifier NS_SWIFT_NAME(remove(group:)) API_DEPRECATED_WITH_REPLACEMENT("removeMenuForIdentifier:", ios(13.0, 13.0));;
-
-/** END OF V1 API, TO REMOVE **/
-
-/** START OF V1 API, TO REMOVE **/
+- (void)removeGroupForIdentifier:(UICommandGroupIdentifier)removedIdentifier NS_SWIFT_NAME(remove(group:));
 
 /// Find a command for an action.
 ///
 /// @note If several commands have the same action, this method returns the first one in depth-first order.
 /// @param action The action of the command to find.
 /// @return The first command found with the given action, or `nil` if no such command.
-- (nullable UICommand *)commandForAction:(SEL)action API_DEPRECATED_WITH_REPLACEMENT("commandForAction:propertyList:", ios(13.0, 13.0));
-
-/** END OF V1 API, TO REMOVE **/
+- (nullable UICommand *)commandForAction:(SEL)action;
 
 @end
 
+/** END OF V1 API, TO REMOVE **/
+
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UICommandGroup.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandGroup.h
--- /tmp/67513-15552/UIKit.framework/Headers/UICommandGroup.h	2019-06-17 14:07:56.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandGroup.h	2019-06-10 22:42:23.000000000 -0400
@@ -13,27 +13,22 @@
 @class UICommand;
 @protocol UICommandGroupable;
 
-typedef NSString *UICommandGroupIdentifier NS_SWIFT_NAME(UICommandGroup.Identifier) NS_TYPED_EXTENSIBLE_ENUM API_DEPRECATED_WITH_REPLACEMENT("UIMenuIdentifier", ios(13.0, 13.0));
+typedef UIMenuIdentifier UICommandGroupIdentifier;
+typedef UIMenuOptions UICommandGroupOptions;
 
-typedef NS_OPTIONS(NSUInteger, UICommandGroupOptions) {
+enum {
     /// Show group inline in parent, instead of hierarchically
     UICommandGroupOptionsDisplayInline = 1 << 0
-} NS_SWIFT_NAME(UICommandGroup.Options) API_DEPRECATED_WITH_REPLACEMENT("UIMenuOptions", ios(13.0, 13.0));
+};
 
 NS_ASSUME_NONNULL_BEGIN
 
 /// Represent a group of commands or subgroups.
-UIKIT_EXTERN API_DEPRECATED_WITH_REPLACEMENT("UIMenu", ios(13.0, 13.0)) @interface UICommandGroup : UIMenu<UICommand *>
+UIKIT_EXTERN API_DEPRECATED_WITH_REPLACEMENT("UIMenu", ios(13.0, 13.0)) @interface UICommandGroup : UIMenu
 
 /// Elaborated title, if any.
 @property (nullable, nonatomic, readonly) NSString *discoverabilityTitle;
 
-/// Options.
-#pragma clang diagnostic push
-#pragma clang diagnostic ignored "-Wincompatible-property-type"
-@property (nonatomic, readonly) UICommandGroupOptions options;
-#pragma clang diagnostic pop
-
 /// Initializes a command group.
 ///
 /// @param title Short display title. This should be localized.
@@ -54,7 +49,7 @@
 
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
-- (UICommandGroup *)menuByReplacingChildren:(NSArray<UIMenuElement<UICommand *> *> *)newChildren;
+- (UICommandGroup *)menuByReplacingChildren:(NSArray<UIMenuElement *> *)newChildren;
 
 /// Copies this command group, replacing the children.
 ///
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UICommandSystem.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandSystem.h
--- /tmp/67513-15552/UIKit.framework/Headers/UICommandSystem.h	2019-06-17 14:07:54.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandSystem.h	2019-06-13 23:51:08.000000000 -0400
@@ -8,11 +8,12 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UIMenuSystem.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /// The command system to build or rebuild.
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UICommandSystem : NSObject
+UIKIT_EXTERN API_DEPRECATED_WITH_REPLACEMENT("UIMenuSystem", ios(13.0, 13.0)) @interface UICommandSystem : UIMenuSystem
 
 /// The main command system.
 @property (class, nonatomic, readonly) UICommandSystem *mainSystem;
@@ -23,12 +24,6 @@
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
 
-/// Trigger a rebuild of this system at a suitable time.
-- (void)setNeedsRebuild;
-
-/// Trigger a revalidate of this system at a suitable time.
-- (void)setNeedsRevalidate;
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIContextMenuInteraction.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIContextMenuInteraction.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h	2019-06-13 23:51:04.000000000 -0400
@@ -23,7 +23,7 @@
  * @param suggestedActions  An array of suggested actions gathered from the UIResponder chain. You may choose to include
  *                          some of these actions in the hierarchy returned from this block to display them in the resulting menu.
  */
-typedef UIMenu<UIAction *> * _Nullable (^UIContextMenuActionProvider)(NSArray<UIMenuElement<UIAction *> *> *suggestedActions);
+typedef UIMenu * _Nullable (^UIContextMenuActionProvider)(NSArray<UIMenuElement *> *suggestedActions);
 
 /*!
  * @abstract Return a UIViewController to be displayed as this menu's preview component.
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIDocumentInteractionController.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIDocumentInteractionController.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h	2019-06-14 04:57:27.000000000 -0400
@@ -17,7 +17,7 @@
 
 @class UIImage, UIView, UIPopoverController;
 
-NS_CLASS_AVAILABLE_IOS(3_2) __TVOS_PROHIBITED @interface UIDocumentInteractionController : NSObject <UIActionSheetDelegate>
+API_AVAILABLE(ios(3.2)) __TVOS_PROHIBITED @interface UIDocumentInteractionController : NSObject <UIActionSheetDelegate>
 
 + (UIDocumentInteractionController *)interactionControllerWithURL:(NSURL *)url; // use file to determine UTI. assumes file is complete
 
@@ -59,7 +59,7 @@
 
 @end
 
-NS_CLASS_AVAILABLE_IOS(13_0) __TVOS_PROHIBITED @protocol UIDocumentInteractionControllerDelegate <NSObject>
+API_AVAILABLE(ios(3.2)) __TVOS_PROHIBITED @protocol UIDocumentInteractionControllerDelegate <NSObject>
 
 @optional
 
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIDocumentPickerViewController.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIDocumentPickerViewController.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentPickerViewController.h	2019-06-13 23:51:06.000000000 -0400
@@ -12,12 +12,6 @@
 	
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NS_ENUM(NSUInteger, UIDocumentPickerUserInterfaceStyle) {
-    UIDocumentPickerUserInterfaceStyleWhite = 0,
-    UIDocumentPickerUserInterfaceStyleLight,
-    UIDocumentPickerUserInterfaceStyleDark,
-} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos,watchos,tvos) NS_SWIFT_NAME(UIDocumentPickerViewController.PickerUserInterfaceStyle);
-
 @class UIDocumentPickerViewController, UIDocumentMenuViewController;
 
 API_UNAVAILABLE(tvos) @protocol UIDocumentPickerDelegate <NSObject>
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIFontPickerViewController.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontPickerViewController.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIFontPickerViewController.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontPickerViewController.h	2019-06-13 23:51:07.000000000 -0400
@@ -8,7 +8,6 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIViewController.h>
-#import <UIKit/UIFontDescriptor.h>
 #import <UIKit/UIFontPickerViewControllerConfiguration.h>
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIFontPickerViewControllerConfiguration.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontPickerViewControllerConfiguration.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIFontPickerViewControllerConfiguration.h	2019-06-17 14:07:56.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontPickerViewControllerConfiguration.h	2019-06-13 23:51:07.000000000 -0400
@@ -8,12 +8,25 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
+#import <UIKit/UIFontDescriptor.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 UIKIT_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos) @interface UIFontPickerViewControllerConfiguration : NSObject <NSCopying>
 
-@property (nonatomic) BOOL includeFaces; // Indicates if individual faces can be selected instead of just families.
+// Indicates if individual faces can be selected instead of just families.
+@property (nonatomic) BOOL includeFaces;
+
+@property (nonatomic) BOOL displayUsingSystemFont; // Indicates if all fonts should be shown in the system font instead of themselves.
+
+// Filter to fonts with just the specified traits.
+@property (nonatomic) UIFontDescriptorSymbolicTraits filteredTraits;
+
+// Filter fonts based on languages supported using a predicate. The predicate is evaluated against an array of string language identifiers (conforming to UTS #35) supported by the font.
+@property (nullable, copy, nonatomic) NSPredicate *filteredLanguagesPredicate;
+
+// Generate a filter predicate to filter to fonts that support one of the specified language identifiers (conforming to UTS #35).
++ (nullable NSPredicate *)filterPredicateForFilteredLanguages:(NSArray<NSString *> *)filteredLanguages;
 
 @end
 
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIImage.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIImage.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2019-06-14 02:39:42.000000000 -0400
@@ -15,6 +15,9 @@
 #import <UIKit/UIColor.h>
 #import <UIKit/UIGeometry.h>
 #import <UIKit/NSItemProvider+UIKitAdditions.h>
+#if __has_include(<UIKit/NSTextAttachment.h>)
+#import <UIKit/NSTextAttachment.h>
+#endif
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -216,7 +219,7 @@
  * That means that `b` might be a different image, but it will still have the same rendering mode
  * as `image`.
  */
-- (nullable UIImage *)imageWithConfiguration:(UIImageConfiguration *)configuration API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
+- (UIImage *)imageWithConfiguration:(UIImageConfiguration *)configuration API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
 
 /*
  * Symbol configuration support
@@ -248,6 +251,10 @@
  */
 - (nullable UIImage *)imageByApplyingSymbolConfiguration:(UIImageSymbolConfiguration *)configuration API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
 
+
+- (UIImage *)imageWithTintColor:(UIColor *)color;
+- (UIImage *)imageWithTintColor:(UIColor *)color renderingMode:(UIImageRenderingMode)renderingMode;
+
 @end
 
 @interface UIImage (PreconfiguredSystemImages)
@@ -267,6 +274,14 @@
 
 @end
 
+#if __has_include(<UIKit/NSTextAttachment.h>)
+@interface NSTextAttachment (UIImage)
+
++ (NSTextAttachment *)textAttachmentWithImage:(UIImage *)image;
+
+@end
+#endif
+
 
 @interface UIImage(UIImageDeprecated)
 
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIInterface.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInterface.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIInterface.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIInterface.h	2019-06-10 22:42:20.000000000 -0400
@@ -92,7 +92,6 @@
 @property (class, nonatomic, readonly) UIColor *systemYellowColor       API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos);
 @property (class, nonatomic, readonly) UIColor *systemPinkColor         API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos);
 @property (class, nonatomic, readonly) UIColor *systemPurpleColor       API_AVAILABLE(ios(9.0), tvos(9.0)) API_UNAVAILABLE(watchos);
-@property (class, nonatomic, readonly) UIColor *systemBrownColor        API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
 @property (class, nonatomic, readonly) UIColor *systemTealColor         API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos);
 @property (class, nonatomic, readonly) UIColor *systemIndigoColor       API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
 
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIKitCore.h	2019-06-17 14:07:56.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-06-13 23:53:38.000000000 -0400
@@ -5,6 +5,7 @@
 //  Copyright (c) 2005-2018 Apple Inc. All rights reserved.
 //
 
+#import <TargetConditionals.h>
 #import <UIKit/UIKitDefines.h>
 
 #if __has_include(<UIKit/UIAccelerometer.h>)
@@ -441,9 +442,11 @@
 #import <UIKit/UIAction.h>
 #endif
 
-#if __has_include(<UIKit/UIMenuElement.h>)
-#import <UIKit/UIMenuElement.h>
+#if __has_include(<UIKit/UIMenu.h>)
 #import <UIKit/UIMenu.h>
+#import <UIKit/UIMenuBuilder.h>
+#import <UIKit/UIMenuElement.h>
+#import <UIKit/UIMenuSystem.h>
 #endif
 
 #if __has_include(<UIKit/UIContextMenuInteraction.h>)
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIMenu.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIMenu.h	2019-06-17 14:07:54.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h	2019-06-13 23:51:07.000000000 -0400
@@ -10,7 +10,7 @@
 #import <UIKit/UIKitDefines.h>
 #import <UIKit/UIMenuElement.h>
 
-typedef NSString *UIMenuIdentifier NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(ios(13.0));
+typedef NSString *UIMenuIdentifier NS_SWIFT_NAME(UIMenu.Identifier) NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(ios(13.0));
 
 typedef NS_OPTIONS(NSUInteger, UIMenuOptions) {
     /// Show children inline in parent, instead of hierarchically
@@ -18,11 +18,11 @@
 
     /// Indicates whether the menu should be rendered with a destructive appearance in its parent
     UIMenuOptionsDestructive    = 1 << 1,
-} API_AVAILABLE(ios(13.0));
+} NS_SWIFT_NAME(UIMenu.Options) API_AVAILABLE(ios(13.0));
 
 NS_ASSUME_NONNULL_BEGIN
 
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenu<T> : UIMenuElement<T> <NSSecureCoding>
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenu : UIMenuElement <NSSecureCoding>
 
 /// Unique identifier.
 @property (nonatomic, readonly) UIMenuIdentifier identifier;
@@ -31,7 +31,35 @@
 @property (nonatomic, readonly) UIMenuOptions options;
 
 /// The menu's sub-elements and sub-menus.
-@property (nonatomic, readonly) NSArray<UIMenuElement<T> *> *children;
+@property (nonatomic, readonly) NSArray<UIMenuElement *> *children;
+
+/*!
+ * @abstract Creates a UIMenu with the given arguments.
+ *
+ * @param title       The menu's title.
+ * @param children    The menu's action-based sub-elements and sub-menus.
+ *
+ * @return A new UIMenu.
+ */
++ (UIMenu *)menuWithTitle:(NSString *)title
+                 children:(NSArray<UIMenuElement *> *)children NS_SWIFT_UNAVAILABLE("Use init(title:image:identifier:options:children:) instead");
+
+/*!
+ * @abstract Creates a UIMenu with the given arguments.
+ *
+ * @param title       The menu's title.
+ * @param image       Image to be displayed alongside the menu's title.
+ * @param identifier  The menu's unique identifier. Pass nil to use an auto-generated identifier.
+ * @param options     The menu's options.
+ * @param children    The menu's action-based sub-elements and sub-menus.
+ *
+ * @return A new UIMenu.
+ */
++ (UIMenu *)menuWithTitle:(NSString *)title
+                    image:(nullable UIImage *)image
+               identifier:(nullable UIMenuIdentifier)identifier
+                  options:(UIMenuOptions)options
+                 children:(NSArray<UIMenuElement *> *)children NS_REFINED_FOR_SWIFT;
 
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
@@ -45,7 +73,7 @@
  *
  * @return A copy of this menu with updated children.
  */
-- (UIMenu<T> *)menuByReplacingChildren:(NSArray<UIMenuElement<T> *> *)newChildren;
+- (UIMenu *)menuByReplacingChildren:(NSArray<UIMenuElement *> *)newChildren;
 
 @end
 
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIMenuBuilder.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIMenuBuilder.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h	2019-06-13 23:51:03.000000000 -0400
@@ -0,0 +1,85 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIMenuBuilder.h>)
+//
+//  UIMenuBuilder.h
+//  UIKit
+//
+//  Copyright (c) 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <UIKit/UIMenu.h>
+
+@class UICommand;
+@class UIMenuSystem;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// Encapsulates access and mutation for a command group hierarchy.
+API_AVAILABLE(ios(13.0)) @protocol UIMenuBuilder
+
+/// Which system we are building for.
+@property (nonatomic, readonly) UIMenuSystem *system;
+
+/// Fetch the identified menu.
+///
+/// @param identifier The identifier of the menu to fetch.
+/// @return The menu with the given identifier, or `nil` if no such menu.
+- (nullable UIMenu *)menuForIdentifier:(UIMenuIdentifier)identifier NS_SWIFT_NAME(menu(for:));
+
+/// Fetch the identified command.
+///
+/// @param action The action of the command to find.
+/// @param propertyList Property list object to distinguish commands, if needed.
+/// @return The command with the given action and property list, or `nil` if no such command.
+- (nullable UICommand *)commandForAction:(SEL)action propertyList:(nullable id)propertyList NS_REFINED_FOR_SWIFT;
+
+/// Replace an identified menu with a menu.
+///
+/// @param replacedIdentifier The identifier of the menu to be replaced.
+/// @param replacementGroup The replacement menu.
+- (void)replaceMenuForIdentifier:(UIMenuIdentifier)replacedIdentifier withMenu:(UIMenu *)replacementMenu NS_SWIFT_NAME(replace(menu:with:));
+
+/// Replace the children of an identified parent menu.
+///
+/// @param parentIdentifier The identifier of the parent menu.
+/// @param childrenBlock A block that returns the new children, given the old children.
+- (void)replaceChildrenOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier
+                         fromChildrenBlock:(NSArray<UIMenuElement *> *(NS_NOESCAPE ^)(NSArray<UIMenuElement *> *))childrenBlock NS_SWIFT_NAME(replaceChildren(ofMenu:from:));
+
+/// Insert a sibling menu before an identified sibling menu.
+///
+/// @param siblingGroup The sibling menu to insert.
+/// @param siblingIdentifier The identifier of the sibling menu to insert before.
+- (void)insertSiblingMenu:(UIMenu *)siblingMenu beforeMenuForIdentifier:(UIMenuIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:beforeMenu:));
+
+/// Insert a sibling menu before an identified sibling menu.
+///
+/// @param siblingGroup The sibling menu to insert.
+/// @param siblingIdentifier The identifier of the sibling menu to insert before.
+- (void)insertSiblingMenu:(UIMenu *)siblingMenu afterMenuForIdentifier:(UIMenuIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:afterMenu:));
+
+/// Insert a child menu at the start of an identified parent menu.
+///
+/// @param childGroup The child menu to insert.
+/// @param parentIdentifier The identifier of the parent menu to insert at the start of.
+- (void)insertChildMenu:(UIMenu *)childMenu atStartOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atStartOfMenu:));
+
+/// Insert a child menu at the end of an identified parent menu.
+///
+/// @param childGroup The child menu to insert.
+/// @param parentIdentifier The identifier of the parent menu to insert at the end of.
+- (void)insertChildMenu:(UIMenu *)childMenu atEndOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atEndOfMenu:));
+
+/// Remove an identified menu.
+///
+/// @param removedIdentifier The menu to remove.
+- (void)removeMenuForIdentifier:(UIMenuIdentifier)removedIdentifier NS_SWIFT_NAME(remove(menu:));
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIMenuBuilder.h>
+#endif
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIMenuElement.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuElement.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIMenuElement.h	2019-06-17 14:07:54.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuElement.h	2019-06-13 23:51:04.000000000 -0400
@@ -16,7 +16,7 @@
 
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenuElement<__covariant T> : NSObject <NSCopying, UICommandGroupable>
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenuElement : NSObject <NSCopying, UICommandGroupable>
 #pragma clang diagnostic pop
 
 /// The element's title.
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIMenuSystem.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuSystem.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIMenuSystem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuSystem.h	2019-06-13 23:51:07.000000000 -0400
@@ -0,0 +1,38 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIMenuSystem.h>)
+//
+//  UIMenuSystem.h
+//  UIKit
+//
+//  Copyright (c) 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// The command system to build or rebuild.
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenuSystem : NSObject
+
+/// The main command system.
+@property (class, nonatomic, readonly) UIMenuSystem *mainSystem;
+
+/// The context command system.
+@property (class, nonatomic, readonly) UIMenuSystem *contextSystem;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/// Trigger a rebuild of this system at a suitable time.
+- (void)setNeedsRebuild;
+
+/// Trigger a revalidate of this system at a suitable time.
+- (void)setNeedsRevalidate;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIMenuSystem.h>
+#endif
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIResponder.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIResponder.h	2019-06-17 14:07:54.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2019-06-10 22:42:18.000000000 -0400
@@ -16,6 +16,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @protocol UICommandBuilder;
+@protocol UIMenuBuilder;
 
 @class UICommandValidation;
 @class UIPress;
@@ -23,6 +24,11 @@
 
 typedef NSDictionary<NSAttributedStringKey, id> * _Nonnull(^UITextAttributesConversionHandler)(NSDictionary<NSAttributedStringKey, id> * _Nonnull);
 
+typedef NS_ENUM(NSInteger, UIEditingInteractionConfiguration) {
+    UIEditingInteractionConfigurationNone              = 0,
+    UIEditingInteractionConfigurationDefault           = 1,      // Default
+} API_AVAILABLE(ios(13.0));
+
 @protocol UIResponderStandardEditActions <NSObject>
 @optional
 - (void)cut:(nullable id)sender API_AVAILABLE(ios(3.0));
@@ -89,16 +95,20 @@
 // Allows an action to be forwarded to another target. By default checks -canPerformAction:withSender: to either return self, or go up the responder chain.
 - (nullable id)targetForAction:(SEL)action withSender:(nullable id)sender API_AVAILABLE(ios(7.0));
 
-// Overrides for command building and validation
-- (void)buildCommandsWithBuilder:(id<UICommandBuilder>)builder;
+// Overrides for menu building and validation
+- (void)buildMenuWithBuilder:(id<UIMenuBuilder>)builder;
 - (void)validateCommand:(UIMutableCommand *)command;
 
 /** START OF V1 API, TO REMOVE **/
+- (void)buildCommandsWithBuilder:(id<UICommandBuilder>)builder API_DEPRECATED_WITH_REPLACEMENT("buildMenuWithBuilder:", ios(13.0, 13.0));
 - (UICommandValidation *)validationForCommand:(UICommand *)command API_DEPRECATED_WITH_REPLACEMENT("validateCommand:", ios(13.0, 13.0));
 /** END OF V1 API, TO REMOVE **/
 
 @property(nullable, nonatomic,readonly) NSUndoManager *undoManager API_AVAILABLE(ios(3.0));
 
+// Productivity editing interaction support for undo/redo/cut/copy/paste gestures
+@property (nonatomic, readonly) UIEditingInteractionConfiguration editingInteractionConfiguration API_AVAILABLE(ios(13.0));
+
 @end
 
 @interface UIResponder (UIResponderKeyCommands)
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UIScene.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScene.h
--- /tmp/67513-15552/UIKit.framework/Headers/UIScene.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScene.h	2019-06-13 23:51:03.000000000 -0400
@@ -41,7 +41,7 @@
 // An empty options dictionary will result in the same behavior as the older openURL call,
 // aside from the fact that this is asynchronous and calls the completion handler rather than returning a result.
 // The completion handler is called on the main queue.
-//- (void)openURL:(NSURL*)url options:(nullable UISceneOpenExternalURLOptions *)options completionHandler:(void (^ __nullable)(BOOL success))completion;
+- (void)openURL:(NSURL*)url options:(nullable UISceneOpenExternalURLOptions *)options completionHandler:(void (^ __nullable)(BOOL success))completion;
 
 // A title for the scene to allow the system to differentiate multiple scenes for the user.
 // If set to nil or an empty string, the system will not display a title.
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UISceneOptions.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneOptions.h
--- /tmp/67513-15552/UIKit.framework/Headers/UISceneOptions.h	2019-06-17 14:07:56.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneOptions.h	2019-06-14 04:57:22.000000000 -0400
@@ -22,7 +22,8 @@
 // A set of UIOpenURLContexts to handle on connection
 @property (nonatomic, readonly, copy) NSSet<UIOpenURLContext *> *URLContexts;
 
-// A NSString containing the bundle ID of the originating application
+// A NSString containing the bundle ID of the originating application.
+// non-nil if the originating application and this application share the same team identifier.
 @property (nullable, nonatomic, readonly) NSString *sourceApplication;
 
 // The type of a handoff user activity if one is pending on connect.
@@ -51,7 +52,8 @@
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
 
-// A NSString containing the bundle ID of the originating application
+// A NSString containing the bundle ID of the originating application.
+// non-nil if the originating application and this application share the same team identifier.
 @property (nullable, nonatomic, readonly) NSString *sourceApplication;
 
 // A property-list typed object corresponding to what the originating application passed in UIDocumentInteractionController's annotation property
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UITableView.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h
--- /tmp/67513-15552/UIKit.framework/Headers/UITableView.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2019-06-14 04:57:25.000000000 -0400
@@ -64,9 +64,9 @@
     UITableViewRowActionStyleDefault = 0,
     UITableViewRowActionStyleDestructive = UITableViewRowActionStyleDefault,
     UITableViewRowActionStyleNormal
-} API_DEPRECATED_WITH_REPLACEMENT("UIContextualActionStyle", ios(8.0, 13.0)) API_UNAVAILABLE(tvos);
+} API_DEPRECATED("Use UIContextualAction and related APIs instead.", ios(8.0, 13.0)) API_UNAVAILABLE(tvos);
 
-UIKIT_EXTERN API_DEPRECATED_WITH_REPLACEMENT("UIContextualAction", ios(8.0, 13.0)) API_UNAVAILABLE(tvos)
+UIKIT_EXTERN API_DEPRECATED("Use UIContextualAction and related APIs instead.", ios(8.0, 13.0)) API_UNAVAILABLE(tvos)
 @interface UITableViewRowAction : NSObject <NSCopying>
 
 + (instancetype)rowActionWithStyle:(UITableViewRowActionStyle)style title:(nullable NSString *)title handler:(void (^)(UITableViewRowAction *action, NSIndexPath *indexPath))handler;
diff -ruN /tmp/67513-15552/UIKit.framework/Headers/UITargetedDragPreview.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITargetedDragPreview.h
--- /tmp/67513-15552/UIKit.framework/Headers/UITargetedDragPreview.h	2019-06-17 14:07:55.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITargetedDragPreview.h	2019-06-13 23:51:08.000000000 -0400
@@ -16,6 +16,16 @@
 @end
 
 UIKIT_EXTERN API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos) @interface UITargetedDragPreview : UITargetedPreview
+
+/* Returns a preview with the same view and parameters, but a new target.
+ *
+ * You might call this in a UIDropInteractionDelegate in
+ * -dropInteraction:previewForDroppingItem:withDefault:, or in
+ * a UIDropInteractionDelegate in -dropInteraction:previewForCancellingItem:withDefault:,
+ * to direct the default UITargetedDragPreview to a different target.
+ */
+- (UITargetedDragPreview *)retargetedPreviewWithTarget:(UIDragPreviewTarget *)newTarget;
+
 @end
 
 NS_ASSUME_NONNULL_END

```