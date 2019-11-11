#UIKit.framework

## waleed

``` diff
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2019-09-03 21:30:22.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2019-09-19 11:08:53.000000000 -0400
@@ -14,6 +14,7 @@
 #import <UIKit/UIWindowScene.h>
 #import <UIKit/UIActivityItemsConfigurationReading.h>
 #import <AppKit/NSToolbarItem.h>
+#import <AppKit/NSMenuToolbarItem.h>
 #import <AppKit/NSSharingServicePickerToolbarItem.h>
 
 @class UITitlebar, NSToolbar, UIBarButtonItem;
@@ -65,6 +66,22 @@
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
 @end
 
 @interface NSSharingServicePickerToolbarItem (UIActivityItemsConfiguration)
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h	2019-09-03 21:29:13.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h	2019-09-19 11:07:45.000000000 -0400
@@ -50,7 +50,8 @@
 + (instancetype)actionWithTitle:(NSString *)title
                           image:(nullable UIImage *)image
                      identifier:(nullable UIActionIdentifier)identifier
-                        handler:(UIActionHandler)handler NS_REFINED_FOR_SWIFT;
+                        handler:(UIActionHandler)handler
+    NS_SWIFT_UNAVAILABLE("Use init(title:image:identifier:discoverabilityTitle:attributes:state:handler:) instead.");
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h	2019-09-03 21:25:50.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h	2019-09-19 11:07:38.000000000 -0400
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
 
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h	2019-09-03 21:26:00.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h	2019-09-19 11:07:45.000000000 -0400
@@ -129,10 +129,10 @@
 
 - (NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot;
 
-// Apply a snapshot to the collection view committing to the new data source state.
+// Apply a snapshot to the table view committing to the new data source state.
 //
 //   animatingDifferences == YES: perform a diff between the current UITableView state and the snapshot and animate the update.
-//   animatingDifferences == NO: commit to the new collection view state from the snapshot. The changes will not be animated.
+//   animatingDifferences == NO: commit to the new table view state from the snapshot. The changes will not be animated.
 //
 //   If the (optional) completion block is specified, it will be called on the main queue when the animations are completed.
 //
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2019-09-05 18:39:19.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2019-08-13 03:26:30.000000000 -0400
@@ -69,7 +69,7 @@
 // Core attribute access
 @property(nonatomic, readonly) NSString *postscriptName;
 @property(nonatomic, readonly) CGFloat   pointSize;
-@property(nonatomic, readonly) CGAffineTransform matrix;
+@property(nonatomic, readonly) CGAffineTransform matrix API_UNAVAILABLE(macCatalyst);
 @property(nonatomic, readonly) UIFontDescriptorSymbolicTraits symbolicTraits;
 
 - (nullable id)objectForKey:(UIFontDescriptorAttributeName)anAttribute;
@@ -94,7 +94,7 @@
 
 - (UIFontDescriptor *)fontDescriptorByAddingAttributes:(NSDictionary<UIFontDescriptorAttributeName, id> *)attributes; // the new attributes take precedence over the existing ones in the receiver
 - (UIFontDescriptor *)fontDescriptorWithSize:(CGFloat)newPointSize;
-- (UIFontDescriptor *)fontDescriptorWithMatrix:(CGAffineTransform)matrix;
+- (UIFontDescriptor *)fontDescriptorWithMatrix:(CGAffineTransform)matrix API_UNAVAILABLE(macCatalyst);
 - (UIFontDescriptor *)fontDescriptorWithFace:(NSString *)newFace;
 - (UIFontDescriptor *)fontDescriptorWithFamily:(NSString *)newFamily;
 
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2019-09-05 18:37:14.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2019-09-19 11:07:37.000000000 -0400
@@ -46,8 +46,13 @@
  is visually indistinguishable from UIImageResizingModeStretch.
  */
 typedef NS_ENUM(NSInteger, UIImageResizingMode) {
-    UIImageResizingModeTile,
-    UIImageResizingModeStretch,
+#if TARGET_ABI_USES_IOS_VALUES
+    UIImageResizingModeTile = 0,
+    UIImageResizingModeStretch = 1,
+#else /* TARGET_ABI_USES_IOS_VALUES */
+    UIImageResizingModeStretch = 0,
+    UIImageResizingModeTile = 1,
+#endif /* TARGET_ABI_USES_IOS_VALUES */
 };
 
 /* Images are created with UIImageRenderingModeAutomatic by default. An image with this mode is interpreted as a template image or an original image based on the context in which it is rendered. For example, navigation bars, tab bars, toolbars, and segmented controls automatically treat their foreground images as templates, while image views and web views treat their images as originals. You can use UIImageRenderingModeAlwaysTemplate to force your image to always be rendered as a template or UIImageRenderingModeAlwaysOriginal to force your image to always be rendered as an original.
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h	2019-09-03 21:29:11.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h	2019-08-19 23:51:00.000000000 -0400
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
 
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-08-12 01:46:19.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-08-13 00:01:13.000000000 -0400
@@ -1383,8 +1383,6 @@
   Availability: nonswift
 - Name: UISceneWillConnectNotification
   SwiftName: UIScene.willConnectNotification
-- Name: UISceneDidConnectNotification
-  SwiftName: UIScene.didConnectNotification
 - Name: UISceneWillDisconnectNotification
   SwiftName: UIScene.willDisconnectNotification
 - Name: UISceneDidDisconnectNotification
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-09-03 21:30:16.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-08-13 03:26:28.000000000 -0400
@@ -26,6 +26,9 @@
 #import <UIKit/UIActivityViewController.h>
 #import <UIKit/UIDocumentInteractionController.h>
 #endif
+
+#import <UIKit/NSToolbar+UIKitAdditions.h>
+#import <UIKit/NSTouchBar+UIKitAdditions.h>
 #endif
 
 #if __has_include(<UIKit/UIActivityIndicatorView.h>)
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h	2019-09-03 21:29:10.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h	2019-08-19 23:50:59.000000000 -0400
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
+/// Find menu; empty in the default menubar configuration. Applications should use this when adding their own Find-related menu items.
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
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h	2019-09-03 21:29:02.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h	2019-09-19 11:07:37.000000000 -0400
@@ -16,7 +16,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-/// Encapsulates access and mutation for a command group hierarchy.
+/// Encapsulates access and mutation for a menu hierarchy.
 API_AVAILABLE(ios(13.0)) @protocol UIMenuBuilder
 
 /// Which system we are building for.

```
