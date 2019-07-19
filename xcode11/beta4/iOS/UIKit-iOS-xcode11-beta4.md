#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6618

``` diff
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/NSDataAsset.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDataAsset.h
--- /tmp/17156-27388/UIKit.framework/Headers/NSDataAsset.h	2019-07-17 15:20:28.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDataAsset.h	2019-07-12 11:20:23.000000000 -0400
@@ -11,19 +11,24 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+#if !__NSDATAASSET_SHARED_SECTION__
+#define __NSDATAASSET_SHARED_SECTION__ 1
+
+typedef NSString * NSDataAssetName NS_SWIFT_BRIDGED_TYPEDEF API_AVAILABLE(ios(9.0), macos(10.11), tvos(9.0), watchos(2.0));
+
 /// NSDataAsset represents the contents of data entries in your asset catalog.
 /// Data assets are not in the same class of stored content as images, so you cannot use a data asset to get image data for an image.
-UIKIT_EXTERN API_AVAILABLE(ios(9.0)) @interface NSDataAsset : NSObject<NSCopying>
+UIKIT_EXTERN API_AVAILABLE(ios(9.0), macos(10.11), tvos(9.0), watchos(2.0)) @interface NSDataAsset : NSObject<NSCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
 
 /// Equivalent to -initWithName:name bundle:[NSBundle mainBundle];
-- (nullable instancetype)initWithName:(NSString *)name;
+- (nullable instancetype)initWithName:(NSDataAssetName)name;
 /// Create a data asset with the given name from the given bundle. Returns nil if the asset was not found.
-- (nullable instancetype)initWithName:(NSString *)name bundle:(NSBundle *)bundle NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithName:(NSDataAssetName)name bundle:(NSBundle *)bundle NS_DESIGNATED_INITIALIZER;
 
 /// The name used to reference the data asset
-@property (nonatomic, readonly, copy) NSString *name;
+@property (nonatomic, readonly, copy) NSDataAssetName name;
 /// The data for this asset, as stored in the asset catalog
 @property (nonatomic, readonly, copy) NSData *data;
 /// The Uniform Type Identifier for this data object.
@@ -31,6 +36,8 @@
 
 @end
 
+#endif // __NSDATAASSET_SHARED_SECTION__
+
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/ShareSheet.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/ShareSheet.h
--- /tmp/17156-27388/UIKit.framework/Headers/ShareSheet.h	2019-07-17 15:20:27.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/ShareSheet.h	2019-07-12 11:20:18.000000000 -0400
@@ -2,7 +2,6 @@
 //  ShareSheet.h
 //  ShareSheet
 //
-//  Created by Jacob Klapper on 12/15/17.
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIActivity.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivity.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIActivity.h	2019-07-17 15:20:30.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivity.h	2019-07-12 11:20:18.000000000 -0400
@@ -1,4 +1,4 @@
-#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<ShareSheet/UIActivity.h>)
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<ShareSheet/UIActivity.h>)
 //
 //  UIActivity.h
 //  UIKit
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIActivityItemProvider.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemProvider.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIActivityItemProvider.h	2019-07-17 15:20:28.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemProvider.h	2019-07-12 11:20:24.000000000 -0400
@@ -1,4 +1,4 @@
-#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<ShareSheet/UIActivityItemProvider.h>)
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<ShareSheet/UIActivityItemProvider.h>)
 //
 //  UIActivityItemProvider.h
 //  UIKit
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIActivityViewController.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIActivityViewController.h	2019-07-17 15:20:30.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityViewController.h	2019-07-12 11:20:21.000000000 -0400
@@ -1,4 +1,4 @@
-#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<ShareSheet/UIActivityViewController.h>)
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<ShareSheet/UIActivityViewController.h>)
 //
 //  UIActivityViewController.h
 //  UIKit
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIApplication.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIApplication.h	2019-07-17 15:20:29.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2019-07-12 11:20:20.000000000 -0400
@@ -493,7 +493,7 @@
 UIKIT_EXTERN NSNotificationName const UIApplicationProtectedDataDidBecomeAvailable       API_AVAILABLE(ios(4.0));
 
 UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsURLKey                   NS_SWIFT_NAME(url) API_AVAILABLE(ios(3.0)); // userInfo contains NSURL with launch URL
-UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsSourceApplicationKey     NS_SWIFT_NAME(sourceApplication) API_AVAILABLE(ios(3.0)); // userInfo contains NSString with launch app bundle ID
+UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsSourceApplicationKey     NS_SWIFT_NAME(sourceApplication) API_AVAILABLE(ios(3.0)); // userInfo contains NSString with bundle ID of the originating application; non-nil if the originating application and this application share the same team identifier
 UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsRemoteNotificationKey    NS_SWIFT_NAME(remoteNotification) API_AVAILABLE(ios(3.0)) API_UNAVAILABLE(tvos); // userInfo contains NSDictionary with payload
 UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsLocalNotificationKey     NS_SWIFT_NAME(localNotification) API_DEPRECATED("Use UserNotifications Framework's -[UNUserNotificationCenterDelegate didReceiveNotificationResponse:withCompletionHandler:]", ios(4.0, 10.0)) API_UNAVAILABLE(tvos); // userInfo contains a UILocalNotification
 UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsAnnotationKey            NS_SWIFT_NAME(annotation) API_AVAILABLE(ios(3.2)); // userInfo contains object with annotation property list
@@ -511,7 +511,7 @@
 UIKIT_EXTERN NSString *const UIApplicationOpenSettingsURLString API_AVAILABLE(ios(8.0));
 
 // Keys for application:openURL:options:
-UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsSourceApplicationKey NS_SWIFT_NAME(sourceApplication) API_AVAILABLE(ios(9.0));   // value is an NSString containing the bundle ID of the originating application
+UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsSourceApplicationKey NS_SWIFT_NAME(sourceApplication) API_AVAILABLE(ios(9.0));   // value is an NSString containing the bundle ID of the originating application; non-nil if the originating application and this application share the same team identifier
 UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsAnnotationKey NS_SWIFT_NAME(annotation) API_AVAILABLE(ios(9.0));   // value is a property-list typed object corresponding to what the originating application passed in UIDocumentInteractionController's annotation property
 UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsOpenInPlaceKey NS_SWIFT_NAME(openInPlace) API_AVAILABLE(ios(9.0));   // value is a bool NSNumber. Copy the file before use if this value is NO, or is not present.
 
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIColor.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIColor.h	2019-07-17 15:20:25.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h	2019-07-12 11:20:23.000000000 -0400
@@ -115,8 +115,8 @@
  * As much as possible, use the given trait collection to make that decision, not other state.
  */
 
-+ (UIColor *)colorWithDynamicProvider:(UIColor * (^)(UITraitCollection *))dynamicProvider API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
-- (UIColor *)initWithDynamicProvider:(UIColor * (^)(UITraitCollection *))dynamicProvider API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
++ (UIColor *)colorWithDynamicProvider:(UIColor * (^)(UITraitCollection *traitCollection))dynamicProvider API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
+- (UIColor *)initWithDynamicProvider:(UIColor * (^)(UITraitCollection *traitCollection))dynamicProvider API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 /* Resolve any color to its most fundamental form (a non-dynamic color) for a specific trait collection.
  */
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UICommand.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h
--- /tmp/17156-27388/UIKit.framework/Headers/UICommand.h	2019-07-17 15:20:26.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h	2019-07-12 11:17:59.000000000 -0400
@@ -19,15 +19,9 @@
     UICommandStateOff API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementStateOff", ios(13.0, 13.0)),
     UICommandStateOn API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementStateOn", ios(13.0, 13.0)),
     UICommandStateMixed API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementStateMixed", ios(13.0, 13.0)),
-    UICommandStateHidden API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementOptionsHidden", ios(13.0, 13.0))
+    UICommandStateHidden API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementAttributesHidden", ios(13.0, 13.0))
 };
 
-typedef NS_OPTIONS(NSUInteger, UICommandStateMask) {
-    UICommandStateMaskOn = 1 << UICommandStateOn,
-    UICommandStateMaskMixed = 1 << UICommandStateMixed,
-    UICommandStateMaskHidden = 1 << UICommandStateHidden
-} NS_SWIFT_NAME(UICommand.StateMask) API_DEPRECATED("Do not use", ios(13.0, 13.0));
-
 /** END OF V1 API, TO REMOVE **/
 
 typedef NS_OPTIONS(NSInteger, UIKeyModifierFlags) {
@@ -128,111 +122,6 @@
                     propertyList:(nullable id)propertyList
                       alternates:(NSArray<UICommandAlternate *> *)alternates NS_REFINED_FOR_SWIFT;
 
-/** START OF V1 API, TO REMOVE **/
-
-/// Whether to enable or disable the command.
-@property (nonatomic, getter=isEnabled) BOOL enabled API_DEPRECATED_WITH_REPLACEMENT("attributes", ios(13.0, 13.0));
-
-/// Property list object to distinguish commands, if needed.
-@property (nullable, nonatomic, readonly) id __propertyList API_DEPRECATED_WITH_REPLACEMENT("propertyList", ios(13.0, 13.0));
-
-/// Visible states that can appear next to the command.
-@property (nonatomic, readonly) UICommandStateMask supportedStates API_DEPRECATED("Do not use", ios(13.0, 13.0));
-
-/// Initializes a keyless command.
-///
-/// @param title Short display title. This should be localized.
-/// @param image Image that can appear next to this command, if needed.
-/// @param action Action to take on choosing this command.
-/// @param propertyList Property list object to distinguish commands, if needed.
-/// @return A new keyless command.
-+ (instancetype)commandWithTitle:(NSString *)title
-                          action:(SEL)action
-                    propertyList:(nullable id)propertyList NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("commandWithTitle:action:propertyList:", ios(13.0, 13.0));
-
-/// Initializes a keyless command with alternates.
-///
-/// @param title Short display title. This should be localized.
-/// @param image Image that can appear next to this command, if needed.
-/// @param action Action to take on choosing this command.
-/// @param propertyList Property list object to distinguish commands, if needed.
-/// @param alternates Alternates that differ in modifier flags.
-/// @return A new keyless command with alternates.
-+ (instancetype)commandWithTitle:(NSString *)title
-                          action:(SEL)action
-                    propertyList:(nullable id)propertyList
-                      alternates:(NSArray<UICommandAlternate *> *)alternates NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("commandWithTitle:image:action:propertyList:", ios(13.0, 13.0));
-
-/// Initializes a keyless command.
-///
-/// @param title Short display title. This should be localized.
-/// @param discoverabilityTitle Elaborated title, if any. This should be localized.
-/// @param action Action to take on choosing this command alternate.
-/// @param propertyList Property list object to distinguish commands, if needed.
-/// @param supportedStates Visible states that can appear next to the command
-/// @return A new keyless command.
-+ (instancetype)commandWithTitle:(NSString *)title
-            discoverabilityTitle:(nullable NSString *)discoverabilityTitle
-                          action:(SEL)action
-                    propertyList:(nullable id)propertyList
-                 supportedStates:(UICommandStateMask)supportedStates NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("commandWithTitle:action:propertyList:", ios(13.0, 13.0));
-
-/// Initializes a keyless command with alternates.
-///
-/// @param title Short display title. This should be localized.
-/// @param discoverabilityTitle Elaborated title, if any. This should be localized.
-/// @param action Action to take on choosing this command alternate.
-/// @param propertyList Property list object to distinguish commands, if needed.
-/// @param supportedStates Visible states that can appear next to the command.
-/// @param alternates Alternates that differ in modifier flags.
-/// @return A new keyless command with alternates.
-+ (instancetype)commandWithTitle:(NSString *)title
-            discoverabilityTitle:(nullable NSString *)discoverabilityTitle
-                          action:(SEL)action
-                    propertyList:(nullable id)propertyList
-                 supportedStates:(UICommandStateMask)supportedStates
-                      alternates:(NSArray<UICommandAlternate *> *)alternates NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("commandWithTitle:action:propertyList:alternates:", ios(13.0, 13.0));
-
-/// Initializes a key command.
-///
-/// @param title Short display title. This should be localized.
-/// @param discoverabilityTitle Elaborated title, if any. This should be localized.
-/// @param action Action to take on choosing this command alternate.
-/// @param propertyList Property list object to distinguish commands, if needed.
-/// @param supportedStates Visible states that can appear next to the command.
-/// @param input Keys that must be pressed to choose this command.
-/// @param modifierFlags Bit mask of key modifier flags to choose this command.
-/// @return A new key command.
-+ (instancetype)commandWithTitle:(NSString *)title
-            discoverabilityTitle:(nullable NSString *)discoverabilityTitle
-                          action:(SEL)action
-                    propertyList:(nullable id)propertyList
-                 supportedStates:(UICommandStateMask)supportedStates
-                           input:(NSString *)input
-                   modifierFlags:(UIKeyModifierFlags)modifierFlags NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("UIKeyCommand", ios(13.0, 13.0));
-
-/// Initializes a key command with alternates.
-///
-/// @param title Short display title. This should be localized.
-/// @param discoverabilityTitle Elaborated title, if any. This should be localized.
-/// @param action Action to take on choosing this command alternate.
-/// @param propertyList Property list object to distinguish commands, if needed.
-/// @param supportedStates Visible states that can appear next to the command.
-/// @param input Keys that must be pressed to choose this command.
-/// @param modifierFlags Bit mask of key modifier flags to choose this command.
-/// @param alternates Alternates that differ in modifier flags.
-/// @return A new key command.
-+ (instancetype)commandWithTitle:(NSString *)title
-            discoverabilityTitle:(nullable NSString *)discoverabilityTitle
-                          action:(SEL)action
-                    propertyList:(nullable id)propertyList
-                 supportedStates:(UICommandStateMask)supportedStates
-                           input:(NSString *)input
-                   modifierFlags:(UIKeyModifierFlags)modifierFlags
-                      alternates:(NSArray<UICommandAlternate *> *)alternates NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("UIKeyCommand", ios(13.0, 13.0));
-
-/** END OF V1 API, TO REMOVE **/
-
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
 
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UICommandBuilder.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandBuilder.h
--- /tmp/17156-27388/UIKit.framework/Headers/UICommandBuilder.h	2019-07-17 15:20:29.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandBuilder.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,146 +0,0 @@
-#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICommandBuilder.h>)
-//
-//  UICommandBuilder.h
-//  UIKit
-//
-//  Copyright (c) 2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-#import <UIKit/UICommandGroup.h>
-#import <UIKit/UIMenu.h>
-
-@class UICommand;
-@class UICommandSystem;
-
-NS_ASSUME_NONNULL_BEGIN
-
-/** START OF V1 API, TO REMOVE **/
-
-/// Encapsulates access and mutation for a command group hierarchy.
-API_DEPRECATED_WITH_REPLACEMENT("UIMenuBuilder", ios(13.0, 13.0)) @protocol UICommandBuilder
-
-/// Which system we are building for.
-@property (nonatomic, readonly) UICommandSystem *system;
-
-/// Fetch the identified menu.
-///
-/// @param identifier The identifier of the menu to fetch.
-/// @return The menu with the given identifier, or `nil` if no such menu.
-- (nullable UIMenu *)menuForIdentifier:(UIMenuIdentifier)identifier NS_SWIFT_NAME(menu(for:));
-
-/// Fetch the identified command.
-///
-/// @param action The action of the command to find.
-/// @param propertyList Property list object to distinguish commands, if needed.
-/// @return The command with the given action and property list, or `nil` if no such command.
-- (nullable UICommand *)commandForAction:(SEL)action propertyList:(nullable id)propertyList NS_REFINED_FOR_SWIFT;
-
-/// Replace an identified menu with a menu.
-///
-/// @param replacedIdentifier The identifier of the menu to be replaced.
-/// @param replacementGroup The replacement menu.
-- (void)replaceMenuForIdentifier:(UIMenuIdentifier)replacedIdentifier withMenu:(UIMenu *)replacementMenu NS_SWIFT_NAME(replace(menu:with:));
-
-/// Replace the children of an identified parent menu.
-///
-/// @param parentIdentifier The identifier of the parent menu.
-/// @param childrenBlock A block that returns the new children, given the old children.
-- (void)replaceChildrenOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier
-                         fromChildrenBlock:(NSArray<UIMenuElement *> *(NS_NOESCAPE ^)(NSArray<UIMenuElement *> *))childrenBlock NS_SWIFT_NAME(replaceChildren(ofMenu:from:));
-
-/// Insert a sibling menu before an identified sibling menu.
-///
-/// @param siblingGroup The sibling menu to insert.
-/// @param siblingIdentifier The identifier of the sibling menu to insert before.
-- (void)insertSiblingMenu:(UIMenu *)siblingMenu beforeMenuForIdentifier:(UIMenuIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:beforeMenu:));
-
-/// Insert a sibling menu before an identified sibling menu.
-///
-/// @param siblingGroup The sibling menu to insert.
-/// @param siblingIdentifier The identifier of the sibling menu to insert before.
-- (void)insertSiblingMenu:(UIMenu *)siblingMenu afterMenuForIdentifier:(UIMenuIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:afterMenu:));
-
-/// Insert a child menu at the start of an identified parent menu.
-///
-/// @param childGroup The child menu to insert.
-/// @param parentIdentifier The identifier of the parent menu to insert at the start of.
-- (void)insertChildMenu:(UIMenu *)childMenu atStartOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atStartOfMenu:));
-
-/// Insert a child menu at the end of an identified parent menu.
-///
-/// @param childGroup The child menu to insert.
-/// @param parentIdentifier The identifier of the parent menu to insert at the end of.
-- (void)insertChildMenu:(UIMenu *)childMenu atEndOfMenuForIdentifier:(UIMenuIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atEndOfMenu:));
-
-/// Remove an identified menu.
-///
-/// @param removedIdentifier The menu to remove.
-- (void)removeMenuForIdentifier:(UIMenuIdentifier)removedIdentifier NS_SWIFT_NAME(remove(menu:));
-
-/// Fetch the identified group.
-///
-/// @param identifier The identifier of the group to fetch.
-/// @return The group with the given identifier, or `nil` if no such group.
-- (nullable UICommandGroup *)groupForIdentifier:(UICommandGroupIdentifier)identifier NS_SWIFT_NAME(group(_:));
-
-/// Replace an identified group with a group.
-///
-/// @param replacedIdentifier The identifier of the group to be replaced.
-/// @param replacementGroup The replacement group.
-- (void)replaceGroupForIdentifier:(UICommandGroupIdentifier)replacedIdentifier withGroup:(UICommandGroup *)replacementGroup NS_SWIFT_NAME(replace(group:with:));
-
-/// Replace the children of an identified parent group.
-///
-/// @param parentIdentifier The identifier of the parent group.
-/// @param childrenBlock A block that returns the new children, given the old children.
-- (void)replaceChildrenOfGroupForIdentifier:(UICommandGroupIdentifier)parentIdentifier
-                                  fromBlock:(NSArray<id<UICommandGroupable>> *(NS_NOESCAPE ^)(NSArray<id<UICommandGroupable>> *))childrenBlock NS_SWIFT_NAME(replaceChildren(ofGroup:from:));
-
-/// Insert a sibling group before an identified sibling group.
-///
-/// @param siblingGroup The sibling group to insert.
-/// @param siblingIdentifier The identifier of the sibling group to insert before.
-- (void)insertSiblingGroup:(UICommandGroup *)siblingGroup beforeGroupForIdentifier:(UICommandGroupIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:beforeGroup:));
-
-/// Insert a sibling group after an identified sibling group.
-///
-/// @param siblingGroup The sibling group to insert.
-/// @param siblingIdentifier The identifier of the sibling group to insert after.
-/// @return Whether the insertion succeeded.
-- (void)insertSiblingGroup:(UICommandGroup *)siblingGroup afterGroupForIdentifier:(UICommandGroupIdentifier)siblingIdentifier NS_SWIFT_NAME(insertSibling(_:afterGroup:));
-
-/// Insert a child group at the start of an identified parent group.
-///
-/// @param childGroup The child group to insert.
-/// @param parentIdentifier The identifier of the parent group to insert at the start of.
-- (void)insertChildGroup:(UICommandGroup *)childGroup atStartOfGroupForIdentifier:(UICommandGroupIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atStartOfGroup:));
-
-/// Insert a child group at the end of an identified parent group.
-///
-/// @param childGroup The child group to insert.
-/// @param parentIdentifier The identifier of the parent group to insert at the end of.
-- (void)insertChildGroup:(UICommandGroup *)childGroup atEndOfGroupForIdentifier:(UICommandGroupIdentifier)parentIdentifier NS_SWIFT_NAME(insertChild(_:atEndOfGroup:));
-
-/// Remove an identified group.
-///
-/// @param removedIdentifier The group to remove.
-- (void)removeGroupForIdentifier:(UICommandGroupIdentifier)removedIdentifier NS_SWIFT_NAME(remove(group:));
-
-/// Find a command for an action.
-///
-/// @note If several commands have the same action, this method returns the first one in depth-first order.
-/// @param action The action of the command to find.
-/// @return The first command found with the given action, or `nil` if no such command.
-- (nullable UICommand *)commandForAction:(SEL)action;
-
-@end
-
-/** END OF V1 API, TO REMOVE **/
-
-NS_ASSUME_NONNULL_END
-
-#else
-#import <UIKitCore/UICommandBuilder.h>
-#endif
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UICommandGroup.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandGroup.h
--- /tmp/17156-27388/UIKit.framework/Headers/UICommandGroup.h	2019-07-17 15:20:30.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandGroup.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,204 +0,0 @@
-#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICommandGroup.h>)
-//
-//  UICommandGroup.h
-//  UIKit
-//
-//  Copyright (c) 2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <UIKit/UIKitDefines.h>
-#import <UIKit/UIMenu.h>
-
-@class UICommand;
-@protocol UICommandGroupable;
-
-typedef UIMenuIdentifier UICommandGroupIdentifier;
-typedef UIMenuOptions UICommandGroupOptions;
-
-enum {
-    /// Show group inline in parent, instead of hierarchically
-    UICommandGroupOptionsDisplayInline = 1 << 0
-};
-
-NS_ASSUME_NONNULL_BEGIN
-
-/// Represent a group of commands or subgroups.
-UIKIT_EXTERN API_DEPRECATED_WITH_REPLACEMENT("UIMenu", ios(13.0, 13.0)) @interface UICommandGroup : UIMenu
-
-/// Elaborated title, if any.
-@property (nullable, nonatomic, readonly) NSString *discoverabilityTitle;
-
-/// Initializes a command group.
-///
-/// @param title Short display title. This should be localized.
-/// @param discoverabilityTitle Elaborated title, if any. This should be localized.
-/// @param identifier Unique identifier, typically a reverse DNS-style string.
-///        Apple reserves all identifiers prefixed with "com.apple.".
-/// @param options Options.
-/// @param children Commands or subgroups to group.
-/// @return A new command group.
-+ (instancetype)groupWithTitle:(NSString *)title
-          discoverabilityTitle:(nullable NSString *)discoverabilityTitle
-                    identifier:(UICommandGroupIdentifier)identifier
-                       options:(UICommandGroupOptions)options
-                      children:(NSArray<id<UICommandGroupable>> *)children NS_REFINED_FOR_SWIFT;
-
-+ (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
-
-- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
-
-- (UICommandGroup *)menuByReplacingChildren:(NSArray<UIMenuElement *> *)newChildren;
-
-/// Copies this command group, replacing the children.
-///
-/// @param newChildren The replacement children.
-/// @return The copy of this group.
-- (UICommandGroup *)groupByReplacingChildren:(NSArray<id<UICommandGroupable>> *)newChildren;
-
-@end
-
-/// -- Group identifiers for top-level menus
-
-/// Application menu top-level command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupApplication API_DEPRECATED_WITH_REPLACEMENT("UIMenuApplication", ios(13.0, 13.0));
-
-/// File menu top-level command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupFile API_DEPRECATED_WITH_REPLACEMENT("UIMenuFile", ios(13.0, 13.0));
-
-/// Edit menu top-level command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupEdit API_DEPRECATED_WITH_REPLACEMENT("UIMenuEdit", ios(13.0, 13.0));
-
-/// View menu top-level command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupView API_DEPRECATED_WITH_REPLACEMENT("UIMenuView", ios(13.0, 13.0));
-
-/// Window menu top-level command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupWindow API_DEPRECATED_WITH_REPLACEMENT("UIMenuWindow", ios(13.0, 13.0));
-
-/// Help menu top-level command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupHelp API_DEPRECATED_WITH_REPLACEMENT("UIMenuHelp", ios(13.0, 13.0));
-
-/// -- Group identifiers for Application menu sections
-
-/// About command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupAbout API_DEPRECATED_WITH_REPLACEMENT("UIMenuAbout", ios(13.0, 13.0));
-
-/// Preferences command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupPreferences API_DEPRECATED_WITH_REPLACEMENT("UIMenuPreferences", ios(13.0, 13.0));
-
-/// Services command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupServices API_DEPRECATED_WITH_REPLACEMENT("UIMenuServices", ios(13.0, 13.0));
-
-/// Hide, Hide Others, Show All command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupHide API_DEPRECATED_WITH_REPLACEMENT("UIMenuHide", ios(13.0, 13.0));
-
-/// Quit command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupQuit API_DEPRECATED_WITH_REPLACEMENT("UIMenuQuit", ios(13.0, 13.0));
-
-/// -- Group identifiers for File menu sections
-
-/// New scene group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupNewScene API_DEPRECATED_WITH_REPLACEMENT("UIMenuNewScene", ios(13.0, 13.0));
-
-/// Close group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupClose API_DEPRECATED_WITH_REPLACEMENT("UIMenuClose", ios(13.0, 13.0));
-
-/// Print group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupPrint API_DEPRECATED_WITH_REPLACEMENT("UIMenuPrint", ios(13.0, 13.0));
-
-/// -- Group identifiers for Edit menu sections
-
-/// Undo, Redo group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupUndoRedo API_DEPRECATED_WITH_REPLACEMENT("UIMenuUndoRedo", ios(13.0, 13.0));
-
-/// Cut, Copy, Paste, Delete, Select, Select All command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupStandardEdit API_DEPRECATED_WITH_REPLACEMENT("UIMenuStandardEdit", ios(13.0, 13.0));
-
-// Find command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupFind API_DEPRECATED_WITH_REPLACEMENT("UIMenuFind", ios(13.0, 13.0));
-
-/// Replace..., Transliterate Chinese command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupReplace API_DEPRECATED_WITH_REPLACEMENT("UIMenuReplace", ios(13.0, 13.0));
-
-/// Share command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupShare API_DEPRECATED_WITH_REPLACEMENT("UIMenuShare", ios(13.0, 13.0));
-
-/// Bold, Italics, Underline inline command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupTextStyle API_DEPRECATED_WITH_REPLACEMENT("UIMenuTextStyle", ios(13.0, 13.0));
-
-/// Spelling command group contained within Edit group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupSpelling API_DEPRECATED_WITH_REPLACEMENT("UIMenuSpelling", ios(13.0, 13.0));
-
-/// Show Spelling, Check Document Now command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupSpellingPanel API_DEPRECATED_WITH_REPLACEMENT("UIMenuSpellingPanel", ios(13.0, 13.0));
-
-/// Check Spelling While Typing and other spelling and grammar-checking options command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupSpellingOptions API_DEPRECATED_WITH_REPLACEMENT("UIMenuSpellingOptions", ios(13.0, 13.0));
-
-/// Substitutions command group contained within Edit group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupSubstitutions API_DEPRECATED_WITH_REPLACEMENT("UIMenuSubstitutions", ios(13.0, 13.0));
-
-// Show Substitutions command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupSubstitutionsPanel API_DEPRECATED_WITH_REPLACEMENT("UIMenuSubstitutionsPanel", ios(13.0, 13.0));
-
-/// Smart Copy, Smart Paste, Smart Quotes, and other substitution options command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupSubstitutionOptions API_DEPRECATED_WITH_REPLACEMENT("UIMenuSubstitutionOptions", ios(13.0, 13.0));
-
-/// Transformations command group contained within Edit menu (contains Make Uppercase, Make Lowercase, Capitalize)
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupTransformations API_DEPRECATED_WITH_REPLACEMENT("UIMenuTransformations", ios(13.0, 13.0));
-
-/// Speech command group contained within Edit menu (contains Speak, Speak..., Pause)
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupSpeech API_DEPRECATED_WITH_REPLACEMENT("UIMenuSpeech", ios(13.0, 13.0));
-
-/// Lookup command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupLookup API_DEPRECATED_WITH_REPLACEMENT("UIMenuLookup", ios(13.0, 13.0));
-
-/// Learn command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupLearn API_DEPRECATED_WITH_REPLACEMENT("UIMenuLearn", ios(13.0, 13.0));
-
-/// Format top-level command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupFormat API_DEPRECATED_WITH_REPLACEMENT("UIMenuFormat", ios(13.0, 13.0));
-
-/// Font command group contained within Format menu (contains UICommandGroupTextStyle)
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupFont API_DEPRECATED_WITH_REPLACEMENT("UIMenuFont", ios(13.0, 13.0));
-
-/// Bigger and Smaller command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupTextSize API_DEPRECATED_WITH_REPLACEMENT("UIMenuTextSize", ios(13.0, 13.0));
-
-/// Show Colors command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupTextColor API_DEPRECATED_WITH_REPLACEMENT("UIMenuTextColor", ios(13.0, 13.0));
-
-/// Copy Style and Paste Style command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupTextStylePasteboard API_DEPRECATED_WITH_REPLACEMENT("UIMenuTextStylePasteboard", ios(13.0, 13.0));
-
-/// Text command group contained within Format menu (contains UICommandGroupAlignment and UICommandGroupWritingDirection)
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupText API_DEPRECATED_WITH_REPLACEMENT("UIMenuText", ios(13.0, 13.0));
-
-/// Default, Right to Left, Left to Right command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupWritingDirection API_DEPRECATED_WITH_REPLACEMENT("UIMenuWritingDirection", ios(13.0, 13.0));
-
-/// Align Left, Center, Justify, Align Right command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupAlignment API_DEPRECATED_WITH_REPLACEMENT("UIMenuAlignment", ios(13.0, 13.0));
-
-/// -- Group identifiers for View menu sections
-
-/// Fullscreen command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupFullscreen API_DEPRECATED_WITH_REPLACEMENT("UIMenuFullscreen", ios(13.0, 13.0));
-
-/// -- Group identifiers for Window menu sections
-
-/// Minimize, Zoom command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupMinimizeAndZoom API_DEPRECATED_WITH_REPLACEMENT("UIMenuMinimizeAndZoom", ios(13.0, 13.0));
-
-/// Bring All to Front, Arrange in Front command group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupBringAllToFront API_DEPRECATED_WITH_REPLACEMENT("UIMenuBringAllToFront", ios(13.0, 13.0));
-
-// Root-level group
-UIKIT_EXTERN const UICommandGroupIdentifier UICommandGroupRoot API_DEPRECATED_WITH_REPLACEMENT("UIMenuRoot", ios(13.0, 13.0));
-
-NS_ASSUME_NONNULL_END
-
-#else
-#import <UIKitCore/UICommandGroup.h>
-#endif
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UICommandGroupable.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandGroupable.h
--- /tmp/17156-27388/UIKit.framework/Headers/UICommandGroupable.h	2019-07-17 15:20:26.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandGroupable.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,23 +0,0 @@
-#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICommandGroupable.h>)
-//
-//  UICommandGroupable.h
-//  UIKit
-//
-//  Copyright (c) 2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/// Object that can be grouped i.e. as a child of UICommandGroup.
-///
-/// @note Implementations other than UICommand or UICommandGroup are not supported.
-API_DEPRECATED_WITH_REPLACEMENT("UIMenuElement", ios(13.0, 13.0)) @protocol UICommandGroupable
-@end
-
-NS_ASSUME_NONNULL_END
-
-#else
-#import <UIKitCore/UICommandGroupable.h>
-#endif
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UICommandSystem.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandSystem.h
--- /tmp/17156-27388/UIKit.framework/Headers/UICommandSystem.h	2019-07-17 15:20:26.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandSystem.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,33 +0,0 @@
-#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICommandSystem.h>)
-//
-//  UICommandSystem.h
-//  UIKit
-//
-//  Copyright (c) 2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <UIKit/UIKitDefines.h>
-#import <UIKit/UIMenuSystem.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/// The command system to build or rebuild.
-UIKIT_EXTERN API_DEPRECATED_WITH_REPLACEMENT("UIMenuSystem", ios(13.0, 13.0)) @interface UICommandSystem : UIMenuSystem
-
-/// The main command system.
-@property (class, nonatomic, readonly) UICommandSystem *mainSystem;
-
-/// The context command system.
-@property (class, nonatomic, readonly) UICommandSystem *contextSystem;
-
-+ (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
-
-@end
-
-NS_ASSUME_NONNULL_END
-
-#else
-#import <UIKitCore/UICommandSystem.h>
-#endif
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UICommandValidation.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandValidation.h
--- /tmp/17156-27388/UIKit.framework/Headers/UICommandValidation.h	2019-07-17 15:20:29.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommandValidation.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,42 +0,0 @@
-#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICommandValidation.h>)
-//
-//  UICommandValidation.h
-//  UIKit
-//
-//  Copyright (c) 2019 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <UIKit/UICommand.h>
-#import <UIKit/UIKitDefines.h>
-
-@class UIResponder;
-
-NS_ASSUME_NONNULL_BEGIN
-
-/** START OF V1 API, TO REMOVE **/
-
-/// Validation for a command
-UIKIT_EXTERN API_DEPRECATED_WITH_REPLACEMENT("UIMutableCommand", ios(13.0, 13.0)) @interface UICommandValidation : NSObject
-
-/// Whether to enable or disable the command.
-@property (nonatomic, assign, getter=isEnabled) BOOL enabled;
-
-/// New target for command. nil to accept original target.
-@property (nonatomic, nullable, weak) UIResponder *preferredTarget;
-
-/// Preferred visible state for command, if supportedStates contains this. 0 to clear state.
-@property (nonatomic, assign) UICommandState preferredState;
-
-/// Preferred title for command. nil to accept original title.
-@property (nonatomic, nullable, copy) NSString *preferredTitle;
-
-@end
-
-/** END OF V1 API, TO REMOVE **/
-
-NS_ASSUME_NONNULL_END
-
-#else
-#import <UIKitCore/UICommandValidation.h>
-#endif
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIDiffableDataSource.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIDiffableDataSource.h	2019-07-17 15:20:25.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h	2019-07-12 11:20:26.000000000 -0400
@@ -98,12 +98,15 @@
 //   animatingDifferences == YES: perform a diff between the current UICollectionView state and the snapshot and animate the update.
 //   animatingDifferences == NO: commit to the new collection view state from the snapshot. The changes will not be animated.
 //
+//   If the (optional) completion block is specified, it will be called on the main queue when the animations are completed.
+//
 //  Note: you may call this from a background queue which will cause the diff (if needed) to be generated on the calling queue and the
 //        final UI update to be applied back on the main queue. However, all applySnapshot invocations must be confined to the same queue.
 //        (if you violate this restriction and mix calls between the main queue and some background queue, the framework
 //         will log and/or assert to avoid deadlocks)
 
 - (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot animatingDifferences:(BOOL)animatingDifferences;
+- (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot animatingDifferences:(BOOL)animatingDifferences completion:(void(^ _Nullable)())completion;
 
 // convert IndexPath <-> ItemIdentifierType
 
@@ -128,15 +131,18 @@
 
 // Apply a snapshot to the collection view committing to the new data source state.
 //
-//   animatingDifferences == YES: perform a diff between the current UITableView  state and the snapshot and animate the update.
+//   animatingDifferences == YES: perform a diff between the current UITableView state and the snapshot and animate the update.
 //   animatingDifferences == NO: commit to the new collection view state from the snapshot. The changes will not be animated.
 //
+//   If the (optional) completion block is specified, it will be called on the main queue when the animations are completed.
+//
 //  Note: you may call this from a background queue which will cause the diff (if needed) to be generated on the calling queue and the
 //        final UI update to be applied back on the main queue. However, all applySnapshot invocations must be confined to the same queue.
 //        (if you violate this restriction and mix calls between the main queue and some background queue, the framework
 //         will log and/or assert to avoid deadlocks)
 
 - (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot animatingDifferences:(BOOL)animatingDifferences;
+- (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot animatingDifferences:(BOOL)animatingDifferences completion:(void(^ _Nullable)())completion;
 
 // convert IndexPath <-> ItemIdentifierType
 
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIDocumentBrowserViewController.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserViewController.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIDocumentBrowserViewController.h	2019-07-17 15:20:28.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentBrowserViewController.h	2019-07-08 05:25:08.000000000 -0400
@@ -59,6 +59,12 @@
 
 @property (readonly, copy, nonatomic) NSArray<NSString *> *allowedContentTypes;
 
+/// Array of content types supported for Recents documents.
+/// Default is same as allowedContentTypes.
+/// Can be defined via the 'UIDocumentBrowserRecentDocumentContentTypes' key in the app Info.plist.
+/// Note that the recentDocumentsContentTypes must be a subset conforming to the types declared in allowedContentTypes.
+@property (readonly, copy, nonatomic) NSArray<NSString *> *recentDocumentsContentTypes API_AVAILABLE(ios(13.0));
+
 /// Force the display of file extensions (default: NO).
 @property (assign, nonatomic) BOOL shouldShowFileExtensions API_AVAILABLE(ios(13.0));
 
@@ -95,7 +101,7 @@
 #pragma mark Custom actions
 
 /// Allows clients to add custom actions in the menu and the navigation bar. These actions are contextual to the document items.
-@property (strong, nonatomic) NSArray <UIDocumentBrowserAction *> *customActions;
+@property (copy, nonatomic) NSArray <UIDocumentBrowserAction *> *customActions;
 
 #pragma mark UI Customization
 
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIDocumentInteractionController.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIDocumentInteractionController.h	2019-07-17 15:20:27.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDocumentInteractionController.h	2019-07-08 05:25:05.000000000 -0400
@@ -1,4 +1,4 @@
-#if USE_UIKIT_PUBLIC_HEADERS || !__has_include(<ShareSheet/UIDocumentInteractionController.h>)
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<ShareSheet/UIDocumentInteractionController.h>)
 //
 //  UIDocumentInteractionController.h
 //  UIKit
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIFontPickerViewController.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontPickerViewController.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIFontPickerViewController.h	2019-07-17 15:20:28.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontPickerViewController.h	2019-07-12 11:20:23.000000000 -0400
@@ -37,7 +37,6 @@
 
 @property (nullable, strong, nonatomic) UIFontDescriptor *selectedFontDescriptor;
 
-- (instancetype)initWithCoder:(NSCoder *)aDecoder NS_UNAVAILABLE;
 - (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;
 
 @end
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIGeometry.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIGeometry.h	2019-07-17 15:20:30.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2019-07-11 10:32:55.000000000 -0400
@@ -16,9 +16,13 @@
 UIKIT_SWIFT_FORWARD_DECLARE(@class NSCoder)
 UIKIT_SWIFT_FORWARD_DECLARE(struct CGRect)
 
+#ifdef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
+typedef NSEdgeInsets UIEdgeInsets;
+#else
 typedef struct __attribute__((objc_boxable)) UIEdgeInsets {
     CGFloat top, left, bottom, right;  // specify amount to inset (positive) for each of the edges. values can be negative to 'outset'
 } UIEdgeInsets;
+#endif
 
 /* Geometry type declarations marked with `#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY` are being relocated to Foundation/NSGeometry.h */
 
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIImage.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIImage.h	2019-07-17 15:20:28.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2019-07-11 10:31:32.000000000 -0400
@@ -263,6 +263,8 @@
 @property (class, readonly, strong) UIImage *addImage; // currently: white + on green filled cirlce
 @property (class, readonly, strong) UIImage *closeImage; // currently: x-mark
 @property (class, readonly, strong) UIImage *removeImage; // currently: white - on red filled circle
