#UIKit.framework

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2019-08-13 03:25:48.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionView.h	2019-09-27 13:38:47.000000000 -0400
@@ -224,10 +224,6 @@
  */
 - (void)collectionView:(UICollectionView *)collectionView willPerformPreviewActionForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
 
-
-/// This method is deprecated and will be removed in a future seed. Please use its replacement.
-- (void)collectionView:(UICollectionView *)collectionView willCommitMenuWithAnimator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) API_DEPRECATED_WITH_REPLACEMENT("collectionView:willPerformPreviewActionForMenuWithConfiguration:animator:", ios(13.0, 13.0));
-
 @end
 
 UIKIT_EXTERN API_AVAILABLE(ios(6.0)) @interface UICollectionView : UIScrollView <UIDataSourceTranslating>
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h	2019-08-13 03:24:22.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIContextMenuInteraction.h	2019-09-27 07:01:17.000000000 -0400
@@ -123,16 +123,6 @@
  */
 - (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willEndForConfiguration:(UIContextMenuConfiguration *)configuration animator:(nullable id<UIContextMenuInteractionAnimating>)animator;
 
-
-
-
-
-- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willCommitWithAnimator:(id<UIContextMenuInteractionCommitAnimating>)animator API_DEPRECATED_WITH_REPLACEMENT("contextMenuInteraction:willPerformPreviewActionForMenuWithConfiguration:animator:", ios(13.0, 13.0));
-
-- (void)contextMenuInteractionWillPresent:(UIContextMenuInteraction *)interaction API_DEPRECATED_WITH_REPLACEMENT("contextMenuInteraction:willDisplayMenuForConfiguration:animator:", ios(13.0, 13.0));
-
-- (void)contextMenuInteractionDidEnd:(UIContextMenuInteraction *)interaction API_DEPRECATED_WITH_REPLACEMENT("contextMenuInteraction:willEndForConfiguration:animator:", ios(13.0, 13.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-08-13 03:26:28.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-09-26 05:51:08.000000000 -0400
@@ -20,13 +20,6 @@
 #endif
 
 #if TARGET_OS_MACCATALYST
-#if __has_include(<UIKit/UIActivity.h>)
-#import <UIKit/UIActivity.h>
-#import <UIKit/UIActivityItemProvider.h>
-#import <UIKit/UIActivityViewController.h>
-#import <UIKit/UIDocumentInteractionController.h>
-#endif
-
 #import <UIKit/NSToolbar+UIKitAdditions.h>
 #import <UIKit/NSTouchBar+UIKitAdditions.h>
 #endif
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverPresentationController.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverPresentationController.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverPresentationController.h	2019-08-13 03:24:32.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPopoverPresentationController.h	2019-09-27 13:38:52.000000000 -0400
@@ -41,6 +41,10 @@
 @property (nonatomic, assign) UIPopoverArrowDirection permittedArrowDirections;
 
 @property (nullable, nonatomic, strong) UIView *sourceView;
+
+// The rectangle in the coordinate space of sourceView that the popover should point at. This property is ignored if a barButtonItem is set.
+// Starting in iOS 13.2, a value of CGRectNull will cause the popover to point at the current frame of sourceView and automatically update when the size of sourceView changes. Prior to iOS 13.2, a null rectangle was not supported.
+// The default value in iOS 13.2 is CGRectNull. Prior to iOS 13.2, the default value was CGRectZero.
 @property (nonatomic, assign) CGRect sourceRect;
 
 // By default, a popover is not allowed to overlap its source view rect.
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2019-08-13 03:25:47.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2019-09-27 13:38:46.000000000 -0400
@@ -257,10 +257,6 @@
  */
 - (void)tableView:(UITableView *)tableView willPerformPreviewActionForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos);
 
-
-/// This method is deprecated and will be removed in a future seed. Please use its replacement.
-- (void)tableView:(UITableView *)tableView willCommitMenuWithAnimator:(id<UIContextMenuInteractionCommitAnimating>)animator API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos) API_DEPRECATED_WITH_REPLACEMENT("tableView:willPerformPreviewActionForMenuWithConfiguration:animator:", ios(13.0, 13.0));
-
 @end
 
 UIKIT_EXTERN NSNotificationName const UITableViewSelectionDidChangeNotification;

```