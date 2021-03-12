#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/10851

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2021-01-08 12:23:27.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2021-01-29 12:54:29.000000000 -0500
@@ -508,6 +508,7 @@
 UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsBluetoothCentralsKey     NS_SWIFT_NAME(bluetoothCentrals) API_AVAILABLE(ios(7.0)); // userInfo contains an NSArray of CBCentralManager restore identifiers
 UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsBluetoothPeripheralsKey  NS_SWIFT_NAME(bluetoothPeripherals) API_AVAILABLE(ios(7.0)); // userInfo contains an NSArray of CBPeripheralManager restore identifiers
 UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsShortcutItemKey          NS_SWIFT_NAME(shortcutItem) API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(tvos); // userInfo contains the UIApplicationShortcutItem used to launch the app.
+UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsEventAttributionKey      NS_SWIFT_NAME(eventAttribution) API_AVAILABLE(ios(14.5)) API_UNAVAILABLE(watchos, tvos); // userInfo contains a UIEventAttribution to go along with a URL open on launch
 
 // Key in options dict passed to application:[will | did]FinishLaunchingWithOptions and info for UIApplicationDidFinishLaunchingNotification
 UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsUserActivityDictionaryKey    NS_SWIFT_NAME(userActivityDictionary) API_AVAILABLE(ios(8.0)); // Sub-Dictionary present in launch options when user activity is present
@@ -520,6 +521,7 @@
 UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsSourceApplicationKey NS_SWIFT_NAME(sourceApplication) API_AVAILABLE(ios(9.0));   // value is an NSString containing the bundle ID of the originating application; non-nil if the originating application and this application share the same team identifier
 UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsAnnotationKey NS_SWIFT_NAME(annotation) API_AVAILABLE(ios(9.0));   // value is a property-list typed object corresponding to what the originating application passed in UIDocumentInteractionController's annotation property
 UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsOpenInPlaceKey NS_SWIFT_NAME(openInPlace) API_AVAILABLE(ios(9.0));   // value is a bool NSNumber. Copy the file before use if this value is NO, or is not present.
+UIKIT_EXTERN UIApplicationOpenURLOptionsKey const UIApplicationOpenURLOptionsEventAttributionKey NS_SWIFT_NAME(eventAttribution) API_AVAILABLE(ios(14.5)) API_UNAVAILABLE(watchos, tvos); // value is a UIEventAttribution to go along with the URL to open
 
 // This notification is posted after the user takes a screenshot (for example by pressing both the home and lock screen buttons)
 UIKIT_EXTERN NSNotificationName const UIApplicationUserDidTakeScreenshotNotification API_AVAILABLE(ios(7.0));
@@ -533,6 +535,9 @@
 // If there is no application configured, or the user disabled using it to open the link, completion handler called with NO
 UIKIT_EXTERN UIApplicationOpenExternalURLOptionsKey const UIApplicationOpenURLOptionUniversalLinksOnly API_AVAILABLE(ios(10.0));
 
+// Option for openURL:options:CompletionHandler: to provide an event attribution to go along with the openURL call.
+UIKIT_EXTERN UIApplicationOpenExternalURLOptionsKey const UIApplicationOpenExternalURLOptionsEventAttributionKey NS_SWIFT_NAME(eventAttribution) API_AVAILABLE(ios(14.5)) API_UNAVAILABLE(watchos, tvos); // value is a UIEventAttribution
+
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h	2020-11-30 07:33:19.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionLayoutList.h	2021-01-29 12:54:35.000000000 -0500
@@ -10,7 +10,7 @@
 #import <UIKit/UICollectionViewCompositionalLayout.h>
 #import <UIKit/UIKitDefines.h>
 