+@property (class, readonly, strong) UIImage *checkmarkImage; // currently: white ✓ on tinted filled circle
+@property (class, readonly, strong) UIImage *strokedCheckmarkImage; // currently: white ✓ on tinted filled and white stroked circle
 
 @end
 
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIImageSymbolConfiguration.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIImageSymbolConfiguration.h	2019-07-17 15:20:28.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h	2019-07-12 11:20:20.000000000 -0400
@@ -59,14 +59,12 @@
 + (instancetype)configurationWithPointSize:(CGFloat)pointSize weight:(UIImageSymbolWeight)weight scale:(UIImageSymbolScale)scale;
 
 // Dynamic type size configurations
-// You can pass nil here which means that the style is undefined until it is actually
-// going to be used. The target will define the actual style or will default to .body.
 + (instancetype)configurationWithTextStyle:(UIFontTextStyle)textStyle;
 + (instancetype)configurationWithTextStyle:(UIFontTextStyle)textStyle scale:(UIImageSymbolScale)scale;
 
 // Derive a configuration from a font
-+ (instancetype)configurationWithFont:(UIFont *)font;
-+ (instancetype)configurationWithFont:(UIFont *)font scale:(UIImageSymbolScale)scale;
++ (instancetype)configurationWithFont:(UIFont *)font; // Adjusts for Dynamic Type. Use UIFontMetrics to get automatic adjustment with a custom font.
++ (instancetype)configurationWithFont:(UIFont *)font scale:(UIImageSymbolScale)scale; // Adjusts for Dynamic Type. Use UIFontMetrics to get automatic adjustment with a custom font.
 
 // Removes attributes from the configuration if they are set
 - (instancetype)configurationWithoutTextStyle;
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIKeyCommand.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIKeyCommand.h	2019-07-17 15:20:25.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h	2019-07-12 11:18:05.000000000 -0400
@@ -14,7 +14,7 @@
 
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wunguarded-availability"
-UIKIT_EXTERN API_AVAILABLE(ios(7.0)) @interface UIKeyCommand : UICommand <NSMutableCopying>
+UIKIT_EXTERN API_AVAILABLE(ios(7.0)) @interface UIKeyCommand : UICommand
 #pragma clang diagnostic pop
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
@@ -89,43 +89,6 @@
 // Key Commands with a discoverabilityTitle _will_ be discoverable in the UI.
 + (instancetype)keyCommandWithInput:(NSString *)input modifierFlags:(UIKeyModifierFlags)modifierFlags action:(SEL)action discoverabilityTitle:(NSString *)discoverabilityTitle API_DEPRECATED_WITH_REPLACEMENT("keyCommandWithInput:modifierFlags:action:", ios(9.0, 13.0));
 
