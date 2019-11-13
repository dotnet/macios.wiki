#AppKit.framework

https://github.com/xamarin/xamarin-macios/pull/7187

``` diff
+// Supported values for NSTextScalingDocumentAttribute, NSSourceTextScalingDocumentAttribute, NSTargetTextScalingDocumentOption, NSSourceTextScalingDocumentOption
+typedef NS_ENUM(NSInteger, NSTextScalingType) {
+    NSTextScalingStandard = 0,  // Font sizes throughout the document should appear visually similar to how they would render on macOS and non-Apple platforms
+    NSTextScalingiOS  // Font sizes throughout the document should appear visually similar to how they would render on iOS
+} API_AVAILABLE(macos(10.15), ios(13.0));
 

+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey const NSTargetTextScalingDocumentOption API_AVAILABLE(macos(10.15), ios(13.0));  // @"TargetTextScaling", one of the text scaling types declared above.  Only affects RTF documents.  For reading methods, you can pass this option to request that the returned attributed string uses the specified scaling.  The font point sizes in the document may be converted if necessary.  If this option is not provided, the system will deduce the target text scaling type based on application framework and platform.
+
+APPKIT_EXTERN NSAttributedStringDocumentReadingOptionKey const NSSourceTextScalingDocumentOption API_AVAILABLE(macos(10.15), ios(13.0));  // @"SourceTextScaling", one of the text scaling types declared above.  Only affects RTF documents.  For reading methods, you can pass this option to indicate the source text scaling type of the RTF document being read.  Use this in conjunction with NSTargetTextScalingDocumentOption to control text scaling conversions on the font point sizes in the returned attributed string.  This option does nothing unless NSTargetTextScalingDocumentOption is also specified.  If this option is not provided, the system will deduce the source text scaling type based on the information in the document.
 
+/* Buttons on macOS do not draw their key equivalents. The methods for specifying the key equivalent font are obsolete. */
+@property (nullable, strong) NSFont *keyEquivalentFont API_DEPRECATED("The keyEquivalentFont property is no longer used. It always returns the NSButtonCell's font, and setting it has no effect.", macos(10.0,10.15));
+- (void)setKeyEquivalentFont:(NSString *)fontName size:(CGFloat)fontSize API_DEPRECATED("The keyEquivalentFont property is no longer used. Setting it has no effect.", macos(10.0,10.15));
 


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSButtonTouchBarItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonTouchBarItem.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSButtonTouchBarItem.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSButtonTouchBarItem.h	2019-05-29 21:44:43.000000000 -0700
@@ -0,0 +1,53 @@
+//
+//  NSButtonTouchBarItem.h
+//  Framework
+//
+//  Created by John Tegtmeyer on 3/5/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <AppKit/NSTouchBarItem.h>
+
+#if !TARGET_OS_IPHONE
+@class NSColor, NSImage;
+#else
+@class UIColor, UIImage;
+#endif
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0))
+@interface NSButtonTouchBarItem : NSTouchBarItem
+
+/*
+ Creates a standard item with an button appropriate for use in an NSTouchBar
+ */
++ (instancetype)buttonTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier title:(NSString *)title target:(nullable id)target action:(nullable SEL)action;
+
+#if !TARGET_OS_IPHONE
++ (instancetype)buttonTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier image:(NSImage *)image target:(nullable id)target action:(nullable SEL)action;
++ (instancetype)buttonTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier title:(NSString *)title image:(NSImage *)image target:(nullable id)target action:(nullable SEL)action;
+#else
++ (instancetype)buttonTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier image:(UIImage *)image target:(nullable id)target action:(nullable SEL)action;
++ (instancetype)buttonTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier title:(NSString *)title image:(UIImage *)image target:(nullable id)target action:(nullable SEL)action;
+#endif
+
+@property (copy) NSString *title;
+
+#if !TARGET_OS_IPHONE
+@property (nullable, strong) NSImage *image;
+@property (nullable, copy) NSColor *bezelColor;
+#else
+@property (nullable, strong) UIImage *image;
+@property (nullable, copy) UIColor *bezelColor;
+#endif
+
+@property (nullable, weak) id target;
+@property (nullable ) SEL action;
+
+/// The localized string labelling this item during user customization. The default value is empty string.
+@property (readwrite, copy, null_resettable) NSString *customizationLabel;
+
+@end
+
+NS_ASSUME_NONNULL_END


+@property BOOL copiesOnScroll API_DEPRECATED("NSClipView will always minimize the area of the document view that is invalidated.  To force invalidation of the document view, use -[NSView setNeedsDisplayInRect:].", macos(10.0, API_TO_BE_DEPRECATED));


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSCollectionViewCompositionalLayout.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewCompositionalLayout.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSCollectionViewCompositionalLayout.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewCompositionalLayout.h	2019-05-29 21:44:40.000000000 -0700
@@ -0,0 +1,610 @@
+/*
+    NSCollectionViewCompositionalLayout.h
+    Application Kit
+    Copyright (c) 2019, Apple Inc.
+    All rights reserved.
+*/
+
+#if !__has_include(<UIKit/UIKit.h>)
+
+#import <AppKit/NSCollectionViewLayout.h>
+#import <AppKit/NSCollectionViewFlowLayout.h> // for NSCollectionViewScrollDirection
+
+NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
+
+@class NSCollectionLayoutSection;
+@class NSCollectionLayoutGroup;
+@class NSCollectionLayoutItem;
+@class NSCollectionLayoutSupplementaryItem;
+@class NSCollectionLayoutBoundarySupplementaryItem;
+@class NSCollectionLayoutDecorationItem;
+
+@class NSCollectionLayoutSize;
+@class NSCollectionLayoutDimension;
+@class NSCollectionLayoutSpacing;
+@class NSCollectionLayoutEdgeSpacing;
+@class NSCollectionLayoutAnchor;
+
+@protocol NSCollectionLayoutEnvironment;
+@protocol NSCollectionLayoutContainer;
+@protocol NSCollectionLayoutVisibleItem;
+
+
+/* These geometry type declarations may be relocated in the future.  NSCollectionViewCompositionalLayout.h will #import them from elsewhere as needed. */
+
+/* Edge specification that should be interpreted according to the user interface layout direction.
+ */
+typedef NS_OPTIONS(NSUInteger, NSDirectionalRectEdge) {
+    NSDirectionalRectEdgeNone       = 0,
+    NSDirectionalRectEdgeTop        = 1 << 0,
+    NSDirectionalRectEdgeLeading    = 1 << 1,
+    NSDirectionalRectEdgeBottom     = 1 << 2,
+    NSDirectionalRectEdgeTrailing   = 1 << 3,
+    NSDirectionalRectEdgeAll        = NSDirectionalRectEdgeTop | NSDirectionalRectEdgeLeading | NSDirectionalRectEdgeBottom | NSDirectionalRectEdgeTrailing
+} API_AVAILABLE(macos(10.15));
+
+/* Specifies edge insets that should be interpreted according to the user interface layout direction.  Specify positive values to inset, negative values to outset.
+ */
+typedef struct __attribute__((objc_boxable)) NSDirectionalEdgeInsets {
+    CGFloat top;
+    CGFloat leading;
+    CGFloat bottom;
+    CGFloat trailing;
+} NSDirectionalEdgeInsets API_AVAILABLE(macos(10.15));
+
+APPKIT_EXTERN const NSDirectionalEdgeInsets NSDirectionalEdgeInsetsZero API_AVAILABLE(macos(10.15));
+
+/* Alignment specification that should be interpreted according to the user interface layout direction.
+ */
+typedef NS_ENUM(NSInteger, NSRectAlignment) {
+    NSRectAlignmentNone = 0,
+    NSRectAlignmentTop,
+    NSRectAlignmentTopLeading,
+    NSRectAlignmentLeading,
+    NSRectAlignmentBottomLeading,
+    NSRectAlignmentBottom,
+    NSRectAlignmentBottomTrailing,
+    NSRectAlignmentTrailing,
+    NSRectAlignmentTopTrailing,
+} API_AVAILABLE(macos(10.15));
+
+NS_INLINE NSDirectionalEdgeInsets NSDirectionalEdgeInsetsMake(CGFloat top, CGFloat leading, CGFloat bottom, CGFloat trailing) API_AVAILABLE(macos(10.15)) NS_SWIFT_UNAVAILABLE("Use 'NSDirectionalEdgeInsets()' instead") {
+    NSDirectionalEdgeInsets insets = {top, leading, bottom, trailing};
+    return insets;
+}
+
+/* End temporary declarations */
+
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionViewCompositionalLayoutConfiguration : NSObject<NSCopying>
+@property NSCollectionViewScrollDirection scrollDirection;
+@property CGFloat interSectionSpacing;
+@property(copy) NSArray<NSCollectionLayoutBoundarySupplementaryItem*> *boundarySupplementaryItems;
+@end
+
+typedef NSCollectionLayoutSection * _Nullable (^NSCollectionViewCompositionalLayoutSectionProvider)(NSInteger section, id<NSCollectionLayoutEnvironment>);
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionViewCompositionalLayout : NSCollectionViewLayout
+- (instancetype)initWithSection:(NSCollectionLayoutSection*)section;
+- (instancetype)initWithSection:(NSCollectionLayoutSection*)section configuration:(NSCollectionViewCompositionalLayoutConfiguration*)configuration;
+
+- (instancetype)initWithSectionProvider:(NSCollectionViewCompositionalLayoutSectionProvider)sectionProvider;
+- (instancetype)initWithSectionProvider:(NSCollectionViewCompositionalLayoutSectionProvider)sectionProvider configuration:(NSCollectionViewCompositionalLayoutConfiguration*)configuration;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+// Setting this property will invalidate the layout immediately to affect any changes
+//    Note: any changes made to properites directly will have no effect.
+@property(copy) NSCollectionViewCompositionalLayoutConfiguration *configuration;
+@end
+
+typedef NS_ENUM(NSInteger,NSCollectionLayoutSectionOrthogonalScrollingBehavior) {
+    // default behavior. Section will layout along main layout axis (i.e. configuration.scrollDirection)
+    NSCollectionLayoutSectionOrthogonalScrollingBehaviorNone,
+    
+    // NOTE: For each of the remaining cases, the section content will layout orthogonal to the main layout axis (e.g. main layout axis == .vertical, section will scroll in .horizontal axis)
+    
+    // Standard scroll view behavior
+    NSCollectionLayoutSectionOrthogonalScrollingBehaviorContinuous,
+    
+    // Scrolling will come to rest on the leading edge of a group boundary
+    NSCollectionLayoutSectionOrthogonalScrollingBehaviorContinuousGroupLeadingBoundary,
+    
+    // Standard scroll view paging behavior with page size == extent of the collection view's bounds
+    NSCollectionLayoutSectionOrthogonalScrollingBehaviorPaging,
+    
+    // Fractional size paging behavior determined by the sections layout group's dimension
+    NSCollectionLayoutSectionOrthogonalScrollingBehaviorGroupPaging,
+    
+    // Same of group paging with additional leading and trailing content insets to center each group's contents along the orthogonal axis
+    NSCollectionLayoutSectionOrthogonalScrollingBehaviorGroupPagingCentered,
+} API_AVAILABLE(macos(10.15));
+
+typedef void (^NSCollectionLayoutSectionVisibleItemsInvalidationHandler)(NSArray<id<NSCollectionLayoutVisibleItem>> *visibleItems, NSPoint contentOffset, id<NSCollectionLayoutEnvironment> layoutEnvironment);
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutSection : NSObject<NSCopying>
++ (instancetype)sectionWithGroup:(NSCollectionLayoutGroup*)group;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property NSDirectionalEdgeInsets contentInsets;
+@property CGFloat interGroupSpacing;
+
+// default is .none
+@property NSCollectionLayoutSectionOrthogonalScrollingBehavior orthogonalScrollingBehavior;
+
+// Supplementaries associated with the boundary edges of the section
+@property(copy) NSArray<NSCollectionLayoutBoundarySupplementaryItem*> *boundarySupplementaryItems;
+
+// by default, section supplementaries will follow any section-specific contentInsets
+@property BOOL supplementariesFollowContentInsets;
+
+// Called for each layout pass to allow modification of item properties right before they are displayed.
+@property(copy,nullable) NSCollectionLayoutSectionVisibleItemsInvalidationHandler visibleItemsInvalidationHandler;
+
+// decoration views anchored to the section's geometry (e.g. background decoration view)
+@property(copy) NSArray<NSCollectionLayoutDecorationItem*> *decorationItems;
+@end
+
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutItem : NSObject<NSCopying>
++ (instancetype)itemWithLayoutSize:(NSCollectionLayoutSize*)layoutSize;
++ (instancetype)itemWithLayoutSize:(NSCollectionLayoutSize*)layoutSize supplementaryItems:(NSArray<NSCollectionLayoutSupplementaryItem*>*)supplementaryItems;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+//                       +---------------------+
+//   +-------------+<----|Specified layout size|
+//   |             |     +---------------------+
+//   |  +-------+  |     +--------------------------+
+//   |  |~~~~~~~|  |     |Final size (after         |
+//   |  |~~~~~~~|<-+-----|contentInsets are applied)|
+//   |  +-------+  |     +--------------------------+
+//   |             |
+//   +-------------+
+//
+//  Use contentInsets on an item to adjust the final size of the item after layout is computed.
+//    useful for grid style layouts to apply even spacing around each the edges of each item.
+//
+//  Note: contentInsets are ignored for items with .estimated dimension(s)
+
+@property NSDirectionalEdgeInsets contentInsets;
+
+//                     +--------+
+//                     |  Top   |
+//                     +--------+
+//                          |
+//                          |
+//                  +-------+--------------------------+
+//                  |       v                          |
+//                  |    +------+                      |
+//   +--------+     |    |~~~~~~|        +--------+    |
+//   |Leading |-----+->  |~~~~~~| <------|Trailing|    |
+//   +--------+     |    |~~~~~~|        +--------+    |
+//                  |    +------+                      |
+//                  |        ^                         |
+//                  +--------+-------------------------+
+//                           |
+//                           |
+//                      +--------+
+//                      | Bottom |
+//                      +--------+
+//
+//  Specifies additional space required surrounding and item when laying out.
+//  Flexible spacing can be used to apportion remaining space after items are layed out to
+//    evenly align items among available layout space.
+
+@property(copy,nullable) NSCollectionLayoutEdgeSpacing *edgeSpacing;
+
+@property(readonly) NSCollectionLayoutSize *layoutSize;
+@property(readonly) NSArray<NSCollectionLayoutSupplementaryItem*> *supplementaryItems;
+@end
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutGroupCustomItem : NSObject<NSCopying>
++ (instancetype)customItemWithFrame:(NSRect)frame;
++ (instancetype)customItemWithFrame:(NSRect)frame zIndex:(NSInteger)zIndex;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property(readonly) NSRect frame;
+@property(readonly) NSInteger zIndex;
+@end
+
+typedef NSArray<NSCollectionLayoutGroupCustomItem*> * _Nonnull(^NSCollectionLayoutGroupCustomItemProvider)(id<NSCollectionLayoutEnvironment> layoutEnvironment);
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutGroup : NSCollectionLayoutItem<NSCopying>
+
+// Specifies a group that will have N items equally sized along the horizontal axis. use interItemSpacing to insert space between items
+//
+//   +------+--+------+--+------+
+//   |~~~~~~|  |~~~~~~|  |~~~~~~|
+//   |~~~~~~|  |~~~~~~|  |~~~~~~|
+//   |~~~~~~|  |~~~~~~|  |~~~~~~|
+//   +------+--+------+--+------+
+//            ^        ^
+//            |        |
+//    +-----------------------+
+//    |  Inter Item Spacing   |
+//    +-----------------------+
+//
++ (instancetype)horizontalGroupWithLayoutSize:(NSCollectionLayoutSize*)layoutSize subitem:(NSCollectionLayoutItem*)subitem count:(NSInteger)count;
+
+// Specifies a group that will repeat items until available horizontal space is exhausted.
+//   note: any remaining space after laying out items can be apportioned among flexible interItemSpacing defintions
++ (instancetype)horizontalGroupWithLayoutSize:(NSCollectionLayoutSize*)layoutSize subitems:(NSArray<NSCollectionLayoutItem*>*)subitems;
+
+// Specifies a group that will have N items equally sized along the vertical axis. use interItemSpacing to insert space between items
+//   +------+
+//   |~~~~~~|
+//   |~~~~~~|
+//   |~~~~~~|
+//   +------+
+//   |      |<--+
+//   +------+   |
+//   |~~~~~~|   |    +-----------------------+
+//   |~~~~~~|   +----|  Inter Item Spacing   |
+//   |~~~~~~|   |    +-----------------------+
+//   +------+   |
+//   |      |<--+
+//   +------+
+//   |~~~~~~|
+//   |~~~~~~|
+//   |~~~~~~|
+//   +------+
+//
++ (instancetype)verticalGroupWithLayoutSize:(NSCollectionLayoutSize*)layoutSize subitem:(NSCollectionLayoutItem*)subitem count:(NSInteger)count;
+
+// Specifies a group that will repeat items until available vertical space is exhausted.
+//   note: any remaining space after laying out items can be apportioned among flexible interItemSpacing defintions
++ (instancetype)verticalGroupWithLayoutSize:(NSCollectionLayoutSize*)layoutSize subitems:(NSArray<NSCollectionLayoutItem*>*)subitems;
+
+// Specifies a custom group with client-specified frames.
+//   During layout, the itemProvider will be called with the group's current geometry provided via the NSCollectionLayoutEnvironment supplied.
+//   The coordinate space for returned frames should be {0,0} relative to this group's geometry.
+//   Custom groups can be nested arbitrarily inside other groups.
++ (instancetype)customGroupWithLayoutSize:(NSCollectionLayoutSize*)layoutSize itemProvider:(NSCollectionLayoutGroupCustomItemProvider)itemProvider;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+// Supplementary items are "anchored" to the group's geometry.
+@property(copy) NSArray<NSCollectionLayoutSupplementaryItem*> *supplementaryItems;
+
+// Supplies additional spacing between items along the layout axis of the group
+@property(copy,nullable) NSCollectionLayoutSpacing *interItemSpacing;
+
+@property(readonly) NSArray<NSCollectionLayoutItem*> *subitems;
+
+// for visual debugging; will print an ASCII art rendering to console
+- (NSString*)visualDescription;
+
+@end
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutDimension : NSObject<NSCopying>
+// dimension is computed as a fraction of the width of the containing group
++ (instancetype)fractionalWidthDimension:(CGFloat)fractionalWidth;
+
+// dimension is computed as a fraction of the height of the containing group
++ (instancetype)fractionalHeightDimension:(CGFloat)fractionalHeight;
+
+// dimension with an absolute point value
++ (instancetype)absoluteDimension:(CGFloat)absoluteDimension;
+
+// dimension is estimated with a point value. Actual size will be determined when the content is rendered.
++ (instancetype)estimatedDimension:(CGFloat)estimatedDimension;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property(readonly) BOOL isFractionalWidth;
+@property(readonly) BOOL isFractionalHeight;
+@property(readonly) BOOL isAbsolute;
+@property(readonly) BOOL isEstimated;
+@property(readonly) CGFloat dimension;
+@end
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutSize : NSObject<NSCopying>
++ (instancetype)sizeWithWidthDimension:(NSCollectionLayoutDimension*)width heightDimension:(NSCollectionLayoutDimension*)height;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property(readonly) NSCollectionLayoutDimension *widthDimension;
+@property(readonly) NSCollectionLayoutDimension *heightDimension;
+@end
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutSpacing : NSObject<NSCopying>
++ (instancetype)flexibleSpacing:(CGFloat)flexibleSpacing;  // i.e. >=
++ (instancetype)fixedSpacing:(CGFloat)fixedSpacing;        // i.e. ==
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property(readonly) CGFloat spacing;
+@property(readonly) BOOL isFlexibleSpacing;
+@property(readonly) BOOL isFixedSpacing;
+@end
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutEdgeSpacing : NSObject<NSCopying>
+
+// Edge spacing specifies additional outsets around items required when performing layout.
+//   Edges may be omitted as-needed
+//
+//    +-----------------+--------+-----------------+------+-----------------+
+//    |~~~~~~~~~~~~~~~~~|        |~~~~~~~~~~~~~~~~~|      |~~~~~~~~~~~~~~~~~|
+//    |~~~~~~~~~~~~~~~~~|        |~~~~~~~~~~~~~~~~~|      |~~~~~~~~~~~~~~~~~|
+//    |~~~~~~~~~~~~~~~~~|        |~~~~~~~~~~~~~~~~~|      |~~~~~~~~~~~~~~~~~|
+//    |~~~~~~~~~~~~~~~~~|        |~~~~~~~~~~~~~~~~~|      |~~~~~~~~~~~~~~~~~|
+//    |~~~~~~~~~~~~~~~~~|        |~~~~~~~~~~~~~~~~~|      |~~~~~~~~~~~~~~~~~|
+//    |~~~~~~~~~~~~~~~~~|        |~~~~~~~~~~~~~~~~~|      |~~~~~~~~~~~~~~~~~|
+//    |~~~~~~~~~~~~~~~~~|        |~~~~~~~~~~~~~~~~~|      |~~~~~~~~~~~~~~~~~|
+//    |~~~~~~~~~~~~~~~~~|        |~~~~~~~~~~~~~~~~~|      |~~~~~~~~~~~~~~~~~|
+//    |~~~~~~~~~~~~~~~~~|        |~~~~~~~~~~~~~~~~~|      |~~~~~~~~~~~~~~~~~|
+//    |~~~~~~~~~~~~~~~~~|        |~~~~~~~~~~~~~~~~~|      |~~~~~~~~~~~~~~~~~|
+//    +-----------------+        +-----------------+      +-----------------+
+//    |                                                                     |
+//    |        ^                         ^                          ^       |
+//    +--------+-------------------------+--------------------------+-------+
+//             |                         |                          |
+//             |                         |                          |
+//   +---------+-------------------------+--------------------------+--------------------------+
+//   |NSCollectionLayoutEdgeSpacing(leading:nil, top: nil, bottom:.flexible(0.0), trailing:nil)|
+//   |                                                                                         |
+//   |*forces items to align to the top of their group's geometry                              |
+//   +-----------------------------------------------------------------------------------------+
+
++ (instancetype)spacingForLeading:(nullable NSCollectionLayoutSpacing *)leading
+                              top:(nullable NSCollectionLayoutSpacing *)top
+                         trailing:(nullable NSCollectionLayoutSpacing *)trailing
+                           bottom:(nullable NSCollectionLayoutSpacing *)bottom;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property(readonly,nullable) NSCollectionLayoutSpacing *leading;
+@property(readonly,nullable) NSCollectionLayoutSpacing *top;
+@property(readonly,nullable) NSCollectionLayoutSpacing *trailing;
+@property(readonly,nullable) NSCollectionLayoutSpacing *bottom;
+@end
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutSupplementaryItem : NSCollectionLayoutItem<NSCopying>
+
+//  Supplementary items are positioned (i.e. anchored) to coordinate spaces throughout the layout
+//    In this example, a supplementary is anchored to the top+trailing edge of a cell.
+//    Supplementary items can be anchored to items (and groups, since a group is-a item)
+//    Boundary supplementary items can be anchored to sections and the global layout
+//
+//                                +-----+       +------------------------------------------+
+//                                |~~~~~|       | edges: [.top,.trailing]                  |
+//   +----------------------------+~~~~~|<------+ fractionalOffset: NSPoint(x:0.5,y:-0.5)  |
+//   |                            |~~~~~|       +------------------------------------------+
+//   |                            +--+--+
+//   |                               |
+//   |                               |
+//   |                               |
+//   |                               |
+//   +-------------------------------+
+//
+//  Container anchors are used to specify positioning of an item within the host geometry (e.g. item, group, section)
+
++ (instancetype)supplementaryItemWithLayoutSize:(NSCollectionLayoutSize*)layoutSize elementKind:(NSString*)elementKind containerAnchor:(NSCollectionLayoutAnchor*)containerAnchor;
+
+//                                                     +----------------------------------------------------+
+//                                     +-----+         |* Container Anchor                                  |
+//                                     |~~~~~|         |edges: [.top,.trailing] offset: NSPoint(x:10,y:-10) |
+//                                     |~~~~~|<--------|                                                    |
+//                                     |~~~~~|         |* Item Anchor:                                      |
+//                                     +-----+         |edges: [.bottom, .leading]                          |
+//   +-------------------------------+                 +----------------------------------------------------+
+//   |                               |
+//   |                               |
+//   |                               |
+//   |                               |
+//   |                               |
+//   |                               |
+//   +-------------------------------+
+//
+//   Combine a container anchor with an item anchor for fine-grained positioning.
+//     Optionally add an offset for additional refinement.
+
++ (instancetype)supplementaryItemWithLayoutSize:(NSCollectionLayoutSize*)layoutSize elementKind:(NSString*)elementKind containerAnchor:(NSCollectionLayoutAnchor*)containerAnchor itemAnchor:(NSCollectionLayoutAnchor*)itemAnchor;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property NSInteger zIndex;
+
+@property(readonly) NSString *elementKind;
+@property(readonly) NSCollectionLayoutAnchor *containerAnchor;
+@property(readonly,nullable) NSCollectionLayoutAnchor *itemAnchor;
+@end
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutBoundarySupplementaryItem : NSCollectionLayoutSupplementaryItem<NSCopying>
+
+// Specify the alignment of the supplementary relative the containing geometry's coordinate space to
+// position the boundary supplementary item.
+//
+//                                            +------------------------------------------+
+//   +----------------------+                 |Boundary Supplementary Item               |
+//   |                      |<----------------|* alignment: [.top, .leading]             |
+//   +----------------------+                 |* absoluteOffset: NSPoint(x:0.0, y:-10.0) |
+//                                            +------------------------------------------+
+//   +----------------------------------+
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   |                                  |      +--------------------------------+
+//   |                                  |<-----|        Section Geometry        |
+//   |                                  |      +--------------------------------+
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   |                                  |
+//   +----------------------------------+
+
++ (instancetype)boundarySupplementaryItemWithLayoutSize:(NSCollectionLayoutSize*)layoutSize elementKind:(NSString*)elementKind alignment:(NSRectAlignment)alignment;
++ (instancetype)boundarySupplementaryItemWithLayoutSize:(NSCollectionLayoutSize*)layoutSize elementKind:(NSString*)elementKind alignment:(NSRectAlignment)alignment absoluteOffset:(NSPoint)absoluteOffset;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+// Default is YES. This will automatically extend the content area of the host geometry (e.g. section)
+//   For .estimated sized supplementary items, this allows automatic adjustment of the layout. (e.g. dynamic text)
+@property BOOL extendsBoundary;
+
+// Default is NO. Specify YES to keep the supplementary visible while any portion of the host geometry (e.g. section) is visible.
+//   Occlusion disambiguation between other supplementaries will be managed automatically (e.g. section header + footer both pinned)
+@property BOOL pinToVisibleBounds;
+
+@property(readonly) NSRectAlignment alignment;
+@property(readonly) NSPoint offset;
+@end
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutDecorationItem : NSCollectionLayoutItem<NSCopying>
+
+// Useful for setting a background decoration view behind a section's content area.
+//
+// contentInset can also be applied as-needed.
+// Register the elementKind with the layout instance to associate with your custom view class/nib
+//
+//   +----------------------------------+
+//   |                                  |
+//   |  +----------------------------+  |      +--------------------------------+
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |      |Background Decoration Item      |
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~<--+------|* contentInsets applied         |
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |      +--------------------------------+
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |      +--------------------------------+
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |<-----|        Section Geometry        |
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |      +--------------------------------+
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |
+//   |  |~~~~~~~~~~~~~~~~~~~~~~~~~~~~|  |
+//   |  +----------------------------+  |
+//   |                                  |
+//   +----------------------------------+
+
++ (instancetype)backgroundDecorationItemWithElementKind:(NSString*)elementKind;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property NSInteger zIndex;      // default is 0; all other section items will be automatically be promoted to zIndex=1
+
+@property(readonly) NSString *elementKind;
+@end
+
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionLayoutAnchor : NSObject<NSCopying>
+
+//                       +------------------+  +------+   +------------------+
+//                       | [.top, .leading] |  |[.top]|   | [.top,.trailing] |
+//                       +--+---------------+  +---+--+   +---------------+--+
+//                          |                      |                      |
+//                          v                      v                      v
+//                       +-----+----------------+-----+----------------+-----+
+//                       |~~~~~|                |~~~~~|                |~~~~~|
+//                       |~~~~~|                |~~~~~|                |~~~~~|
+//                       +-----+                +-----+                +-----+
+//                       |                                                   |
+//                       +-----+                                       +-----+
+//   +--------------+    |~~~~~|                                       |~~~~~|    +-------------+
+//   |  [.leading]  |--->|~~~~~|                                       |~~~~~|<---| [.trailing] |
+//   +--------------+    +-----+                                       +-----+    +-------------+
+//                       |                                                   |
+//                       +-----+                +-----+                +-----+
+//                       |~~~~~|                |~~~~~|                |~~~~~|
+//                       |~~~~~|                |~~~~~|                |~~~~~|
+//                       +-----+----------------+-----+----------------+-----+
+//                          ^                      ^                      ^
+//                          |                      |                      |
+//                      +---+---------------+ +----+----+  +--------------+----+
+//                      |[.bottom, .leading]| |[.bottom]|  |[.bottom,.trailing]|
+//                      +-------------------+ +---------+  +-------------------+
+//
+// Edges are specified as shown above.
+
++ (instancetype)layoutAnchorWithEdges:(NSDirectionalRectEdge)edges;
+
+//                                +-----+       +------------------------------------+
+//                                |~~~~~|       |      edges: [.top,.trailing]       |
+//   +----------------------------+~~~~~|<------+ unitOffset: NSPoint(x:0.5,y:-0.5)  |
+//   |                            |~~~~~|       +------------------------------------+
+//   |                            +--+--+
+//   |                               |
+//   |                               |
+//   |                               |
+//   |                               |
+//   +-------------------------------+
+//
+// To specify additional offsets, combine edges with absoluteOffset or unitOffset.
+
++ (instancetype)layoutAnchorWithEdges:(NSDirectionalRectEdge)edges absoluteOffset:(NSPoint)absoluteOffset;
++ (instancetype)layoutAnchorWithEdges:(NSDirectionalRectEdge)edges fractionalOffset:(NSPoint)fractionalOffset;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property(readonly) NSDirectionalRectEdge edges;
+@property(readonly) NSPoint offset;
+@property(readonly) BOOL isAbsoluteOffset;
+@property(readonly) BOOL isFractionalOffset;
+@end
+
+API_AVAILABLE(macos(10.15))
+@protocol NSCollectionLayoutContainer<NSObject>
+@property(readonly) NSSize contentSize;                               // resolved size of container (before any insets are applied)
+@property(readonly) NSSize effectiveContentSize;                      // after insets are applied
+@property(readonly) NSDirectionalEdgeInsets contentInsets;            // values < 1.0 are interpreted as fractional values (e.g. leading:0.15 == 15% width)
+@property(readonly) NSDirectionalEdgeInsets effectiveContentInsets;   // resolved value after resolving any unit values
+@end
+
+API_AVAILABLE(macos(10.15))
+@protocol NSCollectionLayoutEnvironment<NSObject>
+@property(readonly) id<NSCollectionLayoutContainer> container;
+@end
+
+API_AVAILABLE(macos(10.15))
+@protocol NSCollectionLayoutVisibleItem<NSObject>
+@property CGFloat alpha;
+@property NSInteger zIndex;
+@property(getter=isHidden) BOOL hidden;
+@property NSPoint center;
+
+@property(readonly) NSString *name;
+@property(readonly) NSIndexPath *indexPath;
+@property(readonly) NSRect frame;
+@property(readonly) NSRect bounds;
+@property(readonly) NSCollectionElementCategory representedElementCategory;
+@property(readonly,nullable) NSString *representedElementKind;
+@end
+
+API_UNAVAILABLE_END
+NS_ASSUME_NONNULL_END
+
+#endif


+/* Create a dynamic catalog color with a provider that is used to lazily resolve the exact color value.
+ *
+ * When methods are called on this color that need color component values, the provider is called with +NSAppearance.currentAppearance. The provider can use the appearance to return another color to be used for drawing. As much as possible, use the given appearance to make that decision, not other state.
+ * The `colorName` should be universally unique and equates to the identity of the color, if nil is provided a unique name will be generated.
+ * The name and the Aqua appearance color fallback will be encoded as part of the color. The decoded color is also able to 'join' to a color that gets registered with the same name and become dynamic again.
+ */
++ (NSColor *)colorWithName:(nullable NSColorName)colorName dynamicProvider:(NSColor * (^)(NSAppearance *))dynamicProvider API_AVAILABLE(macos(10.15));
 


+API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0))
+@interface NSColorPickerTouchBarItem : NSTouchBarItem
 
 /// Creates a bar item containing a button with the standard color picker icon that invokes the color picker.
 + (instancetype)colorPickerWithIdentifier:(NSTouchBarItemIdentifier)identifier;
@@ -43,19 +26,27 @@
 + (instancetype)strokeColorPickerWithIdentifier:(NSTouchBarItemIdentifier)identifier;
 
 /// Creates a bar item containing a button with the provided image that invokes the color picker.
+#if !TARGET_OS_IPHONE
 + (instancetype)colorPickerWithIdentifier:(NSTouchBarItemIdentifier)identifier buttonImage:(NSImage *)image;
+#else
++ (instancetype)colorPickerWithIdentifier:(NSTouchBarItemIdentifier)identifier buttonImage:(UIImage *)image API_AVAILABLE(ios(13.0));
+#endif
 
 /// The selected color of the picker.
+#if !TARGET_OS_IPHONE
 @property (copy) NSColor *color;
+#else
+@property (copy) UIColor *color API_AVAILABLE(ios(13.0));
+#endif
 
 /// Whether or not the picker should allow picking a color with non-1.0 alpha. Defaults to `!NSColor.ignoresAlpha`.
 @property BOOL showsAlpha;
 
 /// Controls the color spaces that the receiver is able to produce. If a color outside of the allowed spaces are displayed or selected, it will first be converted to the first color space in the array. `nil` signifies any color space is allowed. Empty array is an invalid value and will raise an exception if set. Defaults to `nil`.
-@property (copy, nullable) NSArray<NSColorSpace *> *allowedColorSpaces NS_AVAILABLE_MAC(10_13);
+@property (copy, nullable) NSArray<NSColorSpace *> *allowedColorSpaces API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios);
 
 /// The color list displayed in the list color picker. Defaults to the standard system color list. Setting a custom color list will disable the additional tints/shades that appear on long-press.
-@property (strong, null_resettable) NSColorList *colorList;
+@property (strong, null_resettable) NSColorList *colorList API_UNAVAILABLE(ios);
 
 /// The localized string labelling this item during user customization. The default value is the localized string of "Color Picker".
 @property (readwrite, copy, null_resettable) NSString *customizationLabel;

 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSColorSampler.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSampler.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSColorSampler.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSColorSampler.h	2019-05-29 21:44:43.000000000 -0700
@@ -0,0 +1,33 @@
+/*
+ NSColorSampler.h
+ Application Kit
+ Copyright (c) 2018, Apple Inc.
+ All rights reserved.
+ */
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
+
+@class NSColor;
+
+/*!
+ * Manages a color sampling interface to allow the user to select a color from their screen.
+ */
+NS_CLASS_AVAILABLE_MAC(10_15)
+@interface NSColorSampler : NSObject
+
+/*!
+ * The primary method for NSColorSampler.
+ *
+ * Begins or attaches to an existing color sampling session which presents UI to the user for selecting a color from their screen. The handler will be called on the main thread when the user completes the session (either by selection, or cancelation). In the event of user-cancellation, `colorSelectionHandler` will be called with `nil`.
+ *
+ * The calling NSColorSampler instance is retained until the sampling session is completed.
+ */
+- (void)showSamplerWithSelectionHandler:(void (^)(NSColor * _Nullable selectedColor))selectionHandler;
+
+@end
+
+API_UNAVAILABLE_END
+NS_ASSUME_NONNULL_END


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSDiffableDataSource.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDiffableDataSource.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSDiffableDataSource.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDiffableDataSource.h	2019-05-29 21:44:42.000000000 -0700
@@ -0,0 +1,113 @@
+/*
+    NSDiffableDataSource.h
+    Application Kit
+    Copyright (c) 2019, Apple Inc.
+    All rights reserved.
+*/
+
+#if !TARGET_OS_IPHONE
+
+#import <AppKit/NSCollectionView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/* An NSDiffableDataSourceSnapshot represents the complete state of a UI element (e.g. NSCollectionView)
+
+   Snapshots can be created in two ways:
+   1. From a connected data source: e.g. `[diffableDataSource snapshot]`
+      This will contain the current state of the UI element.
+
+   2. Constructing a new instance: e.g. `[[NSDiffableDataSourceSnapshot<Int,UUID> alloc] init]`
+      This will construct an empty snapshot with no section or item identifiers.
+
+   Notes:
+     1. All identifiers must be unique. Section and Item identifiers do not overlap and may contain values that exist in the other (i.e. it is OK
+        to have a section identifier == 1 and an item identifier == 1)
+
+     2. If you pass duplicate values in an item or section array (e.g. `-appendItemsWithIdentifiers:`), the system will throw an exception.
+*/
+
+API_AVAILABLE(macos(10.15),ios(13.0),tvos(13.0),watchos(6.0))
+@interface NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType> : NSObject<NSCopying>
+
+// structure
+
+@property(nonatomic,readonly) NSInteger numberOfItems;
+@property(nonatomic,readonly) NSInteger numberOfSections;
+@property(nonatomic,readonly) NSArray<SectionIdentifierType> *sectionIdentifiers;
+@property(nonatomic,readonly) NSArray<ItemIdentifierType> *itemIdentifiers;
+
+- (NSInteger)numberOfItemsInSection:(SectionIdentifierType)sectionIdentifier;
+- (NSArray<ItemIdentifierType> *)itemIdentifiersInSectionWithIdentifier:(SectionIdentifierType)sectionIdentifier;
+- (nullable SectionIdentifierType)sectionIdentifierForSectionContainingItemIdentifier:(ItemIdentifierType)itemIdentifier;
+
+- (NSInteger)indexOfItemIdentifier:(ItemIdentifierType)itemIdentifier;             // If item identifier is not present returns NSNotFound
+- (NSInteger)indexOfSectionIdentifier:(SectionIdentifierType)sectionIdentifier;    // If section identifier is not present returns NSNotFound
+
+// items operations
+
+- (void)appendItemsWithIdentifiers:(NSArray<ItemIdentifierType> *)identifiers;     // convenience: appends into last section
+- (void)appendItemsWithIdentifiers:(NSArray<ItemIdentifierType> *)identifiers intoSectionWithIdentifier:(SectionIdentifierType)sectionIdentifier;
+
+- (void)insertItemsWithIdentifiers:(NSArray<ItemIdentifierType> *)identifiers beforeItemWithIdentifier:(ItemIdentifierType)itemIdentifier;
+- (void)insertItemsWithIdentifiers:(NSArray<ItemIdentifierType> *)identifiers afterItemWithIdentifier:(ItemIdentifierType)itemIdentifier;
+
+- (void)deleteItemsWithIdentifiers:(NSArray<ItemIdentifierType> *)identifiers;
+- (void)deleteAllItems;
+
+- (void)moveItemWithIdentifier:(ItemIdentifierType)fromIdentifier beforeItemWithIdentifier:(ItemIdentifierType)toIdentifier;
+- (void)moveItemWithIdentifier:(ItemIdentifierType)fromIdentifier afterItemWithIdentifier:(ItemIdentifierType)toIdentifier;
+
+- (void)reloadItemsWithIdentifiers:(NSArray<ItemIdentifierType>*)identifiers;
+
+// section operations
+
+- (void)appendSectionsWithIdentifiers:(NSArray*)sectionIdentifiers;
+
+- (void)insertSectionsWithIdentifiers:(NSArray<SectionIdentifierType> *)sectionIdentifiers beforeSectionWithIdentifier:(SectionIdentifierType)toSectionIdentifier;
+- (void)insertSectionsWithIdentifiers:(NSArray<SectionIdentifierType> *)sectionIdentifiers afterSectionWithIdentifier:(SectionIdentifierType)toSectionIdentifier;
+
+- (void)deleteSectionsWithIdentifiers:(NSArray<SectionIdentifierType> *)sectionIdentifiers;
+
+- (void)moveSectionWithIdentifier:(SectionIdentifierType)fromSectionIdentifier beforeSectionWithIdentifier:(SectionIdentifierType)toSectionIdentifier;
+- (void)moveSectionWithIdentifier:(SectionIdentifierType)fromSectionIdentifier afterSectionWithIdentifier:(SectionIdentifierType)toSectionIdentifier;
+
+- (void)reloadSectionsWithIdentifiers:(NSArray<SectionIdentifierType>*)sectionIdentifiers;
+
+@end
+
+/* NSCollectionViewDiffableDataSource offers an identifier-based interface for providing an NSCollectionView's content.  It automatically performs the inserts, deletes, and moves necessary to transition an NSCollectionView from one model-state snapshot to another.
+*/
+API_AVAILABLE(macos(10.15))
+@interface NSCollectionViewDiffableDataSource<SectionIdentifierType,ItemIdentifierType> : NSObject<NSCollectionViewDataSource>
+
+typedef NSCollectionViewItem * _Nullable (^NSCollectionViewDiffableDataSourceItemProvider)(NSCollectionView * _Nonnull, NSIndexPath * _Nonnull, ItemIdentifierType _Nonnull);
+
+typedef NSView * _Nullable (^NSCollectionViewDiffableDataSourceSupplementaryViewProvider)(NSCollectionView* _Nonnull, NSString * _Nonnull, NSIndexPath * _Nonnull);
+
+
+/* Creates a new NSCollectionViewDiffableDataSource that automatically wires itself up as the given `collectionView`'s `dataSource`.  The data source is initially empty.  To put items into the `collectionView`, you must create an NSDiffableDataSourceSnapshot, add the desired section and item identifiers to the snapshot, and apply the snapshot to the diffable data source.  The required `itemProvider` closure serves the same purpose as NSCollectionViewDataSource `-collectionView:itemForRepresentedObjectAtIndexPath:` method: Its job is to ask the `collectionView` to make an item of the desired type, configure its content and appearance to represent the model object specified by the given identifier and NSIndexPath, and return the configured item.
+*/
+- (instancetype)initWithCollectionView:(NSCollectionView*)collectionView itemProvider:(NSCollectionViewDiffableDataSourceItemProvider)itemProvider;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+// Create a mutable "snapshot" of the data source state.
+//   This can be mutated via transactional updates which, when completed, can be "applied" back to a connected data source
+- (NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot;
+
+// Apply a snapshot to the connected data source.
+//   To perform an animated diff of the changes: animatingDifferences == YES
+//   For non-animated update (i.e. reloadData) without the diff overhead: animatingDifferences == NO
+- (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType> *)snapshot animatingDifferences:(BOOL)animatingDifferences;
+
+// IndexPath <-> item identifier conversion
+- (nullable ItemIdentifierType)itemIdentifierForIndexPath:(NSIndexPath *)indexPath;
+- (nullable NSIndexPath *)indexPathForItemIdentifier:(ItemIdentifierType)identifier;
+
+@property(copy,nullable) NSCollectionViewDiffableDataSourceSupplementaryViewProvider supplementaryViewProvider;
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif

+@interface NSEvent : NSObject <NSCopying, NSCoding>
+
+/* This message is valid keyup and keydown events.
+    It returns the character(s) that would have been generated if a different modifier combination had been used.
+    It uses [self keyCode], the new modifiers and the current keyboard input source's layout data for re-translation.  It entirely ignores the modifiers that are already present in the event and calling this method will not affect the dead key state for current text input.
+    If there is invalid data in this event, -charactersByApplyingModifiers will return nil.
+*/
+- (nullable NSString *)charactersByApplyingModifiers:(NSEventModifierFlags)modifiers API_AVAILABLE(macos(10.15)); 
+

+@interface NSFont : NSObject <NSCopying, NSSecureCoding>
 
+/* Returns current default monospaced font for system UI. Clients of this API should be aware that the monospaced system font has a similar coverage of default system UI font, which includes Latin and common symbols used for displaying text like source code. For the characters it does not cover, the subtituted fonts are usually not the same width as the monospaced system font, they can be wider, narrower, or variable. To ensure fixed advances in text layout, clients can consider using string attributes like NSFontFixedAdvanceAttribute. */
++ (NSFont *)monospacedSystemFontOfSize:(CGFloat)fontSize weight:(NSFontWeight)weight API_AVAILABLE(macos(10.15));
 

diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSFontDescriptor.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSFontDescriptor.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFontDescriptor.h	2019-05-29 21:44:40.000000000 -0700
+typedef NSString * NSFontDescriptorSystemDesign NS_TYPED_ENUM;
 
+- (nullable instancetype)fontDescriptorWithDesign:(NSFontDescriptorSystemDesign)design API_AVAILABLE(macos(10.15));

+APPKIT_EXTERN NSFontDescriptorSystemDesign const NSFontDescriptorSystemDesignDefault API_AVAILABLE(macos(10.15));
+APPKIT_EXTERN NSFontDescriptorSystemDesign const NSFontDescriptorSystemDesignSerif API_AVAILABLE(macos(10.15));
+APPKIT_EXTERN NSFontDescriptorSystemDesign const NSFontDescriptorSystemDesignMonospaced API_AVAILABLE(macos(10.15));
+APPKIT_EXTERN NSFontDescriptorSystemDesign const NSFontDescriptorSystemDesignRounded API_AVAILABLE(macos(10.15));



+API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0))
+@interface NSGroupTouchBarItem : NSTouchBarItem
 
-+ (instancetype)groupItemWithIdentifier:(NSTouchBarItemIdentifier)identifier items:(NSArray<NSTouchBarItem *> *)items allowedCompressionOptions:(NSUserInterfaceCompressionOptions *)allowedCompressionOptions NS_AVAILABLE_MAC(10_13);
++ (instancetype)groupItemWithIdentifier:(NSTouchBarItemIdentifier)identifier items:(NSArray<NSTouchBarItem *> *)items allowedCompressionOptions:(NSUserInterfaceCompressionOptions *)allowedCompressionOptions API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios);

-@property NSUserInterfaceLayoutDirection groupUserInterfaceLayoutDirection NS_AVAILABLE_MAC(10_13);
+@property NSUserInterfaceLayoutDirection groupUserInterfaceLayoutDirection API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios);

-@property (readonly) NSUserInterfaceCompressionOptions *effectiveCompressionOptions NS_AVAILABLE_MAC(10_13);
+@property (readonly) NSUserInterfaceCompressionOptions *effectiveCompressionOptions API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios);

-@property (copy) NSArray<NSUserInterfaceCompressionOptions *> *prioritizedCompressionOptions NS_AVAILABLE_MAC(10_13);
+@property (copy) NSArray<NSUserInterfaceCompressionOptions *> *prioritizedCompressionOptions API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios);
 

diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSKeyValueBinding.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSKeyValueBinding.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSKeyValueBinding.h	2019-05-29 21:44:43.000000000 -0700
++ (void)setDefaultPlaceholder:(nullable id)placeholder forMarker:(nullable NSBindingSelectionMarker *)marker onClass:(Class)objectClass withBinding:(NSBindingName)binding API_AVAILABLE(macos(10.15)); // marker can be nil or one of multipleValuesSelectionMarker, noSelectionMarker, notApplicableSelectionMarker
++ (nullable id)defaultPlaceholderForMarker:(nullable NSBindingSelectionMarker *)marker onClass:(Class)objectClass withBinding:(NSBindingName)binding API_AVAILABLE(macos(10.15)); // marker can be nil or one of multipleValuesSelectionMarker, noSelectionMarker, notApplicableSelectionMarker
 


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSLayoutManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSLayoutManager.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2019-06-01 13:49:34.000000000 -0700
@@ -16,29 +16,30 @@

 typedef NS_ENUM(NSInteger, NSTextLayoutOrientation) {
-} NS_ENUM_AVAILABLE(10_7, 7_0);
+} API_AVAILABLE(macos(10.0), ios(7.0), watchos(2.0), tvos(9.0));


 typedef NS_OPTIONS(NSInteger, NSGlyphProperty) {
-} NS_ENUM_AVAILABLE(10_11, 7_0);
+} API_AVAILABLE(macos(10.11), ios(7.0));
 
 typedef NS_OPTIONS(NSInteger, NSControlCharacterAction) {
-} NS_ENUM_AVAILABLE(10_11, 7_0);
+} API_AVAILABLE(macos(10.11), ios(7.0));
 


+@property BOOL usesDefaultHyphenation API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));


-// This is the glyph rendering primitive method.  Renders glyphs at positions into the graphicsContext.  The positions are in the user space coordinate system.  graphicsContext that passed in is already configured according to the text attributes arguments: font, textMatrix, and attributes.  The font argument represents the font applied to the graphics state.  The value can be different from the NSFontAttributeName value in the attributes argument because of various font substitutions that the system automatically executes.  The textMatrix is the affine transform mapping the text space coordinate system to the user space coordinate system.  The tx and ty components of textMatrix are ignored since Quartz overrides them with the glyph positions.
-- (void)showCGGlyphs:(const CGGlyph *)glyphs positions:(const NSPoint *)positions count:(NSUInteger)glyphCount font:(NSFont *)font matrix:(NSAffineTransform *)textMatrix attributes:(NSDictionary<NSAttributedStringKey, id> *)attributes inContext:(NSGraphicsContext *)graphicsContext API_AVAILABLE(macos(10.7), ios(7.0));
+// This is the glyph rendering primitive method.  Renders glyphs at positions into the CGContext.  The positions are in the user space coordinate system.  CGContext that is passed in is already configured according to the text attributes arguments: font, textMatrix, and attributes.  The font argument represents the font applied to the graphics state.  The value can be different from the NSFontAttributeName value in the attributes argument because of various font substitutions that the system automatically executes.  The textMatrix is the affine transform mapping the text space coordinate system to the user space coordinate system.  The tx and ty components of textMatrix are ignored since Quartz overrides them with the glyph positions.
+- (void)showCGGlyphs:(const CGGlyph *)glyphs positions:(const CGPoint *)positions count:(NSInteger)glyphCount font:(NSFont *)font textMatrix:(CGAffineTransform)textMatrix attributes:(NSDictionary<NSAttributedStringKey, id> *)attributes inContext:(CGContextRef)CGContext API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 

+@property float hyphenationFactor API_DEPRECATED("Please use usesDefaultHyphenation or -[NSParagraphStyle hyphenationFactor] instead.", macos(10.0,10.15), ios(7.0,13.0), watchos(2.0,6.0), tvos(9.0,13.0)) API_UNAVAILABLE(uikitformac);

diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSMenuToolbarItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuToolbarItem.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSMenuToolbarItem.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMenuToolbarItem.h	2019-05-29 21:44:42.000000000 -0700
@@ -0,0 +1,32 @@
+/*
+ NSMenuToolbarItem.h
+ Application Kit
+ Copyright (c) 2015-2018, Apple Inc.
+ All rights reserved.
+ */
+
+#import <AppKit/NSToolbarItem.h>
+
+@class NSMenu;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0))
+@interface NSMenuToolbarItem : NSToolbarItem
+
+/*
+ The menu presented to the user from the item.
+ If the item has an action, an arrow will be shown to the user next to the button to access the menu.
+ This will also be shown as the menuFormRepresentation unless otherwise set.
+ */
+@property (strong) NSMenu *menu API_UNAVAILABLE(ios);
+
+/*
+ When YES, an indicator will be visible to the user as part of the control indicating that additional functionality is available.
+ Defaults to YES.
+ */
+@property BOOL showsIndicator;
+
+@end
+
+NS_ASSUME_NONNULL_END



diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSMovie.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovie.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSMovie.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovie.h	2019-05-29 21:44:39.000000000 -0700
 
+API_DEPRECATED("", macos(10.0,10.5))
+@interface NSMovie : NSObject <NSCoding>



diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSMovieView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovieView.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSMovieView.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSMovieView.h	2019-05-29 21:44:40.000000000 -0700
+#warning NSMovieView is deprecated, and does not exist on 64-bit architectures. This header will be removed from the framework in a future release.


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSParagraphStyle.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2019-05-29 21:44:43.000000000 -0700
@@ -14,26 +14,27 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+#if !__NSPARAGRAPH_STYLE_SHARED_SECTION__
+#define __NSPARAGRAPH_STYLE_SHARED_SECTION__ 1
+typedef NS_ENUM(NSUInteger, NSLineBreakMode) {
+    NSLineBreakByWordWrapping = 0,         // Wrap at word boundaries, default
+    NSLineBreakByCharWrapping,        // Wrap at character boundaries
+    NSLineBreakByClipping,        // Simply clip
+    NSLineBreakByTruncatingHead,    // Truncate at head of line: "...wxyz"
+    NSLineBreakByTruncatingTail,    // Truncate at tail of line: "abcd..."
+    NSLineBreakByTruncatingMiddle    // Truncate middle of line:  "ab...yz"
+} API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));
+#endif // !__NSPARAGRAPH_STYLE_SHARED_SECTION__
+
+#if !TARGET_OS_IPHONE



 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSPickerTouchBarItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPickerTouchBarItem.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSPickerTouchBarItem.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPickerTouchBarItem.h	2019-05-29 21:44:43.000000000 -0700
@@ -0,0 +1,107 @@
+//
+//  NSPickerTouchBarItem.h
+//  Framework
+//
+//  Created by John Tegtmeyer on 3/5/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <AppKit/NSTouchBarItem.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+#if !TARGET_OS_IPHONE
+@class NSImage, NSColor;
+#else
+@class UIImage, UIColor;
+#endif
+
+typedef NS_ENUM(NSInteger, NSPickerTouchBarItemSelectionMode) {
+    NSPickerTouchBarItemSelectionModeSelectOne = 0, // Only one option in the control can be selected at a time.
+    NSPickerTouchBarItemSelectionModeSelectAny = 1, // One or more options in the control can be selected at a time.
+    NSPickerTouchBarItemSelectionModeMomentary = 2  // An option is only selected when the user is engaging within the bounds of that option.
+} API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0));
+
+typedef NS_ENUM(NSInteger, NSPickerTouchBarItemControlRepresentation) {
+    NSPickerTouchBarItemControlRepresentationAutomatic = 0, // representation will switch based on available space
+    NSPickerTouchBarItemControlRepresentationExpanded = 1, // the control and all of its options will be visible to the user directly
+    NSPickerTouchBarItemControlRepresentationCollapsed = 2 // the options of the control will be disclosed to the user through a popover
+} API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0));
+
+API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0))
+@interface NSPickerTouchBarItem : NSTouchBarItem
+
+/*
+ Creates a standard item with an NSSegmentedControl appropriate for use in an NSTouchBar
+ */
++ (instancetype)pickerTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier labels:(NSArray<NSString *> *)labels selectionMode:(NSPickerTouchBarItemSelectionMode)selectionMode target:(nullable id)target action:(nullable SEL)action;
+
+#if !TARGET_OS_IPHONE
++ (instancetype)pickerTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier images:(NSArray<NSImage *> *)images selectionMode:(NSPickerTouchBarItemSelectionMode)selectionMode target:(nullable id)target action:(nullable SEL)action;
+#else
++ (instancetype)pickerTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier images:(NSArray<UIImage *> *)images selectionMode:(NSPickerTouchBarItemSelectionMode)selectionMode target:(nullable id)target action:(nullable SEL)action;
+#endif
+
+/*
+ The style in which this item will be represented to the user.
+ Defaults to NSPickerRepresentationAutomatic.
+ */
+@property NSPickerTouchBarItemControlRepresentation controlRepresentation;
+
+/*
+ The user facing label and or image visible when the control is in the collapsed representation.
+ If the selectionMode is NSPickerSelectionModeSelectOne, the collapsed representation will automatically be populated with the associated label and or image from the seelctedIndex.
+ Setting these values may be used to override any automatic behavior.
+ */
+@property (copy) NSString *collapsedRepresentationLabel;
+
+#if !TARGET_OS_IPHONE
+@property (nullable, strong) NSImage *collapsedRepresentationImage;
+#else
+@property (nullable, strong) UIImage *collapsedRepresentationImage;
+#endif
+
+/*
+ The most recently selected index of the control, or -1 if nothing is selected.
+ */
+@property NSInteger selectedIndex;
+
+#if !TARGET_OS_IPHONE
+@property (nullable, copy) NSColor *selectionColor;
+#else
+@property (nullable, copy) UIColor *selectionColor;
+#endif
+
+/*
+ Defaults to NSPickerTouchBarItemSelectionModeSelectOne
+ */
+@property NSPickerTouchBarItemSelectionMode selectionMode;
+
+/*
+ The number of options represented in the control.
+ */
+@property NSInteger numberOfOptions;
+
+/*
+ Get and set the image and labels of an option at the given index.
+ */
+#if !TARGET_OS_IPHONE
+- (void)setImage:(nullable NSImage *)image atIndex:(NSInteger)index;
+- (nullable NSImage *)imageAtIndex:(NSInteger)index;
+#else
+- (void)setImage:(nullable UIImage *)image atIndex:(NSInteger)index API_AVAILABLE(ios(13.0));
+- (nullable UIImage *)imageAtIndex:(NSInteger)index API_AVAILABLE(ios(13.0));
+#endif
+
+- (void)setLabel:(NSString *)label atIndex:(NSInteger)index;
+- (nullable NSString *)labelAtIndex:(NSInteger)index;
+
+@property (nullable, weak) id target;
+@property (nullable ) SEL action;
+
+/// The localized string labelling this item during user customization. The default value is empty string.
+@property (readwrite, copy, null_resettable) NSString *customizationLabel;
+
+@end
+
+NS_ASSUME_NONNULL_END


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSPopoverTouchBarItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSPopoverTouchBarItem.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSPopoverTouchBarItem.h	2019-05-29 21:44:41.000000000 -0700

+#if !TARGET_OS_IPHONE
 @property (strong, nullable) NSImage *collapsedRepresentationImage;
+#else
+@property (strong, nullable) UIImage *collapsedRepresentationImage API_AVAILABLE(ios(13.0));
+#endif

diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSQuickDrawView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSQuickDrawView.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSQuickDrawView.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSQuickDrawView.h	2019-05-29 21:44:40.000000000 -0700
+#warning NSQuickDrawView is deprecated, and does not exist on 64-bit architectures. This header will be removed from the framework in a future release.

diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSScreen.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSScreen.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScreen.h	2019-05-29 21:44:40.000000000 -0700

+@property (readonly, copy) NSString *localizedName API_AVAILABLE(macos(10.15));
 
+/* Returns the maximum color component value that the screen is capable of when extended dynamic range is enabled, regardless of whether or not extended dynamic range is currently enabled.
+ */
+@property (readonly) CGFloat maximumPotentialExtendedDynamicRangeColorComponentValue API_AVAILABLE(macos(10.14.6));
+
+/* Returns the current maximum color component value for reference rendering to the screen. If values beyond this are used, the display hardware may adjust content to fit into its dynamic range. For screens that do not support reference rendering, this will return 0.
+ */
+@property (readonly) CGFloat maximumReferenceExtendedDynamicRangeColorComponentValue API_AVAILABLE(macos(10.14.6));
 

diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSimpleHorizontalTypesetter.h	2019-05-29 21:44:39.000000000 -0700
 #warning NSSimpleHorizontalTypesetter is deprecated starting from Mac OS X 10.4 Tiger.
 #warning Developers are recommended to adopt NSATSTypesetter, the default concrete subclass from Mac OS X 10.3 Panther.


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSSliderAccessory.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSSliderAccessory.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderAccessory.h	2019-05-29 21:44:43.000000000 -0700
+@interface NSSliderAccessory : NSObject <NSCoding>
 
 /// Creates an image-based accessory
+#if !TARGET_OS_IPHONE
 + (NSSliderAccessory *)accessoryWithImage:(NSImage *)image;
+#else
++ (NSSliderAccessory *)accessoryWithImage:(UIImage *)image API_AVAILABLE(ios(13.0));
+#endif


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSSliderTouchBarItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSSliderTouchBarItem.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSliderTouchBarItem.h	2019-05-29 21:44:42.000000000 -0700

+API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0))
+@interface NSSliderTouchBarItem : NSTouchBarItem
 
-@property (readonly, nonnull) NSView<NSUserInterfaceCompression> *view;
+@property (readonly, nonnull) NSView<NSUserInterfaceCompression> *view API_UNAVAILABLE(ios);
 
-@property (strong) NSSlider *slider;
+@property (strong) NSSlider *slider API_UNAVAILABLE(ios);

+/// The double value of the control
+@property double doubleValue API_UNAVAILABLE(ios);
+
+/// The width boundaries of the slider track of this item.
+/// The system defines the default minimum. The maximum defaults to MAXFLOAT
+@property CGFloat minimumSliderWidth API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);
+@property CGFloat maximumSliderWidth API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios);


-- (BOOL)splitView:(NSSplitView *)splitView shouldCollapseSubview:(NSView *)subview forDoubleClickOnDividerAtIndex:(NSInteger)dividerIndex NS_AVAILABLE_MAC(10_5);
+- (BOOL)splitView:(NSSplitView *)splitView shouldCollapseSubview:(NSView *)subview forDoubleClickOnDividerAtIndex:(NSInteger)dividerIndex API_DEPRECATED("NSSplitView no longer supports collapsing sections via double-click. This delegate method is never called.", macos(10.5, 10.15));
 


-- (BOOL)splitView:(NSSplitView *)splitView shouldCollapseSubview:(NSView *)subview forDoubleClickOnDividerAtIndex:(NSInteger)dividerIndex NS_REQUIRES_SUPER;
+- (BOOL)splitView:(NSSplitView *)splitView shouldCollapseSubview:(NSView *)subview forDoubleClickOnDividerAtIndex:(NSInteger)dividerIndex NS_REQUIRES_SUPER API_DEPRECATED("NSSplitView no longer supports collapsing sections via double-click. This delegate method is never called, and NSSplitViewController's implementation always returns NO.", macos(10.5,10.15));

diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSStoryboard.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSStoryboard.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStoryboard.h	2019-05-29 21:44:43.000000000 -0700

+API_AVAILABLE(macos(10.10))
+@interface NSStoryboard : NSObject

+/* Every storyboard may have an initial view or window controller. Each invocation of this method instantiates an instance of the initial controller. The developer chooses the initial controller in an inspector within Interface Builder. A creator can be specified for controller instantiation, giving the developer a chance to call an initalizer that takes an NSCoder and additional arguments. If the block returns nil, the initial view controller will be created using the standard initWithCoder: initializer. */
+- (nullable id)instantiateInitialControllerWithCreator:(nullable NS_NOESCAPE NSStoryboardControllerCreator)block API_AVAILABLE(macos(10.15));
+
 /* Controllers in Interface Builder have an optional identifier within the storyboard. That identifier is set from the inspector in Interface Builder. The identifiers are optional, meaning that the developer only has to assign an identifier to a controller if they want to be able to manually invoke this method from code. */
 - (id)instantiateControllerWithIdentifier:(NSStoryboardSceneIdentifier)identifier;
 
+/* Controllers in Interface Builder have an optional identifier within the storyboard. That identifier is set from the inspector in Interface Builder. The identifiers are optional, meaning that the developer only has to assign an identifier to a controller if they want to be able to manually invoke this method from code. A creator can be specified for controller instantiation, giving the developer a chance to call an initalizer that takes an NSCoder and additional arguments. If the block returns nil, the view controller will be created using the standard initWithCoder: initializer. */
+- (id)instantiateControllerWithIdentifier:(NSStoryboardSceneIdentifier)identifier creator:(nullable NS_NOESCAPE NSStoryboardControllerCreator)block API_AVAILABLE(macos(10.15));
+


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSSwitch.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSwitch.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSSwitch.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSwitch.h	2019-05-29 21:44:39.000000000 -0700
@@ -0,0 +1,25 @@
+/*
+        NSSwitch.h
+        Application Kit
+        Copyright (c) 2019, Apple Inc.
+        All rights reserved.
+*/
+
+#import <AppKit/NSControl.h>
+
+NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
+
+API_AVAILABLE(macos(10.15))
+@interface NSSwitch : NSControl <NSAccessibilitySwitch>
+
+/* The current position of the switch. The values `NSControlStateValueOff` and `NSControlStateValueOn` indicate that the switch is in either the off or on position respectively. If the state property is set to any other value, it is interpreted as on.
+
+ If set through the animator proxy, the switch animates to the new value.
+ */
+@property NSControlStateValue state;
+
+@end
+
+API_UNAVAILABLE_END
+NS_ASSUME_NONNULL_END





diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTableViewRowAction.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableViewRowAction.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTableViewRowAction.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTableViewRowAction.h	2019-05-29 21:44:42.000000000 -0700
@@ -9,28 +9,19 @@
 #import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @class NSColor, NSButton, NSImage;
 
 typedef NS_ENUM(NSInteger, NSTableViewRowActionStyle) {
     NSTableViewRowActionStyleRegular,
     NSTableViewRowActionStyleDestructive, // Destructive buttons will do a special animation when being deleted
-} NS_ENUM_AVAILABLE_MAC(10_11);
+} API_AVAILABLE(macos(10.11));
 
 /* An array of this class should be returned from the NSTableView delegate method tableView:rowActionsForRow:edge:.
  */
-NS_CLASS_AVAILABLE_MAC(10_11)
-@interface NSTableViewRowAction : NSObject <NSCopying> {
-@private
-    NSTableViewRowActionStyle _style APPKIT_IVAR;
-    NSString *_title APPKIT_IVAR;
-    void (^_handler)(NSTableViewRowAction *action, NSInteger row) APPKIT_IVAR;
-    NSColor *_backgroundColor APPKIT_IVAR;
-#ifndef __OBJC2__
-    unsigned int _flags:32 APPKIT_IVAR;
-#endif
-    NSImage *_image APPKIT_IVAR;
-}
+API_AVAILABLE(macos(10.11))
+@interface NSTableViewRowAction : NSObject <NSCopying>
 
 + (instancetype)rowActionWithStyle:(NSTableViewRowActionStyle)style title:(NSString *)title handler:(void (^)(NSTableViewRowAction *action, NSInteger row))handler;
 
@@ -40,8 +31,9 @@
 
 /* Prefer using an image over text for the row action button
  */
-@property (nullable, strong) NSImage *image API_AVAILABLE(macosx(10.12));
+@property (nullable, strong) NSImage *image API_AVAILABLE(macos(10.12));
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSText.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSText.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h	2019-06-01 13:49:34.000000000 -0700
 /* Values for NSTextAlignment */
-typedef NS_ENUM(NSUInteger, NSTextAlignment) {
+typedef NS_ENUM(NSInteger, NSTextAlignment) {
     NSTextAlignmentLeft      = 0,    // Visually left aligned
-#if TARGET_OS_IPHONE
+#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
     NSTextAlignmentCenter    = 1,    // Visually centered
     NSTextAlignmentRight     = 2,    // Visually right aligned
 #else /* !TARGET_OS_IPHONE */
@@ -39,33 +28,18 @@
 #endif
     NSTextAlignmentJustified = 3,    // Fully-justified. The last line in a paragraph is natural-aligned.
     NSTextAlignmentNatural   = 4     // Indicates the default alignment for script
-};
+} API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));
 
 /* Values for NSWritingDirection */
 typedef NS_ENUM(NSInteger, NSWritingDirection) {
     NSWritingDirectionNatural       = -1,   // Determines direction using the Unicode Bidi Algorithm rules P2 and P3
     NSWritingDirectionLeftToRight   = 0,    // Left to right writing direction
     NSWritingDirectionRightToLeft   = 1     // Right to left writing direction
-};
-
-/* Movement codes for movement between fields; these codes are the integer values of the NSTextMovement key in NSTextDidEndEditing notifications, and are used when completions change in the NSTextView method insertCompletion:forPartialWordRange:movement:isFinal:.  Note that the value 0 is used for movements that do not fall under any of the other values, hence NSOtherTextMovement is a more appropriate name than the previous NSIllegalTextMovement.
-*/
-typedef NS_ENUM(NSInteger, NSTextMovement) {
-    NSTextMovementReturn        = 0x10,
-    NSTextMovementTab           = 0x11,
-    NSTextMovementBacktab       = 0x12,
-    NSTextMovementLeft          = 0x13,
-    NSTextMovementRight         = 0x14,
-    NSTextMovementUp            = 0x15,
-    NSTextMovementDown          = 0x16,
-    NSTextMovementCancel        = 0x17,
-    NSTextMovementOther         = 0
-};
+} API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));
+#endif // !__NSTEXT_SHARED_SECTION__
 
+API_UNAVAILABLE_END
+
+#if !TARGET_OS_IPHONE
+/* Various important Unicode code points */
+enum {
+    NSEnterCharacter                = 0x0003,
+    NSBackspaceCharacter            = 0x0008,
+    NSTabCharacter                  = 0x0009,
+    NSNewlineCharacter              = 0x000a,
+    NSFormFeedCharacter             = 0x000c,
+    NSCarriageReturnCharacter       = 0x000d,
+    NSBackTabCharacter              = 0x0019,
+    NSDeleteCharacter               = 0x007f,
+    NSLineSeparatorCharacter        = 0x2028,
+    NSParagraphSeparatorCharacter   = 0x2029
+};
+
+/* Movement codes for movement between fields; these codes are the integer values of the NSTextMovement key in NSTextDidEndEditing notifications, and are used when completions change in the NSTextView method insertCompletion:forPartialWordRange:movement:isFinal:.  Note that the value 0 is used for movements that do not fall under any of the other values, hence NSOtherTextMovement is a more appropriate name than the previous NSIllegalTextMovement.
+*/
+typedef NS_ENUM(NSInteger, NSTextMovement) {
+    NSTextMovementReturn        = 0x10,
+    NSTextMovementTab           = 0x11,
+    NSTextMovementBacktab       = 0x12,
+    NSTextMovementLeft          = 0x13,
+    NSTextMovementRight         = 0x14,
+    NSTextMovementUp            = 0x15,
+    NSTextMovementDown          = 0x16,
+    NSTextMovementCancel        = 0x17,
+    NSTextMovementOther         = 0
+};
 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTextCheckingClient.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextCheckingClient.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTextCheckingClient.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextCheckingClient.h	2019-05-29 21:44:43.000000000 -0700
@@ -0,0 +1,86 @@
+/*
+        NSTextCheckingClient.h
+        Application Kit
+        Copyright (c) 2018-2019, Apple Inc.
+        All rights reserved.
+*/
+
+#import <Foundation/NSObject.h>
+#import <Foundation/NSArray.h>
+#import <Foundation/NSDictionary.h>
+#import <Foundation/NSRange.h>
+#import <Foundation/NSGeometry.h>
+#import <Foundation/NSAttributedString.h>
+#import <AppKit/AppKitDefines.h>
+#import <AppKit/NSTextInputClient.h>
+
+NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
+
+@class NSAttributedString, NSView, NSCandidateListTouchBarItem;
+
+typedef NS_ENUM(NSInteger, NSTextInputTraitType) {
+   NSTextInputTraitTypeDefault,
+   NSTextInputTraitTypeNo,
+   NSTextInputTraitTypeYes,
+};
+
+@protocol NSTextInputTraits
+@optional
+@property NSTextInputTraitType autocorrectionType;
+@property NSTextInputTraitType spellCheckingType;
+@property NSTextInputTraitType grammarCheckingType;
+@property NSTextInputTraitType smartQuotesType;
+@property NSTextInputTraitType smartDashesType;
+@property NSTextInputTraitType smartInsertDeleteType;
+@property NSTextInputTraitType textReplacementType;
+@property NSTextInputTraitType dataDetectionType;
+@property NSTextInputTraitType linkDetectionType;
+@property NSTextInputTraitType textCompletionType;
+@end
+
+@protocol NSTextCheckingClient <NSTextInputClient, NSTextInputTraits>
+@required
+
+/* These methods suppose that ranges of text in the document may have attached to them certain annotations relevant for text checking, represented by dictionaries with various keys, such as NSSpellingStateAttributeName for ranges of text marked as misspelled. They allow an NSTextCheckingController instance to set and retrieve these annotations, and to perform other actions required for text checking.  The keys and values in these annotation dictionaries will always be strings.
+*/
+
+/* In all of these methods, the standard range adjustment policy is as follows:  if the specified range lies only partially within the bounds of the document, the receiver is responsible for adjusting the range so as to limit it to the bounds of the document. If the specified range is {NSNotFound, 0}, then the receiver should replace it with the entire range of the document. Otherwise, if none of the range lies within the bounds of the document, then these methods should have no effect, and return nil where appropriate. The beginning and end of the document are not considered as lying outside of the bounds of the document, and zero-length ranges are acceptable (although in some cases they may have no effect).
+*/
+
+/* Returns annotated string specified by range. The range should be adjusted according to the standard range adjustment policy, and in addition for this method alone it should be adjusted to begin and end on paragraph boundaries (with possible exceptions for paragraphs exceeding some maximum length). If the range lies within the bounds of the document but is of zero length, it should be adjusted to include the enclosing paragraph. This method should return nil if none of the range lies within the bounds of the document, but if only a zero-length portion of the adjusted range lies within the bounds of the document, as may happen with an empty document or at the end of the document, then an empty attributed string should be returned rather than nil. If the return value is non-nil and actualRange is non-NULL, then actualRange returns the actual adjusted range used.
+*/
+- (nullable NSAttributedString *)annotatedSubstringForProposedRange:(NSRange)range actualRange:(nullable NSRangePointer)actualRange;
+
+/* The receiver replaces any existing annotations on the specified range with the provided annotations. The range should be adjusted according to the standard range adjustment policy. Has no effect if the adjusted range has zero length.
+*/
+- (void)setAnnotations:(NSDictionary<NSAttributedStringKey, NSString *> *)annotations range:(NSRange)range;
+
+/* The receiver adds the specified annotation to the specified range. The range should be adjusted according to the standard range adjustment policy. Has no effect if the adjusted range has zero length.
+*/
+- (void)addAnnotations:(NSDictionary<NSAttributedStringKey, NSString *> *)annotations range:(NSRange)range;
+
+/* The receiver removes the specified annotation from the specified range. The range should be adjusted according to the standard range adjustment policy. Has no effect if the adjusted range has zero length.
+*/
+- (void)removeAnnotation:(NSAttributedStringKey)annotationName range:(NSRange)range;
+
+/* The receiver replaces the text in the specified range with the corrected text from annotatedString, or inserts it if the range has zero length, and replaces existing annotations (if any) with those in annotatedString. The range should be adjusted according to the standard range adjustment policy.
+*/
+- (void)replaceCharactersInRange:(NSRange)range withAnnotatedString:(NSAttributedString *)annotatedString;
+
+/* The receiver selects the text in the specified range and where appropriate scrolls so that it is at least partially visible. A zero-length selection corresponds to an insertion point. The range should be adjusted according to the standard range adjustment policy.
+*/
+- (void)selectAndShowRange:(NSRange)range;
+
+/* Returns the view displaying the first logical area for range, and the corresponding rect in view coordinates. The range should be adjusted according to the standard range adjustment policy. May return nil if the range is not being displayed, or if none of the range lies within the bounds of the document. A zero-length selection corresponds to an insertion point, and this should return an appropriate view and rect if the adjusted range is of zero length, provided it lies within the bounds of the document (including at the end of the document) and is being displayed. If the return value is non-nil and actualRange is non-NULL, then actualRange returns the range of text displayed in the returned rect.
+*/
+- (nullable NSView *)viewForRange:(NSRange)range firstRect:(nullable NSRectPointer)firstRect actualRange:(nullable NSRangePointer)actualRange;
+
+/* Returns the appropriate candidate list touch bar item for displaying touch bar candidates, if any.
+*/
+- (nullable NSCandidateListTouchBarItem *)candidateListTouchBarItem;
+
+@end
+
+API_UNAVAILABLE_END
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTextCheckingController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextCheckingController.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTextCheckingController.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextCheckingController.h	2019-05-29 21:44:41.000000000 -0700
@@ -0,0 +1,76 @@
+/*
+        NSTextCheckingController.h
+        Application Kit
+        Copyright (c) 2018-2019, Apple Inc.
+        All rights reserved.
+*/
+
+#import <Foundation/NSObject.h>
+#import <Foundation/NSArray.h>
+#import <Foundation/NSDictionary.h>
+#import <Foundation/NSRange.h>
+#import <Foundation/NSGeometry.h>
+#import <Foundation/NSValue.h>
+#import <Foundation/NSString.h>
+#import <Foundation/NSAttributedString.h>
+#import <Foundation/NSTextCheckingResult.h>
+#import <AppKit/AppKitDefines.h>
+#import <AppKit/NSSpellChecker.h>
+#import <AppKit/NSTextCheckingClient.h>
+
+NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
+
+API_AVAILABLE(macos(10.15))
+@interface NSTextCheckingController : NSObject
+
+- (instancetype)initWithClient:(id <NSTextCheckingClient>)client NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE; // Use the designated initializer initWithClient:
+
+// The client, typically an NSView, retains its controller instance; the controller doesn't retain its client.
+@property (readonly) id <NSTextCheckingClient> client;
+
+// Disconnects the controller from its client and renders the controller incapable of further action.
+- (void)invalidate;
+
+// To be called after text is changed.
+- (void)didChangeTextInRange:(NSRange)range;
+
+// To be called when user input has inserted text.
+- (void)insertedTextInRange:(NSRange)range;
+
+// To be called when the selection changes.
+- (void)didChangeSelectedRange;
+
+// To be called when the client wants the controller to ensure that a particular range of text should be scheduled to undergo any needed automatic checking.
+- (void)considerTextCheckingForRange:(NSRange)range;
+
+// Manually causes checking to be started immediately for a specified range.
+- (void)checkTextInRange:(NSRange)range types:(NSTextCheckingTypes)checkingTypes options:(NSDictionary<NSTextCheckingOptionKey, id> *)options;
+
+// Methods to be used to implement various menu actions.
+- (void)checkTextInSelection:(nullable id)sender;
+- (void)checkTextInDocument:(nullable id)sender;
+- (void)orderFrontSubstitutionsPanel:(nullable id)sender;
+- (void)checkSpelling:(nullable id)sender;
+- (void)showGuessPanel:(nullable id)sender;
+- (void)changeSpelling:(nullable id)sender;
+- (void)ignoreSpelling:(nullable id)sender;
+
+// To be called if Touch Bar candidates need to be updated for some reason other than change in text or selection.
+- (void)updateCandidates;
+
+// Gives a list of the annotation keys that the controller uses.
+- (NSArray<NSAttributedStringKey> *)validAnnotations;
+
+// Gives contextual menu items related to text checking that are specific to the given index in the text. The client should add these before any standard contextual menu items. If the click was not on the selection, this method may also provide a new effective range for the contextual menu to operate on.
+- (nullable NSMenu *)menuAtIndex:(NSUInteger)location clickedOnSelection:(BOOL)clickedOnSelection effectiveRange:(NSRangePointer)effectiveRange;
+
+// The controller will automatically generate a spellchecker document tag for the client. With this property the client can obtain the tag to use as needed, or set its own choice of tag.
+@property NSInteger spellCheckerDocumentTag;
+
+@end
+
+API_UNAVAILABLE_END
+NS_ASSUME_NONNULL_END




diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTextStorage.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextStorage.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTextStorage.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextStorage.h	2019-05-29 21:44:39.000000000 -0700
-NS_CLASS_AVAILABLE(10_0, 7_0) @interface NSTextStorage : NSMutableAttributedString
+API_AVAILABLE(macos(10.0), ios(7.0)) @interface NSTextStorage : NSMutableAttributedString <NSSecureCoding>
 

diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTextTable.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextTable.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTextTable.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextTable.h	2019-05-29 21:44:42.000000000 -0700
-@interface NSTextBlock : NSObject <NSCoding, NSCopying> {
+@interface NSTextBlock : NSObject <NSSecureCoding, NSCopying>




diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTextView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTextView.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h	2019-05-29 21:44:41.000000000 -0700
+/*************************** Dark Mode ***************************/
+#pragma mark Dark Mode
+// When YES, enables the adaptive color mapping mode. In this mode under the dark effective appearance, NSTextView maps all colors with NSColorTypeComponentBased by inverting the brightness whenever they are coming in and out of the model object, NSTextStorage. For example, when rendering, interacting with NSColorPanel and NSFontManager, and converting from/to the pasteboard and external formats, the color values are converted between the model and rendering contexts. Note that the color conversion algorithm compresses the brightness range and, therefore, does not retain the round-trip fidelity between the light and dark appearances. It may not be suitable for rich text authoring, so it is a good idea to provide a command or preference for your users to see and edit their docs without this option, or in light mode.
+@property BOOL usesAdaptiveColorMappingForDarkAppearance API_AVAILABLE(macos(10.14));
 @end
 


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSToolbarItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSToolbarItem.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItem.h	2019-05-29 21:44:40.000000000 -0700
+#if TARGET_OS_IPHONE
+@class UIImage;
+#endif
 
+API_AVAILABLE(ios(13.0))
+@interface NSToolbarItem : NSObject <NSCopying>
 
-@property (nullable, strong) NSMenuItem *menuFormRepresentation;
+@property (nullable, strong) NSMenuItem *menuFormRepresentation API_UNAVAILABLE(ios);

+#if !TARGET_OS_IPHONE
 @property (nullable, strong) NSImage *image;
+#else
+@property (nullable, strong) UIImage *image API_AVAILABLE(ios(13.0));
+#endif

+/* Set and get the title of an item. For custom views, this method will call setTitle:/title on the view if it responds. (forwards to -view if it responds) */
+@property (copy) NSString *title API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0));
+
+/*
+ When set on an item without a custom view, the button produced will have a bordered style.
+ Defaults to NO.
+ */
+@property (getter=isBordered) BOOL bordered API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0));
 
 /* Use setView: if you want your toolbar item to use something other than the standard.  Note that, by default, many of the set/get methods will be implemented by calls forwarded to the view you set, if it responds to it.  Also, your view must be archivable (in order for the toolbar to make copies of your item to hand off to the config palette). */
-@property (nullable, strong) NSView *view;
+@property (nullable, strong) NSView *view API_UNAVAILABLE(ios);
 
-@property NSSize minSize;
-@property NSSize maxSize;
+@property NSSize minSize API_UNAVAILABLE(ios);
+@property NSSize maxSize API_UNAVAILABLE(ios);
 
 /* When a toolbar does not have enough space to fit all its items, it must push some into the overflow menu.  Items with the highest visibility priority level are choosen last for the overflow menu.  The default visibilityPriority value is NSToolbarItemVisibilityPriorityStandard.  To suggest that an item always remain visible, give it a value greater than NSToolbarItemVisibilityPriorityStandard, but less than NSToolbarItemVisibilityPriorityUser.   In 10.7, users can no longer modify the toolbar item visibility priority. */
 @property NSToolbarItemVisibilityPriority visibilityPriority;
@@ -133,21 +99,27 @@
 // ----- Validation of the items -----
 
 /* Typically you should not invoke this method.  This method is called by its toolbar during validation.  Standard items validate themselves by sending the validateToolbarItem: validate message to the current validator.  Since items with custom views don't always have meaningful target/actions, they do nothing.  So for your custom items it may be useful to override this method and invent your own validation. */
-- (void)validate;
+- (void)validate API_UNAVAILABLE(ios);
 
 
 /* By default NSToolbar automatically invokes its items validate method on a regular basis.  To be in complete control of when the -validate method is invoked, you can disable automatic validation on a per-item basis.  In particular, if your validation code is slow, you may want to do this for performance reasons. */
-@property BOOL autovalidates;
+@property BOOL autovalidates API_UNAVAILABLE(ios);
 
 
 
 // ----- Controlling Duplicates In The Toolbar -----
 
 /* Return YES to allow dragging duplicate items into the toolbar.  By default, if an item with the same identifier is already in the toolbar, dragging in will act as a move of this item.  However, for instance, the separator item drags in as a duplicate always. */
-@property (readonly) BOOL allowsDuplicatesInToolbar;
+@property (readonly) BOOL allowsDuplicatesInToolbar API_UNAVAILABLE(ios);
 
 @end
 
+#if !TARGET_OS_IPHONE
+@interface NSToolbarItem () <NSMenuItemValidation, NSValidatedUserInterfaceItem>
+@end
+#endif
+
+#if !TARGET_OS_IPHONE
 
 @protocol NSToolbarItemValidation <NSObject>
 
-APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarSeparatorItemIdentifier;
-APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarSpaceItemIdentifier;
-APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarFlexibleSpaceItemIdentifier;
+APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarSeparatorItemIdentifier API_UNAVAILABLE(ios);
+APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarSpaceItemIdentifier API_AVAILABLE(ios(13.0));
+APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarFlexibleSpaceItemIdentifier API_AVAILABLE(ios(13.0));
 
-APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarShowColorsItemIdentifier;        // Shows the color panel.
-APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarShowFontsItemIdentifier;         // Shows the font panel.
+APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarShowColorsItemIdentifier API_AVAILABLE(ios(13.0));        // Shows the color panel.
+APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarShowFontsItemIdentifier API_AVAILABLE(ios(13.0));         // Shows the font panel.
 APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarCustomizeToolbarItemIdentifier;  // Puts the current toolbar into customize mode.
-APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarPrintItemIdentifier;             // Sends printDocument: to firstResponder, but you can change this in toolbarWillAddItem: if you need to do so.
-APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarToggleSidebarItemIdentifier NS_AVAILABLE_MAC(10_11);  // A standard toolbar item identifier for sidebars. It sends -toggleSidebar: to the firstResponder.
-APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarCloudSharingItemIdentifier NS_AVAILABLE_MAC(10_12); // A standard toolbar item identifier for cloud sharing via NSSharingServiceNameCloudSharing. It validates itself and modifies its appearance by using the NSCloudSharingValidation protocol. It sends -performCloudSharing: to the firstResponder.
+APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarPrintItemIdentifier API_AVAILABLE(ios(13.0));             // Sends printDocument: to firstResponder, but you can change this in toolbarWillAddItem: if you need to do so.
+APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarToggleSidebarItemIdentifier API_AVAILABLE(macos(10.11)) API_AVAILABLE(ios(13.0));  // A standard toolbar item identifier for sidebars. It sends -toggleSidebar: to the firstResponder.
+APPKIT_EXTERN NSToolbarItemIdentifier NSToolbarCloudSharingItemIdentifier API_AVAILABLE(macos(10.12)); // A standard toolbar item identifier for cloud sharing via NSSharingServiceNameCloudSharing. It validates itself and modifies its appearance by using the NSCloudSharingValidation protocol. It sends -performCloudSharing: to the firstResponder.
 
 NS_ASSUME_NONNULL_END


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSToolbarItemGroup.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItemGroup.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSToolbarItemGroup.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSToolbarItemGroup.h	2019-05-29 21:44:43.000000000 -0700
+typedef NS_ENUM(NSInteger, NSToolbarItemGroupSelectionMode) {
+    NSToolbarItemGroupSelectionModeSelectOne = 0, // Only one option in the control can be selected at a time.
+    NSToolbarItemGroupSelectionModeSelectAny = 1, // One or more options in the control can be selected at a time.
+    NSToolbarItemGroupSelectionModeMomentary = 2  // An option is only highlighted when the user is engaging within the bounds of that option.
+} API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0));
+
+typedef NS_ENUM(NSInteger, NSToolbarItemGroupControlRepresentation) {
+    NSToolbarItemGroupControlRepresentationAutomatic,   // The representation will be chosen based on available space
+    NSToolbarItemGroupControlRepresentationExpanded,    // All functions of the control will be visible in a horizontal representation
+    NSToolbarItemGroupControlRepresentationCollapsed   // All functions of the control will be presented through a menu
+} API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0));
+
+API_AVAILABLE(macos(10.5)) API_AVAILABLE(ios(13.0))
+@interface NSToolbarItemGroup : NSToolbarItem
+
+/*
+ Convenience constructors for creating segmented control based toolbar items with images or text.
+ The item returned will have a custom view for representing the control and automatically create subitems for the group.
+ The labels array, if not nil, will be used to provide individual labels under the item for each segment of the control.
+ When space in the toolbar is tight, the control may switch to a smaller alternate representation as necessary to remain in the toolbar.
+ */
++ (instancetype)groupWithItemIdentifier:(NSToolbarItemIdentifier)itemIdentifier titles:(NSArray<NSString *> *)titles selectionMode:(NSToolbarItemGroupSelectionMode)selectionMode labels:(nullable NSArray<NSString *> *)labels target:(nullable id)target action:(nullable SEL)action API_AVAILABLE(macos(10.15));
+
+#if !TARGET_OS_IPHONE
++ (instancetype)groupWithItemIdentifier:(NSToolbarItemIdentifier)itemIdentifier images:(NSArray<NSImage *> *)images selectionMode:(NSToolbarItemGroupSelectionMode)selectionMode labels:(nullable NSArray<NSString *> *)labels target:(nullable id)target action:(nullable SEL)action API_AVAILABLE(macos(10.15));
+#else
++ (instancetype)groupWithItemIdentifier:(NSToolbarItemIdentifier)itemIdentifier images:(NSArray<UIImage *> *)images selectionMode:(NSToolbarItemGroupSelectionMode)selectionMode labels:(nullable NSArray<NSString *> *)labels target:(nullable id)target action:(nullable SEL)action;
+#endif
 
 /* Set or get the array of subitems for the toolbar item.  By default, a NSToolbarItemGroup has an empty array of subitems.  You should call this to set the subitems before returning the item to the toolbar.  NSToolbarItemGroups may not contain other NSToolbarItemGroups as subitems.
 */
 @property (copy) NSArray<__kindof NSToolbarItem *> *subitems;
 
+/*
+ The style in which this item will be represented to the user.
+ Defaults to NSToolbarItemGroupControlRepresentationAutomatic.
+ */
+@property NSToolbarItemGroupControlRepresentation controlRepresentation API_AVAILABLE(macos(10.15));
+
+/*
+ Get and set how selection is handled by the control.
+ */
+@property NSToolbarItemGroupSelectionMode selectionMode API_AVAILABLE(macos(10.15));
+
+/*
+ The most recently selected item of the group, or -1 if nothing is selected.
+ */
+@property NSInteger selectedIndex API_AVAILABLE(macos(10.15));
+
+/*
+ Get and set selection of individual subitems of the group item.
+ */
+- (void)setSelected:(BOOL)selected atIndex:(NSInteger)index API_AVAILABLE(macos(10.15));
+- (BOOL)isSelectedAtIndex:(NSInteger)index API_AVAILABLE(macos(10.15));
+
 @end
 
 NS_ASSUME_NONNULL_END


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTouchBar.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTouchBar.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2019-05-29 21:44:42.000000000 -0700

-typedef NSString * NSTouchBarCustomizationIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSTouchBarCustomizationIdentifier NS_SWIFT_BRIDGED_TYPEDEF API_AVAILABLE(ios(13.0));
 
 @protocol NSTouchBarDelegate, NSTouchBarProvider;
 
-NS_CLASS_AVAILABLE_MAC(10_12_2)
+API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0))
+@interface NSTouchBar : NSObject <NSCoding>

+/*
+ Convenience method for the NSApp's automaticCustomizeTouchBarMenuItemEnabled property.
+ */
+@property (class, getter=isAutomaticCustomizeTouchBarMenuItemEnabled) BOOL automaticCustomizeTouchBarMenuItemEnabled API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0));
+
 
+API_AVAILABLE(ios(13.0))
 @protocol NSTouchBarDelegate <NSObject>
 @optional
 /*
@@ -181,34 +164,36 @@
 
     NSTouchBars can be nested by including the special NSTouchBarItemIdentifierOtherItemsProxy item identifier. This allows more broadly scoped NSTouchBars (closer to the app delegate) to also display the contents of more narrowly scoped NSTouchBars (closer to the first responder.) If an NSTouchBar omits the special NSTouchBarItemIdentifierOtherItemsProxy item identifier, it will be hidden if a more narrowly scoped NSTouchBar is provided.
 */
+API_AVAILABLE(ios(13.0))



diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTouchBarItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTouchBarItem.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h	2019-05-29 21:44:39.000000000 -0700
@@ -9,41 +9,32 @@
 
 #import <Foundation/Foundation.h>
 
-typedef NSString * NSTouchBarItemIdentifier NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSTouchBarItemIdentifier NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(ios(13.0));
 
-typedef float NSTouchBarItemPriority NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_12_2);
+typedef float NSTouchBarItemPriority NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0));
 
-NS_CLASS_AVAILABLE_MAC(10_12_2)
+API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0))
+@interface NSTouchBarItem : NSObject <NSCoding>
 /*
     The designated initializer. This instantiates a new NSTouchBarItem with the specified initializer.
 */
-- (instancetype)initWithIdentifier:(NSTouchBarItemIdentifier)identifier NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithIdentifier:(NSTouchBarItemIdentifier)identifier NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(13.0));
 
 /*
     Items can be archived and unarchived using NSCoder, as noted by conformance to the NSCoding protocol.
 */
-- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(13.0));
 
 /*
     Items must be instantiated with an identifier. Use -initWithIdentifier instead of -init.
@@ -53,12 +44,12 @@
 /*
     The identifier of this item. Apart from spaces, item identifiers should be globally unique.
 */
-@property (readonly, copy) NSTouchBarItemIdentifier identifier;
+@property (readonly, copy) NSTouchBarItemIdentifier identifier API_AVAILABLE(ios(13.0));
 
 /*
     If there are more items in the NSTouchBar than can be displayed, some will be hidden. Items with high visibility priority will be hidden after items with low visibility priority.
 */
-@property NSTouchBarItemPriority visibilityPriority;
+@property NSTouchBarItemPriority visibilityPriority API_AVAILABLE(ios(13.0));
 
 /*
     Intended for subclassing. By default, this method returns this item's view controller's view.
@@ -73,34 +64,35 @@
 /*
     The user visible string identifying this item during customization. By default this method returns the empty string.
 */
-@property (readonly, copy) NSString *customizationLabel;
+@property (readonly, copy) NSString *customizationLabel API_AVAILABLE(ios(13.0));
 
 /*
     When YES, this item is attached to a visible NSTouchBar, and is being displayed. Note that some types of items are never considered visible, for example spaces, other items proxys, and groups.
     This property is key value observable.
 */
-@property (readonly, getter=isVisible) BOOL visible;
+@property (readonly, getter=isVisible) BOOL visible API_AVAILABLE(ios(13.0));
 @end
 
 /*
     The identifier of an item appropriate for use as a small space in the NSTouchBar. Generally, you can use this identifier in an NSTouchBar's itemIdentifiers array, and it will instantiate that space for you.
 */
-APPKIT_EXTERN NSTouchBarItemIdentifier const NSTouchBarItemIdentifierFixedSpaceSmall NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSTouchBarItemIdentifier const NSTouchBarItemIdentifierFixedSpaceSmall API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0));
 
 /*
     The identifier of an item appropriate for use as a large space in the NSTouchBar. Generally, you can use this identifier in an NSTouchBar's itemIdentifiers array, and it will instantiate that space for you.
 */
-APPKIT_EXTERN NSTouchBarItemIdentifier const NSTouchBarItemIdentifierFixedSpaceLarge NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSTouchBarItemIdentifier const NSTouchBarItemIdentifierFixedSpaceLarge API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0));
 
 /*
     The identifier of an item appropriate for use as a flexible space in the NSTouchBar. Generally, you can use this identifier in an NSTouchBar's itemIdentifiers array, and it will instantiate that space for you.
 */
-APPKIT_EXTERN NSTouchBarItemIdentifier const NSTouchBarItemIdentifierFlexibleSpace NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSTouchBarItemIdentifier const NSTouchBarItemIdentifierFlexibleSpace API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0));
 
 /*
     The identifier of the special "other items proxy." Generally, you can use this identifier in an NSTouchBar's itemIdentifiers array, and a special proxy item will be instantiated for you. When the NSTouchBar containing this item is visible, NSTouchBars provided by items closer to the first responder will be nested inside the space denoted for this item. Space items on either side of this item will be automatically massaged to handle cases where the NSTouchBar containing this identifier is itself the bar closest to the first responder (or closer bars are empty.)
     Note that an NSTouchBar lacking this item identifier will be replaced in its entirety by NSTouchBars closer to the first responder.
 */
-APPKIT_EXTERN NSTouchBarItemIdentifier const NSTouchBarItemIdentifierOtherItemsProxy NS_AVAILABLE_MAC(10_12_2);
+APPKIT_EXTERN NSTouchBarItemIdentifier const NSTouchBarItemIdentifierOtherItemsProxy API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0));


diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSWorkspace.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSWorkspace.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h	2019-05-29 21:44:40.000000000 -0700
-typedef NS_OPTIONS(NSUInteger, NSWorkspaceLaunchOptions) {
-    NSWorkspaceLaunchAndPrint                 = 0x00000002,
-    NSWorkspaceLaunchWithErrorPresentation    = 0x00000040,
-    NSWorkspaceLaunchInhibitingBackgroundOnly = 0x00000080,
-    NSWorkspaceLaunchWithoutAddingToRecents   = 0x00000100,
-    NSWorkspaceLaunchWithoutActivation        = 0x00000200,
-    NSWorkspaceLaunchAsync                    = 0x00010000,
-    NSWorkspaceLaunchNewInstance              = 0x00080000,
-    NSWorkspaceLaunchAndHide                  = 0x00100000,
-    NSWorkspaceLaunchAndHideOthers            = 0x00200000,
-    NSWorkspaceLaunchDefault = NSWorkspaceLaunchAsync,
-
-    // Deprecated options
-    NSWorkspaceLaunchAllowingClassicStartup   NS_ENUM_DEPRECATED_MAC(10_3, 10_11, "The Classic environment is no longer supported.") = 0x00020000,
-    NSWorkspaceLaunchPreferringClassic        NS_ENUM_DEPRECATED_MAC(10_3, 10_11, "The Classic environment is no longer supported.") = 0x00040000,
-};

+typedef NS_OPTIONS(NSUInteger, NSWorkspaceLaunchOptions) {
+    NSWorkspaceLaunchAndPrint                 API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setForPrinting:YES] instead.", macos(10.3,API_TO_BE_DEPRECATED)) = 0x00000002,
+    NSWorkspaceLaunchWithErrorPresentation    API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setPromptsUserIfNeeded:YES] instead.", macos(10.3,API_TO_BE_DEPRECATED)) = 0x00000040,
+    NSWorkspaceLaunchInhibitingBackgroundOnly API_DEPRECATED("This option does nothing.", macos(10.3,API_TO_BE_DEPRECATED)) = 0x00000080,
+    NSWorkspaceLaunchWithoutAddingToRecents   API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setAddsToRecentItems:YES] instead.", macos(10.3,API_TO_BE_DEPRECATED)) = 0x00000100,
+    NSWorkspaceLaunchWithoutActivation        API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setActivates:NO] instead.", macos(10.3,API_TO_BE_DEPRECATED)) = 0x00000200,
+    NSWorkspaceLaunchAsync                    API_DEPRECATED("When using NSWorkspaceOpenConfiguration, all launches are asynchronous.", macos(10.3,API_TO_BE_DEPRECATED)) = 0x00010000,
+    NSWorkspaceLaunchNewInstance              API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setCreatesNewApplicationInstance:YES] instead.", macos(10.3,API_TO_BE_DEPRECATED)) = 0x00080000,
+    NSWorkspaceLaunchAndHide                  API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setHides:YES] instead.", macos(10.3,API_TO_BE_DEPRECATED)) = 0x00100000,
+    NSWorkspaceLaunchAndHideOthers            API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setHidesOthers:YES] instead.", macos(10.3,API_TO_BE_DEPRECATED)) = 0x00200000,
+    NSWorkspaceLaunchDefault                  API_DEPRECATED("Use NSWorkspaceOpenConfiguration instead.", macos(10.3,API_TO_BE_DEPRECATED)) = NSWorkspaceLaunchAsync,
+
+    // Deprecated classic options
+    NSWorkspaceLaunchAllowingClassicStartup   API_DEPRECATED("The Classic environment is no longer supported.", macos(10.3,10.11)) = 0x00020000,
+    NSWorkspaceLaunchPreferringClassic        API_DEPRECATED("The Classic environment is no longer supported.", macos(10.3,10.11)) = 0x00040000,
+};

 
-/* The following keys can be used in the configuration dictionary of the launchApplicationAtURL:, openURL:, and openURL:withApplicationAtURL: methods.  Each key is optional, and if omitted, default behavior is applied. */
-typedef NSString * NSWorkspaceLaunchConfigurationKey NS_TYPED_ENUM;
-APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationAppleEvent NS_AVAILABLE_MAC(10_6); //the first NSAppleEventDescriptor to send to the new app.  If an instance of the app is already running, this is sent to that app.
-APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationArguments NS_AVAILABLE_MAC(10_6); //an NSArray of NSStrings, passed to the new app in the argv parameter.  Ignored if a new instance is not launched.
-APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationEnvironment NS_AVAILABLE_MAC(10_6); //an NSDictionary, mapping NSStrings to NSStrings, containing environment variables to set for the new app.  Ignored if a new instance is not launched.
-APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationArchitecture NS_AVAILABLE_MAC(10_6); //an NSNumber containing an NSBundleExecutableArchitecture (from NSBundle.h).  Ignored if a new instance is not launched.
+/* The following keys can be used in the configuration dictionary of the launchApplicationAtURL:, openURL:, and openURL:withApplicationAtURL: methods. Each key is optional, and if omitted, default behavior is applied. */
+typedef NSString * NSWorkspaceLaunchConfigurationKey API_DEPRECATED("Use NSWorkspaceOpenConfiguration instead.", macos(10.6,API_TO_BE_DEPRECATED)) NS_TYPED_ENUM;
+APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationAppleEvent API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setAppleEvent:] instead.", macos(10.6,API_TO_BE_DEPRECATED)); //the first NSAppleEventDescriptor to send to the new app. If an instance of the app is already running, this is sent to that app.
+APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationArguments API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setArguments:] instead.", macos(10.6,API_TO_BE_DEPRECATED)); //an NSArray of NSStrings, passed to the new app in the argv parameter. Ignored if a new instance is not launched.
+APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationEnvironment API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setEnvironment:] instead.", macos(10.6,API_TO_BE_DEPRECATED)); //an NSDictionary, mapping NSStrings to NSStrings, containing environment variables to set for the new app. Ignored if a new instance is not launched.
+APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationArchitecture API_DEPRECATED("Do not specify an architecutre. When unspecified, the architecture for a new application instance will be determined based on the available architectures in its executable.", macos(10.6,API_TO_BE_DEPRECATED)); //an NSNumber containing an NSBundleExecutableArchitecture (from NSBundle.h). Ignored if a new instance is not launched.
+

-/* Open a file at some path.  If you use the variant without the withApplication: parameter, or if you pass nil for this parameter, the default application is used.  The appName parameter may be a full path to an application, or just the application's name, with or without the .app extension.  If you pass YES for andDeactivate:, or call a variant without this parameter, the calling app is deactivated before the new app is launched, so that the new app may come to the foreground unless the user switches to another application in the interim.  Passing YES for andDeactivate: is generally recommended.
- */
-- (BOOL)openFile:(NSString *)fullPath;
-- (BOOL)openFile:(NSString *)fullPath withApplication:(nullable NSString *)appName;
-- (BOOL)openFile:(NSString *)fullPath withApplication:(nullable NSString *)appName andDeactivate:(BOOL)flag;
+/* Open a file at some path. If you use the variant without the withApplication: parameter, or if you pass nil for this parameter, the default application is used. The appName parameter may be a full path to an application, or just the application's name, with or without the .app extension. If you pass YES for andDeactivate:, or call a variant without this parameter, the calling app is deactivated before the new app is launched, so that the new app may come to the foreground unless the user switches to another application in the interim. Passing YES for andDeactivate: is generally recommended.
+ */
+- (BOOL)openFile:(NSString *)fullPath API_DEPRECATED("Use -[NSWorkspace openURL:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+- (BOOL)openFile:(NSString *)fullPath withApplication:(nullable NSString *)appName API_DEPRECATED("Use -[NSWorkspace openURLs:withApplicationURL:configuration:completionHandler:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+- (BOOL)openFile:(NSString *)fullPath withApplication:(nullable NSString *)appName andDeactivate:(BOOL)flag API_DEPRECATED("Use -[NSWorkspace openURLs:withApplicationURL:configuration:completionHandler:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
-


 /* Open a URL, using the default handler for the URL's scheme. */
 - (BOOL)openURL:(NSURL *)url;
 
-/* Launches an application.  The appName may be a full path to the app, or the name alone, with or without the .app extension. */
-- (BOOL)launchApplication:(NSString *)appName;
+/* Open a URL asynchronously with the given configuration. The completion handler is called on a concurrent queue with either the NSRunningApplication on success, or an NSError on failure. */
+- (void)openURL:(NSURL *)url configuration:(NSWorkspaceOpenConfiguration *)configuration completionHandler:(void (^ _Nullable)(NSRunningApplication *_Nullable app, NSError *_Nullable error))completionHandler API_AVAILABLE(macos(10.15));
 
-/* Launches the app at the given URL.  If the app is successfully launched, a reference to the new running app is returned.  If the app is already running, and NSWorkspaceLaunchNewInstance is not specified, then a reference to the existing app is returned.  If the app could not be launched, nil is returned and an NSError is returned by reference.
+/* Open URLs in a specified application with the given configuration. The completion handler is called on a concurrent queue with either the NSRunningApplication on success, or an NSError on failure. */
+- (void)openURLs:(NSArray<NSURL *> *)urls withApplicationAtURL:(NSURL *)applicationURL configuration:(NSWorkspaceOpenConfiguration *)configuration completionHandler:(void (^ _Nullable)(NSRunningApplication *_Nullable app, NSError *_Nullable error))completionHandler API_AVAILABLE(macos(10.15));
 
-  The configuration dictionary can be used to pass additional options to the app. The configuration dictionary may be empty, in which case default behavior applies.
-*/
-- (nullable NSRunningApplication *)launchApplicationAtURL:(NSURL *)url options:(NSWorkspaceLaunchOptions)options configuration:(NSDictionary<NSWorkspaceLaunchConfigurationKey, id> *)configuration error:(NSError **)error NS_AVAILABLE_MAC(10_6);
-
-/* Opens the given URL in an the application that claims it. An NSRunningApplication instance representing the app that the URL was opened in is returned. If the app could not be launched or no app claims the URL, nil is returned and an NSError is returned by reference. The options and configuration parameters are the same as those in launchApplicationAtURL:options:configuration:error:. */
-- (nullable NSRunningApplication *)openURL:(NSURL *)url options:(NSWorkspaceLaunchOptions)options configuration:(NSDictionary<NSWorkspaceLaunchConfigurationKey, id> *)configuration error:(NSError **)error NS_AVAILABLE_MAC(10_10);
-
-/* Opens the given URLs in the application at applicationURL. Returns the NSRunningApplication for the app the URLs were opened in. If the app could not be launched, nil is returned and an NSError is returned by reference. The options and configuration parameters are the same as those in launchApplicationAtURL:options:configuration:error:. */
-- (nullable NSRunningApplication *)openURLs:(NSArray<NSURL *> *)urls withApplicationAtURL:(NSURL *)applicationURL options:(NSWorkspaceLaunchOptions)options configuration:(NSDictionary<NSWorkspaceLaunchConfigurationKey, id> *)configuration error:(NSError **)error NS_AVAILABLE_MAC(10_10);
-
-/* This currently does the same thing as launchApplication:.  Its use is discouraged. */
-- (BOOL)launchApplication:(NSString *)appName showIcon:(BOOL)showIcon autolaunch:(BOOL)autolaunch;
-
-/* Get the full path for a given application name, which may or may not have the .app extension.  This indicates the application that will be opened by methods such as launchApplication:.  If the application could not be found, returns nil. */
-- (nullable NSString *)fullPathForApplication:(NSString *)appName;
+ The configuration dictionary can be used to pass additional options to the app. The configuration dictionary may be empty, in which case default behavior applies.
+ */
+- (nullable NSRunningApplication *)launchApplicationAtURL:(NSURL *)url options:(NSWorkspaceLaunchOptions)options configuration:(NSDictionary<NSWorkspaceLaunchConfigurationKey, id> *)configuration error:(NSError **)error API_DEPRECATED("Use -[NSWorkspace openApplicationAtURL:configuration:completionHandler:] instead.", macos(10.6,API_TO_BE_DEPRECATED));
+
+/* Opens the given URL in an the application that claims it. An NSRunningApplication instance representing the app that the URL was opened in is returned. If the app could not be launched or no app claims the URL, nil is returned and an NSError is returned by reference. The options and configuration parameters are the same as those in launchApplicationAtURL:options:configuration:error:. */
+- (nullable NSRunningApplication *)openURL:(NSURL *)url options:(NSWorkspaceLaunchOptions)options configuration:(NSDictionary<NSWorkspaceLaunchConfigurationKey, id> *)configuration error:(NSError **)error API_DEPRECATED("Use -[NSWorkspace openURL:configuration:completionHandler:] instead.", macos(10.10,API_TO_BE_DEPRECATED));
+
+/* Opens the given URLs in the application at applicationURL. Returns the NSRunningApplication for the app the URLs were opened in. If the app could not be launched, nil is returned and an NSError is returned by reference. The options and configuration parameters are the same as those in launchApplicationAtURL:options:configuration:error:. */
+- (nullable NSRunningApplication *)openURLs:(NSArray<NSURL *> *)urls withApplicationAtURL:(NSURL *)applicationURL options:(NSWorkspaceLaunchOptions)options configuration:(NSDictionary<NSWorkspaceLaunchConfigurationKey, id> *)configuration error:(NSError **)error API_DEPRECATED("Use -[NSWorkspace openURLs:withApplicationURL:configuration:completionHandler:] instead.", macos(10.10,API_TO_BE_DEPRECATED));
+
+/* This currently does the same thing as launchApplication:. Its use is discouraged. */
+- (BOOL)launchApplication:(NSString *)appName showIcon:(BOOL)showIcon autolaunch:(BOOL)autolaunch API_DEPRECATED("Use -[NSWorkspace openApplicationAtURL:configuration:completionHandler:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+
+/* Get the full path for a given application name, which may or may not have the .app extension. This indicates the application that will be opened by methods such as launchApplication:. If the application could not be found, returns nil. */
+- (nullable NSString *)fullPathForApplication:(NSString *)appName API_DEPRECATED("Use -[NSWorkspace URLForApplicationWithBundleIdentifier:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+






+/* Launch the application at the specified URL with the given configuration. The completion handler is called on a concurrent queue with either the NSRunningApplication on success, or an NSError on failure. */
+- (void)openApplicationAtURL:(NSURL *)applicationURL configuration:(NSWorkspaceOpenConfiguration *)configuration completionHandler:(void (^ _Nullable)(NSRunningApplication *_Nullable app, NSError *_Nullable error))completionHandler API_AVAILABLE(macos(10.15));
 
 /* Returns the URL to the default application that would be used to open the given URL, as if the file were double clicked in the Finder (for file URLs).  This returns nil if no app can open it, or if the file does not exist. */
-- (nullable NSURL *)URLForApplicationToOpenURL:(NSURL *)url NS_AVAILABLE_MAC(10_6);
-
-/* Get the path for the application with the given identifier.  This uses various heuristics in case multiple apps have the same bundle ID. */
-- (nullable NSString *)absolutePathForAppBundleWithIdentifier:(NSString *)bundleIdentifier; 
-
-/* The following methods launch an app with the given bundle identifier.  The descriptor describes the first AppleEvent to be sent to the process.  The launchIdentifier is currently of no significance.
-If the application is already running, and NSWorkspaceLaunchNewInstance is not specified in the options, then the descriptor is delivered to the currently running app, and YES is returned.
- */
-- (BOOL)launchAppWithBundleIdentifier:(NSString *)bundleIdentifier options:(NSWorkspaceLaunchOptions)options additionalEventParamDescriptor:(nullable NSAppleEventDescriptor *)descriptor launchIdentifier:(NSNumber * __nullable * __nullable)identifier;
-- (BOOL)openURLs:(NSArray<NSURL *> *)urls withAppBundleIdentifier:(nullable NSString *)bundleIdentifier options:(NSWorkspaceLaunchOptions)options additionalEventParamDescriptor:(nullable NSAppleEventDescriptor *)descriptor launchIdentifiers:(NSArray<NSNumber *> * __nullable * __nullable)identifiers;
-

+/* Get the path for the application with the given identifier. This uses various heuristics in case multiple apps have the same bundle ID. */
+- (nullable NSString *)absolutePathForAppBundleWithIdentifier:(NSString *)bundleIdentifier API_DEPRECATED("Use -[NSWorkspace URLForApplicationWithBundleIdentifier:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+
+/* The following methods launch an app with the given bundle identifier. The descriptor describes the first AppleEvent to be sent to the process. The launchIdentifier is currently of no significance.
+ If the application is already running, and NSWorkspaceLaunchNewInstance is not specified in the options, then the descriptor is delivered to the currently running app, and YES is returned.
+ */
+- (BOOL)launchAppWithBundleIdentifier:(NSString *)bundleIdentifier options:(NSWorkspaceLaunchOptions)options additionalEventParamDescriptor:(nullable NSAppleEventDescriptor *)descriptor launchIdentifier:(NSNumber * _Nullable * _Nullable)identifier API_DEPRECATED("Use -[NSWorkspace openApplicationAtURL:configuration:completionHandler:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+- (BOOL)openURLs:(NSArray<NSURL *> *)urls withAppBundleIdentifier:(nullable NSString *)bundleIdentifier options:(NSWorkspaceLaunchOptions)options additionalEventParamDescriptor:(nullable NSAppleEventDescriptor *)descriptor launchIdentifiers:(NSArray<NSNumber *> * _Nullable * _Nullable)identifiers API_DEPRECATED("Use -[NSWorkspace openURLs:withApplicationURL:configuration:completionHandler:] instead.", macos(10.10,API_TO_BE_DEPRECATED));


+API_AVAILABLE(macos(10.15))
+@interface NSWorkspaceOpenConfiguration : NSObject <NSCopying>
+/* Instantiates a configuration object with default values. Equivalent to [[[NSWorkspaceOpenConfiguration alloc] init] autorelease]. */
++ (instancetype)configuration;
+
+/* Display user interface elements if needed, including errors and authentication. Defaults to YES.
+ The completion handler will not be invoked until the user dismisses any such UI.
+ Gatekeeper UI is not affected and will always be presented if needed. */
+@property BOOL promptsUserIfNeeded;
+
+/* Add the application instance or documents to the Recent Items menu. Defaults to YES. */
+@property BOOL addsToRecentItems;
+
+/* Bring the application instance to the foreground. Defaults to YES. */
+@property BOOL activates;
+
+/* Hide the application instance. Defaults to NO. */
+@property BOOL hides;
 
+/* Hide other application instances. Defaults to NO. */
+@property BOOL hidesOthers;
+
+/* Print documents and URLs instead of opening them. Defaults to NO. */
+@property (getter=isForPrinting) BOOL forPrinting;
+
+/* Ignore any running instance of the application and launch a new one. Defaults to NO (i.e. prefers to reuse a running instance). */
+@property BOOL createsNewApplicationInstance;
+
+/* Command-line arguments to pass to a new application instance. Defaults to @[].
+ Only applies when a new application instance is created.
+ The path to the application instance is always automatically inserted as the first argument.
+ If the calling process is sandboxed, the value of this property is ignored. */
+@property (copy) NSArray<NSString *> *arguments;
+
+/* Environment variables to set in a new application instance. Defaults to @{}.
+ Only applies when a new application instance is created.
+ Additional environment variables may be included by the system. */
+@property (copy) NSDictionary<NSString *, NSString *> *environment;
+
+/* The first NSAppleEventDescriptor to send to the new app. If an instance of the app is already running, this is sent to that app. Defaults to nil. When nil, a default apple event will be sent, if required. */
+@property (strong, nullable) NSAppleEventDescriptor *appleEvent;
+
+/* A cpu_type_t (from <mach/machine.h>) that specifies the architecture to launch. Ignored if a new instance is not launched. Defaults to CPU_TYPE_ANY. When CPU_TYPE_ANY, the system will decide the preferred architecture based on those present in the executable. */
+@property cpu_type_t architecture;
+
+/* Only open the provided URL if it is a valid universal link with an application configured to open it. If there is no application configured, or the user disabled using it to open the link, then the open will fail with an error. Defaults to NO. */
+@property BOOL requiresUniversalLinks;
 
```