-@class UIColor, UISwipeActionsConfiguration;
+@class UIColor, UISwipeActionsConfiguration, UIListSeparatorConfiguration;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -23,19 +23,36 @@
 } API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
 
 typedef NS_ENUM(NSInteger, UICollectionLayoutListHeaderMode) {
-    UICollectionLayoutListHeaderModeNone, /// No headers are shown
-    UICollectionLayoutListHeaderModeSupplementary, /// Uses supplementary views of kind UICollectionElementKindSectionHeader to show headers
-    UICollectionLayoutListHeaderModeFirstItemInSection, /// Styles the first item in a section as a header. This is especially useful when using hierarchical data sources to be able to expand and collapse the header.
+    /// No headers are shown
+    UICollectionLayoutListHeaderModeNone,
+    
+    /// Uses supplementary views of kind UICollectionElementKindSectionHeader to show headers
+    UICollectionLayoutListHeaderModeSupplementary,
+    
+    /// Styles the first item in a section as a header. This is especially useful when using hierarchical data sources to be able to expand and collapse the header.
+    UICollectionLayoutListHeaderModeFirstItemInSection,
 } API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
 
 typedef NS_ENUM(NSInteger, UICollectionLayoutListFooterMode) {
-    UICollectionLayoutListFooterModeNone, /// No footers are shown
-    UICollectionLayoutListFooterModeSupplementary, /// Uses supplementary views of kind UICollectionElementKindSectionFooter to show footers
+    /// No footers are shown
+    UICollectionLayoutListFooterModeNone,
+    
+    /// Uses supplementary views of kind UICollectionElementKindSectionFooter to show footers
+    UICollectionLayoutListFooterModeSupplementary,
 } API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0));
 
 
 typedef UISwipeActionsConfiguration *_Nullable (^UICollectionLayoutListSwipeActionsConfigurationProvider)(NSIndexPath *indexPath) API_AVAILABLE(ios(14.0), watchos(7.0)) API_UNAVAILABLE(tvos);
 
+/// A block that is executed by list sections to provide granular control over separator appearance.
+///
+/// @param itemIndexPath The index path of the item for which separators are being configured.
+/// @param sectionSeparatorConfiguration The list section's separator configuration for this cell. This configuration contains
+/// the values for separator visibility and insets according to the current state of the item.
+///
+/// @return The configuration to use for separators at \c itemIndexPath.
+typedef UIListSeparatorConfiguration *_Nonnull (^UICollectionLayoutListItemSeparatorHandler)(NSIndexPath *_Nonnull indexPath, UIListSeparatorConfiguration *_Nonnull sectionSeparatorConfiguration) API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos);
+
 
 /// A list configuration can be used to layout a section inside a UICollectionViewCompositionalLayout as a list.
 UIKIT_EXTERN API_AVAILABLE(ios(14.0), tvos(14.0), watchos(7.0))
@@ -52,9 +69,18 @@
 /// The overall appearance of the section.
 @property (nonatomic, readonly) UICollectionLayoutListAppearance appearance;
 
-/// Whether this section shows separators or not.
+/// Whether this section shows separators or not. For additional control, see separatorConfiguration.
+/// Note that when this property is NO, the separatorConfiguration is ineffective.
 @property (nonatomic) BOOL showsSeparators API_UNAVAILABLE(tvos);
 
+/// The preferred configuration for separators. Used as a baseline for a section in a list using this \c UICollectionLayoutListConfiguration
+@property (nonatomic, copy) UIListSeparatorConfiguration *separatorConfiguration API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos);
+
+/// This handler is executed when the list section is configuring separator appearance for an item. The index path for the item being configured and
+/// a resolved separator configuration are passed in to this block. The configuration returned from this block will be treated as the final
+/// separator configuration for this item.
+@property (nonatomic, copy, nullable) UICollectionLayoutListItemSeparatorHandler itemSeparatorHandler API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos);
+
 /// The background color of the section.
 /// Defaults to nil, indicating the system background color for the specified appearance is used.
 @property (nonatomic, nullable, strong) UIColor *backgroundColor;
@@ -73,9 +99,9 @@
 
 // headers & footers:
 