-/** START OF V1 API, TO REMOVE **/
-
-/// Initializes a key command.
-///
-/// @param title Short display title. This should be localized.
-/// @param action Action to take on choosing this command.
-/// @param input Keys that must be pressed to choose this command.
-/// @param modifierFlags Bit mask of key modifier flags to choose this command.
-/// @param propertyList Property list object to distinguish commands, if needed.
-/// @return A new key command.
-+ (instancetype)commandWithTitle:(NSString *)title
-                          action:(SEL)action
-                           input:(NSString *)input
-                   modifierFlags:(UIKeyModifierFlags)modifierFlags
-                    propertyList:(nullable id)propertyList API_DEPRECATED_WITH_REPLACEMENT("commandWithTitle:image:action:input:modifierFlags:propertyList:", ios(9.0, 13.0));
-
-/// Initializes a key command with alternates.
-///
-/// @param title Short display title. This should be localized.
-/// @param action Action to take on choosing this command.
-/// @param input Keys that must be pressed to choose this command.
-/// @param modifierFlags Bit mask of key modifier flags to choose this command.
-/// @param propertyList Property list object to distinguish commands, if needed.
-/// @param alternates Alternates that differ in modifier flags.
-/// @return A new key command.
-+ (instancetype)commandWithTitle:(NSString *)title
-                          action:(SEL)action
-                           input:(NSString *)input
-                   modifierFlags:(UIKeyModifierFlags)modifierFlags
-                    propertyList:(nullable id)propertyList
-                      alternates:(NSArray<UICommandAlternate *> *)alternates NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("commandWithTitle:image:action:input:modifierFlags:propertyList:alternates:", ios(9.0, 13.0));
-
-- (id)mutableCopy API_DEPRECATED_WITH_REPLACEMENT("UIKeyCommand", ios(13.0, 13.0));
-
-/** END OF V1 API, TO REMOVE **/
-
-
 @end
 
 UIKIT_EXTERN API_DEPRECATED_WITH_REPLACEMENT("UIKeyCommand", ios(13.0, 13.0))  @interface UIMutableKeyCommand : UIKeyCommand
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /tmp/17156-27388/UIKit.framework/Headers/UIKit.apinotes	2019-06-28 00:35:06.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-07-09 21:45:16.000000000 -0400
@@ -7,16 +7,19 @@
 Classes:
 - Name: NSDiffableDataSourceSnapshot
   SwiftName: NSDiffableDataSourceSnapshotReference
