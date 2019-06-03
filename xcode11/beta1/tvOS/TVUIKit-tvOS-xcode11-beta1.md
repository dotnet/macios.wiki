# TVUIKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCollectionViewFullScreenCell.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCollectionViewFullScreenCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCollectionViewFullScreenCell.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCollectionViewFullScreenCell.h	2019-06-02 01:37:45.000000000 -0400
@@ -0,0 +1,33 @@
+//
+//  TVCollectionViewFullScreenCell.h
+//  TVUIKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(13.0)) API_UNAVAILABLE(ios, watchos)
+@interface TVCollectionViewFullScreenCell : UICollectionViewCell
+
+@property (nonatomic, readonly) CGFloat cornerRadius; // corner radius applied to this cell
+@property (nonatomic, readonly) UIEdgeInsets contentBleed; // the amount by which the content bleeds out of bounds
+@property (nonatomic, readonly) CGFloat parallaxOffset; // the amount in pixels that the background should be shifted from the center
+
+@property (nonatomic, readonly) CGFloat normalizedPosition; // 0 = current. less than 0 = positioned on the left. more than 0 = positioned on right
+@property (nonatomic, readonly) CGFloat maskAmount; // the amount of masking that should be applied on the cell, defaults to 1.0
+
+@property (nonatomic, readonly) UIView *maskedBackgroundView; // background view that performs the parallax effect
+@property (nonatomic, readonly) UIView *maskedContentView; // the content that will be given focus
+
+- (void)maskAmountWillChange:(CGFloat)nextMaskAmount;
+- (void)maskAmountDidChange;
+
+- (void)normalizedPositionWillChange:(CGFloat)nextNormalizedPosition;
+- (void)normalizedPositionDidChange;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCollectionViewFullScreenLayout.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCollectionViewFullScreenLayout.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCollectionViewFullScreenLayout.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCollectionViewFullScreenLayout.h	2019-06-02 01:37:44.000000000 -0400
@@ -0,0 +1,75 @@
+//
+//  TVCollectionViewFullScreenLayout.h
+//  TVUIKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(13.0)) API_UNAVAILABLE(ios, watchos)
+@interface TVCollectionViewFullScreenLayoutAttributes  : UICollectionViewLayoutAttributes
+
+// The amount of corner radius to apply to the cell
+@property (nonatomic, assign) CGFloat cornerRadius;
+
+// How much of the content bleeds into the masked portions
+@property (nonatomic, assign) UIEdgeInsets contentBleed;
+
+// How far away is this layout attribute from being the center cell in the context
+// of the collection view
+// [left] -1 <-> 0 [center] <-> 1 [right]
+@property (nonatomic, assign) CGFloat normalizedPosition;
+
+// Amount of mask to apply
+@property (nonatomic, assign) CGFloat maskAmount;
+
+// How far away (point value) should the parallax background be away from the center of the cell
+@property (nonatomic, assign) CGFloat parallaxOffset;
+
+@end
+
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(13.0)) API_UNAVAILABLE(ios, watchos)
+@protocol TVCollectionViewDelegateFullScreenLayout <UICollectionViewDelegate>
+@optional
+
+// Notifies when a cell is going to be the center cell.
+- (void)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout willCenterCellAtIndexPath:(NSIndexPath *)indexPath;
+
+// Notifies when the cell has completed transition to become the center cell.
+- (void)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout didCenterCellAtIndexPath:(NSIndexPath *)indexPath;
+
+@end
+
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(13.0)) API_UNAVAILABLE(ios, watchos)
+@interface TVCollectionViewFullScreenLayout : UICollectionViewLayout
+
+// Corner radius to apply to the cell, defaults to 36.0.
+@property (nonatomic, assign) CGFloat cornerRadius;
+
+// Distance between each cell, defaults to 20.0.
+@property (nonatomic, assign) CGFloat interitemSpacing;
+
+// How much slower should the background move relative to the foreground, defaults to 0.8.
+@property (nonatomic, assign) CGFloat parallaxFactor;
+
+// Use this to change the mask amount for cells. The layout will automatically
+// update the mask amount on the layout attributes of the cells and apply them
+// progress to masked state [0..1] = unmaksed (fullscreen) -> masked
+// Default value is 1.0
+@property (nonatomic, assign) CGFloat maskAmount;
+
+// Used to create a fake mask around the cell that can be showcased to be revealed, defaults to UIEdgeInsetsMake(32.0, 120.0, 0.0, 120.0)
+@property (nonatomic, assign) UIEdgeInsets maskInset;
+
+// Current index path based on current content offset
+@property (nonatomic, strong, readonly, nullable) NSIndexPath *centerIndexPath;
+
+// Indicates if the center index path is changing to a new one.
+@property (nonatomic, readonly, getter=isTransitioningToCenterIndexPath) BOOL transitioningToCenterIndexPath;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVUIKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVUIKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVUIKit.h	2018-10-16 01:39:19.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVUIKit.h	2019-06-02 01:37:44.000000000 -0400
@@ -12,6 +12,7 @@
 
 #import <UIKit/UIKit.h>
 
+#if __has_include(<TVUIKit/TVCaptionButtonView.h>)
 #import <TVUIKit/TVCaptionButtonView.h>
 #import <TVUIKit/TVCardView.h>
 #import <TVUIKit/TVDigitEntryViewController.h>
@@ -19,3 +20,6 @@
 #import <TVUIKit/TVLockupView.h>
 #import <TVUIKit/TVMonogramView.h>
 #import <TVUIKit/TVPosterView.h>
+#import <TVUIKit/TVCollectionViewFullScreenLayout.h>
+#import <TVUIKit/TVCollectionViewFullScreenCell.h>
+#endif

```