-/// Definies whether the section has a header. Defaults to UICollectionLayoutListHeaderModeNone.
+/// Defines whether the section has a header. Defaults to UICollectionLayoutListHeaderModeNone.
 @property (nonatomic) UICollectionLayoutListHeaderMode headerMode;
-/// Definies whether the section has a footer. Defaults to UICollectionLayoutListFooterModeNone.
+/// Defines whether the section has a footer. Defaults to UICollectionLayoutListFooterModeNone.
 @property (nonatomic) UICollectionLayoutListFooterMode footerMode;
 
 @end
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2020-11-30 07:33:16.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2021-01-28 15:13:58.000000000 -0500
@@ -76,11 +76,11 @@
 - (void)collectionView:(UICollectionView *)collectionView moveItemAtIndexPath:(NSIndexPath *)sourceIndexPath toIndexPath:(NSIndexPath*)destinationIndexPath API_AVAILABLE(ios(9.0));
 
 /// Returns a list of index titles to display in the index view (e.g. ["A", "B", "C" ... "Z", "#"])
-- (nullable NSArray<NSString *> *)indexTitlesForCollectionView:(UICollectionView *)collectionView API_AVAILABLE(tvos(10.2));
+- (nullable NSArray<NSString *> *)indexTitlesForCollectionView:(UICollectionView *)collectionView API_AVAILABLE(ios(14.0), tvos(10.2));
 
 /// Returns the index path that corresponds to the given title / index. (e.g. "B",1)
 /// Return an index path with a single index to indicate an entire section, instead of a specific item.
-- (NSIndexPath *)collectionView:(UICollectionView *)collectionView indexPathForIndexTitle:(NSString *)title atIndex:(NSInteger)index API_AVAILABLE(tvos(10.2));
+- (NSIndexPath *)collectionView:(UICollectionView *)collectionView indexPathForIndexTitle:(NSString *)title atIndex:(NSInteger)index API_AVAILABLE(ios(14.0), tvos(10.2));
 
 @end
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h	2020-11-30 07:33:20.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewLayout.h	2021-01-28 15:31:59.000000000 -0500
@@ -12,6 +12,7 @@
 #import <QuartzCore/CATransform3D.h>
 #import <UIKit/UIDynamicBehavior.h>
 #import <UIKit/UIInterface.h>
+#import <UIKit/UICollectionViewUpdateItem.h>
 
 // The UICollectionViewLayout class is provided as an abstract class for subclassing to define custom collection layouts.
 // Defining a custom layout is an advanced operation intended for applications with complex needs.
@@ -58,22 +59,6 @@
 
 @end
 