+  SwiftImportAsNonGeneric: true
 - Name: UICollectionViewDiffableDataSource
   SwiftName: UICollectionViewDiffableDataSourceReference
+  SwiftImportAsNonGeneric: true
 - Name: UITableViewDiffableDataSource
   SwiftName: UITableViewDiffableDataSourceReference
+  SwiftImportAsNonGeneric: true
 - Name: UITableViewDiffableDataSourceCellProvider
-  SwiftName: UITableViewDiffableDataSourceReference.CellProvider
+  SwiftName: UITableViewDiffableDataSourceReferenceCellProvider
 - Name: UICollectionViewDiffableDataSourceSupplementaryViewProvider
-  SwiftName: UICollectionViewDiffableDataSourceReference.SupplementaryViewProvider
+  SwiftName: UICollectionViewDiffableDataSourceReferenceSupplementaryViewProvider
 - Name: UICollectionViewDiffableDataSourceCellProvider
-  SwiftName: UICollectionViewDiffableDataSourceReference.CellProvider
+  SwiftName: UICollectionViewDiffableDataSourceReferenceCellProvider
 - Name: NSCollectionLayoutDimension
   Methods:
   - Selector: "fractionalWidthDimension:"
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIKitCore.h	2019-07-17 15:20:29.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-07-11 18:42:21.000000000 -0400
@@ -59,11 +59,6 @@
 
 #if __has_include(<UIKit/UICommand.h>)
 #import <UIKit/UICommand.h>
