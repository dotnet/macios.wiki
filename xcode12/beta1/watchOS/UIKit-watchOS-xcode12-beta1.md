#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/8992

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h	2020-03-09 19:12:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSItemProvider+UIKitAdditions.h	2020-06-18 10:56:48.000000000 -0400
@@ -28,7 +28,7 @@
 // Estimated presentation size, in points. CGSizeZero value indicates this information is not available.
 @property (nonatomic) CGSize preferredPresentationSize API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
-@property (nonatomic) UIPreferredPresentationStyle preferredPresentationStyle;
+@property (nonatomic) UIPreferredPresentationStyle preferredPresentationStyle API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h	2020-03-09 19:12:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBezierPath.h	2020-06-18 10:56:48.000000000 -0400
@@ -10,7 +10,7 @@
 #import <CoreGraphics/CoreGraphics.h>
 #import <UIKit/UIKitDefines.h>
 
-#import "UIGeometry.h"
+#import <UIKit/UIGeometry.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2020-03-09 19:13:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFontDescriptor.h	2020-06-18 10:47:21.000000000 -0400
@@ -56,8 +56,8 @@
 typedef NSString * UIFontDescriptorSystemDesign NS_TYPED_ENUM;
 UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignDefault API_AVAILABLE(ios(13.0), watchos(5.2), tvos(13.0));
 UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignRounded API_AVAILABLE(ios(13.0), watchos(5.2), tvos(13.0));
-UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignSerif API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
-UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignMonospaced API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
+UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignSerif API_AVAILABLE(ios(13.0), watchos(7.0), tvos(13.0));
+UIKIT_EXTERN UIFontDescriptorSystemDesign const UIFontDescriptorSystemDesignMonospaced API_AVAILABLE(ios(13.0), watchos(7.0), tvos(13.0));
 
 @class NSMutableDictionary, NSDictionary, NSArray, NSSet, UITraitCollection;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-03-07 02:40:27.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-06-18 04:00:40.000000000 -0400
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
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-05-02 22:37:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-06-18 10:42:13.000000000 -0400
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

```