-typedef NS_ENUM(NSInteger, UICollectionUpdateAction) {
-    UICollectionUpdateActionInsert,
-    UICollectionUpdateActionDelete,
-    UICollectionUpdateActionReload,
-    UICollectionUpdateActionMove,
-    UICollectionUpdateActionNone
-};
-
-UIKIT_EXTERN API_AVAILABLE(ios(6.0)) @interface UICollectionViewUpdateItem : NSObject
-
-@property (nonatomic, readonly, nullable) NSIndexPath *indexPathBeforeUpdate; // nil for UICollectionUpdateActionInsert
-@property (nonatomic, readonly, nullable) NSIndexPath *indexPathAfterUpdate; // nil for UICollectionUpdateActionDelete
-@property (nonatomic, readonly) UICollectionUpdateAction updateAction;
-
-@end
-
 UIKIT_EXTERN API_AVAILABLE(ios(7.0)) @interface UICollectionViewLayoutInvalidationContext : NSObject
 
 @property (nonatomic, readonly) BOOL invalidateEverything; // set to YES when invalidation occurs because the collection view is sent -reloadData
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewUpdateItem.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewUpdateItem.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewUpdateItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewUpdateItem.h	2021-01-28 15:31:56.000000000 -0500
@@ -0,0 +1,34 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UICollectionViewUpdateItem.h>)
+//
+//  UICollectionViewUpdateItem.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKitDefines.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, UICollectionUpdateAction) {
+    UICollectionUpdateActionInsert,
+    UICollectionUpdateActionDelete,
+    UICollectionUpdateActionReload,
+    UICollectionUpdateActionMove,
+    UICollectionUpdateActionNone
+};
+
+UIKIT_EXTERN API_AVAILABLE(ios(6.0)) @interface UICollectionViewUpdateItem : NSObject
+
+@property (nonatomic, readonly, nullable) NSIndexPath *indexPathBeforeUpdate; // nil for UICollectionUpdateActionInsert
+@property (nonatomic, readonly, nullable) NSIndexPath *indexPathAfterUpdate; // nil for UICollectionUpdateActionDelete
+@property (nonatomic, readonly) UICollectionUpdateAction updateAction;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UICollectionViewUpdateItem.h>
+#endif
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttribution.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttribution.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttribution.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttribution.h	2021-01-28 15:31:46.000000000 -0500
@@ -0,0 +1,67 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIEventAttribution.h>)
+//
+//  UIEventAttribution.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKitDefines.h>
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.5)) API_UNAVAILABLE(watchos, tvos) @interface UIEventAttribution : NSObject <NSCopying>
+
+/// An identifier that is associated with the source of the attribution. For example, you may choose to use this as a campaign identifier to measure the effectiveness of different advertisement campaigns.
+///
+/// This field corresponds to the `source-id` field of a web attribution.
+@property (nonatomic, assign, readonly) uint8_t sourceIdentifier;
+
+/// The destination URL of an attribution. For example, the link opened when an advertisement is tapped.
+///
+/// This field corresponds to the `attribute-on` field of a web attribution.
+@property (nonatomic, copy, readonly) NSURL *destinationURL;
+
+/// The URL to which the attribution report will be sent. You do not provide this field at creation time. Instead, you must define the URL
+/// as a string in your app's Info.plist under the `NSAdvertisingAttributionReportEndpoint` key.
+///
+/// This field corresponds to the `source-site` field of a web attribution.
+@property (nonatomic, nullable, copy, readonly) NSURL *reportEndpoint;
+
+/// A high-level description of the source of the attribution. For example, this could be a description of the content of an advertisement a user taps on.
+///
+/// The system may truncate this field if it is too long.
+@property (nonatomic, copy, readonly) NSString *sourceDescription;
+
+/// The name of the party that purchased the content to be attributed. For example, this could be the name of the party that purchased the placement of an advertisement.
+///
+/// The system may truncate this field if it is too long.
+@property (nonatomic, copy, readonly) NSString *purchaser;
+
+/// Create a `UIEventAttribution` object.
+///
+/// @param sourceIdentifier An identifier associated with the attribution.
+/// @param destinationURL The destination URL of the attribution.
+/// @param sourceDescription A high-level description of the content to be attributed. Pass in an empty string if no description is available.
+/// @param purchaser The name of the party that purchased the content to be attributed. Pass in an empty string if no name is available.
+///
+/// @return An instance of `UIEventAttribution` with the specified values for each field.
+///
+/// The `sourceDescription` and `purchaser` fields may be truncated by the system if they are too long.
+- (instancetype)initWithSourceIdentifier:(uint8_t)sourceIdentifier
+                          destinationURL:(NSURL *)destinationURL
+                       sourceDescription:(NSString *)sourceDescription
+                               purchaser:(NSString *)purchaser;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIEventAttribution.h>
+#endif
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttributionView.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttributionView.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttributionView.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIEventAttributionView.h	2021-01-28 15:31:52.000000000 -0500
@@ -0,0 +1,22 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIEventAttributionView.h>)
+//
+//  UIEventAttributionView.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.5)) API_UNAVAILABLE(watchos, tvos) @interface UIEventAttributionView : UIView
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIEventAttributionView.h>
+#endif
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-11-30 05:54:44.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2021-01-29 03:09:20.000000000 -0500
@@ -164,6 +164,8 @@
   - Name: 'configuration'
     PropertyKind: Instance
     SwiftPrivate: true
