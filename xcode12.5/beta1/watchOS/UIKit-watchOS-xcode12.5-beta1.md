#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/10851

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-11-30 05:54:44.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2021-01-29 03:09:20.000000000 -0500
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
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-11-30 07:03:26.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2021-01-28 15:19:30.000000000 -0500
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

```