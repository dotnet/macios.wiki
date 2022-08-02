#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/9419

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h	2020-07-30 08:16:25.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBackgroundConfiguration.h	2020-08-13 07:37:35.000000000 -0400
@@ -51,7 +51,7 @@
 /// enabled, but may use auto layout constraints internally for layout of subviews.
 @property (nonatomic, strong, nullable) UIView *customView;
 
-/// The preferred corner radius (using a continuous corner curve) for the background and stroke. Does not apply to any custom view. Default is 0.
+/// The preferred corner radius (using a continuous corner curve) for the background and stroke. This is also applied to the custom view. Default is 0.
 /// If the view is too small to fit the requested radius, the corner curve and radius will be adjusted to fit.
 @property (nonatomic) CGFloat cornerRadius;
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellConfigurationState.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellConfigurationState.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellConfigurationState.h	2020-07-30 18:54:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICellConfigurationState.h	2020-08-13 07:35:56.000000000 -0400
@@ -36,6 +36,7 @@
 @property (nonatomic, getter=isEditing) BOOL editing;
 @property (nonatomic, getter=isExpanded) BOOL expanded;
 @property (nonatomic, getter=isSwiped) BOOL swiped;
+@property (nonatomic, getter=isReordering) BOOL reordering;
 
 @property (nonatomic) UICellConfigurationDragState cellDragState API_UNAVAILABLE(tvos, watchos);
 @property (nonatomic) UICellConfigurationDropState cellDropState API_UNAVAILABLE(tvos, watchos);
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-07-31 03:18:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2020-08-13 09:33:11.000000000 -0400
@@ -1894,8 +1894,6 @@
   SwiftName: UITableView.automaticDimension
 - Name: UISplitViewControllerAutomaticDimension
   SwiftName: UISplitViewController.automaticDimension
-- Name: UISplitViewControllerAutomaticSupplementaryFillDimension
-  SwiftName: UISplitViewController.automaticSupplementaryFillDimension
 - Name: UIFloatRangeZero
   SwiftName: UIFloatRange.zero
 - Name: UIFloatRangeInfinite
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2020-07-31 13:13:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISplitViewController.h	2020-08-13 13:12:10.000000000 -0400
@@ -52,6 +52,10 @@
     UISplitViewControllerColumnCompact, // If a vc is set for this column, it will be used when the UISVC is collapsed, instead of stacking the vc’s for the Primary, Supplementary, and Secondary columns
 } API_AVAILABLE(ios(14.0));
 
+// Allowed displayModes depend on the splitBehavior
+// Tile behavior allows SecondaryOnly, OneBesideSecondary, and TwoBesideSecondary display modes
+// Overlay behavior allows SecondaryOnly, OneOverSecondary, and TwoOverSecondary display modes
+// Displace behavior allows SecondaryOnly, OneBesideSecondary, and TwoDisplaceSecondary display modes
 typedef NS_ENUM(NSInteger, UISplitViewControllerSplitBehavior) {
     UISplitViewControllerSplitBehaviorAutomatic,
     UISplitViewControllerSplitBehaviorTile,
@@ -59,13 +63,8 @@
     UISplitViewControllerSplitBehaviorDisplace,
 } API_AVAILABLE(ios(14.0));
 
-// Allowed displayModes depend on the splitBehavior
-// Tile behavior allows SecondaryOnly, OneBesideSecondary, and TwoBesideSecondary display modes
-// Overlay behavior allows SecondaryOnly, OneOverSecondary, and TwoOverSecondary display modes
-// Displace behavior allows SecondaryOnly, OneBesideSecondary, and TwoDisplaceSecondary display modes
 // This constant can be used with any sizing-related `UISplitViewController` properties to get the default system behavior.
 UIKIT_EXTERN CGFloat const UISplitViewControllerAutomaticDimension API_AVAILABLE(ios(8.0));
-UIKIT_EXTERN CGFloat const UISplitViewControllerAutomaticSupplementaryFillDimension API_AVAILABLE(ios(14.0)); // Use when you want the supplementary column to cover the secondary column. Only valid for preferredSupplementaryColumnWidthFraction
 
 UIKIT_EXTERN API_AVAILABLE(ios(3.2)) @interface UISplitViewController : UIViewController
 

```