+- Name: UIListSeparatorConfiguration
+  SwiftPrivate: true
 - Name: UITableViewCell
   Methods:
   - Selector: 'updateConfigurationUsingState:'
@@ -997,6 +999,8 @@
   SwiftPrivate: true
 - Name: UICollectionLayoutListFooterMode
   SwiftPrivate: true
+- Name: UIListSeparatorVisibility
+  SwiftPrivate: true
 - Name: UICellConfigurationDragState
   SwiftPrivate: true
 - Name: UICellConfigurationDropState
@@ -1182,6 +1186,8 @@
   SwiftName: UISplitViewController.Column
 - Name: UISplitViewControllerSplitBehavior
   SwiftName: UISplitViewController.SplitBehavior
+- Name: UISplitViewControllerDisplayModeButtonVisibility
+  SwiftName: UISplitViewController.DisplayModeButtonVisibility
 - Name: UINavigationControllerOperation
   SwiftName: UINavigationController.Operation
 - Name: UIPageViewControllerNavigationOrientation
@@ -1313,6 +1319,8 @@
   SwiftPrivate: true
 - Name: UICollectionLayoutListSwipeActionsConfigurationProvider
   SwiftPrivate: true
+- Name: UICollectionLayoutListItemSeparatorHandler
+  SwiftPrivate: true
 - Name: UITableViewDiffableDataSourceCellProvider
   SwiftName: UITableViewDiffableDataSourceReferenceCellProvider
 - Name: UICollectionViewDiffableDataSourceSupplementaryViewProvider
@@ -1475,6 +1483,8 @@
 - Name: UIImageSymbolWeightBlack
   SwiftName: black
 Globals:
+- Name: UIListSeparatorAutomaticInsets
+  SwiftPrivate: true
 - Name: UIConfigurationColorTransformerGrayscale
   SwiftPrivate: true
 - Name: UIConfigurationColorTransformerPreferredTint
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-11-30 07:03:26.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2021-01-28 15:19:30.000000000 -0500
@@ -51,11 +51,13 @@
 #import <UIKit/UICollectionViewLayout.h>
 #import <UIKit/UICollectionViewTransitionLayout.h>
 #import <UIKit/UICollectionViewCompositionalLayout.h>
+#import <UIKit/UICollectionViewUpdateItem.h>
 #import <UIKit/UICellAccessory.h>
 #import <UIKit/UICollectionViewListCell.h>
 #import <UIKit/UIDiffableDataSource.h>
 #import <UIKit/UICollectionViewItemRegistration.h>
 #import <UIKit/UICollectionLayoutList.h>
+#import <UIKit/UIListSeparatorConfiguration.h>
 #import <UIKit/NSDiffableDataSourceSectionSnapshot.h>
 #import <UIKit/UIConfigurationState.h>
 #import <UIKit/UIViewConfigurationState.h>
@@ -141,6 +143,7 @@
 #import <UIKit/UIPrintInteractionController.h>
 #import <UIKit/UIPrintPageRenderer.h>
 #import <UIKit/UIPrintPaper.h>
+#import <UIKit/UIPrintServiceExtension.h>
 #import <UIKit/UIProgressView.h>
 #import <UIKit/UIReferenceLibraryViewController.h>
 #import <UIKit/UIRefreshControl.h>
@@ -299,4 +302,6 @@
 #import <UIKit/UIPointerRegion.h>
 #import <UIKit/UIColorWell.h>
 #import <UIKit/UIColorPickerViewController.h>
