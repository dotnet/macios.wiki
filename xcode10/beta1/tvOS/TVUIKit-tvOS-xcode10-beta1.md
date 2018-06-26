#TVUIKit.framework
https://github.com/xamarin/xamarin-macios/pull/4346

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCaptionButtonView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCaptionButtonView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCaptionButtonView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCaptionButtonView.h	2018-05-30 21:11:06.000000000 -0700
@@ -0,0 +1,66 @@
+//
+//  TVCaptionButtonView.h
+//  TVUIKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <TVUIKit/TVLockupView.h>
+@class _TVLockupLabel;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ Set of options for focus motion direction
+ @discussion These options alter the motion axis of the floating view.
+ */
+API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios, watchos)
+typedef NS_ENUM(NSInteger, TVCaptionButtonViewMotionDirection) {
+    /** The floating view will not have any motion. **/
+    TVCaptionButtonViewMotionDirectionNone = 0,
+    
+    /** The floating view will slide horizontally. **/
+    TVCaptionButtonViewMotionDirectionHorizontal,
+    
+    /** The floating view will slide vertically. **/
+    TVCaptionButtonViewMotionDirectionVertical,
+    
+    /** The floating view will slide in both axes. **/
+    TVCaptionButtonViewMotionDirectionAll
+};
+
+/**
+ TVCaptionButtonView is a button-like lockup view with a caption (or a footer), which itself consists of a title and a subtitle.
+ @discussion The caption button view can have either a content image or content text. The system adds it to a floating view with a knock-out effect. When in focus, the floating view will scale up in the .leading, .top., and .trailing directions by a fixed amount determined by the system. Overriding .focusSizeIncrease has no visible effect.
+ */
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios, watchos)
+@interface TVCaptionButtonView : TVLockupView
+
+@property (nonatomic, assign) TVCaptionButtonViewMotionDirection motionDirection; // default is TVCaptionButtonViewMotionDirectionHorizontal.
+
+/**
+ The content image
+ @discussion If a contentText exists, setting contentImage will remove it and take its place. By default, the system creates a template image from the alpha values in the source image. To prevent system coloring, provide the source image with UIImageRenderingModeAlwaysOriginal.
+ */
+@property (nullable, nonatomic, strong) UIImage *contentImage;
+
+/**
+ The content text
+ @discussion If a contentImage exists, setting contentText will remove it and take its place.
+ */
+@property (nullable, nonatomic, copy) NSString *contentText;
+
+/**
+ The title text
+ */
+@property (nullable, nonatomic, copy) NSString *title;
+
+/**
+ The subtitle text
+ */
+@property (nullable, nonatomic, copy) NSString *subtitle;
+
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCardView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCardView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCardView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVCardView.h	2018-05-30 21:11:06.000000000 -0700
@@ -0,0 +1,28 @@
+//
+//  TVCardView.h
+//  TVUIKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <TVUIKit/TVLockupView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ TVCardView is a floating style lockup view.
+ @discussion Clients should add custom subviews to .contentView, which floats and responds to focus interaction with a motion effect that applies to all subviews as one unit.
+ */
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios, watchos)
+@interface TVCardView : TVLockupView
+
+
+/**
+ The background color of the content view
+ @discussion The system applies alpha for focus and highlighted states
+ */
+@property (nullable, nonatomic, strong) UIColor *cardBackgroundColor; // Set this to nil for system default background color
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVDigitEntryViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVDigitEntryViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVDigitEntryViewController.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVDigitEntryViewController.h	2018-05-30 21:11:06.000000000 -0700
@@ -0,0 +1,54 @@
+//
+//  TVDigitEntryViewController.h
+//  TVUIKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIViewController.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios, watchos)
+@interface TVDigitEntryViewController : UIViewController
+
+/**
+ Entry completion handler.
+ @discussion This is called when the number of digits entered reaches .numberOfDigits.
+ @param entry Digits entered.
+ */
+@property (nonatomic, copy) void (^entryCompletionHandler)(NSString *entry);
+
+/**
+ The title text.
+ @discussion This is presented at the top of the digit entry view.
+ */
+@property (nullable, nonatomic, copy) NSString *titleText;
+
+/**
+ The prompt text.
+ @discussion This is presented immediately below titleText.
+ */
+@property (nullable, nonatomic, copy) NSString *promptText;
+
+/**
+ Determines whether the entered digit is immediately obsecured.
+ @discussion Default is NO.
+ */
+@property (nonatomic, assign, getter=isSecureDigitEntry) BOOL secureDigitEntry;
+
+/**
+ Determines the number of digits asked for by the digit entry view.
+ @discussion Default is 4.
+ */
+@property (nonatomic, assign) NSUInteger numberOfDigits; // default is 4.
+
+/**
+ Clears all the digits from the digit entry view.
+ @param animated If YES the digit entry view will animate.
+ */
+- (void)clearEntryAnimated:(BOOL)animated;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVLockupHeaderFooterView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVLockupHeaderFooterView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVLockupHeaderFooterView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVLockupHeaderFooterView.h	2018-05-30 21:11:06.000000000 -0700
@@ -0,0 +1,30 @@
+//
+//  TVLockupHeaderFooterView.h
+//  TVUIKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+#import <TVUIKit/TVLockupView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ A header or footer view to be used in TVLockupView.
+ */
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios, watchos)
+@interface TVLockupHeaderFooterView : UIView <TVLockupViewComponent>
+
+@property (nullable, nonatomic, readonly, strong) UILabel *titleLabel;
+@property (nullable, nonatomic, readonly, strong) UILabel *subtitleLabel;
+
+/**
+ Determines whether headerFooterView should be hidden when its ancestor is not in focus
+ @discussion It will always be shown when in focus regardless of this setting.
+ */
+@property (nonatomic, assign) BOOL showsOnlyWhenAncestorFocused;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVLockupView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVLockupView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVLockupView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVLockupView.h	2018-05-30 21:11:06.000000000 -0700
@@ -0,0 +1,70 @@
+//
+//  TVLockupView.h
+//  TVUIKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+@class TVLockupHeaderFooterView;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ Component views inside the lockup view may conform to this protocol in order to participate in the state changes of the containing lockup view by altering their appearances.
+ */
+API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios, watchos)
+@protocol TVLockupViewComponent <NSObject>
+@optional
+/**
+ This is called when a lockup view's state changes.
+
+ @discussion If implemented, allows the lockup view's components to update their appearance when the lockup view's state changes. This will also be called on the components' subviews that conform to the protocol and implement the method.
+ @param state The state of the lockup view. Relevant values are .normal, .highlighted (for pressed state), .enabled, and .focused.
+ */
+- (void)updateAppearanceForLockupViewState:(UIControlState)state;
+@end
+
+/**
+ TVLockupView is a composed view specializing in presenting a main content, and optional header or footer.
+ */
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios, watchos)
+@interface TVLockupView : UIControl
+
+/**
+ The container view where subviews are added.
+ @discussion Clients should add their subviews to the contentView. Views added directly to the lockup view have undefined behaviors.
+ */
+@property (nonatomic, strong, readonly) UIView *contentView; // add custom subviews to the lock view's contentView
+
+/**
+ The size of the content
+ @discussion Clients can use this to explicitly set the size of the content. Default results in system default contentSize.
+ */
+@property (nonatomic, assign) CGSize contentSize; // default is CGSizeZero
+
+
+/**
+ The optional header and footer views.
+ @discussion Subclass TVLockupHeaderFooterView for additional customization.
+ */
+@property (nullable, nonatomic, strong) __kindof TVLockupHeaderFooterView *headerView;
+@property (nullable, nonatomic, strong) __kindof TVLockupHeaderFooterView *footerView;
+
+/**
+ The spacing between the content view and its sibling and parent views
+ @discussion .top and .bottom are spaces between the contentView and headerView and footerView, respectively. .leading and .trailing are between contentView and the lockup view itself. Use negative values for positive spacing.
+ */
+@property (nonatomic, assign) NSDirectionalEdgeInsets contentViewInsets; // default is NSDirectionalEdgeInsetsZero
+
+/**
+ The size increase when the lockup view or its subview is in focus
+ @discussion The amount by which headerView and footerView will move when the lockup view or its subview is in focus. Use negative values for positive increase.
+ */
+@property (nonatomic, assign) NSDirectionalEdgeInsets focusSizeIncrease; // default is NSDirectionalEdgeInsetsZero
+
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVMonogramView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVMonogramView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVMonogramView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVMonogramView.h	2018-05-30 21:11:06.000000000 -0700
@@ -0,0 +1,42 @@
+//
+//  TVMonogramView.h
+//  TVUIKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <TVUIKit/TVLockupView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ TVMonogramView is a lockup view specializing in presenting monograms.
+ @discussion The system provides a generic silhouette placeholder image. If personNameComponents is set, the system composes an appropriate 'monogram' image with the initials. When an 'image' is set, the system uses it instead. When no frame or contentSize is explicitly set, the system uses a default size. 
+ */
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios, watchos)
+@interface TVMonogramView : TVLockupView
+
+/**
+ The name to be monogrammed
+ */
+@property (nullable, nonatomic, strong) NSPersonNameComponents *personNameComponents;
+
+/**
+ An optional image
+ @discussion If provided, the system uses this image instead of the generated monogram image
+ */
+@property (nullable, nonatomic, strong) UIImage *image;
+
+/**
+ An optional title.
+ */
+@property (nullable, nonatomic, copy) NSString *title;
+
+/**
+ An optional subtitle.
+ */
+@property (nullable, nonatomic, copy) NSString *subtitle;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVPosterView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVPosterView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVPosterView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVPosterView.h	2018-05-30 21:11:06.000000000 -0700
@@ -0,0 +1,43 @@
+//
+//  TVPosterView.h
+//  TVUIKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <TVUIKit/TVLockupView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ TVPosterView is a lockup view specializing in presenting an image and optional title and subtitle labels.
+ @discussion The framework provides system default appearance and behavior, including the optimal .focusSizeIncrease, which is calculated based on the .image. Overriding .focusSizeIncrease has no visible effect.
+ */
+__attribute__((visibility("default"))) API_AVAILABLE(tvos(12.0)) API_UNAVAILABLE(ios, watchos)
+@interface TVPosterView : TVLockupView
+
+/**
+ A convenience initializer.
+ @param image The image to become the main content.
+ */
+- (instancetype)initWithImage:(nullable UIImage *)image;
+
+/**
+ The image.
+ @discussion When no frame or contentSize is explicitly set on the poster view, its size will be determined by the natural size of this image.
+ */
+@property (nullable, nonatomic, strong) UIImage *image; // default is nil
+
+/**
+ The optional title.
+ */
+@property (nullable, nonatomic, copy) NSString *title;
+
+/**
+ The optional subtitle.
+ */
+@property (nullable, nonatomic, copy) NSString *subtitle;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVUIKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVUIKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVUIKit.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVUIKit.framework/Headers/TVUIKit.h	2018-05-30 21:11:06.000000000 -0700
@@ -0,0 +1,21 @@
+//
+//  TVUIKit.h
+//  TVUIKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+/** @framework TVUIKit
+    @abstract A high-level UI framework for tvOS
+    @discussion TVUIKit lets you easily configure and use high-level UI elements in your tvOS apps.
+ */
+
+#import <UIKit/UIKit.h>
+
+#import <TVUIKit/TVCaptionButtonView.h>
+#import <TVUIKit/TVCardView.h>
+#import <TVUIKit/TVDigitEntryViewController.h>
+#import <TVUIKit/TVLockupHeaderFooterView.h>
+#import <TVUIKit/TVLockupView.h>
+#import <TVUIKit/TVMonogramView.h>
+#import <TVUIKit/TVPosterView.h>

```