#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/8992

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h	2020-06-18 10:56:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h	2020-07-06 00:32:49.000000000 -0400
@@ -1,6 +1,6 @@
 #if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIImageSymbolConfiguration.h>)
 //
-//  UIImageSymbolConfiguration_Private.h
+//  UIImageSymbolConfiguration.h
 //  UIKit
 //
 //  Copyright © 2019 Apple Inc. All rights reserved.
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-06-18 04:00:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-07-01 03:41:57.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-06-18 10:42:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-07-01 15:14:19.000000000 -0400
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

```