+#import <UIKit/UIEventAttribution.h>
+#import <UIKit/UIEventAttributionView.h>
 #endif
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListSeparatorConfiguration.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListSeparatorConfiguration.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListSeparatorConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIListSeparatorConfiguration.h	2021-01-28 15:31:57.000000000 -0500
@@ -0,0 +1,63 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIListSeparatorConfiguration.h>)
+//
+//  UIListSeparatorConfiguration.h
+//  UIKit
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIGeometry.h>
+#import <UIKit/UIColor.h>
+#import <UIKit/UICollectionLayoutList.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, UIListSeparatorVisibility) {
+    /// UICollectionView list sections will resolve this to an appropriate value.
+    UIListSeparatorVisibilityAutomatic,
+    UIListSeparatorVisibilityVisible,
+    UIListSeparatorVisibilityHidden
+};
+
+/// Use the values from the edges in this constant to indicate to the consumer of a UIListSeparatorConfiguration that the value for that
+/// edge should be replaced with an appropriate inset.
+UIKIT_EXTERN const NSDirectionalEdgeInsets UIListSeparatorAutomaticInsets API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos);
+
+/// This configuration allows for fine grained control of separator appearance in a UICollectionView List section.
+/// @see UICollectionLayoutListConfiguration.separatorConfiguration
+UIKIT_EXTERN API_AVAILABLE(ios(14.5), watchos(7.3)) API_UNAVAILABLE(tvos)
+@interface UIListSeparatorConfiguration : NSObject <NSCopying, NSSecureCoding>
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/// Initializes a list separator configuration with the appropriate defaults for the passed in list appearance.
+/// @param listAppearance The appearance of the list consuming this separator configuration
+- (instancetype)initWithListAppearance:(UICollectionLayoutListAppearance)listAppearance NS_DESIGNATED_INITIALIZER;
+
+/// The visibility of the top separator for the item that this configuration is applied to.
+@property (nonatomic) UIListSeparatorVisibility topSeparatorVisibility;
+
+/// The visibility of the bottom separator for the item that this configuration is applied to.
+@property (nonatomic) UIListSeparatorVisibility bottomSeparatorVisibility;
+
+/// Insets to apply to the top separator of the item that this configuration is applied to. Defaults to UIListSeparatorAutomaticInsets.
+@property (nonatomic) NSDirectionalEdgeInsets topSeparatorInsets;
+
+/// Insets to apply to the bottom separator of the item that this configuration is applied to. Defaults to UIListSeparatorAutomaticInsets.
+@property (nonatomic) NSDirectionalEdgeInsets bottomSeparatorInsets;
+
+/// The color to use for the separators for the item this configuration is applied to.
+@property (nonatomic, strong) UIColor *color;
+
+/// The color to use for the separators for the item this configuration is applied to, when the item is in a multiple selection group.
+@property (nonatomic, strong) UIColor *multipleSelectionColor;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIListSeparatorConfiguration.h>
+#endif
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPageRenderer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPageRenderer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPageRenderer.h	2020-11-30 01:05:28.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPageRenderer.h	2021-01-28 15:31:52.000000000 -0500
@@ -14,6 +14,16 @@
 
 @class UIPrintFormatter;
 
+API_AVAILABLE(ios(14.5)) typedef NS_ENUM(NSInteger, UIPrintRenderingQuality) {
+    /* Renders the printing at the best possible quality, regardless of speed.
+     */
+    UIPrintRenderingQualityBest,
+
+    /* Sacrifices the least possible amount of rendering quality for speed to maintain a responsive user interface. This option should be used only after establishing that best quality rendering does indeed make the user interface unresponsive.
+     */
+    UIPrintRenderingQualityResponsive
+};
+
 UIKIT_EXTERN API_AVAILABLE(ios(4.2)) API_UNAVAILABLE(tvos) @interface UIPrintPageRenderer : NSObject
 
 @property(nonatomic) CGFloat   headerHeight;   // top of contentRect from printableRect
@@ -28,6 +38,14 @@
 - (nullable NSArray<UIPrintFormatter *> *)printFormattersForPageAtIndex:(NSInteger)pageIndex;
 - (void)addPrintFormatter:(UIPrintFormatter *)formatter startingAtPageAtIndex:(NSInteger)pageIndex;
 