-#import <UIKit/UICommandBuilder.h>
-#import <UIKit/UICommandGroup.h>
-#import <UIKit/UICommandGroupable.h>
-#import <UIKit/UICommandSystem.h>
-#import <UIKit/UICommandValidation.h>
 #import <UIKit/UIKeyCommand.h>
 #endif
 
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIMenuElement.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuElement.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIMenuElement.h	2019-07-17 15:20:26.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuElement.h	2019-07-12 11:20:19.000000000 -0400
@@ -8,7 +8,6 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
-#import <UIKit/UICommandGroupable.h>
 
 @class UIImage;
 
@@ -26,10 +25,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#pragma clang diagnostic push
-#pragma clang diagnostic ignored "-Wdeprecated-declarations"
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenuElement : NSObject <NSCopying, NSSecureCoding, UICommandGroupable>
-#pragma clang diagnostic pop
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenuElement : NSObject <NSCopying, NSSecureCoding>
 
 /// The element's title.
 @property (nonatomic, readonly) NSString *title;
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UIResponder.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h
--- /tmp/17156-27388/UIKit.framework/Headers/UIResponder.h	2019-07-17 15:20:26.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2019-07-11 10:32:53.000000000 -0400
@@ -15,10 +15,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@protocol UICommandBuilder;
 @protocol UIMenuBuilder;
 