+/* If the print sheet is unresponsive or sluggish due to the time is takes you to fully render a page,
+   you can override this method and read from requestedPrintRenderQuality to determine if the print operation prefers speed over fidelity.
+   Please see the comments for UIPrintRenderingQuality. Most applications render each page fast enough and do not need to override this method.
+   Return value is the quality you current actually used for the rendering.
+   Returns UIPrintRenderingQualityBest by default.
+ */
+- (UIPrintRenderingQuality)currentRenderingQualityForRequestedRenderingQuality:(UIPrintRenderingQuality)requestedRenderingQuality NS_SWIFT_NAME(currentRenderingQuality(forRequested:)) API_AVAILABLE(ios(14.5));
+
 - (void)prepareForDrawingPages:(NSRange)range;     // override point. default does nothing. called before requesting a set of pages to draw
 
 - (void)drawPageAtIndex:(NSInteger)pageIndex inRect:(CGRect)printableRect;                         // override point. may be called from non-main thread.  calls the various draw methods below.
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintServiceExtension.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintServiceExtension.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintServiceExtension.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintServiceExtension.h	2021-01-28 15:31:55.000000000 -0500
@@ -0,0 +1,38 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIPrintServiceExtension.h>)
+//
+//  UIPrintServiceExtension.h
+//  UIKit
+//
+//  Copyright 2020 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIPrintInfo;
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.5)) API_UNAVAILABLE(tvos)
+@interface UIPrinterDestination : NSObject <NSSecureCoding>
+
+-(instancetype)initWithURL:(NSURL *)url;
+
+@property (readwrite, copy)           NSURL    *URL;
+@property (readwrite, copy, nullable) NSString *displayName;
+@property (readwrite, copy, nullable) NSData   *txtRecord;
+
+@end
+
+UIKIT_EXTERN API_AVAILABLE(ios(14.5)) API_UNAVAILABLE(tvos)
+@interface UIPrintServiceExtension : NSObject
+
+-(NSArray<UIPrinterDestination *> *)printerDestinationsForPrintInfo:(UIPrintInfo *)printInfo;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIPrintServiceExtension.h>
+#endif
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneOptions.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneOptions.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneOptions.h	2021-01-08 12:25:24.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneOptions.h	2021-01-28 15:34:16.000000000 -0500
@@ -9,7 +9,7 @@
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
 
-@class UIScene, UIOpenURLContext, UNNotificationResponse, UIApplicationShortcutItem, CKShareMetadata;
+@class UIScene, UIOpenURLContext, UNNotificationResponse, UIApplicationShortcutItem, CKShareMetadata, UIEventAttribution;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -61,6 +61,9 @@
 
 // Copy the file before use if this value is NO
 @property (nonatomic, readonly) BOOL openInPlace;
+
+// An event attribution associated with the URL to open.
+@property (nullable, nonatomic, readonly) UIEventAttribution *eventAttribution API_AVAILABLE(ios(14.5)) API_UNAVAILABLE(watchos, tvos);
 @end
 
 #pragma mark - UISceneOpenExternalURLOptions
@@ -68,6 +71,8 @@
 UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UISceneOpenExternalURLOptions : NSObject
 // URLs must be universal links and have an app configured to open them.
 @property (nonatomic, readwrite) BOOL universalLinksOnly;
+// An event attribution associated with the external URL to open.
+@property (nullable, nonatomic, copy) UIEventAttribution *eventAttribution API_AVAILABLE(ios(14.5)) API_UNAVAILABLE(watchos, tvos);
 @end
 
 #pragma mark - UISceneActivationRequestOptions
@@ -78,14 +83,14 @@
     UISceneCollectionJoinBehaviorPreferred, // If requestingScene is set, add the new scene to its collection and activate it. Otherwise attempt to join a compatible collection.
     UISceneCollectionJoinBehaviorDisallowed, // Create a new collection for the scene, ignoring system preferences.
     UISceneCollectionJoinBehaviorPreferredWithoutActivating, // If requestingScene is set, add the new scene without deactivating the requestingScene. Otherwise behaves the same as preferrred. For example, in Catalyst this could be used to open a link in a new tab in the background.
-}  API_AVAILABLE(macCatalyst(10.14)) API_UNAVAILABLE(ios, watchos, tvos);
+}  API_AVAILABLE(macCatalyst(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 
 UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UISceneActivationRequestOptions : NSObject
 // Informs the system the interface instance the user interacted with to create the new interface for the purposes of system navigation.
 @property (nullable, nonatomic, readwrite, strong) UIScene *requestingScene;
 
 // A scene collection is a group of scenes that display together. In Catalyst, this is used to add windows to an NSWindowTabGroup.
-@property (nonatomic, readwrite) UISceneCollectionJoinBehavior collectionJoinBehavior  API_AVAILABLE(macCatalyst(10.14)) API_UNAVAILABLE(ios, watchos, tvos);
+@property (nonatomic, readwrite) UISceneCollectionJoinBehavior collectionJoinBehavior  API_AVAILABLE(macCatalyst(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 @end
 
 #pragma mark - UISceneDestructionRequestOptions
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2021-01-08 12:23:30.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2021-01-29 12:54:33.000000000 -0500
@@ -63,6 +63,13 @@
     UISplitViewControllerSplitBehaviorDisplace,
 } API_AVAILABLE(ios(14.0));
 
+// Control the displayModeButtonItem visibility for column-style UISplitViewController
+typedef NS_ENUM(NSInteger, UISplitViewControllerDisplayModeButtonVisibility) {
+    UISplitViewControllerDisplayModeButtonVisibilityAutomatic,
+    UISplitViewControllerDisplayModeButtonVisibilityNever,
+    UISplitViewControllerDisplayModeButtonVisibilityAlways
+} API_AVAILABLE(ios(14.5));
+
 // This constant can be used with any sizing-related `UISplitViewController` properties to get the default system behavior.
 UIKIT_EXTERN CGFloat const UISplitViewControllerAutomaticDimension API_AVAILABLE(ios(8.0));
 
@@ -124,8 +131,17 @@
 @property (nonatomic, readonly) UISplitViewControllerDisplayMode displayMode API_AVAILABLE(ios(8.0));
 
 // A system bar button item whose action will change the displayMode property depending on the result of targetDisplayModeForActionInSplitViewController:. When inserted into the navigation bar of the secondary view controller it will change its appearance to match its target display mode. When the target displayMode is PrimaryHidden, this will appear as a fullscreen button, for AllVisible or PrimaryOverlay it will appear as a Back button, and when it won't cause any action it will become hidden.
+// Not supported for column-style UISplitViewController
 @property (nonatomic, readonly) UIBarButtonItem *displayModeButtonItem API_AVAILABLE(ios(8.0));
 
+/* For column-style UISplitViewController only.
+    UISplitViewControllerDisplayModeButtonVisibilityAutomatic is the default behavior where setting presentsWithGesture to NO hides the displayModeButton.
+    Set to UISplitViewControllerDisplayModeButtonVisibilityNever to prevent the displayModeButton from showing.
+    Set to UISplitViewControllerDisplayModeButtonVisibilityAlways to allow the displayModeButton to show when presentsWithGesture is NO. Note that in displayModes that would not be expected to show the button when presentsWithGesture is YES (e.g., UISplitViewControllerDisplayModeTwoOverSecondary), a value of Always will not force the button to show.
+ */
+@property(nonatomic) UISplitViewControllerDisplayModeButtonVisibility displayModeButtonVisibility API_AVAILABLE(ios(14.5)); // default: automatic
+
+
 // An animatable property that can be used to adjust the relative width of the primary view controller in the split view controller. This preferred width will be limited by the maximum and minimum properties (and potentially other system heuristics).
 @property(nonatomic, assign) CGFloat preferredPrimaryColumnWidthFraction API_AVAILABLE(ios(8.0)); // default: UISplitViewControllerAutomaticDimension
 

```