-@class UICommandValidation;
 @class UIPress;
 @class UIPressesEvent;
 
@@ -99,11 +97,6 @@
 - (void)buildMenuWithBuilder:(id<UIMenuBuilder>)builder;
 - (void)validateCommand:(UICommand *)command;
 
-/** START OF V1 API, TO REMOVE **/
-- (void)buildCommandsWithBuilder:(id<UICommandBuilder>)builder API_DEPRECATED_WITH_REPLACEMENT("buildMenuWithBuilder:", ios(13.0, 13.0));
-- (UICommandValidation *)validationForCommand:(UICommand *)command API_DEPRECATED_WITH_REPLACEMENT("validateCommand:", ios(13.0, 13.0));
-/** END OF V1 API, TO REMOVE **/
-
 @property(nullable, nonatomic,readonly) NSUndoManager *undoManager API_AVAILABLE(ios(3.0));
 
 // Productivity editing interaction support for undo/redo/cut/copy/paste gestures
diff -ruN /tmp/17156-27388/UIKit.framework/Headers/UITextFormattingCoordinator.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextFormattingCoordinator.h
--- /tmp/17156-27388/UIKit.framework/Headers/UITextFormattingCoordinator.h	2019-07-17 15:20:29.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextFormattingCoordinator.h	2019-07-12 11:20:26.000000000 -0400
@@ -27,7 +27,7 @@
 #endif // !TARGET_OS_WATCH && !TARGET_OS_TV
 
 @property(nullable, nonatomic, weak) id<UITextFormattingCoordinatorDelegate> delegate;
-@property(class, readonly, getter=isFontPanelVisible) BOOL fontPanelVisible API_AVAILABLE(uikitformac(13.0));
+@property(class, readonly, getter=isFontPanelVisible) BOOL fontPanelVisible;
 
 + (instancetype)textFormattingCoordinatorForWindowScene:(UIWindowScene *)windowScene;
 
@@ -39,7 +39,7 @@
                    isMultiple:(BOOL)flag;
 
 // iOS Mac only, toggle standard Font Panel visibility for macOS.
-+ (void)toggleFontPanel:(id)sender API_AVAILABLE(uikitformac(13.0));
++ (void)toggleFontPanel:(id)sender;
 
 @end
 

```