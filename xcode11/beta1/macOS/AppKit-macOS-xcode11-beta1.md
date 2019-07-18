#AppKit.framework

## Chris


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
@@ -8,26 +8,69 @@
 #import <AppKit/NSToolbarItem.h>
 #import <Foundation/Foundation.h>
 
+#if TARGET_OS_IPHONE
+@class UIImage;
+#endif
 
 /* NSToolbarItemGroup is a subclass of NSToolbarItem which can be used to create sets of NSToolbarItems that are always attached to one another and that are added, removed, or reordered as a single unit.  Properties that get set on the parent toolbar item, such as label or view, apply to the entire item.  Otherwise, the individual properties are displayed adjacent to one another.  */
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_5, NA)
-@interface NSToolbarItemGroup : NSToolbarItem {
-    @private
-    id _groupItems APPKIT_IVAR;
-    struct {
-      unsigned dirtiedLayout:1;
-      unsigned reserved:31;
-    } _giFlags APPKIT_IVAR;
-    id _giReserved __unused APPKIT_IVAR;
-}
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
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTouch.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouch.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTouch.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouch.h	2019-05-29 21:44:39.000000000 -0700
@@ -12,6 +12,7 @@
 #import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @class NSView;
 
@@ -24,43 +25,24 @@
 
     NSTouchPhaseTouching        = NSTouchPhaseBegan | NSTouchPhaseMoved | NSTouchPhaseStationary,
     NSTouchPhaseAny             = NSUIntegerMax
-} NS_ENUM_AVAILABLE_MAC(10_7);
+} API_AVAILABLE(macos(10.7));
 
 typedef NS_ENUM(NSInteger, NSTouchType) {
     NSTouchTypeDirect,      // A direct touch from a finger (on a screen)
     NSTouchTypeIndirect,      // An indirect touch (not a screen)
-} NS_ENUM_AVAILABLE_MAC(10_12_2);
+} API_AVAILABLE(macos(10.12.2));
 
 typedef NS_OPTIONS(NSUInteger, NSTouchTypeMask) {
     NSTouchTypeMaskDirect      = (1 <<  NSTouchTypeDirect),      // A direct touch from a finger (on a screen)
     NSTouchTypeMaskIndirect    = (1 <<  NSTouchTypeIndirect),      // An indirect touch (not a screen)
-} NS_ENUM_AVAILABLE_MAC(10_12_2);
+} API_AVAILABLE(macos(10.12.2));
 
 NS_INLINE NSTouchTypeMask NSTouchTypeMaskFromType(NSTouchType type) { return (1 << type); }
 
 /* Unlike the iPhone, NSTouch objects do not persist for the life of the touch.
 */
-NS_CLASS_AVAILABLE(10_6, NA)
-@interface NSTouch : NSObject <NSCopying> {
-@private
-    NSInteger _index APPKIT_IVAR;
-    id _identity APPKIT_IVAR;
-    NSTouchPhase _phase APPKIT_IVAR;
-    NSPoint _pos1 APPKIT_IVAR;
-    NSInteger _privateFlags APPKIT_IVAR;
-    NSView *_view APPKIT_IVAR;
-    id _reserved1 APPKIT_IVAR;
-    NSPoint _pos0 APPKIT_IVAR;
-    NSInteger _reserved4 APPKIT_IVAR;
-    id _device APPKIT_IVAR;
-    NSSize  _deviceSize APPKIT_IVAR;
-    NSInteger _contextId APPKIT_IVAR;
-    NSTimeInterval _timestamp APPKIT_IVAR;
-#if ! __LP64__
-    id _reserved8 APPKIT_IVAR;
-#endif
-}
-
+API_AVAILABLE(macos(10.6))
+@interface NSTouch : NSObject <NSCopying>
 /* Properties of this touch */
 /* Use the identity property to track changes to a particular touch during the touch's life. While touch identities may be re-used, they are unique during the life of the touch, even when multiple devices are present. Note: identity objects implement the NSCopying protocol so that they may be used as keys in an NSDictionary. Use isEqual: to compare two touch identities.
 */
@@ -80,12 +62,13 @@
 
 @interface NSTouch (NSTouchBar)
 /* A touch can only be one type at a time */
-@property(readonly) NSTouchType type NS_AVAILABLE_MAC(10_12_2);
+@property(readonly) NSTouchType type API_AVAILABLE(macos(10.12.2));
 
 /* These two methods are only valid for Direct touches. A nil view means the touch location in the root container of touch. */
-- (NSPoint)locationInView:(nullable NSView *)view NS_AVAILABLE_MAC(10_12_2);
-- (NSPoint)previousLocationInView:(nullable NSView *)view NS_AVAILABLE_MAC(10_12_2);
+- (NSPoint)locationInView:(nullable NSView *)view API_AVAILABLE(macos(10.12.2));
+- (NSPoint)previousLocationInView:(nullable NSView *)view API_AVAILABLE(macos(10.12.2));
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTouchBar.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTouchBar.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2019-05-29 21:44:42.000000000 -0700
@@ -5,43 +5,20 @@
  All rights reserved.
 */
 
-#import <AppKit/NSResponder.h>
-#import <AppKit/NSApplication.h>
 #import <AppKit/NSTouchBarItem.h>
+#if !TARGET_OS_IPHONE
+#import <AppKit/NSApplication.h>
+#import <AppKit/NSResponder.h>
+#endif
 
-NS_ASSUME_NONNULL_BEGIN
+NS_ASSUME_NONNULL_BEGIN;
 
-typedef NSString * NSTouchBarCustomizationIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
+typedef NSString * NSTouchBarCustomizationIdentifier NS_SWIFT_BRIDGED_TYPEDEF API_AVAILABLE(ios(13.0));
 
 @protocol NSTouchBarDelegate, NSTouchBarProvider;
 
-NS_CLASS_AVAILABLE_MAC(10_12_2)
-@interface NSTouchBar : NSObject <NSCoding> {
-@private
-    id _configuration APPKIT_IVAR;
-
-    NSTouchBarItemIdentifier _principalItemIdentifier APPKIT_IVAR;
-    
-    NSSet<NSTouchBarItem *> *_templateItems APPKIT_IVAR;
-    
-    __weak id <NSTouchBarDelegate> _delegate APPKIT_IVAR;
-    
-    NSMutableDictionary *_itemCache APPKIT_IVAR;
-    
-    NSInteger _visibilityCount APPKIT_IVAR;
-    
-    unsigned _isBuildingItems:1 APPKIT_IVAR;
-    
-    unsigned _suppressesLessFocusedTouchBars:1 APPKIT_IVAR;
-    unsigned _suppressesMoreFocusedTouchBars:1 APPKIT_IVAR;
-    unsigned _suppressedByLessFocusedTouchBars:1 APPKIT_IVAR;
-    unsigned _suppressedByMoreFocusedTouchBars:1 APPKIT_IVAR;
-    
-    id _fbReserved APPKIT_IVAR;
-#if !__OBJC2__
-    void *_touchBarReserved[4] __unused APPKIT_IVAR;
-#endif /* !__OBJC2__ */
-}
+API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0))
+@interface NSTouchBar : NSObject <NSCoding>
 
 /* 
     -init is a designated initializer.
@@ -51,7 +28,7 @@
 /* 
     -initWithCoder: is also a designated initializer.
 */
-- (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
 /* 
     A string uniquely identifying this bar for customization purposes. All bars with this identifier will have their items coordinated automatically during customization or instantiation.
@@ -139,8 +116,14 @@
 */
 @property (readonly, getter=isVisible) BOOL visible;
 
+/*
+ Convenience method for the NSApp's automaticCustomizeTouchBarMenuItemEnabled property.
+ */
+@property (class, getter=isAutomaticCustomizeTouchBarMenuItemEnabled) BOOL automaticCustomizeTouchBarMenuItemEnabled API_AVAILABLE(macos(10.15)) API_AVAILABLE(ios(13.0));
+
 @end
 
+API_AVAILABLE(ios(13.0))
 @protocol NSTouchBarDelegate <NSObject>
 @optional
 /*
@@ -181,34 +164,36 @@
 
     NSTouchBars can be nested by including the special NSTouchBarItemIdentifierOtherItemsProxy item identifier. This allows more broadly scoped NSTouchBars (closer to the app delegate) to also display the contents of more narrowly scoped NSTouchBars (closer to the first responder.) If an NSTouchBar omits the special NSTouchBarItemIdentifierOtherItemsProxy item identifier, it will be hidden if a more narrowly scoped NSTouchBar is provided.
 */
+API_AVAILABLE(ios(13.0))
 @protocol NSTouchBarProvider <NSObject>
 @required
 /*
     The basic method for providing an NSTouchBar. AppKit will key value observe this property, if for some reason you wish to replace a live NSTouchBar wholesale.
     Note that many subclasses of NSResponder already implement this method and conform to this protocol.
 */
-@property (strong, readonly, nullable) NSTouchBar *touchBar NS_AVAILABLE_MAC(10_12_2);
+@property (strong, readonly, nullable) NSTouchBar *touchBar API_AVAILABLE(macos(10.12.2));
 @end
 
+#if !TARGET_OS_IPHONE
 @interface NSResponder (NSTouchBarProvider) <NSTouchBarProvider>
 /*
     The NSTouchBar object associated with this responder. If no NSTouchBar is explicitly set, NSResponder will send -makeTouchBar to itself to create the default NSTouchBar for this responder. This property is archived.
 */
-@property (strong, readwrite, nullable) NSTouchBar *touchBar NS_AVAILABLE_MAC(10_12_2);
+@property (strong, readwrite, nullable) NSTouchBar *touchBar API_AVAILABLE(macos(10.12.2));
 
 /*
     Subclasses should over-ride this method to create and configure the default NSTouchBar for this responder.
 */
-- (nullable NSTouchBar *)makeTouchBar NS_AVAILABLE_MAC(10_12_2);
+- (nullable NSTouchBar *)makeTouchBar API_AVAILABLE(macos(10.12.2));
 @end
 
-
 @interface NSApplication (NSTouchBarCustomization)
 /// Whether or not a menu item to customize the NSTouchBar can be automatically added to the main menu. It will only actually be added when Touch Bar hardware or simulator is present. Defaults to NO. Setting this property to YES is the recommended way to add the customization menu item. But if non-standard placement of the menu item is needed, creating a menu item with an action of `toggleTouchBarCustomizationPalette:` can be used instead.
-@property (getter=isAutomaticCustomizeTouchBarMenuItemEnabled) BOOL automaticCustomizeTouchBarMenuItemEnabled NS_AVAILABLE_MAC(10_12_2);
+@property (getter=isAutomaticCustomizeTouchBarMenuItemEnabled) BOOL automaticCustomizeTouchBarMenuItemEnabled API_AVAILABLE(macos(10.12.2));
 
 /// Show or dismiss the customization palette for the currently displayed NSTouchBars. NSApplication validates this selector against whether the current NSTouchBars are customizable and, if configured on a menu item, will standardize and localize the title. If the current system does not have Touch Bar support, the menu item will be automatically hidden.
-- (IBAction)toggleTouchBarCustomizationPalette:(nullable id)sender NS_AVAILABLE_MAC(10_12_2);
+- (IBAction)toggleTouchBarCustomizationPalette:(nullable id)sender API_AVAILABLE(macos(10.12.2));
 @end
+#endif
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTouchBarItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTouchBarItem.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBarItem.h	2019-05-29 21:44:39.000000000 -0700
@@ -9,41 +9,32 @@
 
 #import <Foundation/Foundation.h>
 
-typedef NSString * NSTouchBarItemIdentifier NS_TYPED_EXTENSIBLE_ENUM;
+typedef NSString * NSTouchBarItemIdentifier NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(ios(13.0));
 
 @class NSTouchBar, NSViewController, NSView, NSImage, NSGestureRecognizer;
 @class NSString;
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
-typedef float NSTouchBarItemPriority NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE_MAC(10_12_2);
+typedef float NSTouchBarItemPriority NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0));
 
-static const NSTouchBarItemPriority NSTouchBarItemPriorityHigh NS_AVAILABLE_MAC(10_12_2) = 1000;
-static const NSTouchBarItemPriority NSTouchBarItemPriorityNormal NS_AVAILABLE_MAC(10_12_2) = 0;
-static const NSTouchBarItemPriority NSTouchBarItemPriorityLow NS_AVAILABLE_MAC(10_12_2) = -1000;
-
-
-NS_CLASS_AVAILABLE_MAC(10_12_2)
-@interface NSTouchBarItem : NSObject <NSCoding> {
-@private
-    NSTouchBarItemIdentifier _identifier APPKIT_IVAR;
-    NSTouchBarItemPriority _visibilityPriority APPKIT_IVAR;
-    NSInteger _visibilityCount APPKIT_IVAR;
-
-#if !__OBJC2__
-    void *_touchBarItemReserved[5] __unused APPKIT_IVAR;
-#endif /* !__OBJC2__ */
-}
+static const NSTouchBarItemPriority NSTouchBarItemPriorityHigh API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0)) = 1000;
+static const NSTouchBarItemPriority NSTouchBarItemPriorityNormal API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0)) = 0;
+static const NSTouchBarItemPriority NSTouchBarItemPriorityLow API_AVAILABLE(macos(10.12.2)) API_AVAILABLE(ios(13.0)) = -1000;
 
+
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
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTrackingArea.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTrackingArea.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTrackingArea.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTrackingArea.h	2019-05-29 21:44:43.000000000 -0700
@@ -13,6 +13,7 @@
 
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 typedef NS_OPTIONS(NSUInteger, NSTrackingAreaOptions) {
     /* Type of tracking area.  You must specify one or more type from this list in the NSTrackingAreaOptions argument of -initWithRect:options:owner:userInfo: */
@@ -37,17 +38,8 @@
 }; 
 
 
-NS_CLASS_AVAILABLE(10_5, NA)
+API_AVAILABLE(macos(10.5))
 @interface NSTrackingArea : NSObject <NSCopying, NSCoding>
-{
-@private
-    NSRect _rect APPKIT_IVAR;
-    __weak id _owner APPKIT_IVAR;
-    NSDictionary * _userInfo APPKIT_IVAR;
-    NSTrackingAreaOptions _options APPKIT_IVAR;
-    NSInteger _privateFlags APPKIT_IVAR;
-    id _reserved APPKIT_IVAR;
-}
 - (instancetype)initWithRect:(NSRect)rect options:(NSTrackingAreaOptions)options owner:(nullable id)owner userInfo:(nullable NSDictionary<id, id> *)userInfo;
 @property (readonly) NSRect rect;
 @property (readonly) NSTrackingAreaOptions options;
@@ -55,4 +47,5 @@
 @property (nullable, readonly, copy) NSDictionary<id, id> *userInfo;
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTreeController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTreeController.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeController.h	2019-05-29 21:44:40.000000000 -0700
@@ -10,38 +10,12 @@
 #import <Foundation/NSIndexPath.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @class NSSortDescriptor, NSTreeNode;
 
 
-@interface NSTreeController : NSObjectController {
-    id _treeControllerReserved1 APPKIT_IVAR;
-    NSArray *_modelObservingKeyPaths APPKIT_IVAR;
-    id _treeStructureObservers APPKIT_IVAR;
-    id _arrangedObjects APPKIT_IVAR;
-    id _rootNode APPKIT_IVAR;
-    id _selectionIndexPaths APPKIT_IVAR;
-    struct __treeControllerFlags {
-        unsigned int _avoidsEmptySelection:1;
-        unsigned int _preservesSelection:1;
-        unsigned int _selectsInsertedObjects:1;
-        unsigned int _explicitlyCannotInsert:1;
-        unsigned int _explicitlyCannotInsertChild:1;
-        unsigned int _explicitlyCannotAddChild:1;
-        unsigned int _alwaysUsesMultipleValuesMarker:1;
-        unsigned int _observingThroughArrangedObjects:1;
-        unsigned int _mutatingNodes:1;
-        unsigned int _performingFetch:1;
-        unsigned int _skipSortingAfterFetch:1;
-	unsigned int _usesIdenticalComparisonOfModelObjects:1;
-        unsigned int _reservedTreeController:20;
-    } _treeControllerFlags APPKIT_IVAR;
-    NSArray *_selectedObjects APPKIT_IVAR;
-    NSString *_childrenKeyPath APPKIT_IVAR;
-    NSString *_countKeyPath APPKIT_IVAR;
-    NSString *_leafKeyPath APPKIT_IVAR;
-    NSArray *_sortDescriptors APPKIT_IVAR;
-}
+@interface NSTreeController : NSObjectController
 
 - (void)rearrangeObjects; // triggers rearranging the content objects for the user interface, including sorting (and filtering if provided by subclasses); subclasses can invoke this method if any parameter that affects the arranged objects changes
 
@@ -86,17 +60,18 @@
 - (BOOL)addSelectionIndexPaths:(NSArray<NSIndexPath *> *)indexPaths;
 - (BOOL)removeSelectionIndexPaths:(NSArray<NSIndexPath *> *)indexPaths;
 
-@property (readonly, copy) NSArray<NSTreeNode *> *selectedNodes NS_AVAILABLE_MAC(10_5);
+@property (readonly, copy) NSArray<NSTreeNode *> *selectedNodes API_AVAILABLE(macos(10.5));
 
-- (void)moveNode:(NSTreeNode *)node toIndexPath:(NSIndexPath *)indexPath NS_AVAILABLE_MAC(10_5);
-- (void)moveNodes:(NSArray<NSTreeNode *> *)nodes toIndexPath:(NSIndexPath *)startingIndexPath NS_AVAILABLE_MAC(10_5);
+- (void)moveNode:(NSTreeNode *)node toIndexPath:(NSIndexPath *)indexPath API_AVAILABLE(macos(10.5));
+- (void)moveNodes:(NSArray<NSTreeNode *> *)nodes toIndexPath:(NSIndexPath *)startingIndexPath API_AVAILABLE(macos(10.5));
 
-- (nullable NSString *)childrenKeyPathForNode:(NSTreeNode *)node NS_AVAILABLE_MAC(10_5);
-- (nullable NSString *)countKeyPathForNode:(NSTreeNode *)node NS_AVAILABLE_MAC(10_5);
-- (nullable NSString *)leafKeyPathForNode:(NSTreeNode *)node NS_AVAILABLE_MAC(10_5);
+- (nullable NSString *)childrenKeyPathForNode:(NSTreeNode *)node API_AVAILABLE(macos(10.5));
+- (nullable NSString *)countKeyPathForNode:(NSTreeNode *)node API_AVAILABLE(macos(10.5));
+- (nullable NSString *)leafKeyPathForNode:(NSTreeNode *)node API_AVAILABLE(macos(10.5));
 
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTreeNode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeNode.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTreeNode.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTreeNode.h	2019-05-29 21:44:40.000000000 -0700
@@ -10,22 +10,12 @@
 #import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @class NSIndexPath, NSSortDescriptor, NSTreeController;
 
-NS_CLASS_AVAILABLE(10_5, NA)
-@interface NSTreeNode : NSObject {
-    id _childNodesProxy APPKIT_IVAR;
-    id _representedObject APPKIT_IVAR;
-    void *_observationInfo APPKIT_IVAR;
-    id _reserved2 APPKIT_IVAR;
-    NSMutableArray *_childNodes APPKIT_IVAR;
-    __weak NSTreeNode *_parentNode APPKIT_IVAR;
-    struct __NSTreeNodeFlags {
-	unsigned int ignoreObserving:1;
-	unsigned int reserved:31;
-    } _NSTreeNodeFlags APPKIT_IVAR;
-}
+API_AVAILABLE(macos(10.5))
+@interface NSTreeNode : NSObject
 
 + (instancetype)treeNodeWithRepresentedObject:(nullable id)modelObject;
 - (instancetype)initWithRepresentedObject:(nullable id)modelObject;
@@ -46,5 +36,6 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSTypesetter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSTypesetter.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTypesetter.h	2019-05-29 21:44:40.000000000 -0700
@@ -13,14 +13,9 @@
 #import <AppKit/NSParagraphStyle.h>
 
 NS_ASSUME_NONNULL_BEGIN
+#if !TARGET_OS_IPHONE
 
-@interface NSTypesetter : NSObject {
-#if __LP64__
-    void *_reserved APPKIT_IVAR;
-#else /* __LP64__ */
-    unsigned _reserved[2] APPKIT_IVAR;
-#endif /* __LP64__ */
-}
+@interface NSTypesetter : NSObject
 
 /* Primitive typesetting methods */
 /* NSLayoutManager attributes */
@@ -106,7 +101,7 @@
 
 /* Layouts characters in characterRange for layoutManager. The method returns the actual character range that the receiving NSTypesetter processed. The layout process can be interrupted when the number of line fragments exceeds maxNumLines. Specify NSUIntegerMax for unlimited number of line fragments.
 */
-- (NSRange)layoutCharactersInRange:(NSRange)characterRange forLayoutManager:(NSLayoutManager *)layoutManager maximumNumberOfLineFragments:(NSUInteger)maxNumLines NS_AVAILABLE_MAC(10_5);
+- (NSRange)layoutCharactersInRange:(NSRange)characterRange forLayoutManager:(NSLayoutManager *)layoutManager maximumNumberOfLineFragments:(NSUInteger)maxNumLines API_AVAILABLE(macos(10.5));
 
 /* Returns the offset to be applied to the glyph in question when printing.
 */
@@ -169,15 +164,15 @@
 
 @interface NSTypesetter (NSTypesetter_Deprecated)
 - (NSTypesetterControlCharacterAction)actionForControlCharacterAtIndex:(NSUInteger)charIndex; // Deprecated. Use -layoutManager:shouldUseAction:forControlCharacterAtIndex: instead
-- (NSUInteger)getGlyphsInRange:(NSRange)glyphsRange glyphs:(null_unspecified NSGlyph *)glyphBuffer characterIndexes:(null_unspecified NSUInteger *)charIndexBuffer glyphInscriptions:(null_unspecified NSGlyphInscription *)inscribeBuffer elasticBits:(null_unspecified BOOL *)elasticBuffer bidiLevels:(null_unspecified unsigned char *)bidiLevelBuffer NS_DEPRECATED_MAC(10_3, 10_13);
+- (NSUInteger)getGlyphsInRange:(NSRange)glyphsRange glyphs:(null_unspecified NSGlyph *)glyphBuffer characterIndexes:(null_unspecified NSUInteger *)charIndexBuffer glyphInscriptions:(null_unspecified NSGlyphInscription *)inscribeBuffer elasticBits:(null_unspecified BOOL *)elasticBuffer bidiLevels:(null_unspecified unsigned char *)bidiLevelBuffer API_DEPRECATED("", macos(10.3,10.13));
 
-- (void)substituteGlyphsInRange:(NSRange)glyphRange withGlyphs:(null_unspecified NSGlyph *)glyphs  NS_DEPRECATED_MAC(10_3, 10_13);
-- (void)insertGlyph:(NSGlyph)glyph atGlyphIndex:(NSUInteger)glyphIndex characterIndex:(NSUInteger)characterIndex NS_DEPRECATED_MAC(10_3, 10_13);
-- (void)deleteGlyphsInRange:(NSRange)glyphRange NS_DEPRECATED_MAC(10_3, 10_13);
+- (void)substituteGlyphsInRange:(NSRange)glyphRange withGlyphs:(null_unspecified NSGlyph *)glyphs  API_DEPRECATED("", macos(10.3,10.13));
+- (void)insertGlyph:(NSGlyph)glyph atGlyphIndex:(NSUInteger)glyphIndex characterIndex:(NSUInteger)characterIndex API_DEPRECATED("", macos(10.3,10.13));
+- (void)deleteGlyphsInRange:(NSRange)glyphRange API_DEPRECATED("", macos(10.3,10.13));
 @end
 
+
+
+#endif // !TARGET_OS_IPHONE
 NS_ASSUME_NONNULL_END
 
-#if !__LP64__ && MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_4
-#import <AppKit/NSSimpleHorizontalTypesetter.h>
-#endif /* MAC_OS_X_VERSION_MIN_REQUIRED <= MAC_OS_X_VERSION_10_4 */
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSUserActivity.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserActivity.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSUserActivity.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserActivity.h	2019-05-29 21:44:43.000000000 -0700
@@ -10,20 +10,18 @@
 #import <AppKit/NSResponder.h>
 #import <AppKit/NSDocument.h>
 
-
 #if __OBJC2__
 #define NS_USER_ACTIVITY_SUPPORTED 1
-#else
-#define NS_USER_ACTIVITY_SUPPORTED 0
 #endif
 
 #if NS_USER_ACTIVITY_SUPPORTED
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @protocol NSUserActivityRestoring <NSObject>
 /* This method exists to be overridden and will be called from the main thread. It will be called on any objects passed to the restorationHandler given to application:continueUserActivity:restorationHandler: below. You should use the state in the userInfo to restore the object. On OS X, activities managed by NSDocument can be restored automatically, if NO is returned from application:continueActivity:restorationHandler: (or it is unimplemented). In this situation, the document will be opened via -[NSDocumentController openDocumentWithContentsOfURL:display:completionHandler:], and will have restoreUserActivityState: called on it. */
-- (void)restoreUserActivityState:(NSUserActivity *)userActivity NS_AVAILABLE_MAC(10_10);
+- (void)restoreUserActivityState:(NSUserActivity *)userActivity API_AVAILABLE(macos(10.10));
 @end
 
 @interface NSResponder (NSUserActivity) <NSUserActivityRestoring>
@@ -39,10 +37,10 @@
  
  This property is KVO observable.
  */
-@property (nullable, strong) NSUserActivity *userActivity NS_AVAILABLE_MAC(10_10);
+@property (nullable, strong) NSUserActivity *userActivity API_AVAILABLE(macos(10.10));
 
 /* This method exists to be overridden and will be called from the main thread. You should save any state representing the user's activity into the NSUserActivity's userInfo via its -addUserInfoEntriesFromDictionary method. When the state is out of date, you should mark the userActivity as needing to save via the needsSave property, and your override will be invoked again at an appropriate time. */
-- (void)updateUserActivityState:(NSUserActivity *)userActivity NS_AVAILABLE_MAC(10_10);
+- (void)updateUserActivityState:(NSUserActivity *)userActivity API_AVAILABLE(macos(10.10));
 
 @end
 
@@ -55,17 +53,18 @@
 
  If there is a CFBundleDocumentTypes entry for the document's type with a NSUbiquitousDocumentUserActivityType key, AppKit/UIKIt will automatically create an NSUserActivity with the given activityType when the document is ubiquitous. When it is non-ubiquitous, the userActivity will be nil. Note that userActivity is KVO observable, in case the userActivity is being shared with other objects that need to be kept in sync as the document moves into and out of iCloud.
  */
-@property (nullable, strong) NSUserActivity *userActivity NS_AVAILABLE_MAC(10_10);
+@property (nullable, strong) NSUserActivity *userActivity API_AVAILABLE(macos(10.10));
 
 /* On OS X, The default implementation of this will put the fileURL into the userInfo with the NSUserActivityDocumentURLKey. NSDocument will automatically call needsSave on the userActivity when the fileURL changes. */
-- (void)updateUserActivityState:(NSUserActivity *)activity NS_AVAILABLE_MAC(10_10);
+- (void)updateUserActivityState:(NSUserActivity *)activity API_AVAILABLE(macos(10.10));
 
 @end
 
 
 /* When NSUbiquitousDocumentUserActivityType is present in a CFBundleDocumentTypes entry, AppKit will automatically create an NSUserActivity for documents in iCloud, using the given activityType. */
-APPKIT_EXTERN NSString * const NSUserActivityDocumentURLKey NS_AVAILABLE_MAC(10_10);
+APPKIT_EXTERN NSString * const NSUserActivityDocumentURLKey API_AVAILABLE(macos(10.10));
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
 #endif
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSUserDefaultsController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserDefaultsController.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSUserDefaultsController.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserDefaultsController.h	2019-05-29 21:44:39.000000000 -0700
@@ -10,24 +10,11 @@
 
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @class NSUserDefaults;
 
-@interface NSUserDefaultsController : NSController {
-@private
-#if !__LP64__    
-    void *_reserved3 APPKIT_IVAR;
-    void *_reserved4 APPKIT_IVAR;
-#endif
-    NSUserDefaults *_defaults APPKIT_IVAR;
-    NSMutableDictionary *_valueBuffer APPKIT_IVAR;
-    NSDictionary *_initialValues APPKIT_IVAR;
-    struct __userDefaultsControllerFlags {
-        unsigned int _sharedInstance:1;
-        unsigned int _appliesImmediately:1;
-        unsigned int _reservedUserDefaultsController:30;
-    } _userDefaultsControllerFlags APPKIT_IVAR;
-}
+@interface NSUserDefaultsController : NSController
 
 @property (class, readonly, strong) NSUserDefaultsController *sharedUserDefaultsController;
 
@@ -49,5 +36,6 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSUserInterfaceCompression.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSUserInterfaceCompression.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceCompression.h	2019-05-29 21:44:40.000000000 -0700
@@ -11,12 +11,10 @@
 #import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
-NS_CLASS_AVAILABLE_MAC(10_13)
-@interface NSUserInterfaceCompressionOptions : NSObject <NSCopying, NSCoding> {
-    NSSet *_identifiers APPKIT_IVAR;
-}
-
+API_AVAILABLE(macos(10.13))
+@interface NSUserInterfaceCompressionOptions : NSObject <NSCopying, NSCoding>
 /*
  Returns an option with an empty set of identifiers. This represents the absence of any options.
  */
@@ -119,5 +117,6 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSUserInterfaceItemIdentification.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceItemIdentification.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSUserInterfaceItemIdentification.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceItemIdentification.h	2019-05-29 21:44:41.000000000 -0700
@@ -9,6 +9,7 @@
 #import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 typedef NSString * NSUserInterfaceItemIdentifier NS_TYPED_EXTENSIBLE_ENUM;
 
@@ -16,14 +17,15 @@
 @protocol NSUserInterfaceItemIdentification
 @required
 
-/* A string that identifies this user interface item. The value can be set in Interface Builder.  If not set in Interface Builder, it will be automatically set to a value unique within the nib file when loaded from the nib. It should be set to a unique value on NSViews when they are intended to be used inside a view-based NSTableView. Identifiers should be unique per-window. For programmatically created user interface items, you would typically set this value in code after creating a control but before adding it to a window. You may also want to set an identifier on a window, after creating it programmatically, to identify the window easily when it is reopened. You should not change the identifier after a control is added to a window. Identifiers beginning with an underscore are reserved for the system.  In framework classes that implement this protocol, the accessor methods are not intended to be overridden.
+/* A string that identifies this user interface item.  The value can be set in Interface Builder.  If not set in Interface Builder, it will be automatically set to a value unique within the nib file when loaded from the nib.  It should be set to a unique value on NSViews when they are intended to be used inside a view-based NSTableView.  Identifiers should be unique per-window.  For programmatically created user interface items, you would typically set this value in code after creating a view but before adding it to a window.  You may also want to set an identifier on a window, after creating it programmatically, to identify the window easily when it is reopened.  You should not change the identifier after a view is added to a window.  Identifiers beginning with an underscore are reserved for the system.  In framework classes that implement this protocol, the accessor methods are not intended to be overridden.
 
 To help avoid collision of identifiers, it is recommended that identifiers use the same prefix as is used for the framework or application.  For example, identifiers for standard AppKit interface items, such as the open panel, will begin with "NS".
 
 The slash '/', backslash '\', and colon ':' characters are reserved and should not be used in identifiers.
- */
+*/
 @property (nullable, copy) NSUserInterfaceItemIdentifier identifier;
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSUserInterfaceItemSearching.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceItemSearching.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSUserInterfaceItemSearching.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceItemSearching.h	2019-05-29 21:44:40.000000000 -0700
@@ -10,6 +10,7 @@
 #import <AppKit/NSApplication.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @protocol NSUserInterfaceItemSearching <NSObject>
 
@@ -42,18 +43,19 @@
 
 /* Register an an object that conforms to NSUserInterfaceItemSearching with the application.  You can register as many as you like.  If you register the same instance more than once the subsequent registrations are ignored
  */
-- (void)registerUserInterfaceItemSearchHandler:(id<NSUserInterfaceItemSearching>)handler NS_AVAILABLE_MAC(10_6);
+- (void)registerUserInterfaceItemSearchHandler:(id<NSUserInterfaceItemSearching>)handler API_AVAILABLE(macos(10.6));
 
 /* Unregister an object that conforms to NSUserInterfaceItemSearching with the application.  If you unregister the same instance more than once the subsequent registrations are ignored. Also, unregistering an instance that was never registered is a NOP.
  */
-- (void)unregisterUserInterfaceItemSearchHandler:(id<NSUserInterfaceItemSearching>)handler NS_AVAILABLE_MAC(10_6);
+- (void)unregisterUserInterfaceItemSearchHandler:(id<NSUserInterfaceItemSearching>)handler API_AVAILABLE(macos(10.6));
 
 /* returns YES if searchString matches the supplied range of stringToBeSearched according to Spotlight for Help default matching rules  
  * if found range is non null then the matching range is returned in it 
  */
-- (BOOL)searchString:(NSString *)searchString inUserInterfaceItemString:(NSString *)stringToSearch searchRange:(NSRange)searchRange foundRange:(nullable NSRange *)foundRange NS_AVAILABLE_MAC(10_6);
+- (BOOL)searchString:(NSString *)searchString inUserInterfaceItemString:(NSString *)stringToSearch searchRange:(NSRange)searchRange foundRange:(nullable NSRange *)foundRange API_AVAILABLE(macos(10.6));
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSUserInterfaceLayout.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceLayout.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSUserInterfaceLayout.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceLayout.h	2019-05-29 21:44:43.000000000 -0700
@@ -7,6 +7,8 @@
 
 #import <AppKit/AppKitDefines.h>
 
+API_UNAVAILABLE_BEGIN(ios)
+
 typedef NS_ENUM(NSInteger, NSUserInterfaceLayoutDirection) {
     NSUserInterfaceLayoutDirectionLeftToRight = 0,
     NSUserInterfaceLayoutDirectionRightToLeft = 1
@@ -15,4 +17,6 @@
 typedef NS_ENUM(NSInteger, NSUserInterfaceLayoutOrientation) {
     NSUserInterfaceLayoutOrientationHorizontal = 0,
     NSUserInterfaceLayoutOrientationVertical = 1
-} NS_ENUM_AVAILABLE_MAC(10_9);
+} API_AVAILABLE(macos(10.9));
+
+API_UNAVAILABLE_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSUserInterfaceValidation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceValidation.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSUserInterfaceValidation.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSUserInterfaceValidation.h	2019-05-29 21:44:40.000000000 -0700
@@ -66,6 +66,7 @@
 
 /* Protocol implemented by validated objects */
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @protocol NSValidatedUserInterfaceItem
 @property (readonly, nullable) SEL action;
@@ -77,4 +78,5 @@
 - (BOOL)validateUserInterfaceItem:(id <NSValidatedUserInterfaceItem>)item;
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSView.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h	2019-05-29 21:44:42.000000000 -0700
@@ -22,6 +22,7 @@
 #import <AppKit/NSUserInterfaceLayout.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @class NSBitmapImageRep, NSCursor, NSDraggingSession, NSGestureRecognizer, NSGraphicsContext, NSImage, NSScrollView, NSTextInputContext, NSWindow, NSAttributedString;
 @class CIFilter, CALayer, NSScreen, NSShadow, NSTrackingArea;
@@ -55,8 +56,8 @@
     // Resize the layer and redraw the view to the layer when the view's size changes. This will be done just once at the beginning of a resize animation, not at each frame of the animation. Affected parts of the layer will also be redrawn when the view is marked as needing display. (This mode is a superset of NSViewLayerContentsRedrawOnSetNeedsDisplay.)
     NSViewLayerContentsRedrawBeforeViewResize = 3,
     // When a view is resized, the layer contents will be redrawn once and the contents will crossfade from the old value to the new value. Use this in conjunction with the layerContentsPlacement to get a nice crossfade animation for complex layer-backed views that can't correctly update on each step of the animation
-    NSViewLayerContentsRedrawCrossfade NS_ENUM_AVAILABLE_MAC(10_9) = 4
-} NS_ENUM_AVAILABLE_MAC(10_6);
+    NSViewLayerContentsRedrawCrossfade API_AVAILABLE(macos(10.9)) = 4
+} API_AVAILABLE(macos(10.6));
 
 typedef NS_ENUM(NSInteger, NSViewLayerContentsPlacement) {
     NSViewLayerContentsPlacementScaleAxesIndependently      =  0,
@@ -71,64 +72,15 @@
     NSViewLayerContentsPlacementBottomLeft                  =  9,
     NSViewLayerContentsPlacementLeft                        = 10,
     NSViewLayerContentsPlacementTopLeft                     = 11
-} NS_ENUM_AVAILABLE_MAC(10_6);
-
-typedef struct __VFlags {
-    unsigned int aboutToResize:1;
-    unsigned int isOpaque:1;
-    unsigned int unused3:5;
-    unsigned int hasNotMessedWithIsFlipped:1;
-    unsigned int ignoreHitTest:1;
-    unsigned int specialArchiving:1;
-    unsigned int needsDisplayForBounds:1;
-    unsigned int isFlipped:1;
-    unsigned int removingWithoutInvalidation:1;
-    unsigned int needsBoundsChangeNote:1;
-    unsigned int boundsChangeNotesSuspended:1;
-    unsigned int unused2:1;
-    unsigned int needsFrameChangeNote:1;
-    unsigned int frameChangeNotesSuspended:1;
-    unsigned int canDrawSubviewsIntoLayer:1;
-    unsigned int allowsVibrancy:2;
-    unsigned int needsDisplay:1;
-    unsigned int unused1:1;
-    unsigned int autoresizeSubviews:1;
-    unsigned int autosizing:6;
-    unsigned int rotatedOrScaledFromBase:1;
-    unsigned int rotatedFromBase:1;
-} _VFlags;
+} API_AVAILABLE(macos(10.6));
 
 typedef NSInteger NSTrackingRectTag;
 typedef NSInteger NSToolTipTag;
 
-@class _NSViewAuxiliary;
-
 @interface NSView : NSResponder <NSAnimatablePropertyContainer, NSUserInterfaceItemIdentification, NSDraggingDestination, NSAppearanceCustomization, NSAccessibilityElement, NSAccessibility>
-{
-    /* All instance variables are private */
-    NSRect              _frame APPKIT_IVAR;
-    NSRect              _bounds APPKIT_IVAR;
-    __kindof NSView    *_superview APPKIT_IVAR;
-    NSArray<__kindof NSView *> *_subviews APPKIT_IVAR;
-    NSWindow           *_window APPKIT_IVAR;
-    id                  _unused_was_gState APPKIT_IVAR;
-    id                  _frameMatrix APPKIT_IVAR;
-    CALayer             *_layer APPKIT_IVAR;
-    id     	        _dragTypes APPKIT_IVAR;
-    _NSViewAuxiliary    *_viewAuxiliary APPKIT_IVAR;
-    _VFlags     	_vFlags APPKIT_IVAR;
-    struct __VFlags2 {
-        unsigned int nextKeyViewRefCount:14;
-        unsigned int previousKeyViewRefCount:14;
-        unsigned int isVisibleRect:1;
-        unsigned int hasToolTip:1;
-        unsigned int cachedIsFlipped:1;
-        unsigned int menuWasSet:1;
-    } _vFlags2 APPKIT_IVAR;
-}
 
 - (instancetype)initWithFrame:(NSRect)frameRect NS_DESIGNATED_INITIALIZER;
-- (nullable instancetype)initWithCoder:(NSCoder *)decoder NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
 @property (nullable, readonly, assign) NSWindow *window;
 @property (nullable, readonly, assign) NSView *superview;
@@ -139,15 +91,15 @@
 @property (getter=isHidden) BOOL hidden;
 @property (getter=isHiddenOrHasHiddenAncestor, readonly) BOOL hiddenOrHasHiddenAncestor;
 
-- (void)getRectsBeingDrawn:(const NSRect * __nullable * __nullable)rects count:(nullable NSInteger *)count;
+- (void)getRectsBeingDrawn:(const NSRect * _Nullable * _Nullable)rects count:(nullable NSInteger *)count;
 - (BOOL)needsToDrawRect:(NSRect)rect;
 @property (readonly) BOOL wantsDefaultClipping;
-- (void)viewDidHide NS_AVAILABLE_MAC(10_5);
-- (void)viewDidUnhide NS_AVAILABLE_MAC(10_5);
+- (void)viewDidHide API_AVAILABLE(macos(10.5));
+- (void)viewDidUnhide API_AVAILABLE(macos(10.5));
 
 - (void)addSubview:(NSView *)view;
 - (void)addSubview:(NSView *)view positioned:(NSWindowOrderingMode)place relativeTo:(nullable NSView *)otherView;
-- (void)sortSubviewsUsingFunction:(NSComparisonResult (NS_NOESCAPE *)(__kindof NSView *, __kindof NSView *,  void * __nullable))compare context:(nullable void *)context;
+- (void)sortSubviewsUsingFunction:(NSComparisonResult (NS_NOESCAPE *)(__kindof NSView *, __kindof NSView *,  void * _Nullable))compare context:(nullable void *)context;
 
 /* NOTE: In general, it is good practice to call 'super' for the viewWill* and viewDid* methods. Some AppKit subclasses, such as NSTableView, depend on this behavior, and calling super is required for things to work properly.
  */
@@ -162,7 +114,7 @@
 - (void)removeFromSuperview;
 - (void)replaceSubview:(NSView *)oldView with:(NSView *)newView;
 - (void)removeFromSuperviewWithoutNeedingDisplay;
-- (void)viewDidChangeBackingProperties NS_AVAILABLE_MAC(10_7); // available in 10.7.4
+- (void)viewDidChangeBackingProperties API_AVAILABLE(macos(10.7)); // available in 10.7.4
 
 @property BOOL postsFrameChangedNotifications;
 
@@ -175,7 +127,7 @@
 - (void)setFrameSize:(NSSize)newSize;
 @property NSRect frame;
 @property CGFloat frameRotation;
-@property CGFloat frameCenterRotation NS_AVAILABLE_MAC(10_5);
+@property CGFloat frameCenterRotation API_AVAILABLE(macos(10.5));
 
 - (void)setBoundsOrigin:(NSPoint)newOrigin;
 - (void)setBoundsSize:(NSSize)newSize;
@@ -202,40 +154,40 @@
 
 /* Uses NSIntegralRectWithOptions() to produce a backing store pixel aligned rectangle from the given input rectangle in local view coordinates.
  */
-- (NSRect)backingAlignedRect:(NSRect)rect options:(NSAlignmentOptions)options NS_AVAILABLE_MAC(10_7);
+- (NSRect)backingAlignedRect:(NSRect)rect options:(NSAlignmentOptions)options API_AVAILABLE(macos(10.7));
 - (NSRect)centerScanRect:(NSRect)rect;
 
 /* New methods for converting to and from backing store pixels */
 
-- (NSPoint)convertPointToBacking:(NSPoint)point NS_AVAILABLE_MAC(10_7);
-- (NSPoint)convertPointFromBacking:(NSPoint)point NS_AVAILABLE_MAC(10_7);
-- (NSSize)convertSizeToBacking:(NSSize)size NS_AVAILABLE_MAC(10_7);
-- (NSSize)convertSizeFromBacking:(NSSize)size NS_AVAILABLE_MAC(10_7);
-- (NSRect)convertRectToBacking:(NSRect)rect NS_AVAILABLE_MAC(10_7);
-- (NSRect)convertRectFromBacking:(NSRect)rect NS_AVAILABLE_MAC(10_7);
+- (NSPoint)convertPointToBacking:(NSPoint)point API_AVAILABLE(macos(10.7));
+- (NSPoint)convertPointFromBacking:(NSPoint)point API_AVAILABLE(macos(10.7));
+- (NSSize)convertSizeToBacking:(NSSize)size API_AVAILABLE(macos(10.7));
+- (NSSize)convertSizeFromBacking:(NSSize)size API_AVAILABLE(macos(10.7));
+- (NSRect)convertRectToBacking:(NSRect)rect API_AVAILABLE(macos(10.7));
+- (NSRect)convertRectFromBacking:(NSRect)rect API_AVAILABLE(macos(10.7));
 
 /* Use these methods to transform geometry between a view's interior (bounds) coordinate space and its layer's interior coordinate space.  The layer's space is virtual, and doesn't take into account the layer's contentsScale setting.  For conversion between view space and layer pixels, use -convert(Point/Size/Rect)(To/From)Backing: instead.
 */
-- (NSPoint)convertPointToLayer:(NSPoint)point NS_AVAILABLE_MAC(10_7);
-- (NSPoint)convertPointFromLayer:(NSPoint)point NS_AVAILABLE_MAC(10_7);
-- (NSSize)convertSizeToLayer:(NSSize)size NS_AVAILABLE_MAC(10_7);
-- (NSSize)convertSizeFromLayer:(NSSize)size NS_AVAILABLE_MAC(10_7);
-- (NSRect)convertRectToLayer:(NSRect)rect NS_AVAILABLE_MAC(10_7);
-- (NSRect)convertRectFromLayer:(NSRect)rect NS_AVAILABLE_MAC(10_7);
+- (NSPoint)convertPointToLayer:(NSPoint)point API_AVAILABLE(macos(10.7));
+- (NSPoint)convertPointFromLayer:(NSPoint)point API_AVAILABLE(macos(10.7));
+- (NSSize)convertSizeToLayer:(NSSize)size API_AVAILABLE(macos(10.7));
+- (NSSize)convertSizeFromLayer:(NSSize)size API_AVAILABLE(macos(10.7));
+- (NSRect)convertRectToLayer:(NSRect)rect API_AVAILABLE(macos(10.7));
+- (NSRect)convertRectFromLayer:(NSRect)rect API_AVAILABLE(macos(10.7));
 
 /* Reports whether AppKit may invoke the view's -drawRect: method on a background thread, where it would otherwise be invoked on the main thread.  Defaults to NO.
 */
-@property BOOL canDrawConcurrently NS_AVAILABLE_MAC(10_6);
+@property BOOL canDrawConcurrently API_AVAILABLE(macos(10.6));
 
 /* Sets whether AppKit may invoke the view's -drawRect: method on a background thread, where it would otherwise be invoked on the main thread.  Defaults to NO for most kinds of views.  May be set to YES to enable threaded drawing for a particular view instance.  The view's window must also have its "allowsConcurrentViewDrawing" property set to YES (the default) for threading of view drawing to actually take place. */
 
-@property (readonly) BOOL canDraw NS_DEPRECATED_MAC(10_0, 10_14, "If a view needs display, -drawRect: or -updateLayer will be called automatically when the view is able to draw.  To check whether a view is in a window, call -window.  To check whether a view is hidden, call -isHiddenOrHasHiddenAncestor.");
+@property (readonly) BOOL canDraw API_DEPRECATED("If a view needs display, -drawRect: or -updateLayer will be called automatically when the view is able to draw.  To check whether a view is in a window, call -window.  To check whether a view is hidden, call -isHiddenOrHasHiddenAncestor.", macos(10.0,10.14));
 - (void)setNeedsDisplayInRect:(NSRect)invalidRect;
 @property BOOL needsDisplay;
-- (void)lockFocus NS_DEPRECATED_MAC(10_0, 10_14, "To draw, subclass NSView and implement -drawRect:; AppKit's automatic deferred display mechanism will call -drawRect: as necessary to display the view.");
-- (void)unlockFocus NS_DEPRECATED_MAC(10_0, 10_14, "To draw, subclass NSView and implement -drawRect:; AppKit's automatic deferred display mechanism will call -drawRect: as necessary to display the view.");
-- (BOOL)lockFocusIfCanDraw NS_DEPRECATED_MAC(10_0, 10_14, "To draw, subclass NSView and implement -drawRect:; AppKit's automatic deferred display mechanism will call -drawRect: as necessary to display the view.");
-- (BOOL)lockFocusIfCanDrawInContext:(NSGraphicsContext *)context NS_DEPRECATED_MAC(10_4, 10_13, "Use -[NSView displayRectIgnoringOpacity:inContext:] to draw a view subtree into a graphics context.");
+- (void)lockFocus API_DEPRECATED("To draw, subclass NSView and implement -drawRect:; AppKit's automatic deferred display mechanism will call -drawRect: as necessary to display the view.", macos(10.0,10.14));
+- (void)unlockFocus API_DEPRECATED("To draw, subclass NSView and implement -drawRect:; AppKit's automatic deferred display mechanism will call -drawRect: as necessary to display the view.", macos(10.0,10.14));
+- (BOOL)lockFocusIfCanDraw API_DEPRECATED("To draw, subclass NSView and implement -drawRect:; AppKit's automatic deferred display mechanism will call -drawRect: as necessary to display the view.", macos(10.0,10.14));
+- (BOOL)lockFocusIfCanDrawInContext:(NSGraphicsContext *)context API_DEPRECATED("Use -[NSView displayRectIgnoringOpacity:inContext:] to draw a view subtree into a graphics context.", macos(10.4,10.13));
 @property (class, readonly, nullable, strong) NSView *focusView;
 @property (readonly) NSRect visibleRect;
 
@@ -251,14 +203,14 @@
 
 - (nullable NSBitmapImageRep *)bitmapImageRepForCachingDisplayInRect:(NSRect)rect;
 - (void)cacheDisplayInRect:(NSRect)rect toBitmapImageRep:(NSBitmapImageRep *)bitmapImageRep;
-- (void)viewWillDraw NS_AVAILABLE_MAC(10_5);
+- (void)viewWillDraw API_AVAILABLE(macos(10.5));
 
 - (void)scrollPoint:(NSPoint)point;
 - (BOOL)scrollRectToVisible:(NSRect)rect;
 - (BOOL)autoscroll:(NSEvent *)event;
 - (NSRect)adjustScroll:(NSRect)newVisible;
-- (void)scrollRect:(NSRect)rect by:(NSSize)delta NS_DEPRECATED_MAC(10_0, 10_14, "Use NSScrollView to achieve scrolling views.");
-- (void)translateRectsNeedingDisplayInRect:(NSRect)clipRect by:(NSSize)delta NS_AVAILABLE_MAC(10_5);
+- (void)scrollRect:(NSRect)rect by:(NSSize)delta API_DEPRECATED("Use NSScrollView to achieve scrolling views.", macos(10.0,10.14));
+- (void)translateRectsNeedingDisplayInRect:(NSRect)clipRect by:(NSSize)delta API_AVAILABLE(macos(10.5));
 
 - (nullable NSView *)hitTest:(NSPoint)point;
 - (BOOL)mouse:(NSPoint)point inRect:(NSRect)rect;
@@ -271,11 +223,11 @@
 @property (readonly) BOOL mouseDownCanMoveWindow;
 
 /* Deprecated in favor of allowedTouchTypes. Return YES if allowedTouchTypes includes NSTouchTypeMaskIndirect */
-@property BOOL acceptsTouchEvents NS_DEPRECATED_MAC(10_6, 10_12_2, "Use allowedTouchTypes instead");
+@property BOOL acceptsTouchEvents API_DEPRECATED("Use allowedTouchTypes instead", macos(10.6,10.12.2));
 
 /* In some cases, the user may rest a thumb or other touch on the device. By default, these touches are not delivered and are not included in the event's set of touches. Touches may transition in and out of resting at any time. Unless the view wants restingTouches, began / ended events are simlulated as touches transition from resting to active and vice versa.
 */
-@property BOOL wantsRestingTouches NS_AVAILABLE_MAC(10_6);
+@property BOOL wantsRestingTouches API_AVAILABLE(macos(10.6));
 
 - (void)addCursorRect:(NSRect)rect cursor:(NSCursor *)object;
 - (void)removeCursorRect:(NSRect)rect cursor:(NSCursor *)object;
@@ -285,57 +237,61 @@
 - (NSTrackingRectTag)addTrackingRect:(NSRect)rect owner:(id)owner userData:(nullable void *)data assumeInside:(BOOL)flag;
 - (void)removeTrackingRect:(NSTrackingRectTag)tag;
 
-- (CALayer *)makeBackingLayer NS_AVAILABLE_MAC(10_6);
+- (CALayer *)makeBackingLayer API_AVAILABLE(macos(10.6));
 
 /* Get and set how the layer should redraw when resizing and redisplaying. Prior to 10.8, the default value was always set to NSViewLayerContentsRedrawDuringViewResize when an AppKit managed layer was created. In 10.8 and higher, the value is initialized to the appropriate thing for each individual AppKit view. Generally, the default value is NSViewLayerContentsRedrawOnSetNeedsDisplay if the view responds YES to -wantsUpdateLayer. Otherwise, the value is usually NSViewLayerContentsRedrawDuringViewResize, indicating that the view needs to redraw on each step of an animation via a setFrame: change. On 10.8, the value is not encoded by the view.
 */
-@property NSViewLayerContentsRedrawPolicy layerContentsRedrawPolicy NS_AVAILABLE_MAC(10_6);
+@property NSViewLayerContentsRedrawPolicy layerContentsRedrawPolicy API_AVAILABLE(macos(10.6));
 
-@property NSViewLayerContentsPlacement layerContentsPlacement NS_AVAILABLE_MAC(10_6);
+@property NSViewLayerContentsPlacement layerContentsPlacement API_AVAILABLE(macos(10.6));
 
 /* Indicates if this view should be a "Layer Backed View". When layer backed, all subviews will subsequently also have a layer set on them (however, wantsLayer will only be YES on views that have had it explicitly set). Contents for a layer are specified in one of two ways: if -wantsUpdateLayer returns YES, then one can directly update the layer's contents (or other properties) in -updateLayer. If -wantsUpdateLayer returns NO, then the layer's contents is filled with whatever is drawn by -drawRect:
  */
-@property BOOL wantsLayer NS_AVAILABLE_MAC(10_5);
+@property BOOL wantsLayer API_AVAILABLE(macos(10.5));
 
 /* Get and set the CALayer for this view. The layer is not encoded by the view.
  */
-@property (nullable, strong) CALayer *layer NS_AVAILABLE_MAC(10_5);
+@property (nullable, strong) CALayer *layer API_AVAILABLE(macos(10.5));
 
 /* Layer Backed Views: Return YES if this view supports directly setting the layer properties (such as the contents and backgroundColor) as opposed to filling in the contents with a drawRect: implementation. Most AppKit controls return YES if there is no subclassing involved that would alter the drawing appearance. It will return NO for views that do have subclassing that AppKit does not know about (such as, overriding drawRect:, or other drawing methods).
  */
-@property (readonly) BOOL wantsUpdateLayer NS_AVAILABLE_MAC(10_8);
+@property (readonly) BOOL wantsUpdateLayer API_AVAILABLE(macos(10.8));
 
 /* Layer Backed Views: If the view responds YES to wantsUpdateLayer, then updateLayer will be called as opposed to drawRect:. This method should be used for better performance; it is faster to directly set the layer.contents with a shared image and inform it how to stretch with the layer.contentsCenter property instead of drawing into a context with drawRect:. In general, one should also set the layerContentsRedrawPolicy to an appropriate value in the init method (frequently NSViewLayerContentsRedrawOnSetNeedsDisplay is desired). To signal a refresh of the layer contents, one will then call [view setNeedsDisplay:YES], and -updateLayer will be lazily called when the layer needs its contents. One should not alter geometry or add/remove subviews (or layers) during this method. To add subviews (or layers) use -layout. -layout will still be called even if autolayout is not enabled, and wantsUpdateLayer returns YES.
  */
-- (void)updateLayer NS_AVAILABLE_MAC(10_8);
+- (void)updateLayer API_AVAILABLE(macos(10.8));
 
 /* When canDrawSubviewsIntoLayer is set to YES, and the view is layer-backed (either explicitly with -wantsLayer=YES, or by having a parent view that is layer-backed), the layer will draw all subviews into this view's layer, and each subview will not get an individual layer (the exception to this is a subview which has wantsLayer explicitly set to YES). This is useful for layer-backing a complex set of views that can not be refactored to take advantage of proper resizing and -wantsUpdateLayer==YES. If canDrawSubviewsIntoLayer is YES, the value returned from wantsUpdateLayer will be ignored, and the layer will always have drawRect: invoked to get the layer's contents. The default value is NO. NOTE: These methods should NOT be overridden, and the setter should always be used.
  */
-@property BOOL canDrawSubviewsIntoLayer NS_AVAILABLE_MAC(10_9);
+@property BOOL canDrawSubviewsIntoLayer API_AVAILABLE(macos(10.9));
+
+- (void)layoutSubtreeIfNeeded API_AVAILABLE(macos(10.7));
+- (void)layout API_AVAILABLE(macos(10.7));
+@property BOOL needsLayout API_AVAILABLE(macos(10.7));
 
-@property CGFloat alphaValue NS_AVAILABLE_MAC(10_5);
+@property CGFloat alphaValue API_AVAILABLE(macos(10.5));
 
 /* If you have set a custom layer on your view, and it (or one of its sublayers) uses CIFilters, you should set this. You do not need to set this if you are using the backgroundFilters, compositingFilter, or contentFilters properties below. See the release notes for more information.
  */
-@property BOOL layerUsesCoreImageFilters NS_AVAILABLE_MAC(10_9);
+@property BOOL layerUsesCoreImageFilters API_AVAILABLE(macos(10.9));
 
-@property (copy) NSArray<__kindof CIFilter *> *backgroundFilters NS_AVAILABLE_MAC(10_5);
+@property (copy) NSArray<__kindof CIFilter *> *backgroundFilters API_AVAILABLE(macos(10.5));
 
-@property (nullable, strong) CIFilter *compositingFilter NS_AVAILABLE_MAC(10_5);
+@property (nullable, strong) CIFilter *compositingFilter API_AVAILABLE(macos(10.5));
 
-@property (copy) NSArray<__kindof CIFilter *> *contentFilters NS_AVAILABLE_MAC(10_5);
+@property (copy) NSArray<__kindof CIFilter *> *contentFilters API_AVAILABLE(macos(10.5));
 
-@property (nullable, copy) NSShadow *shadow NS_AVAILABLE_MAC(10_5);
+@property (nullable, copy) NSShadow *shadow API_AVAILABLE(macos(10.5));
 
 /* The following methods are meant to be invoked, and probably don't need to be overridden
 */
-- (void)addTrackingArea:(NSTrackingArea *)trackingArea NS_AVAILABLE_MAC(10_5);
-- (void)removeTrackingArea:(NSTrackingArea *)trackingArea NS_AVAILABLE_MAC(10_5);
-@property (readonly, copy) NSArray<NSTrackingArea *> *trackingAreas NS_AVAILABLE_MAC(10_5);
+- (void)addTrackingArea:(NSTrackingArea *)trackingArea API_AVAILABLE(macos(10.5));
+- (void)removeTrackingArea:(NSTrackingArea *)trackingArea API_AVAILABLE(macos(10.5));
+@property (readonly, copy) NSArray<NSTrackingArea *> *trackingAreas API_AVAILABLE(macos(10.5));
 
 /* updateTrackingAreas should be overridden to remove out of date tracking areas and add recomputed tracking areas, and should call super.
 */
-- (void)updateTrackingAreas NS_AVAILABLE_MAC(10_5);
+- (void)updateTrackingAreas API_AVAILABLE(macos(10.5));
 
 @property BOOL postsBoundsChangedNotifications;
 
@@ -350,7 +306,7 @@
  * \param menu The contextual menu that is being opened on the view
  * \param event The event that caused the menu to open.
  */
-- (void)willOpenMenu:(NSMenu *)menu withEvent:(NSEvent *)event NS_AVAILABLE_MAC(10_11);
+- (void)willOpenMenu:(NSMenu *)menu withEvent:(NSEvent *)event API_AVAILABLE(macos(10.11));
 
 /*!
  * A contextual menu shown from the receiving view has been closed. This is only called if the menu had been opened and the view previously received \c -willOpenMenu:withEvent:.
@@ -358,7 +314,7 @@
  * \param menu The contextual menu that was open on the view
  * \param event The event that caused the menu to close. This may be nil if there is no specific event that triggered the closing.
  */
-- (void)didCloseMenu:(NSMenu *)menu withEvent:(nullable NSEvent *)event NS_AVAILABLE_MAC(10_11);
+- (void)didCloseMenu:(NSMenu *)menu withEvent:(nullable NSEvent *)event API_AVAILABLE(macos(10.11));
 
 @property (nullable, copy) NSString *toolTip;
 - (NSToolTipTag)addToolTipRect:(NSRect)rect owner:(id)owner userData:(nullable void *)data;
@@ -386,12 +342,12 @@
 @property (readonly) NSRect rectPreservedDuringLiveResize;
 
 /* On return from -getRectsExposedDuringLiveResize, exposedRects indicates the parts of the view that are newly exposed (at most 4 rects).  *count indicates how many rects are in the exposedRects list */
-- (void)getRectsExposedDuringLiveResize:(NSRect[__nonnull 4])exposedRects count:(NSInteger *)count;
+- (void)getRectsExposedDuringLiveResize:(NSRect[_Nonnull 4])exposedRects count:(NSInteger *)count;
 
 /* Text Input */
 /* Returns NSTextInputContext object for the receiver. Returns nil if the receiver doesn't conform to NSTextInputClient protocol.
  */
-@property (nullable, readonly, strong) NSTextInputContext *inputContext NS_AVAILABLE_MAC(10_6);
+@property (nullable, readonly, strong) NSTextInputContext *inputContext API_AVAILABLE(macos(10.6));
 
 /* Return the complete rect of the most appropriate content grouping at the specified location. For example, if your content is divided into three columns, return the entire rect of the column that contains the location. NSScrollView will attempt to magnify such that the width fits inside the scroll view while remaining within the minMagnification, maxMagnification range.
  
@@ -399,36 +355,36 @@
  
  Return NSZeroRect for the default behavior.
  */
-- (NSRect)rectForSmartMagnificationAtPoint:(NSPoint)location inRect:(NSRect)visibleRect NS_AVAILABLE_MAC(10_8);
+- (NSRect)rectForSmartMagnificationAtPoint:(NSPoint)location inRect:(NSRect)visibleRect API_AVAILABLE(macos(10.8));
 
 /* Get and set the user interface layout direction. By default, a basic NSView may not respect the User Interface Layout Direction that is uniquely set on it, and it is up to the developer and supporting subclasses to correctly implement a Right To Left layout implementation. The default value is set to [NSApp userInterfaceLayoutDirection]. 
  */
-@property NSUserInterfaceLayoutDirection userInterfaceLayoutDirection NS_AVAILABLE_MAC(10_8);
+@property NSUserInterfaceLayoutDirection userInterfaceLayoutDirection API_AVAILABLE(macos(10.8));
 
 /* The View Based NSTableView allows views to be reused. Sometimes it is necessary to prepare a view with some initial state before it is to be reused. This method can be overridden to allow a view to be prepared back to the default state. Override this method to do the preparation. By default, NSView will do some setup, such as setting the view to not be hidden and have a 1.0 alpha. It is important to call super to get this work done. This method was made public in 10.9, but exists back to 10.7.
  */
-- (void)prepareForReuse NS_AVAILABLE_MAC(10_7);
+- (void)prepareForReuse API_AVAILABLE(macos(10.7));
 
 /* A subclass of any NSScrollView, NSClipView or the NSScrollView's documentView can override this method to verify that its customizations are compatible with 10.9's responsive scrolling behavior. By default, AppKit assumes that a ScrollView is responsive scrolling compatible if it and its clipview and document view do not override certain methods such as -scrollWheel: (See documentation for the expanded list). However, these views may still opt into responsive scrolling if they work with the new scrolling behavior by overriding and returning YES for this method. Likewise, the same set of views may return NO to explicitly opt out of responsive scrolling.
 */
-@property (class, readonly, getter=isCompatibleWithResponsiveScrolling) BOOL compatibleWithResponsiveScrolling NS_AVAILABLE_MAC(10_9);
+@property (class, readonly, getter=isCompatibleWithResponsiveScrolling) BOOL compatibleWithResponsiveScrolling API_AVAILABLE(macos(10.9));
 
 /* Called by NSView with a 'rect' for a recommended area that should be fully rendered for overdraw. Override this method and bring in additional subviews and pre-cached content for the 'rect' in order to perform responsive scrolling. Calling super may be required for some subclasses (such as NSTableView and NSOutlineView), so in general, super should always be called. To suppress overdraw for a particular view (such as NSTableView), override this method and call [super prepareContentInRect:[self visibleRect]].
  */
-- (void)prepareContentInRect:(NSRect)rect NS_AVAILABLE_MAC(10_9);
+- (void)prepareContentInRect:(NSRect)rect API_AVAILABLE(macos(10.9));
 
 /* The preparedContentRect is the area of the NSView that has full content coverage. In general, this should be called with the area that is filled in fully with views.  Set this with a value equal to the visibleRect to have overdraw start from the visibleRect and automatically grow larger on idle, as is needed for optimal system performance. The result of preparedContentRect may include the visibleRect, and may not include it if the previously prepared area has been scrolled away.
  */
-@property NSRect preparedContentRect NS_AVAILABLE_MAC(10_9);
+@property NSRect preparedContentRect API_AVAILABLE(macos(10.9));
 
 /* allowsVibrancy is queried when a vibrant appearance is used on a view hierarchy. When allowsVibrancy returns YES, the view will have an appropriate measure taken to ensure it is vibrant on top of its given material.
  
  Specific subclasses, such as NSControl, will answer this question based on the artwork they draw for a given appearance.
  */
-@property (readonly) BOOL allowsVibrancy NS_AVAILABLE_MAC(10_10);
+@property (readonly) BOOL allowsVibrancy API_AVAILABLE(macos(10.10));
 
 /// Override point for reacting to the effective appearance of the receiver changing. At this point `effectiveAppearance` property reflects the new appearance.
-- (void)viewDidChangeEffectiveAppearance NS_AVAILABLE_MAC(10_14);
+- (void)viewDidChangeEffectiveAppearance API_AVAILABLE(macos(10.14));
 
 @end
 
@@ -437,13 +393,13 @@
 
 /* This method can be implemented as an optional CALayer delegate method, for handling resolution changes.  When a window changes its backing resolution, AppKit attempts to automatically update the contentsScale and contents of all CALayers in the window to match the new resolution.  View backing layers are updated automatically.  Any layer whose "contents" property is set to an NSImage will also be updated automatically.  (Based on the NSImage's available representations, AppKit will select an appropriate bitmapped representation, or rasterize a resolution-independent representation at the appropriate scale factor.)  For all other layers, AppKit will check whether the layer has a delegate that implements this method.  If so, AppKit will send this message to the layer's delegate to ask whether it should automatically update the contentsScale for that layer to match the backingScaleFactor of the window.  If you return YES for a given layer, AppKit will set the layer's contentsScale as proposed, and you must ensure that the layer's contents and other properties are configured appropriately for that new contentsScale.  (If you expressed the layer's "contents" as a CGImage, you may need to provide a different CGImage that's appropriate for the new contentsScale.)  Note that this method is only invoked when a window's backingScaleFactor changes.  You are responsible for setting the initial contentsScale of your layers.
 */
-- (BOOL)layer:(CALayer *)layer shouldInheritContentsScale:(CGFloat)newScale fromWindow:(NSWindow *)window NS_AVAILABLE_MAC(10_7); // added in 10.7.3
+- (BOOL)layer:(CALayer *)layer shouldInheritContentsScale:(CGFloat)newScale fromWindow:(NSWindow *)window API_AVAILABLE(macos(10.7)); // added in 10.7.3
 
 @end
 
 #if __swift__ < 40200
 @interface NSObject (NSLayerDelegateContentsScaleUpdating)
-- (BOOL)layer:(CALayer *)layer shouldInheritContentsScale:(CGFloat)newScale fromWindow:(NSWindow *)window NS_DEPRECATED_MAC(10_7, API_TO_BE_DEPRECATED, "This is now a method of the NSViewLayerContentScaleDelegate protocol."); // added in 10.7.3
+- (BOOL)layer:(CALayer *)layer shouldInheritContentsScale:(CGFloat)newScale fromWindow:(NSWindow *)window API_DEPRECATED("This is now a method of the NSViewLayerContentScaleDelegate protocol.", macos(10.7,API_TO_BE_DEPRECATED)); // added in 10.7.3
 @end
 #endif
 
@@ -453,7 +409,7 @@
 
 #if __swift__ < 40200
 @interface NSObject(NSToolTipOwner)
-- (NSString *)view:(NSView *)view stringForToolTip:(NSToolTipTag)tag point:(NSPoint)point userData:(nullable void *)data NS_DEPRECATED_MAC(10_0, API_TO_BE_DEPRECATED, "This is now a method of the NSViewToolTipOwner protocol.");
+- (NSString *)view:(NSView *)view stringForToolTip:(NSToolTipTag)tag point:(NSPoint)point userData:(nullable void *)data API_DEPRECATED("This is now a method of the NSViewToolTipOwner protocol.", macos(10.0,API_TO_BE_DEPRECATED));
 @end
 #endif
 
@@ -470,9 +426,9 @@
 @property NSFocusRingType focusRingType;
 @property (class, readonly) NSFocusRingType defaultFocusRingType;
 
-- (void)drawFocusRingMask NS_AVAILABLE_MAC(10_7);
-@property (readonly) NSRect focusRingMaskBounds NS_AVAILABLE_MAC(10_7);
-- (void)noteFocusRingMaskChanged NS_AVAILABLE_MAC(10_7);
+- (void)drawFocusRingMask API_AVAILABLE(macos(10.7));
+@property (readonly) NSRect focusRingMaskBounds API_AVAILABLE(macos(10.7));
+- (void)noteFocusRingMaskChanged API_AVAILABLE(macos(10.7));
 
 @end
 
@@ -499,7 +455,7 @@
 @property (readonly, copy) NSAttributedString *pageFooter;
 
 /*** This method is obsolete.  It will never be invoked from within AppKit, and NSView's implementation of it does nothing. ***/
-- (void)drawSheetBorderWithSize:(NSSize)borderSize NS_DEPRECATED_MAC(10_0, 10_14, "This is never invoked and the NSView implementation does nothing");
+- (void)drawSheetBorderWithSize:(NSSize)borderSize API_DEPRECATED("This is never invoked and the NSView implementation does nothing", macos(10.0,10.14));
 
 /* Printing */
 /* Returns print job title. Default implementation first tries its window's NSDocument (displayName), then window's title */
@@ -515,7 +471,7 @@
 @interface NSView(NSDrag)
 /* Starts a dragging session with a group of NSDraggingItems. The frame property of each NSDraggingItem must be in the view's coordinate system. The images may animate (flock) from thier initial layout into a system defined formation. Flocking or may not be done immediately. (see NSDraggingSession's flockOnBeginDrag. The visible area of the view is used as the clip rect.
 */
-- (NSDraggingSession *)beginDraggingSessionWithItems:(NSArray<NSDraggingItem *> *)items event:(NSEvent *)event source:(id<NSDraggingSource>)source NS_AVAILABLE_MAC(10_7);
+- (NSDraggingSession *)beginDraggingSessionWithItems:(NSArray<NSDraggingItem *> *)items event:(NSEvent *)event source:(id<NSDraggingSource>)source API_AVAILABLE(macos(10.7));
 
 @property (readonly, copy) NSArray<NSPasteboardType> *registeredDraggedTypes;
 - (void)registerForDraggedTypes:(NSArray<NSPasteboardType> *)newTypes;
@@ -524,26 +480,26 @@
 
 /* Constants for options when entering and exiting full screen mode */
 typedef NSString * NSViewFullScreenModeOptionKey NS_TYPED_ENUM;
-APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeAllScreens NS_AVAILABLE_MAC(10_5);                      // NSNumber numberWithBool:YES/NO
-APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeSetting NS_AVAILABLE_MAC(10_5);                         // NSDictionary (obtained from CGSDisplay based functions)
-APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeWindowLevel NS_AVAILABLE_MAC(10_5);                     // NSNumber numberWithInt:windowLevel
-APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeApplicationPresentationOptions NS_AVAILABLE_MAC(10_5);  // NSNumber numberWithUnsignedInteger:(NSApplicationPresentationOptions flags)
+APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeAllScreens API_AVAILABLE(macos(10.5));                      // NSNumber numberWithBool:YES/NO
+APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeSetting API_AVAILABLE(macos(10.5));                         // NSDictionary (obtained from CGSDisplay based functions)
+APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeWindowLevel API_AVAILABLE(macos(10.5));                     // NSNumber numberWithInt:windowLevel
+APPKIT_EXTERN NSViewFullScreenModeOptionKey const NSFullScreenModeApplicationPresentationOptions API_AVAILABLE(macos(10.5));  // NSNumber numberWithUnsignedInteger:(NSApplicationPresentationOptions flags)
 
 @interface NSView (NSFullScreenMode) 
-- (BOOL)enterFullScreenMode:(NSScreen *)screen withOptions:(nullable NSDictionary<NSViewFullScreenModeOptionKey, id> *)options NS_AVAILABLE_MAC(10_5);
-- (void)exitFullScreenModeWithOptions:(nullable NSDictionary<NSViewFullScreenModeOptionKey, id> *)options NS_AVAILABLE_MAC(10_5);
-@property (getter=isInFullScreenMode, readonly) BOOL inFullScreenMode NS_AVAILABLE_MAC(10_5); 
+- (BOOL)enterFullScreenMode:(NSScreen *)screen withOptions:(nullable NSDictionary<NSViewFullScreenModeOptionKey, id> *)options API_AVAILABLE(macos(10.5));
+- (void)exitFullScreenModeWithOptions:(nullable NSDictionary<NSViewFullScreenModeOptionKey, id> *)options API_AVAILABLE(macos(10.5));
+@property (getter=isInFullScreenMode, readonly) BOOL inFullScreenMode API_AVAILABLE(macos(10.5)); 
 @end
 
 
 /* NSDefinitionPresentationTypeKey is an optional key in 'options' that specifies the presentation type of the definition display.  The possible values are NSDefinitionPresentationTypeOverlay that produces a small overlay window at the string location, or NSDefinitionPresentationTypeDictionaryApplication that invokes 'Dictionary' application to display the definition.  Without this option, the definition will be shown in either of those presentation forms depending on the 'Contextual Menu:' setting in Dictionary application preferences.
  */
 typedef NSString * NSDefinitionOptionKey NS_TYPED_ENUM;
-APPKIT_EXTERN NSDefinitionOptionKey const NSDefinitionPresentationTypeKey NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSDefinitionOptionKey const NSDefinitionPresentationTypeKey API_AVAILABLE(macos(10.6));
 
 typedef NSString * NSDefinitionPresentationType NS_TYPED_ENUM;
-APPKIT_EXTERN NSDefinitionPresentationType const NSDefinitionPresentationTypeOverlay NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSDefinitionPresentationType const NSDefinitionPresentationTypeDictionaryApplication NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSDefinitionPresentationType const NSDefinitionPresentationTypeOverlay API_AVAILABLE(macos(10.6));
+APPKIT_EXTERN NSDefinitionPresentationType const NSDefinitionPresentationTypeDictionaryApplication API_AVAILABLE(macos(10.6));
 
 @interface NSView(NSDefinition)
 /* Shows a window that displays the definition (or other subject depending on available dictionaries) of the specified attributed string.  This method can be used for implementing the same functionality as NSTextView's 'Look Up in Dictionary' contextual menu on a custom view.
@@ -552,7 +508,7 @@
  
  This method is equivalent to using showDefinitionForAttributedString:range:options:baselineOriginProvider: and passing attrString with the whole range, nil options, and an originProvider which returns textBaselineOrigin.
  */
-- (void)showDefinitionForAttributedString:(nullable NSAttributedString *)attrString atPoint:(NSPoint)textBaselineOrigin NS_AVAILABLE_MAC(10_6);
+- (void)showDefinitionForAttributedString:(nullable NSAttributedString *)attrString atPoint:(NSPoint)textBaselineOrigin API_AVAILABLE(macos(10.6));
 
 /* Takes a whole attributed string with the target range (normally, this is the selected range), and shows a window displaying the definition of the specified range.  The caller can pass a zero-length range and the appropriate range will be auto-detected around the range's offset.  That's the recommended approach when there is no selection.
  
@@ -562,7 +518,7 @@
  
  If the receiver is an NSTextView, both attrString and originProvider may be nil, in which case the text view will automatically supply values suitable for displaying definitions for the specified range within its text content.  This method does not cause scrolling, so clients should perform any necessary scrolling before calling this method.
  */
-- (void)showDefinitionForAttributedString:(nullable NSAttributedString *)attrString range:(NSRange)targetRange options:(nullable NSDictionary<NSDefinitionOptionKey, id> *)options baselineOriginProvider:(NSPoint (^ __nullable)(NSRange adjustedRange))originProvider NS_AVAILABLE_MAC(10_6);
+- (void)showDefinitionForAttributedString:(nullable NSAttributedString *)attrString range:(NSRange)targetRange options:(nullable NSDictionary<NSDefinitionOptionKey, id> *)options baselineOriginProvider:(NSPoint (^ _Nullable)(NSRange adjustedRange))originProvider API_AVAILABLE(macos(10.6));
 
 @end
 
@@ -571,50 +527,50 @@
 
 /* When this method returns YES, the receiver or one of its ancestors is being drawn for a find indicator, meaning the receiver should draw so its contents will be easily readable.
  */
-@property (getter=isDrawingFindIndicator, readonly) BOOL drawingFindIndicator NS_AVAILABLE_MAC(10_7);
+@property (getter=isDrawingFindIndicator, readonly) BOOL drawingFindIndicator API_AVAILABLE(macos(10.7));
 
 @end
 
 
 
 @interface NSView (NSGestureRecognizer)
-@property (copy) NSArray<__kindof NSGestureRecognizer *> *gestureRecognizers NS_AVAILABLE_MAC(10_10);
-- (void)addGestureRecognizer:(NSGestureRecognizer *)gestureRecognizer NS_AVAILABLE_MAC(10_10);
-- (void)removeGestureRecognizer:(NSGestureRecognizer *)gestureRecognizer NS_AVAILABLE_MAC(10_10);
+@property (copy) NSArray<__kindof NSGestureRecognizer *> *gestureRecognizers API_AVAILABLE(macos(10.10));
+- (void)addGestureRecognizer:(NSGestureRecognizer *)gestureRecognizer API_AVAILABLE(macos(10.10));
+- (void)removeGestureRecognizer:(NSGestureRecognizer *)gestureRecognizer API_AVAILABLE(macos(10.10));
 @end
 
 @interface NSView (NSTouchBar)
 /* Defaults to NSTouchTypeDirect if linked on or after 10_12, 0 otherwise */
-@property NSTouchTypeMask allowedTouchTypes NS_AVAILABLE_MAC(10_12_2);
+@property NSTouchTypeMask allowedTouchTypes API_AVAILABLE(macos(10.12.2));
 @end
 
 @interface NSView(NSDeprecated)
 
-- (void)dragImage:(NSImage *)image at:(NSPoint)viewLocation offset:(NSSize)initialOffset event:(NSEvent *)event pasteboard:(NSPasteboard *)pboard source:(id)sourceObj slideBack:(BOOL)slideFlag NS_DEPRECATED_MAC(10_0, 10_7, "Use -beginDraggingSessionWithItems:event:source: instead");
+- (void)dragImage:(NSImage *)image at:(NSPoint)viewLocation offset:(NSSize)initialOffset event:(NSEvent *)event pasteboard:(NSPasteboard *)pboard source:(id)sourceObj slideBack:(BOOL)slideFlag API_DEPRECATED("Use -beginDraggingSessionWithItems:event:source: instead", macos(10.0,10.7));
 
-- (BOOL)dragFile:(NSString *)filename fromRect:(NSRect)rect slideBack:(BOOL)flag event:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_13, "Use -beginDraggingSessionWithItems:event:source: instead");
-- (BOOL)dragPromisedFilesOfTypes:(NSArray<NSString *> *)typeArray fromRect:(NSRect)rect source:(id)sourceObject slideBack:(BOOL)flag event:(NSEvent *)event NS_DEPRECATED_MAC(10_0, 10_13, "Use -beginDraggingSessionWithItems:event:source: with an NSFilePromiseProvider instead");
+- (BOOL)dragFile:(NSString *)filename fromRect:(NSRect)rect slideBack:(BOOL)flag event:(NSEvent *)event API_DEPRECATED("Use -beginDraggingSessionWithItems:event:source: instead", macos(10.0,10.13));
+- (BOOL)dragPromisedFilesOfTypes:(NSArray<NSString *> *)typeArray fromRect:(NSRect)rect source:(id)sourceObject slideBack:(BOOL)flag event:(NSEvent *)event API_DEPRECATED("Use -beginDraggingSessionWithItems:event:source: with an NSFilePromiseProvider instead", macos(10.0,10.13));
 
-- (NSPoint)convertPointToBase:(NSPoint)point NS_DEPRECATED_MAC(10_5, 10_7);
-- (NSPoint)convertPointFromBase:(NSPoint)point NS_DEPRECATED_MAC(10_5, 10_7);
-- (NSSize)convertSizeToBase:(NSSize)size NS_DEPRECATED_MAC(10_5, 10_7);
-- (NSSize)convertSizeFromBase:(NSSize)size NS_DEPRECATED_MAC(10_5, 10_7);
-- (NSRect)convertRectToBase:(NSRect)rect NS_DEPRECATED_MAC(10_5, 10_7);
-- (NSRect)convertRectFromBase:(NSRect)rect NS_DEPRECATED_MAC(10_5, 10_7);
+- (NSPoint)convertPointToBase:(NSPoint)point API_DEPRECATED("", macos(10.5,10.7));
+- (NSPoint)convertPointFromBase:(NSPoint)point API_DEPRECATED("", macos(10.5,10.7));
+- (NSSize)convertSizeToBase:(NSSize)size API_DEPRECATED("", macos(10.5,10.7));
+- (NSSize)convertSizeFromBase:(NSSize)size API_DEPRECATED("", macos(10.5,10.7));
+- (NSRect)convertRectToBase:(NSRect)rect API_DEPRECATED("", macos(10.5,10.7));
+- (NSRect)convertRectFromBase:(NSRect)rect API_DEPRECATED("", macos(10.5,10.7));
 
-- (BOOL)performMnemonic:(NSString *)string NS_DEPRECATED_MAC(10_0, 10_8, "This has always returned NO and had no effect on macOS");
+- (BOOL)performMnemonic:(NSString *)string API_DEPRECATED("This has always returned NO and had no effect on macOS", macos(10.0,10.8));
 
 /* shouldDrawColor is no longer used by AppKit.
  */
-- (BOOL)shouldDrawColor NS_DEPRECATED_MAC(10_0, 10_10, "This method no longer does anything");
+- (BOOL)shouldDrawColor API_DEPRECATED("This method no longer does anything", macos(10.0,10.10));
 
 /* The gState class of methods are deprecated and in many cases did not do anything, or not what one would expect.
  */
-- (NSInteger)gState NS_DEPRECATED_MAC(10_0, 10_10);
-- (void)allocateGState NS_DEPRECATED_MAC(10_0, 10_10);
-- (oneway void)releaseGState NS_DEPRECATED_MAC(10_0, 10_10);
-- (void)setUpGState NS_DEPRECATED_MAC(10_0, 10_10);
-- (void)renewGState NS_DEPRECATED_MAC(10_0, 10_10);
+- (NSInteger)gState API_DEPRECATED("", macos(10.0,10.10));
+- (void)allocateGState API_DEPRECATED("", macos(10.0,10.10));
+- (oneway void)releaseGState API_DEPRECATED("", macos(10.0,10.10));
+- (void)setUpGState API_DEPRECATED("", macos(10.0,10.10));
+- (void)renewGState API_DEPRECATED("", macos(10.0,10.10));
                                       
 @end
 
@@ -624,7 +580,7 @@
 /* Sent when the frame changes for a view. This is only sent if postsFrameChangedNotifications is set to YES.
  */
 APPKIT_EXTERN NSNotificationName NSViewFrameDidChangeNotification;
-APPKIT_EXTERN NSNotificationName NSViewFocusDidChangeNotification NS_DEPRECATED_MAC(10_0, 10_4);
+APPKIT_EXTERN NSNotificationName NSViewFocusDidChangeNotification API_DEPRECATED("", macos(10.0,10.4));
 
 /* This notification is sent whenever the views bounds change and the frame does not.  That is, it is sent whenever the view's bounds are translated, scaled or rotated, but NOT when the bounds change as a result of, for example, setFrameSize:.
  */
@@ -633,11 +589,14 @@
 
 /* This notification is sent whenever an NSView that has an attached NSOpenGLContext changes size or changes screens (thus potentially changing graphics hardware drivers).
  */
-APPKIT_EXTERN NSNotificationName NSViewGlobalFrameDidChangeNotification NS_DEPRECATED_MAC(10_0, 10_14, "Use NSOpenGLView instead.");
+APPKIT_EXTERN NSNotificationName NSViewGlobalFrameDidChangeNotification API_DEPRECATED("Use NSOpenGLView instead.", macos(10.0,10.14));
 
 /* This notification is sent whenever tracking areas should be recalculated for the view.  It is sent after the view receives -updateTrackingAreas.
  */
-APPKIT_EXTERN NSNotificationName NSViewDidUpdateTrackingAreasNotification NS_AVAILABLE_MAC(10_5);
+APPKIT_EXTERN NSNotificationName NSViewDidUpdateTrackingAreasNotification API_AVAILABLE(macos(10.5));
+
+
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSViewController.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h	2019-05-29 21:44:43.000000000 -0700
@@ -16,6 +16,7 @@
 #import <AppKit/NSUserInterfaceItemIdentification.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @class NSBundle, NSPointerArray, NSView;
 @protocol NSViewControllerPresentationAnimator;
@@ -41,27 +42,10 @@
 
     NSViewControllerTransitionAllowUserInteraction  = 0x1000,   // Allow user interaction during the transaction; normally it is prevented for the parent view controller while the transition is happening.
 
-} NS_ENUM_AVAILABLE_MAC(10_10);
+} API_AVAILABLE(macos(10.10));
 
-NS_CLASS_AVAILABLE(10_5, NA)
-@interface NSViewController : NSResponder <NSEditor, NSSeguePerforming, NSUserInterfaceItemIdentification> {
-@private
-    NSNibName _nibName APPKIT_IVAR;
-    NSBundle *_nibBundle APPKIT_IVAR;
-    id _representedObject APPKIT_IVAR;
-    NSString *_title APPKIT_IVAR;
-    NSView *view APPKIT_IVAR;
-    NSArray *_topLevelObjects APPKIT_IVAR;
-    NSPointerArray *_editors APPKIT_IVAR;
-    id _autounbinder APPKIT_IVAR;
-    NSString *_designNibBundleIdentifier APPKIT_IVAR;
-    id __privateData APPKIT_IVAR;
-    unsigned int _viewIsAppearing:1 APPKIT_IVAR;
-    unsigned int _delayViewDidAppear:1 APPKIT_IVAR;
-    unsigned int _isContentViewController:1 APPKIT_IVAR;
-    unsigned int _shouldDirtyLayoutOnSizeChanges:1 APPKIT_IVAR;
-    unsigned int _reserved:28 __unused APPKIT_IVAR;
-}
+API_AVAILABLE(macos(10.5))
+@interface NSViewController : NSResponder <NSEditor, NSSeguePerforming, NSUserInterfaceItemIdentification>
 
 /* The designated initializer. The specified nib should typically have the class of the file's owner set to NSViewController, or a subclass of yours, with the "view" outlet connected to a view. If you pass in a nil nib name then -nibName will return nil. -loadView can be used to assign a view before -view is invoked. If you pass in a nil bundle then -nibBundle will return nil and -loadView will interpret it using the same rules as -[NSNib initWithNibNamed:bundle:].
 
@@ -106,43 +90,43 @@
 
 /* Called after the view has been loaded. For view controllers created in code, this is after -loadView. For view controllers unarchived from a nib, this is after the view is set. Default does nothing.
 */
-- (void)viewDidLoad NS_AVAILABLE_MAC(10_10);
+- (void)viewDidLoad API_AVAILABLE(macos(10.10));
 
 /* Returns whether the view has been loaded or not.
 */
-@property (readonly, getter=isViewLoaded) BOOL viewLoaded NS_AVAILABLE_MAC(10_10);
+@property (readonly, getter=isViewLoaded) BOOL viewLoaded API_AVAILABLE(macos(10.10));
 
 /* Called when the view is about to appear, meaning it is going from a state of being "hidden" or having a hidden ancestor, and/or not being in a window or being in a window that is ordered out, to a state where none of these conditions is true. Default does nothing. In general, it is good practice to call [super viewWillAppear] in case a superclass implements this method. Causing a view to become hidden or removed from its window, or causing its window to be ordered out, in response to -viewWillAppear is not recommended and may result in an exception being raised. When such responses are necessary, defer them to a future runloop cycle.
 */
-- (void)viewWillAppear NS_AVAILABLE_MAC(10_10);
+- (void)viewWillAppear API_AVAILABLE(macos(10.10));
 
 /* Called when the view has been fully transitioned onto the screen, meaning it is not "hidden", does not have a hidden ancestor, and is in a window that's ordered in. Default does nothing. In general, it is good practice to call [super viewDidAppear] in case a superclass implements this method.
 */
-- (void)viewDidAppear NS_AVAILABLE_MAC(10_10);
+- (void)viewDidAppear API_AVAILABLE(macos(10.10));
 
 /* Called when the view is about to disappear, meaning it is going from a state of not being "hidden", nor having a hidden ancestor, nor having a nil window or being in a window that's ordered out, to a state where at least one of these conditions is true. Default does nothing. In general, it is good practice to call [super viewWillDisappear] in case a superclass implements this method. Causing a view to become unhidden, or causing its window to be ordered in, in response to -viewWillDisappear is not recommended and may result in an exception being raised. When such responses are necessary, defer them to a future runloop cycle.
 */
-- (void)viewWillDisappear NS_AVAILABLE_MAC(10_10);
+- (void)viewWillDisappear API_AVAILABLE(macos(10.10));
 
 /* Called after the view has been fully transitioned off the screen, meaning it is now "hidden" or has a hidden ancestor, or it not in a window, or is in a window that is ordered out. Default does nothing. In general, it is good practice to call [super viewDidDisappear] in case a superclass implements this method.
 */
-- (void)viewDidDisappear NS_AVAILABLE_MAC(10_10);
+- (void)viewDidDisappear API_AVAILABLE(macos(10.10));
 
 /* Expresses the view's desired size.  May be consulted by a parent ViewController when performing layout.
  */
-@property NSSize preferredContentSize NS_AVAILABLE_MAC(10_10);
+@property NSSize preferredContentSize API_AVAILABLE(macos(10.10));
 
 /*  The base implementation sends -updateConstraints to the view. When a view has a view controller, this message is sent to the view controller during the autolayout updateConstraints pass in lieu of sending updateConstraints directly to the view. You may override this method in a NSViewController subclass for updating custom constraints instead of subclassing your view and overriding -[NSView updateConstraints].  Overrides must call super or send -updateConstraints to the view. This method is only called for applications that link on 10.10 and higher.
 */
-- (void)updateViewConstraints NS_AVAILABLE_MAC(10_10);
+- (void)updateViewConstraints API_AVAILABLE(macos(10.10));
 
 /* Called just before the view controller's view's layout method is invoked. Subclasses can implement as necessary. The default is a no-op.
 */
-- (void)viewWillLayout NS_AVAILABLE_MAC(10_10);
+- (void)viewWillLayout API_AVAILABLE(macos(10.10));
 
 /* Called just after the view controller's view's layout method is invoked. Subclasses can implement as necessary. The default is a no-op.
 */
-- (void)viewDidLayout NS_AVAILABLE_MAC(10_10);
+- (void)viewDidLayout API_AVAILABLE(macos(10.10));
 
 @end
 
@@ -151,23 +135,23 @@
 
 /* Presents the viewController with a specific animator that handles both the presentation and dismissal of the viewController. The animator is held onto until dismissViewController: is called. This is the fundamental primitive for displaying view controllers that block interaction in some way. The method will assert if animator is nil. In general, you will not directly call this method unless you have a custom animator. Instead, you will use one of the standard cover methods that provide the animator: [NSViewController presentViewControllerAsSheet:], [NSViewController presentViewControllerAsModalWindow:], [NSViewController presentViewController:asPopoverRelativeToRect:...]
 */
-- (void)presentViewController:(NSViewController *)viewController animator:(id <NSViewControllerPresentationAnimator>)animator NS_AVAILABLE_MAC(10_10);
+- (void)presentViewController:(NSViewController *)viewController animator:(id <NSViewControllerPresentationAnimator>)animator API_AVAILABLE(macos(10.10));
 
 /* Dismisses the viewController that was previously presented with the same animator that presented the viewController. This is the generic way to close a given viewController, no matter how it was presented.
 */
-- (void)dismissViewController:(NSViewController *)viewController NS_AVAILABLE_MAC(10_10);
+- (void)dismissViewController:(NSViewController *)viewController API_AVAILABLE(macos(10.10));
 
 /* Dismisses the receiver.  If the receiver’s presenter is an NSViewController, it will be sent a -dismissViewController: message with this receiver as the parameter.  Does nothing if the receiver is not currently presented.
 */
-- (IBAction)dismissController:(nullable id)sender NS_AVAILABLE_MAC(10_10);
+- (IBAction)dismissController:(nullable id)sender API_AVAILABLE(macos(10.10));
 
 /* The view controllers that were presented by this view controller. In other words, 'self' displayed each of the items in the array. This is a one-to-many relationship.
 */
-@property (nullable, readonly) NSArray<__kindof NSViewController *> *presentedViewControllers NS_AVAILABLE_MAC(10_10);
+@property (nullable, readonly) NSArray<__kindof NSViewController *> *presentedViewControllers API_AVAILABLE(macos(10.10));
 
 /* The view controller that presented this view controller (or its farthest ancestor). In other words, 'presentingViewController' is the one that displayed 'self' to screen.
 */
-@property (nullable, readonly, assign) NSViewController *presentingViewController NS_AVAILABLE_MAC(10_10);
+@property (nullable, readonly, assign) NSViewController *presentingViewController API_AVAILABLE(macos(10.10));
 
 @end
 
@@ -175,19 +159,19 @@
 
 /* Presents the viewController as a sheet. The viewController is made the delegate and contentViewController of the sheet while it is shown. This method calls [self presentViewController:viewController animator:] with an animator that controls the sheet animation. Call [presentingViewController dismissViewController:viewController] to close the viewController that was previously shown as a sheet.
 */
-- (void)presentViewControllerAsSheet:(NSViewController *)viewController NS_AVAILABLE_MAC(10_10);
+- (void)presentViewControllerAsSheet:(NSViewController *)viewController API_AVAILABLE(macos(10.10));
 
 /* Presents the viewController as a modal window (also known as an alert). The viewController is made the delegate and contentViewController of the window while it is shown. NSWindow delegate methods can be used to prevent closing of the window (if needed). This method calls [self presentViewController:viewController animator:] with an animator that controls the displaying of the window. Call [presentingViewController dismissViewController:viewController] to close the viewController that was previously shown as a modal window.
 */
-- (void)presentViewControllerAsModalWindow:(NSViewController *)viewController NS_AVAILABLE_MAC(10_10);
+- (void)presentViewControllerAsModalWindow:(NSViewController *)viewController API_AVAILABLE(macos(10.10));
 
 /* Presents the viewController as a popover. The viewController is made the delegate and contentViewController of the popover while it is shown. NSPopover delegate methods can be used to customize the popover. This method calls [self presentViewController:viewController animator:] with an animator that controls the displaying of the popover. Call [presentingViewController dismissViewController:viewController] to close the viewController that was previously shown as a popover.
 */
-- (void)presentViewController:(NSViewController *)viewController asPopoverRelativeToRect:(NSRect)positioningRect ofView:(NSView *)positioningView preferredEdge:(NSRectEdge)preferredEdge behavior:(NSPopoverBehavior)behavior NS_AVAILABLE_MAC(10_10);
+- (void)presentViewController:(NSViewController *)viewController asPopoverRelativeToRect:(NSRect)positioningRect ofView:(NSView *)positioningView preferredEdge:(NSRectEdge)preferredEdge behavior:(NSPopoverBehavior)behavior API_AVAILABLE(macos(10.10));
 
 /* This method can be used to transition between sibling child view controllers. The receiver of this method is their common parent view controller. (Use [NSViewController addChildViewController:] to create the parent/child relationship.) This method will add the toViewController's view to the superview of the fromViewController's view. The fromViewController's view will be removed from the parent at the appropriate time. It is important to allow this method to add and remove the views. This method will throw an exception/assertion if the parent view controllers are not the same as the receiver, or if fromViewController.view does not have a superview.
 */
-- (void)transitionFromViewController:(NSViewController *)fromViewController toViewController:(NSViewController *)toViewController options:(NSViewControllerTransitionOptions)options completionHandler:(void (^ __nullable)(void))completion NS_AVAILABLE_MAC(10_10);
+- (void)transitionFromViewController:(NSViewController *)fromViewController toViewController:(NSViewController *)toViewController options:(NSViewControllerTransitionOptions)options completionHandler:(void (^ _Nullable)(void))completion API_AVAILABLE(macos(10.10));
 
 @end
 
@@ -196,34 +180,34 @@
 
 /* Returns the ancestor of this view controller. Can return nil if this is the contentViewController, or there is no parent for the given view controller.
 */
-@property (nullable, readonly) NSViewController *parentViewController NS_AVAILABLE_MAC(10_10);
+@property (nullable, readonly) NSViewController *parentViewController API_AVAILABLE(macos(10.10));
 
 /* An array of children view controllers. Assignment of the array filters all additions and removals through the insert and remove API below.
 */
-@property (copy) NSArray<__kindof NSViewController *> *childViewControllers NS_AVAILABLE_MAC(10_10);
+@property (copy) NSArray<__kindof NSViewController *> *childViewControllers API_AVAILABLE(macos(10.10));
 
 /* A convenience method for adding a child view controller; this simply calls insertChildViewController:atIndex: at the end of the array.
 */
-- (void)addChildViewController:(NSViewController *)childViewController NS_AVAILABLE_MAC(10_10);
+- (void)addChildViewController:(NSViewController *)childViewController API_AVAILABLE(macos(10.10));
 
 /* Removes the child controller from this parent controller. This method simply calls [self.parentViewController removeChildViewControllerAtIndex:index] with the appropriate index in the array.
 */
-- (void)removeFromParentViewController NS_AVAILABLE_MAC(10_10);
+- (void)removeFromParentViewController API_AVAILABLE(macos(10.10));
 
 /* Primitive method to insert a child view controller in the childViewControllers array. If the child controller has a different parent controller, it will first be removed from its current parent by calling [childViewController removeFromParentViewController]. If this method is overridden then the super implementation should be called. This is the primitive to override for performing insert operations in a container class, and has little value in itself if the parent doesn't do something with the children.
 */
-- (void)insertChildViewController:(NSViewController *)childViewController atIndex:(NSInteger)index NS_AVAILABLE_MAC(10_10);
+- (void)insertChildViewController:(NSViewController *)childViewController atIndex:(NSInteger)index API_AVAILABLE(macos(10.10));
 
 /* Primitive method to remove a child view controller in the childViewControllers array. This method can be overridden to do additional work when a child is removed. If it is overridden, then the super implementation should be called. This is the primitive to override for performing insert operations in a container class, and has little value in itself if the parent doesn't do something with the children. */
-- (void)removeChildViewControllerAtIndex:(NSInteger)index NS_AVAILABLE_MAC(10_10);
+- (void)removeChildViewControllerAtIndex:(NSInteger)index API_AVAILABLE(macos(10.10));
 
 /* Sent to a view controller when the `preferredContentSize` property of one of its child or presented view controllers changes.
 */
-- (void)preferredContentSizeDidChangeForViewController:(NSViewController *)viewController NS_AVAILABLE_MAC(10_10);
+- (void)preferredContentSizeDidChangeForViewController:(NSViewController *)viewController API_AVAILABLE(macos(10.10));
 
 /* Sent to a service view controller when its view is about to be resized.  Override this, if desired, to perform relayout in response to the resize, potentially in an animated way.
 */
-- (void)viewWillTransitionToSize:(NSSize)newSize NS_AVAILABLE_MAC(10_10);
+- (void)viewWillTransitionToSize:(NSSize)newSize API_AVAILABLE(macos(10.10));
 
 @end
 
@@ -236,11 +220,11 @@
 
 /* Called when the view controller is going to be presented. Implement presentation in this method when it is called.
 */
-- (void)animatePresentationOfViewController:(NSViewController *)viewController fromViewController:(NSViewController *)fromViewController NS_AVAILABLE_MAC(10_10);
+- (void)animatePresentationOfViewController:(NSViewController *)viewController fromViewController:(NSViewController *)fromViewController API_AVAILABLE(macos(10.10));
 
 /* Called to dismiss a previously shown view controller.
 */
-- (void)animateDismissalOfViewController:(NSViewController *)viewController fromViewController:(NSViewController *)fromViewController NS_AVAILABLE_MAC(10_10);
+- (void)animateDismissalOfViewController:(NSViewController *)viewController fromViewController:(NSViewController *)fromViewController API_AVAILABLE(macos(10.10));
 
 @end
 
@@ -251,34 +235,33 @@
 
 /* The Storyboard the ViewController was loaded from. Returns nil if the ViewController was not loaded from a Storyboard.
 */
-@property(nullable, readonly, strong) NSStoryboard *storyboard NS_AVAILABLE_MAC(10_10);
+@property(nullable, readonly, strong) NSStoryboard *storyboard API_AVAILABLE(macos(10.10));
 
 @end
 
-#if __OBJC2__ // These methods are usable by application extensions, which must be 64-bit on OS X.
 @interface NSViewController(NSExtensionAdditions) <NSExtensionRequestHandling>
 
 /* Returns the extension context. Also acts as a convenience method for a view controller to check if it participating in an extension request.
 */
-@property (nullable, readonly,retain) NSExtensionContext *extensionContext NS_AVAILABLE_MAC(10_10);
+@property (nullable, readonly,retain) NSExtensionContext *extensionContext API_AVAILABLE(macos(10.10));
 
 /* For services that vend UI.  Identifies the view (if any) in the service’s UI that displays the source image.  Defaults to nil.  When your service loads its UI (or in your service UI's xib file), you can set this to point to an image view, or some containing border view, that’s a descendant of the ViewController’s view.  Doing so helps the system to position and animate the service’s UI with respect to the source item representation.  If your service UI doesn't display the source item at its original screen position and size, leave this set to nil.
 */
-@property(nullable, strong) IBOutlet NSView *sourceItemView NS_AVAILABLE_MAC(10_10);
+@property(nullable, strong) IBOutlet NSView *sourceItemView API_AVAILABLE(macos(10.10));
 
 /* For services that vend UI.  Set this to position the service UI's lower-left corner in screen space.  (Use the `preferredContentSize` property to specify the service UI's desired size, in screen units.)
 */
-@property NSPoint preferredScreenOrigin NS_AVAILABLE_MAC(10_10);
+@property NSPoint preferredScreenOrigin API_AVAILABLE(macos(10.10));
 
 /* For services that vend UI.  Expresses the smallest allowable size for the service’s root view, in screen units.  A service should return the minimum dimensions its root view can accommodate, based on the items the service has been sent.  This defaults to a small but non-empty size.
 */
-@property(readonly) NSSize preferredMinimumSize NS_AVAILABLE_MAC(10_10);
+@property(readonly) NSSize preferredMinimumSize API_AVAILABLE(macos(10.10));
 
 /* For services that vend UI.  Expresses the largest allowable size for the service’s root view, in screen units.  A service should return the maximum dimensions that are potentially useful for its root view, based on the items the service has been sent.  This defaults to a large or infinite size.
 */
-@property(readonly) NSSize preferredMaximumSize NS_AVAILABLE_MAC(10_10);
+@property(readonly) NSSize preferredMaximumSize API_AVAILABLE(macos(10.10));
 
 @end
-#endif
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSVisualEffectView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSVisualEffectView.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSVisualEffectView.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSVisualEffectView.h	2019-05-29 21:44:42.000000000 -0700
@@ -12,6 +12,7 @@
 #import <Foundation/NSObjCRuntime.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 /// The main material that this view displays.  Materials are dynamic, and their exact look depends on the view's effectiveAppearance, blendingMode, state, emphasized, and possibly other factors.
 typedef NS_ENUM(NSInteger, NSVisualEffectMaterial) {
@@ -22,50 +23,50 @@
     NSVisualEffectMaterialSelection = 4,
     
     /// The material used by menus.
-    NSVisualEffectMaterialMenu NS_ENUM_AVAILABLE_MAC(10_11) = 5,
+    NSVisualEffectMaterialMenu API_AVAILABLE(macos(10.11)) = 5,
     
     /// The material used in the background of NSPopover windows.
-    NSVisualEffectMaterialPopover NS_ENUM_AVAILABLE_MAC(10_11) = 6,
+    NSVisualEffectMaterialPopover API_AVAILABLE(macos(10.11)) = 6,
     
     /// The material used in the background of window sidebars.
-    NSVisualEffectMaterialSidebar NS_ENUM_AVAILABLE_MAC(10_11) = 7,
+    NSVisualEffectMaterialSidebar API_AVAILABLE(macos(10.11)) = 7,
         
     /// The material used in various in-line header or footer views (e.g., by NSTableView).
-    NSVisualEffectMaterialHeaderView NS_ENUM_AVAILABLE_MAC(10_14) = 10,
+    NSVisualEffectMaterialHeaderView API_AVAILABLE(macos(10.14)) = 10,
     
     /// The material used as the background of sheet windows.
-    NSVisualEffectMaterialSheet NS_ENUM_AVAILABLE_MAC(10_14) = 11,
+    NSVisualEffectMaterialSheet API_AVAILABLE(macos(10.14)) = 11,
     
     /// The material used by opaque window backgrounds.
-    NSVisualEffectMaterialWindowBackground NS_ENUM_AVAILABLE_MAC(10_14) = 12,
+    NSVisualEffectMaterialWindowBackground API_AVAILABLE(macos(10.14)) = 12,
     
     /// The material used as the background of heads-up display (HUD) windows.
-    NSVisualEffectMaterialHUDWindow NS_ENUM_AVAILABLE_MAC(10_14) = 13,
+    NSVisualEffectMaterialHUDWindow API_AVAILABLE(macos(10.14)) = 13,
     
     /// The material used as the background of full-screen modal UI.
-    NSVisualEffectMaterialFullScreenUI NS_ENUM_AVAILABLE_MAC(10_14) = 15,
+    NSVisualEffectMaterialFullScreenUI API_AVAILABLE(macos(10.14)) = 15,
     
     /// The material used as the background of tool tips.
-    NSVisualEffectMaterialToolTip NS_ENUM_AVAILABLE_MAC(10_14) = 17,
+    NSVisualEffectMaterialToolTip API_AVAILABLE(macos(10.14)) = 17,
     
     /// The material used as the opaque background of content (e.g., by NSScrollView, NSTableView, NSCollectionView, etc.).
-    NSVisualEffectMaterialContentBackground NS_ENUM_AVAILABLE_MAC(10_14) = 18,
+    NSVisualEffectMaterialContentBackground API_AVAILABLE(macos(10.14)) = 18,
     
     /// The material used under window backgrounds.
-    NSVisualEffectMaterialUnderWindowBackground NS_ENUM_AVAILABLE_MAC(10_14) = 21,
+    NSVisualEffectMaterialUnderWindowBackground API_AVAILABLE(macos(10.14)) = 21,
         
     /// The material used as the background behind document pages.
-    NSVisualEffectMaterialUnderPageBackground NS_ENUM_AVAILABLE_MAC(10_14) = 22,
+    NSVisualEffectMaterialUnderPageBackground API_AVAILABLE(macos(10.14)) = 22,
     
     /// A default material appropriate for the view's effectiveAppearance.  You should instead choose an appropriate semantic material.
-    NSVisualEffectMaterialAppearanceBased NS_ENUM_DEPRECATED_MAC(10_10, API_TO_BE_DEPRECATED, "Use a specific semantic material instead.") = 0,
+    NSVisualEffectMaterialAppearanceBased API_DEPRECATED("Use a specific semantic material instead.", macos(10.10,API_TO_BE_DEPRECATED)) = 0,
     
     // Materials with specific looks.  You should instead choose an appropriate semantic material.
-    NSVisualEffectMaterialLight NS_ENUM_DEPRECATED_MAC(10_10, API_TO_BE_DEPRECATED, "Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.") = 1,
-    NSVisualEffectMaterialDark NS_ENUM_DEPRECATED_MAC(10_10, API_TO_BE_DEPRECATED, "Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.") = 2,
-    NSVisualEffectMaterialMediumLight NS_ENUM_DEPRECATED_MAC(10_11, API_TO_BE_DEPRECATED, "Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.") = 8,
-    NSVisualEffectMaterialUltraDark NS_ENUM_DEPRECATED_MAC(10_11, API_TO_BE_DEPRECATED, "Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.") = 9,
-} NS_AVAILABLE_MAC(10_10);
+    NSVisualEffectMaterialLight API_DEPRECATED("Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.", macos(10.10,API_TO_BE_DEPRECATED)) = 1,
+    NSVisualEffectMaterialDark API_DEPRECATED("Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.", macos(10.10,API_TO_BE_DEPRECATED)) = 2,
+    NSVisualEffectMaterialMediumLight API_DEPRECATED("Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.", macos(10.11,API_TO_BE_DEPRECATED)) = 8,
+    NSVisualEffectMaterialUltraDark API_DEPRECATED("Use a semantic material instead.  To force the appearance of a view hierarchy, set the `appearance` property to an appropriate NSAppearance value.", macos(10.11,API_TO_BE_DEPRECATED)) = 9,
+} API_AVAILABLE(macos(10.10));
                 
 typedef NS_ENUM(NSInteger, NSVisualEffectBlendingMode) {
     /// Blend with the area behind the window (such as the Desktop or other windows).
@@ -73,7 +74,7 @@
     
     /// Blend with the area behind the view in the window.
     NSVisualEffectBlendingModeWithinWindow,
-} NS_AVAILABLE_MAC(10_10);
+} API_AVAILABLE(macos(10.10));
 
 typedef NS_ENUM(NSInteger, NSVisualEffectState) {
     /// Use the active look only when the containing window is active.
@@ -84,29 +85,10 @@
     
     /// Use the inactive look always.
     NSVisualEffectStateInactive,
-} NS_AVAILABLE_MAC(10_10);
+} API_AVAILABLE(macos(10.10));
 
-NS_CLASS_AVAILABLE_MAC(10_10)
-@interface NSVisualEffectView : NSView {
-@private
-    struct NSVisualEffectViewInternal *_NSVisualEffectViewInternal APPKIT_IVAR;
-    
-#if !__LP64__
-    uint8_t _reserved[36] APPKIT_IVAR;
-#endif
-    CALayer *_darkenLayer APPKIT_IVAR;
-    CALayer *_colorCopyLayer APPKIT_IVAR;
-    CALayer *_backdropLayer APPKIT_IVAR;
-    NSImage *_maskImage APPKIT_IVAR;
-    
-    unsigned int _clear:1 APPKIT_IVAR;
-    unsigned int _emphasized:1 APPKIT_IVAR;
-    unsigned int _appearsDarker:1 APPKIT_IVAR;
-    unsigned int _inheritsBlendGroup:1 APPKIT_IVAR;
-    unsigned int _needsClearProxy:1 APPKIT_IVAR;
-    unsigned int _usesMaterialPreferredAppearance:1 APPKIT_IVAR;
-    unsigned int _reservedFlags:26 __unused APPKIT_IVAR;
-}
+API_AVAILABLE(macos(10.10))
+@interface NSVisualEffectView : NSView
 
 /// A value indicating which material is shown by the NSVisualEffectView.  See the comments on NSVisualEffectMaterial.  Defaults to NSVisualEffectMaterialAppearanceBased.  You should instead specify an appropriate semantic material value.  See the comments on NSVisualEffectMaterial.
 @property NSVisualEffectMaterial material;
@@ -124,7 +106,7 @@
 @property (nullable, retain) NSImage *maskImage;
 
 /// When YES, the material takes on the emphasized look.  Defaults to NO.  Some, but not all, materials change their look when emphasized.  This is used to indicate that an associated view has firstResponder status.
-@property (getter=isEmphasized) BOOL emphasized NS_AVAILABLE_MAC(10_12);
+@property (getter=isEmphasized) BOOL emphasized API_AVAILABLE(macos(10.12));
 
 // Some things this class overrides.  It is required to call super if you subclass NSVisualEffectView and override these.
 
@@ -133,4 +115,5 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSWindow.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSWindow.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindow.h	2019-05-29 21:44:42.000000000 -0700
@@ -24,8 +24,9 @@
 #import <ApplicationServices/ApplicationServices.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
-@class NSButton, NSButtonCell, NSColor, NSImage, NSScreen, NSNotification, NSText, NSView, NSMutableSet, NSSet, NSDate, NSToolbar, NSGraphicsContext, NSURL, NSColorSpace, NSDockTile, NSViewController, NSTitlebarAccessoryViewController, NSWindowAuxiliary, NSEvent, NSWindowController, NSWindowTab, NSWindowTabGroup;
+@class NSButton, NSButtonCell, NSColor, NSImage, NSScreen, NSNotification, NSText, NSView, NSMutableSet, NSSet, NSDate, NSToolbar, NSGraphicsContext, NSURL, NSColorSpace, NSDockTile, NSViewController, NSTitlebarAccessoryViewController, NSEvent, NSWindowController, NSWindowTab, NSWindowTabGroup;
     
 @protocol NSWindowDelegate;
 
@@ -41,7 +42,7 @@
     
     /* Specifies a window with textured background. Textured windows generally don't draw a top border line under the titlebar/toolbar. To get that line, use the NSUnifiedTitleAndToolbarWindowMask mask.
      */
-    NSWindowStyleMaskTexturedBackground NS_ENUM_DEPRECATED_MAC(10_2, API_TO_BE_DEPRECATED, "Textured window style should no longer be used") = 1 << 8,
+    NSWindowStyleMaskTexturedBackground API_DEPRECATED("Textured window style should no longer be used", macos(10.2,API_TO_BE_DEPRECATED)) = 1 << 8,
     
     /* Specifies a window whose titlebar and toolbar have a unified look - that is, a continuous background. Under the titlebar and toolbar a horizontal separator line will appear.
      */
@@ -49,19 +50,19 @@
     
     /* When set, the window will appear full screen. This mask is automatically toggled when toggleFullScreen: is called.
      */
-    NSWindowStyleMaskFullScreen NS_ENUM_AVAILABLE_MAC(10_7) = 1 << 14,
+    NSWindowStyleMaskFullScreen API_AVAILABLE(macos(10.7)) = 1 << 14,
     
     /* If set, the contentView will consume the full size of the window; it can be combined with other window style masks, but is only respected for windows with a titlebar.
      Utilizing this mask opts-in to layer-backing. Utilize the contentLayoutRect or auto-layout contentLayoutGuide to layout views underneath the titlebar/toolbar area.
      */
-    NSWindowStyleMaskFullSizeContentView NS_ENUM_AVAILABLE_MAC(10_10) = 1 << 15,
+    NSWindowStyleMaskFullSizeContentView API_AVAILABLE(macos(10.10)) = 1 << 15,
     
     /* The following are only applicable for NSPanel (or a subclass thereof)
      */
     NSWindowStyleMaskUtilityWindow			= 1 << 4,
     NSWindowStyleMaskDocModalWindow 		= 1 << 6,
     NSWindowStyleMaskNonactivatingPanel		= 1 << 7, // Specifies that a panel that does not activate the owning application
-    NSWindowStyleMaskHUDWindow NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 13 // Specifies a heads up display panel
+    NSWindowStyleMaskHUDWindow API_AVAILABLE(macos(10.6)) = 1 << 13 // Specifies a heads up display panel
 };
 
 // Additional NSModalResponse values
@@ -78,7 +79,7 @@
     NSWindowSharingNone = 0,                // Window contents may not be read by another process
     NSWindowSharingReadOnly = 1,            // Window contents may be read but not modified by another process
     NSWindowSharingReadWrite = 2            // Window contents may be read or modified by another process
-} NS_ENUM_AVAILABLE_MAC(10_5);
+} API_AVAILABLE(macos(10.5));
 
 typedef NS_OPTIONS(NSUInteger, NSWindowCollectionBehavior) {
     NSWindowCollectionBehaviorDefault = 0,
@@ -86,25 +87,25 @@
     NSWindowCollectionBehaviorMoveToActiveSpace = 1 << 1,
     
     /* You may specify at most one of NSWindowCollectionBehaviorManaged, NSWindowCollectionBehaviorTransient, or NSWindowCollectionBehaviorStationary.  If unspecified, the window gets the default behavior determined by its window level */
-    NSWindowCollectionBehaviorManaged NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 2,         // participates in spaces, exposé.  Default behavior if windowLevel == NSNormalWindowLevel
-    NSWindowCollectionBehaviorTransient NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 3,       // floats in spaces, hidden by exposé.  Default behavior if windowLevel != NSNormalWindowLevel
-    NSWindowCollectionBehaviorStationary NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 4,      // unaffected by exposé.  Stays visible and stationary, like desktop window
+    NSWindowCollectionBehaviorManaged API_AVAILABLE(macos(10.6)) = 1 << 2,         // participates in spaces, exposé.  Default behavior if windowLevel == NSNormalWindowLevel
+    NSWindowCollectionBehaviorTransient API_AVAILABLE(macos(10.6)) = 1 << 3,       // floats in spaces, hidden by exposé.  Default behavior if windowLevel != NSNormalWindowLevel
+    NSWindowCollectionBehaviorStationary API_AVAILABLE(macos(10.6)) = 1 << 4,      // unaffected by exposé.  Stays visible and stationary, like desktop window
 
     /* You may specify at most one of NSWindowCollectionBehaviorParticipatesInCycle or NSWindowCollectionBehaviorIgnoresCycle.  If unspecified, the window gets the default behavior determined by its window level */
-    NSWindowCollectionBehaviorParticipatesInCycle NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 5,     // default behavior if windowLevel == NSNormalWindowLevel
-    NSWindowCollectionBehaviorIgnoresCycle NS_ENUM_AVAILABLE_MAC(10_6) = 1 << 6,            // default behavior if windowLevel != NSNormalWindowLevel
+    NSWindowCollectionBehaviorParticipatesInCycle API_AVAILABLE(macos(10.6)) = 1 << 5,     // default behavior if windowLevel == NSNormalWindowLevel
+    NSWindowCollectionBehaviorIgnoresCycle API_AVAILABLE(macos(10.6)) = 1 << 6,            // default behavior if windowLevel != NSNormalWindowLevel
     
     /* You may specify at most one of NSWindowCollectionBehaviorFullScreenPrimary, NSWindowCollectionBehaviorFullScreenAuxiliary, or NSWindowCollectionBehaviorFullScreenNone. */
-    NSWindowCollectionBehaviorFullScreenPrimary NS_ENUM_AVAILABLE_MAC(10_7) = 1 << 7,       // the frontmost window with this collection behavior will be the fullscreen window.
-    NSWindowCollectionBehaviorFullScreenAuxiliary NS_ENUM_AVAILABLE_MAC(10_7) = 1 << 8,     // windows with this collection behavior can be shown with the fullscreen window.
-    NSWindowCollectionBehaviorFullScreenNone NS_ENUM_AVAILABLE_MAC(10_7) = 1 << 9, // The window can not be made fullscreen when this bit is set
+    NSWindowCollectionBehaviorFullScreenPrimary API_AVAILABLE(macos(10.7)) = 1 << 7,       // the frontmost window with this collection behavior will be the fullscreen window.
+    NSWindowCollectionBehaviorFullScreenAuxiliary API_AVAILABLE(macos(10.7)) = 1 << 8,     // windows with this collection behavior can be shown with the fullscreen window.
+    NSWindowCollectionBehaviorFullScreenNone API_AVAILABLE(macos(10.7)) = 1 << 9, // The window can not be made fullscreen when this bit is set
     
     /* 	You may specify at most one of NSWindowCollectionBehaviorFullScreenAllowsTiling or NSWindowCollectionBehaviorFullScreenDisallowsTiling, or an assertion will be raised.
      
      The default behavior is to allow any window to participate in full screen tiling, as long as it meets certain requirements, such as being resizable and not a panel or sheet. Windows which are not full screen capable can still become a secondary tile in full screen. A window can explicitly allow itself to be placed into a full screen tile by including NSWindowCollectionBehaviorFullScreenAllowsTiling. Even if a window allows itself to be placed in a tile, it still may not be put in the tile if its minFullScreenContentSize is too large to fit. A window can explicitly disallow itself from being placed in a full screen tile by including NSWindowCollectionBehaviorFullScreenDisallowsTiling. This is useful for non-full screen capable windows to explicitly prevent themselves from being tiled. It can also be used by a full screen window to prevent any other windows from being placed in its full screen tile. */
-    NSWindowCollectionBehaviorFullScreenAllowsTiling NS_ENUM_AVAILABLE_MAC(10_11) = 1 << 11,       // This window can be a full screen tile window. It does not have to have FullScreenPrimary set.
-    NSWindowCollectionBehaviorFullScreenDisallowsTiling NS_ENUM_AVAILABLE_MAC(10_11) = 1 << 12      // This window can NOT be made a full screen tile window; it still may be allowed to be a regular FullScreenPrimary window.
-} NS_ENUM_AVAILABLE_MAC(10_5);
+    NSWindowCollectionBehaviorFullScreenAllowsTiling API_AVAILABLE(macos(10.11)) = 1 << 11,       // This window can be a full screen tile window. It does not have to have FullScreenPrimary set.
+    NSWindowCollectionBehaviorFullScreenDisallowsTiling API_AVAILABLE(macos(10.11)) = 1 << 12      // This window can NOT be made a full screen tile window; it still may be allowed to be a regular FullScreenPrimary window.
+} API_AVAILABLE(macos(10.5));
 
 
 typedef NS_ENUM(NSInteger, NSWindowAnimationBehavior) {
@@ -114,19 +115,19 @@
     NSWindowAnimationBehaviorDocumentWindow = 3,
     NSWindowAnimationBehaviorUtilityWindow = 4,
     NSWindowAnimationBehaviorAlertPanel = 5
-} NS_ENUM_AVAILABLE_MAC(10_7);
+} API_AVAILABLE(macos(10.7));
 
 
 /* Options used in +windowNumbersWithOptions:.  If no options are specified, the returned list contains window numbers for visible windows on the active space belonging to the calling application. */
 typedef NS_OPTIONS(NSUInteger, NSWindowNumberListOptions) {
     NSWindowNumberListAllApplications = 1 << 0,
     NSWindowNumberListAllSpaces = 1 << 4
-} NS_ENUM_AVAILABLE_MAC(10_6);
+} API_AVAILABLE(macos(10.6));
 
 typedef NS_OPTIONS(NSUInteger, NSWindowOcclusionState) {
     /* If set, at least part of the window is visible. If not set, the entire window is occluded. Windows with non-rectangular shapes may be completely occluded on screen but still count as visible, if their bounding box falls into a visible region. Windows that are completely transparent may also still count as visible. */
     NSWindowOcclusionStateVisible = 1UL << 1,
-} NS_ENUM_AVAILABLE_MAC(10_9);
+} API_AVAILABLE(macos(10.9));
 
 typedef NSInteger NSWindowLevel NS_TYPED_EXTENSIBLE_ENUM;
 static const NSWindowLevel NSNormalWindowLevel = kCGNormalWindowLevel;
@@ -152,7 +153,7 @@
     NSWindowZoomButton,
     NSWindowToolbarButton,
     NSWindowDocumentIconButton,
-    NSWindowDocumentVersionsButton NS_ENUM_AVAILABLE_MAC(10_7) = 6,
+    NSWindowDocumentVersionsButton API_AVAILABLE(macos(10.7)) = 6,
 };
 
 typedef NS_ENUM(NSInteger, NSWindowTitleVisibility) {
@@ -160,7 +161,7 @@
     NSWindowTitleVisible = 0,
     /* The always hidden mode hides the title and moves the toolbar up into the area previously occupied by the title. */
     NSWindowTitleHidden = 1,
-} NS_ENUM_AVAILABLE_MAC(10_10);
+} API_AVAILABLE(macos(10.10));
 
 static const NSTimeInterval NSEventDurationForever = DBL_MAX;
 
@@ -168,13 +169,13 @@
     NSWindowUserTabbingPreferenceManual,
     NSWindowUserTabbingPreferenceAlways,
     NSWindowUserTabbingPreferenceInFullScreen,
-} NS_ENUM_AVAILABLE_MAC(10_12);
+} API_AVAILABLE(macos(10.12));
 
 typedef NS_ENUM(NSInteger, NSWindowTabbingMode) {
     NSWindowTabbingModeAutomatic, // The system automatically prefers to tab this window when appropriate
     NSWindowTabbingModePreferred, // The window explicitly should prefer to tab when shown
     NSWindowTabbingModeDisallowed // The window explicitly should not prefer to tab when shown
-}  NS_ENUM_AVAILABLE_MAC(10_12);
+}  API_AVAILABLE(macos(10.12));
 
 
 typedef NSString * NSWindowFrameAutosaveName NS_SWIFT_BRIDGED_TYPEDEF;
@@ -182,100 +183,6 @@
 typedef NSString * NSWindowTabbingIdentifier NS_SWIFT_BRIDGED_TYPEDEF;
 
 @interface NSWindow : NSResponder <NSAnimatablePropertyContainer, NSMenuItemValidation, NSUserInterfaceValidations, NSUserInterfaceItemIdentification, NSAppearanceCustomization, NSAccessibilityElement, NSAccessibility>
-{
-    /*All instance variables are private*/
-    NSRect              _frame APPKIT_IVAR;
-    __kindof NSView     *_contentView APPKIT_IVAR;
-    __weak id            _delegate APPKIT_IVAR;
-    __unsafe_unretained NSResponder *_firstResponder APPKIT_IVAR;
-    NSView		*_lastLeftHit APPKIT_IVAR;
-    NSView		*_lastRightHit APPKIT_IVAR;
-    id                  _unusedWindow2 APPKIT_IVAR;
-    id                  _fieldEditor APPKIT_IVAR;
-    int                 _winEventMask APPKIT_IVAR;
-    NSInteger           _windowNum APPKIT_IVAR;
-    int			_level APPKIT_IVAR;
-    NSColor		*_backgroundColor APPKIT_IVAR;
-    __kindof NSView     *_borderView APPKIT_IVAR;
-    unsigned char	_postingDisabled APPKIT_IVAR;
-    unsigned char	_styleMask APPKIT_IVAR;
-    unsigned char	_flushDisabled APPKIT_IVAR;
-    unsigned char	_ignoreResignEvent:1 APPKIT_IVAR;
-    unsigned char	_reservedWindow:7 APPKIT_IVAR;
-    void		*_cursorRects APPKIT_IVAR;
-    void                *_trectTable APPKIT_IVAR;
-    NSImage		*_miniIcon APPKIT_IVAR;
-    int32_t		_bamboo APPKIT_IVAR;
-    NSMutableSet	*_dragTypes APPKIT_IVAR;
-    NSURL		*_representedURL APPKIT_IVAR;
-    NSSize		*_sizeLimits APPKIT_IVAR;
-    NSString		*_frameSaveName APPKIT_IVAR;
-    NSToolbar           *_toolbar APPKIT_IVAR;
-    struct __wFlags {
-        unsigned int  backing:2;
-        unsigned int  visible:1;
-        unsigned int  isMainWindow:1;
-        unsigned int  isKeyWindow:1;
-        unsigned int  hidesOnDeactivate:1;
-        unsigned int  dontFreeWhenClosed:1;
-        unsigned int  oneShot:1;
-        unsigned int  deferred:1;
-        unsigned int  cursorRectsDisabled:1;
-        unsigned int  haveFreeCursorRects:1;
-        unsigned int  validCursorRects:1;
-        unsigned int  docEdited:1;
-        unsigned int  staticDepthLimit:1;
-        unsigned int  worksWhenModal:1;
-        unsigned int  limitedBecomeKey:1;
-        unsigned int  needsFlush:1;
-        unsigned int  viewsNeedDisplay:1;
-        unsigned int  ignoredFirstMouse:1;
-        unsigned int  repostedFirstMouse:1;
-        unsigned int  windowDying:1;
-        unsigned int  tempHidden:1;
-        unsigned int  floatingPanel:1;
-        unsigned int  wantsToBeOnMainScreen:1;
-        unsigned int  needsBuildLayerTree:1;
-        unsigned int  deferCanDraw:1;
-        unsigned int  titleIsRepresentedFilename:1;
-        unsigned int  excludedFromWindowsMenu:1;
-        unsigned int  depthLimit:4;
-        unsigned int  delegateReturnsValidRequestor:1;
-        unsigned int  lmouseupPending:1;
-        unsigned int  rmouseupPending:1;
-        unsigned int  hasColorSensitiveUI:1;
-        unsigned int  wantsToRegDragTypes:1;
-        unsigned int  sentInvalidateCursorRectsMsg:1;
-        unsigned int  avoidsActivation:1;
-        unsigned int  frameSavedUsingTitle:1;
-        unsigned int  didRegDragTypes:1;
-        unsigned int  delayedOneShot:1;
-        unsigned int  postedNeedsDisplayNote:1;
-        unsigned int  unused2:1;
-        unsigned int  initialFirstResponderTempSet:1;
-        unsigned int  autodisplay:1;
-        unsigned int  tossedFirstEvent:1;
-        unsigned int  isImageCache:1;
-        unsigned int  autolayoutEngagedSomewhere:1;
-        unsigned int  hasRegisteredBackdropViews:1;
-        unsigned int  unused3:1;
-        unsigned int  keyViewSelectionDirection:2;
-        unsigned int  defaultButtonCellKETemporarilyDisabled:1;
-        unsigned int  defaultButtonCellKEDisabled:1;
-        unsigned int  menuHasBeenSet:1;
-        unsigned int  wantsToBeModal:1;
-        unsigned int  showingModalFrame:1;
-        unsigned int  isTerminating:1;
-        unsigned int  makingFirstResponderForMouseDown:1;
-        unsigned int  needsZoom:1;
-        unsigned int  sentWindowNeedsDisplayMsg:1;
-        unsigned int  wasModalAtSometime:1;
-        unsigned int  windowWillBecomeFS:1; // 64
-    } _wFlags APPKIT_IVAR;
-    id _defaultButtonCell APPKIT_IVAR;
-    NSView *_initialFirstResponderX APPKIT_IVAR;
-    NSWindowAuxiliary *_auxiliaryStorage APPKIT_IVAR;
-}
 
 + (NSRect)frameRectForContentRect:(NSRect)cRect styleMask:(NSWindowStyleMask)style;
 + (NSRect)contentRectForFrameRect:(NSRect)fRect styleMask:(NSWindowStyleMask)style;
@@ -293,33 +200,33 @@
 
 /* See the enum values for how this property works.
  */
-@property NSWindowTitleVisibility titleVisibility NS_AVAILABLE_MAC(10_10); // Default value is NSWindowTitleVisible
+@property NSWindowTitleVisibility titleVisibility API_AVAILABLE(macos(10.10)); // Default value is NSWindowTitleVisible
 
 /* When YES, the titlebar doesn't draw its background, allowing all buttons to show through, and "click through" to happen. In general, this is only useful when NSFullSizeContentViewWindowMask is set.
  */
-@property BOOL titlebarAppearsTransparent NS_AVAILABLE_MAC(10_10);
+@property BOOL titlebarAppearsTransparent API_AVAILABLE(macos(10.10));
 
 /* The contentLayoutRect will return the area inside the window that is for non-obscured content. Typically, this is the same thing as the contentView's frame. However, for windows with the NSFullSizeContentViewWindowMask set, there needs to be a way to determine the portion that is not under the toolbar. The contentLayoutRect returns the portion of the layout that is not obscured under the toolbar. contentLayoutRect is in window coordinates. It is KVO compliant. */
-@property (readonly) NSRect contentLayoutRect NS_AVAILABLE_MAC(10_10);
+@property (readonly) NSRect contentLayoutRect API_AVAILABLE(macos(10.10));
 
 /* contentLayoutGuide is a corollary to contentLayoutRect. It can be used by autolayout constraints to automatically bind to the contentLayoutRect.
  */
-@property (nullable, readonly) id contentLayoutGuide NS_AVAILABLE_MAC(10_10);
+@property (nullable, readonly) id contentLayoutGuide API_AVAILABLE(macos(10.10));
 
 /* The following methods allow you to add accessory views to the titlebar/toolbar area of a window. See NSTitlebarAccessoryViewController for more details.
  */
-@property (copy) NSArray<__kindof NSTitlebarAccessoryViewController *> *titlebarAccessoryViewControllers NS_AVAILABLE_MAC(10_10);
-- (void)addTitlebarAccessoryViewController:(NSTitlebarAccessoryViewController *)childViewController NS_AVAILABLE_MAC(10_10);
-- (void)insertTitlebarAccessoryViewController:(NSTitlebarAccessoryViewController *)childViewController atIndex:(NSInteger)index NS_AVAILABLE_MAC(10_10);
+@property (copy) NSArray<__kindof NSTitlebarAccessoryViewController *> *titlebarAccessoryViewControllers API_AVAILABLE(macos(10.10));
+- (void)addTitlebarAccessoryViewController:(NSTitlebarAccessoryViewController *)childViewController API_AVAILABLE(macos(10.10));
+- (void)insertTitlebarAccessoryViewController:(NSTitlebarAccessoryViewController *)childViewController atIndex:(NSInteger)index API_AVAILABLE(macos(10.10));
 /* NOTE: you can use this method, or removeFromParentViewController, which ever is easier. */
-- (void)removeTitlebarAccessoryViewControllerAtIndex:(NSInteger)index NS_AVAILABLE_MAC(10_10);
+- (void)removeTitlebarAccessoryViewControllerAtIndex:(NSInteger)index API_AVAILABLE(macos(10.10));
 
 
 /* setRepresentedURL:
 If url is not nil and its path is not empty, the window will show a document icon in the titlebar.  
 If the url represents a filename or other resource with a known icon, that icon will be used as the document icon.  Otherwise the default document icon will be used.  The icon can be customized using [[NSWindow standardWindowButton:NSWindowDocumentIconButton] setImage:customImage].  If url is not nil and its path is not empty, the window will have a pop-up menu which can be shown via command-click on the area containing the document icon and title.  By default, this menu will display the path components of the url.  The presence and contents of this menu can be controlled by the delegate method window:shouldPopUpDocumentPathMenu:If the url is nil or has an empty path, the window will not show a document icon and will not have a pop-up menu available via command-click.
 */
-@property (nullable, copy) NSURL *representedURL NS_AVAILABLE_MAC(10_5);
+@property (nullable, copy) NSURL *representedURL API_AVAILABLE(macos(10.5));
 @property (copy) NSString *representedFilename;
 - (void)setTitleWithRepresentedFilename:(NSString *)filename;
 @property (getter=isExcludedFromWindowsMenu) BOOL excludedFromWindowsMenu;
@@ -351,7 +258,7 @@
 */
 - (void)setFrame:(NSRect)frameRect display:(BOOL)displayFlag animate:(BOOL)animateFlag;
 
-@property (readonly) BOOL inLiveResize    NS_AVAILABLE_MAC(10_6);
+@property (readonly) BOOL inLiveResize    API_AVAILABLE(macos(10.6));
 
 @property NSSize resizeIncrements;
 @property NSSize aspectRatio;
@@ -386,14 +293,14 @@
 
 /* Indicates the thickness of a given border of the window. NSMinYEdge is the bottom edge of the window, while NSMaxYEdge is the top edge of the window. This method may throw an exception for values that don't apply to the current window styleMask; specifically, passing NSMaxYEdge for a non-textured window will always raise. The contentBorder does not include the titlebar or toolbar.
  */
-- (void)setContentBorderThickness:(CGFloat)thickness forEdge:(NSRectEdge)edge NS_AVAILABLE_MAC(10_5);
-- (CGFloat)contentBorderThicknessForEdge:(NSRectEdge)edge NS_AVAILABLE_MAC(10_5);
+- (void)setContentBorderThickness:(CGFloat)thickness forEdge:(NSRectEdge)edge API_AVAILABLE(macos(10.5));
+- (CGFloat)contentBorderThicknessForEdge:(NSRectEdge)edge API_AVAILABLE(macos(10.5));
 
-- (void)setAutorecalculatesContentBorderThickness:(BOOL)flag forEdge:(NSRectEdge)edge NS_AVAILABLE_MAC(10_5);
-- (BOOL)autorecalculatesContentBorderThicknessForEdge:(NSRectEdge)edge NS_AVAILABLE_MAC(10_5);
+- (void)setAutorecalculatesContentBorderThickness:(BOOL)flag forEdge:(NSRectEdge)edge API_AVAILABLE(macos(10.5));
+- (BOOL)autorecalculatesContentBorderThicknessForEdge:(NSRectEdge)edge API_AVAILABLE(macos(10.5));
 
 /* Calling -setMovable with a flag of NO will disable server-side dragging of the window via titlebar or background.  -setMovableByWindowBackground:YES is ignored on a window that returns NO from -isMovable.  When a window returns NO for -isMovable, it can be assigned to a different space with its relative screen position preserved.  Note that a resizable window may still be resized, and the window frame may be changed programmatically.  Applications may choose to enable application-controlled window dragging after disabling server-side dragging (perhaps to achieve snapping or pinnning) by handling the mouseDown/mouseDragged/mouseUp sequence in -sendEvent: in an NSWindow subclass.  Note that a non movable window will also not be moved (or resized) by the system in response to a display reconfiguration. */
-@property (getter=isMovable) BOOL movable NS_AVAILABLE_MAC(10_6);
+@property (getter=isMovable) BOOL movable API_AVAILABLE(macos(10.6));
 
 @property (getter=isMovableByWindowBackground) BOOL movableByWindowBackground;
 
@@ -413,7 +320,7 @@
 @property (nullable, strong) NSImage *miniwindowImage;
 @property (null_resettable, copy) NSString *miniwindowTitle;
 
-@property (readonly, strong) NSDockTile *dockTile NS_AVAILABLE_MAC(10_5);
+@property (readonly, strong) NSDockTile *dockTile API_AVAILABLE(macos(10.5));
 
 @property (getter=isDocumentEdited) BOOL documentEdited;
 @property (getter=isVisible, readonly) BOOL visible;
@@ -431,25 +338,25 @@
 @property (readonly) BOOL worksWhenModal;
 
 /* Normally, application termination is prohibited when a modal window or sheet is open, without consulting the application delegate.  Some windows like the open panel or toolbar customization sheet should not prevent application termination.  -setPreventsApplicationTerminationWhenModal:NO on a modal window or sheet will override the default behavior and allow application termination to proceed, either through the sudden termination path if enabled, or on to the next step of consulting the application delegate.  By default, -preventsApplicationTerminationWhenModal returns YES */
-@property BOOL preventsApplicationTerminationWhenModal NS_AVAILABLE_MAC(10_6);
+@property BOOL preventsApplicationTerminationWhenModal API_AVAILABLE(macos(10.6));
 
 /* Methods to convert window coordinates to screen coordinates */
-- (NSRect)convertRectToScreen:(NSRect)rect NS_AVAILABLE_MAC(10_7);
-- (NSRect)convertRectFromScreen:(NSRect)rect NS_AVAILABLE_MAC(10_7);
-- (NSPoint)convertPointToScreen:(NSPoint)point NS_AVAILABLE_MAC(10_12);
-- (NSPoint)convertPointFromScreen:(NSPoint)point NS_AVAILABLE_MAC(10_12);
+- (NSRect)convertRectToScreen:(NSRect)rect API_AVAILABLE(macos(10.7));
+- (NSRect)convertRectFromScreen:(NSRect)rect API_AVAILABLE(macos(10.7));
+- (NSPoint)convertPointToScreen:(NSPoint)point API_AVAILABLE(macos(10.12));
+- (NSPoint)convertPointFromScreen:(NSPoint)point API_AVAILABLE(macos(10.12));
 
 /* Methods to convert to/from a pixel integral backing store space */
-- (NSRect)convertRectToBacking:(NSRect)rect NS_AVAILABLE_MAC(10_7);
-- (NSRect)convertRectFromBacking:(NSRect)rect NS_AVAILABLE_MAC(10_7);
-- (NSPoint)convertPointToBacking:(NSPoint)point NS_AVAILABLE_MAC(10_14);
-- (NSPoint)convertPointFromBacking:(NSPoint)point NS_AVAILABLE_MAC(10_14);
+- (NSRect)convertRectToBacking:(NSRect)rect API_AVAILABLE(macos(10.7));
+- (NSRect)convertRectFromBacking:(NSRect)rect API_AVAILABLE(macos(10.7));
+- (NSPoint)convertPointToBacking:(NSPoint)point API_AVAILABLE(macos(10.14));
+- (NSPoint)convertPointFromBacking:(NSPoint)point API_AVAILABLE(macos(10.14));
 
 /* Use NSIntegralRectWithOptions() to produce a backing store pixel aligned rectangle from the given input rectangle in window coordinates. */
-- (NSRect)backingAlignedRect:(NSRect)rect options:(NSAlignmentOptions)options NS_AVAILABLE_MAC(10_7);
+- (NSRect)backingAlignedRect:(NSRect)rect options:(NSAlignmentOptions)options API_AVAILABLE(macos(10.7));
 
 /* Returns the scale factor representing the number of backing store pixels corresponding to each linear unit in window space on this NSWindow. This method is provided for rare cases when the explicit scale factor is needed. Please use -convert*ToBacking: methods whenever possible. */
-@property (readonly) CGFloat backingScaleFactor NS_AVAILABLE_MAC(10_7); 
+@property (readonly) CGFloat backingScaleFactor API_AVAILABLE(macos(10.7)); 
 
 - (void)performClose:(nullable id)sender;
 - (void)performMiniaturize:(nullable id)sender;
@@ -483,14 +390,11 @@
 
 /* -setSharingType: specifies whether the window content can be read and/or written from another process.  The default sharing type is NSWindowSharingReadOnly, which means other processes can read the window content (eg. for window capture) but cannot modify it.  If you set your window sharing type to NSWindowSharingNone, so that the content cannot be captured, your window will also not be able to participate in a number of system services, so this setting should be used with caution.  If you set your window sharing type to NSWindowSharingReadWrite, other processes can both read and modify the window content.
 */
-@property NSWindowSharingType sharingType NS_AVAILABLE_MAC(10_5);
+@property NSWindowSharingType sharingType API_AVAILABLE(macos(10.5));
 
-/* Reports whether threading of view drawing is enabled for this window.  Defaults to YES.
-*/
-@property BOOL allowsConcurrentViewDrawing NS_AVAILABLE_MAC(10_6);
-
-/* Sets whether threading of view drawing should be enabled for this window.  Defaults to YES.  When this is set to YES, AppKit's view system is allowed to perform -drawRect: activity for the window's views on threads other than the main thread, for views that have canDrawConcurrently == YES.  When this is set to NO, the window's views will be drawn serially as on 10.5 and earlier, even though some of the views may have canDrawConcurrently == YES.
-*/
+/* Controls whether threading of view drawing should be enabled for this window.  Defaults to YES.  When this is set to YES, AppKit's view system is allowed to perform -drawRect: activity for the window's views on threads other than the main thread, for views that have canDrawConcurrently == YES.  When this is set to NO, the window's views will be drawn serially as on 10.5 and earlier, even though some of the views may have canDrawConcurrently == YES.
+ */
+@property BOOL allowsConcurrentViewDrawing API_AVAILABLE(macos(10.6));
 
 @property BOOL displaysWhenScreenProfileChanges;
 
@@ -501,23 +405,23 @@
 
 /* This API controls whether the receiver is permitted onscreen before the user has logged in.  This property is off by default.  Alert panels and windows presented by input managers are examples of windows which should have this property set.
 */
-@property BOOL canBecomeVisibleWithoutLogin NS_AVAILABLE_MAC(10_5);
+@property BOOL canBecomeVisibleWithoutLogin API_AVAILABLE(macos(10.5));
 
 
-@property NSWindowCollectionBehavior collectionBehavior NS_AVAILABLE_MAC(10_5);
+@property NSWindowCollectionBehavior collectionBehavior API_AVAILABLE(macos(10.5));
 
 
 /* Provides for per-window control over automatic orderFront/orderOut animation behaviors added in 10.7.  Can be set to NSWindowAnimationBehaviorNone to disable Appkit's automatic animations for a given window, or to one of the other non-Default NSWindowAnimationBehavior values to override AppKit's automatic inference of appropriate animation behavior based on the window's apparent type.
 */
-@property NSWindowAnimationBehavior animationBehavior NS_AVAILABLE_MAC(10_7);
+@property NSWindowAnimationBehavior animationBehavior API_AVAILABLE(macos(10.7));
 
 
 /* Returns YES if this window is associated with the active space.  For visible windows, this API indicates whether the window is currently visible on the active space.  For offscreen windows, it indicates whether ordering the window onscreen would make it bring it onto the active space */
-@property (getter=isOnActiveSpace, readonly) BOOL onActiveSpace NS_AVAILABLE_MAC(10_6);
+@property (getter=isOnActiveSpace, readonly) BOOL onActiveSpace API_AVAILABLE(macos(10.6));
 
 /* toggleFullScreen: enters or exits for full screen. A window must have NSWindowCollectionBehaviorFullScreenAuxiliary or NSWindowCollectionBehaviorFullScreenPrimary included in the collectionBehavior property; if it does not, this method may simply do nothing.
  */
-- (void)toggleFullScreen:(nullable id)sender NS_AVAILABLE_MAC(10_7);
+- (void)toggleFullScreen:(nullable id)sender API_AVAILABLE(macos(10.7));
 
 @property (readonly, copy) NSWindowPersistableFrameDescriptor stringWithSavedFrame;
 - (void)setFrameFromString:(NSWindowPersistableFrameDescriptor)string;
@@ -540,8 +444,8 @@
  
  In general, one should not need to explicitly set the min/maxFullScreenContentSize. If an application does not change its window content upon entering full screen, then the normal auto layout min and max size will be sufficient, and one should not set these values. If an application does significantly rework the UI in full screen, then it may be necessary to set a min/maxFullScreenContentSize. This size is what is used to determine if a window can fit when it is in full screen in a tile. This property may be used even if the window does not support full screen, but are implicitly opted into supporting a full screen tile based on resizing behavior and window properties (see the collectionBehavior property). By default, the system uses auto layout to determine the min and max sizes. If auto layout is not used, contentMinSize and contentMaxSize are queried.
  */
-@property NSSize minFullScreenContentSize NS_AVAILABLE_MAC(10_11);
-@property NSSize maxFullScreenContentSize NS_AVAILABLE_MAC(10_11);
+@property NSSize minFullScreenContentSize API_AVAILABLE(macos(10.11));
+@property NSSize maxFullScreenContentSize API_AVAILABLE(macos(10.11));
 
 @property (readonly, copy) NSDictionary<NSDeviceDescriptionKey, id> *deviceDescription;
 
@@ -553,11 +457,11 @@
  If the window already has a presented sheet, it will queue up sheets presented after that. Once the presented sheet is dismissed, the next queued sheet will be presented, and so forth.
  Critical sheets will skip this queuing process and be immediately presented on top of existing sheets. The presented sheet will be temporarily disabled and be able to be interacted with after the critical sheet is dismissed, and will then continue as normal. Critical sheets should only be used for time-critical or important events, when the presentation of the sheet needs to be guaranteed (Critical Alerts will automatically use this API).
 */
-- (void)beginSheet:(NSWindow *)sheetWindow completionHandler:(void (^ __nullable)(NSModalResponse returnCode))handler NS_AVAILABLE_MAC(10_9);
-- (void)beginCriticalSheet:(NSWindow *)sheetWindow completionHandler:(void (^ __nullable)(NSModalResponse returnCode))handler NS_AVAILABLE_MAC(10_9);
-- (void)endSheet:(NSWindow *)sheetWindow NS_AVAILABLE_MAC(10_9);
-- (void)endSheet:(NSWindow *)sheetWindow returnCode:(NSModalResponse)returnCode NS_AVAILABLE_MAC(10_9);
-@property (readonly, copy) NSArray<__kindof NSWindow *> *sheets NS_AVAILABLE_MAC(10_9); // An ordered array of the sheets on the window. This consists of the presented sheets in top-to-bottom order, followed by queued sheets in the order they were queued. This does not include nested/sub-sheets.
+- (void)beginSheet:(NSWindow *)sheetWindow completionHandler:(void (^ _Nullable)(NSModalResponse returnCode))handler API_AVAILABLE(macos(10.9));
+- (void)beginCriticalSheet:(NSWindow *)sheetWindow completionHandler:(void (^ _Nullable)(NSModalResponse returnCode))handler API_AVAILABLE(macos(10.9));
+- (void)endSheet:(NSWindow *)sheetWindow API_AVAILABLE(macos(10.9));
+- (void)endSheet:(NSWindow *)sheetWindow returnCode:(NSModalResponse)returnCode API_AVAILABLE(macos(10.9));
+@property (readonly, copy) NSArray<__kindof NSWindow *> *sheets API_AVAILABLE(macos(10.9)); // An ordered array of the sheets on the window. This consists of the presented sheets in top-to-bottom order, followed by queued sheets in the order they were queued. This does not include nested/sub-sheets.
 @property (nullable, readonly, strong) NSWindow *attachedSheet; // Returns the top-most sheet if there is one or more sheets, or nil if there is no sheet.
 
 @property (getter=isSheet, readonly) BOOL sheet;
@@ -567,7 +471,7 @@
  
  Returns nil if the window is not a sheet or has no sheet parent.
  */
-@property (nullable, readonly, strong) NSWindow *sheetParent NS_AVAILABLE_MAC(10_9);
+@property (nullable, readonly, strong) NSWindow *sheetParent API_AVAILABLE(macos(10.9));
 
 
 + (nullable NSButton *)standardWindowButton:(NSWindowButton)b forStyleMask:(NSWindowStyleMask)styleMask;
@@ -580,13 +484,13 @@
 @property (nullable, weak) NSWindow *parentWindow;
 
 /// If set, the receiver will inherit the appearance of that object, as well as use KVO to observe its effectiveAppearance for changes. Typically this is used for child windows that are shown from a parent window or specific view. Defaults to NSApp.
-@property (weak, null_resettable) NSObject<NSAppearanceCustomization> *appearanceSource NS_AVAILABLE_MAC(10_14);
+@property (weak, null_resettable) NSObject<NSAppearanceCustomization> *appearanceSource API_AVAILABLE(macos(10.14));
 
-@property (nullable, strong) NSColorSpace *colorSpace NS_AVAILABLE_MAC(10_6);
+@property (nullable, strong) NSColorSpace *colorSpace API_AVAILABLE(macos(10.6));
 
 /* canRepresentDisplayGamut: returns YES if the colorSpace of the receiving window, and the colorSpace of the screen containing that window, are capable of representing the given display gamut
 */
-- (BOOL)canRepresentDisplayGamut:(NSDisplayGamut)displayGamut  NS_AVAILABLE_MAC(10_12);
+- (BOOL)canRepresentDisplayGamut:(NSDisplayGamut)displayGamut  API_AVAILABLE(macos(10.12));
 
 /* windowNumbersWithOptions: returns an autoreleased array of NSNumbers containing windowNumbers for all visible windows satisfying options.  If no options are specified, only visible windows belonging to the calling application and on the active space are included.  If options include NSWindowNumberListAllApplications, visible windows belonging to all applications are included.  If options include NSWindowNumberListAllSpaces, visible windows on all spaces are included.  Windows on the active space are returned in z-order.  
    Examples: 
@@ -597,30 +501,30 @@
       To get an array of windowNumbers visible on any space and belonging to the calling application:
 	windowNumbers = [NSWindow windowNumbersWithOptions:NSWindowNumberListAllSpaces];
 */
-+ (nullable NSArray<NSNumber *> *)windowNumbersWithOptions:(NSWindowNumberListOptions)options NS_AVAILABLE_MAC(10_6);
++ (nullable NSArray<NSNumber *> *)windowNumbersWithOptions:(NSWindowNumberListOptions)options API_AVAILABLE(macos(10.6));
 
 /* windowNumberAtPoint:belowWindowWithWindowNumber: returns the number of the frontmost window that would be hit by a mouseDown at the screen location "point".  "windowNum" can be specified to exclude a given window along with all windows above it, and may belong to any application.  If no windows are to be excluded, specify 0 for "windowNum".  The windowNumber returned may correspond to a window in another application.    
 */
-+ (NSInteger)windowNumberAtPoint:(NSPoint)point belowWindowWithWindowNumber:(NSInteger)windowNumber NS_AVAILABLE_MAC(10_6);
++ (NSInteger)windowNumberAtPoint:(NSPoint)point belowWindowWithWindowNumber:(NSInteger)windowNumber API_AVAILABLE(macos(10.6));
 
-@property (readonly) NSWindowOcclusionState occlusionState NS_AVAILABLE_MAC(10_9);
+@property (readonly) NSWindowOcclusionState occlusionState API_AVAILABLE(macos(10.9));
 
 
 #pragma mark - NSViewController Support
 
 /* The main content view controller for the window. This provides the contentView of the window. Assigning this value will remove the existing contentView and will make the contentViewController.view the main contentView for the window. The default value is nil. The contentViewController only controls the contentView, and not the title of the window. The window title can easily be bound to the contentViewController with the following: [window bind:NSTitleBinding toObject:contentViewController withKeyPath:@"title" options:nil]. Setting the contentViewController will cause the window to resize based on the current size of the contentViewController. Autolayout should be used to restrict the size of the window. The value of the contentViewController is encoded in the NIB. Directly assigning a contentView will clear out the contentViewController.
  */
-@property (nullable, strong) NSViewController *contentViewController NS_AVAILABLE_MAC(10_10);
+@property (nullable, strong) NSViewController *contentViewController API_AVAILABLE(macos(10.10));
 
 /* Convenience method for creating an autoreleased titled window with the given contentViewController. A basic NSWindow with the following attributes is made: titled, closable, resizable, miniaturizable. The window's title is automatically bound to the contentViewController's title. The size of the window can easily be controlled by utilizing autolayout and applying size constraints to the view (or its subviews). The window has isReleasedWhenClosed set to NO, and it must be explicitly retained to keep the window instance alive. To have it automatically be freed when it is closed, do the following: [window retain] and [window setReleasedWhenClosed:YES].
  */
-+ (instancetype)windowWithContentViewController:(NSViewController *)contentViewController NS_AVAILABLE_MAC(10_10);
++ (instancetype)windowWithContentViewController:(NSViewController *)contentViewController API_AVAILABLE(macos(10.10));
 
 #pragma mark - Window Dragging
 
 /* Call to start a drag (moving the window) in the Window Server process. In general, this can be done after a mouseDown event has come in and been examined by an application or view. The view may determine it wants to allow that portion of the window to start a window drag, and can hand off the work to the Window Server process by calling this method. This allows the window to participate in space switching, and other system features. Pass the original mouseDown event to the method. The method will return right away, and a mouseUp may not get sent.
  */
-- (void)performWindowDragWithEvent:(NSEvent *)event NS_AVAILABLE_MAC(10_11);
+- (void)performWindowDragWithEvent:(NSEvent *)event API_AVAILABLE(macos(10.11));
 
 #pragma mark - Keyboard UI support (Key View Loop)
 
@@ -647,52 +551,52 @@
 
 /* Allows automatic window tabbing when the value is YES. By default, this will be set to YES, but applications can explicitly opt out of all automatic tabbing by setting it to NO, and can still adopted explicit window tabbing, if desired.
  */
-@property (class) BOOL allowsAutomaticWindowTabbing NS_AVAILABLE_MAC(10_12);
+@property (class) BOOL allowsAutomaticWindowTabbing API_AVAILABLE(macos(10.12));
 
 /* Returns the user's tabbing preference as set in System Preferences. This value should be queried anytime a new window is made to see if the user wants to automatically show it in tabs.
  */
-@property (class, readonly) NSWindowUserTabbingPreference userTabbingPreference NS_AVAILABLE_MAC(10_12);
+@property (class, readonly) NSWindowUserTabbingPreference userTabbingPreference API_AVAILABLE(macos(10.12));
 
 /* Get and set the tabbing mode for this window. This should be set before a window is shown. The default value is NSWindowTabbingModeAutomatic. When the value is NSWindowTabbingModeAutomatic, the system will look at the userTabbingPreference and automatically tab windows together based on the tabbingIdentifier, when it is appropriate to do so.
  */
-@property NSWindowTabbingMode tabbingMode NS_AVAILABLE_MAC(10_12);
+@property NSWindowTabbingMode tabbingMode API_AVAILABLE(macos(10.12));
 
-/* Windows with the same tabbingIdentifier will have the ability to be tabbed together when a window is being shown. This allows aggregation of similar windows. By default, the tabbingIdentifier will be generated based on inherit window properties, such as the window class name, the delegate class name, the window controller class name, and some additional state. Windows can be explicitly made to group together by using the same tabbingIdentifier.
+/* Windows with the same tabbingIdentifier will have the ability to be tabbed together when a window is being shown. This allows aggregation of similar windows. By default, the tabbingIdentifier will be generated based on inherent window properties, such as the window class name, the delegate class name, the window controller class name, and some additional state. Windows can be explicitly made to group together by using the same tabbingIdentifier.
  */
-@property (copy) NSWindowTabbingIdentifier tabbingIdentifier NS_AVAILABLE_MAC(10_12);
+@property (copy) NSWindowTabbingIdentifier tabbingIdentifier API_AVAILABLE(macos(10.12));
 
 /* Actions that can be called to perform various tabbed window behaviors. UI that is hooked up to these items can be automatically validated by calling NSWindow's validateUserInterfaceItem.
  */
-- (IBAction)selectNextTab:(nullable id)sender NS_AVAILABLE_MAC(10_12);
-- (IBAction)selectPreviousTab:(nullable id)sender NS_AVAILABLE_MAC(10_12);
-- (IBAction)moveTabToNewWindow:(nullable id)sender NS_AVAILABLE_MAC(10_12);
-- (IBAction)mergeAllWindows:(nullable id)sender NS_AVAILABLE_MAC(10_12);
-- (IBAction)toggleTabBar:(nullable id)sender NS_AVAILABLE_MAC(10_12);
+- (IBAction)selectNextTab:(nullable id)sender API_AVAILABLE(macos(10.12));
+- (IBAction)selectPreviousTab:(nullable id)sender API_AVAILABLE(macos(10.12));
+- (IBAction)moveTabToNewWindow:(nullable id)sender API_AVAILABLE(macos(10.12));
+- (IBAction)mergeAllWindows:(nullable id)sender API_AVAILABLE(macos(10.12));
+- (IBAction)toggleTabBar:(nullable id)sender API_AVAILABLE(macos(10.12));
 /* Toggle the Tab Picker / Tab Overview UI which is invoked via "Show All Tabs". Performs the toggle in an animated fashion. Use tabGroup.isOverviewVisible to find out if it is visible or not at a given time.
  */
-- (IBAction)toggleTabOverview:(nullable id)sender NS_AVAILABLE_MAC(10_13);
+- (IBAction)toggleTabOverview:(nullable id)sender API_AVAILABLE(macos(10.13));
 
 /* This is now a cover for self.tabGroup.windows, but will return nil if the window is not showing a tab bar.
  */
-@property (readonly, copy, nullable) NSArray<NSWindow *> *tabbedWindows NS_AVAILABLE_MAC(10_12);
+@property (readonly, copy, nullable) NSArray<NSWindow *> *tabbedWindows API_AVAILABLE(macos(10.12));
 
 /* This is now a cover for [self.tabGroup addWindow:], which allows more precise placement.
  */
-- (void)addTabbedWindow:(NSWindow *)window ordered:(NSWindowOrderingMode)ordered NS_AVAILABLE_MAC(10_12);
+- (void)addTabbedWindow:(NSWindow *)window ordered:(NSWindowOrderingMode)ordered API_AVAILABLE(macos(10.12));
 
 /* Access the properties for this window when it is a tabbed window environment. See the NSWindowTab header and comments for more information.
  */
-@property (strong, readonly) NSWindowTab *tab NS_AVAILABLE_MAC(10_13);
+@property (strong, readonly) NSWindowTab *tab API_AVAILABLE(macos(10.13));
 
 /* Represents a tab group of windows. This tabGroup is lazily created on demand.
  */
-@property (readonly, weak) NSWindowTabGroup *tabGroup NS_AVAILABLE_MAC(10_13);
+@property (readonly, weak) NSWindowTabGroup *tabGroup API_AVAILABLE(macos(10.13));
 
 #pragma mark - Other
 
 /* Retrieve the layout direction of the window titlebar: this includes the standard window buttons (close/minimize/maximize buttons) and the title for this window. In general, this will return "right to left" (RTL) if the primary system language is RTL. The layout direction may be RTL even in applications that do not have a RTL language localization. This value should be utilized if an application uses titlebarAppearsTransparent and places controls underneath the titlebar.
  */
-@property (readonly) NSUserInterfaceLayoutDirection windowTitlebarLayoutDirection NS_AVAILABLE_MAC(10_12);
+@property (readonly) NSUserInterfaceLayoutDirection windowTitlebarLayoutDirection API_AVAILABLE(macos(10.12));
 
 #pragma mark -
 
@@ -701,16 +605,10 @@
 @interface NSWindow(NSEvent)
 /* Tracks events matching the supplied mask with the supplied tracking handler until the tracking handler explicitly terminates tracking. Each event is removed from the event queue then passed to the tracking handler. If a matching event does not exist in the event queue, then the main thread blocks in the specified runloop mode until an event of the requested type is received or the timeout expires. If the timeout expires, the tracking handler is called with a nil event. A negative timeout is interpreted as 0. Use NSEventDurationForever to never timeout. Tracking continues until *stop is set to YES. Calls to -nextEventMatchingMask:… are allowed inside the trackingHandler block. This method returns once tracking is terminated.
  */
-- (void)trackEventsMatchingMask:(NSEventMask)mask timeout:(NSTimeInterval)timeout mode:(NSRunLoopMode)mode handler:(void (NS_NOESCAPE ^)(NSEvent *__nullable event, BOOL *stop))trackingHandler NS_AVAILABLE_MAC(10_10);
-#if __LP64__
+- (void)trackEventsMatchingMask:(NSEventMask)mask timeout:(NSTimeInterval)timeout mode:(NSRunLoopMode)mode handler:(void (NS_NOESCAPE ^)(NSEvent *_Nullable event, BOOL *stop))trackingHandler API_AVAILABLE(macos(10.10));
 - (nullable NSEvent *)nextEventMatchingMask:(NSEventMask)mask;
 - (nullable NSEvent *)nextEventMatchingMask:(NSEventMask)mask untilDate:(nullable NSDate *)expiration inMode:(NSRunLoopMode)mode dequeue:(BOOL)deqFlag;
 - (void)discardEventsMatchingMask:(NSEventMask)mask beforeEvent:(nullable NSEvent *)lastEvent;
-#else
-- (nullable NSEvent *)nextEventMatchingMask:(NSUInteger)mask;
-- (nullable NSEvent *)nextEventMatchingMask:(NSUInteger)mask untilDate:(nullable NSDate *)expiration inMode:(NSRunLoopMode)mode dequeue:(BOOL)deqFlag;
-- (void)discardEventsMatchingMask:(NSUInteger)mask beforeEvent:(nullable NSEvent *)lastEvent;
-#endif
 
 - (void)postEvent:(NSEvent *)event atStart:(BOOL)flag;
 - (void)sendEvent:(NSEvent *)event;
@@ -762,57 +660,57 @@
 - (NSRect)window:(NSWindow *)window willPositionSheet:(NSWindow *)sheet usingRect:(NSRect)rect;
 /* If a window has a representedURL, the window will by default show a path popup menu for a command-click on a rectangle containing the window document icon button and the window title.  The window delegate may implement -window:shouldPopupDocumentPathMenu: to override NSWindow's default behavior for path popup menu.  A return of NO will prevent the menu from being shown.  A return of YES will cause the window to show the menu passed to this method, which by default will contain a menuItem for each path component of the representedURL.  If the representedURL has no path components, the menu will have no menu items.  Before returning YES, the window delegate may customize the menu by changing the menuItems.  menuItems may be added or deleted, and each menuItem title, action, or target may be modified. 
 */
-- (BOOL)window:(NSWindow *)window shouldPopUpDocumentPathMenu:(NSMenu *)menu NS_AVAILABLE_MAC(10_5);
+- (BOOL)window:(NSWindow *)window shouldPopUpDocumentPathMenu:(NSMenu *)menu API_AVAILABLE(macos(10.5));
 
 /* The window delegate may implement -window:shouldDragDocumentWithEvent:from:withPasteboard: to override NSWindow document icon's default drag behavior.  The delegate can prohibit the drag by returning NO.  Before returning NO, the delegate may implement its own dragging behavior using -[NSWindow dragImage:at:offset:event:pasteboard:source:slideBack:].  Alternatively, the delegate can enable a drag by returning YES, for example to override NSWindow's default behavior of prohibiting the drag of an edited document.  Lastly, the delegate can customize the pasteboard contents before returning YES.
 */
-- (BOOL)window:(NSWindow *)window shouldDragDocumentWithEvent:(NSEvent *)event from:(NSPoint)dragImageLocation withPasteboard:(NSPasteboard *)pasteboard NS_AVAILABLE_MAC(10_5);
+- (BOOL)window:(NSWindow *)window shouldDragDocumentWithEvent:(NSEvent *)event from:(NSPoint)dragImageLocation withPasteboard:(NSPasteboard *)pasteboard API_AVAILABLE(macos(10.5));
 
-- (NSSize)window:(NSWindow *)window willUseFullScreenContentSize:(NSSize)proposedSize NS_AVAILABLE_MAC(10_7);
+- (NSSize)window:(NSWindow *)window willUseFullScreenContentSize:(NSSize)proposedSize API_AVAILABLE(macos(10.7));
 
-- (NSApplicationPresentationOptions)window:(NSWindow *)window willUseFullScreenPresentationOptions:(NSApplicationPresentationOptions)proposedOptions NS_AVAILABLE_MAC(10_7);
+- (NSApplicationPresentationOptions)window:(NSWindow *)window willUseFullScreenPresentationOptions:(NSApplicationPresentationOptions)proposedOptions API_AVAILABLE(macos(10.7));
 
 /* The default animation between a window and its fullscreen representation is a crossfade.  With knowledge of the layout of a window before and after it enters fullscreen, an application can do a much better job on the animation.  The following API allows a window delegate to customize the animation by providing a custom window or windows containing layers or other effects.  In order to manage windows on spaces, we need the window delegate to provide a list of windows involved in the animation.  If an application does not do a custom animation, this method can be unimplemented or can return nil.  window:startCustomAnimationToEnterFullScreenWithDuration: will be called only if customWindowsToEnterFullScreenForWindow: returns non-nil.  
  */
-- (nullable NSArray<NSWindow *> *)customWindowsToEnterFullScreenForWindow:(NSWindow *)window NS_AVAILABLE_MAC(10_7);
+- (nullable NSArray<NSWindow *> *)customWindowsToEnterFullScreenForWindow:(NSWindow *)window API_AVAILABLE(macos(10.7));
 
 /* The system has started its animation into fullscreen, including transitioning to a new space.  Start the window fullscreen animation immediately, and perform the animation with the given duration to  be in sync with the system animation.  This method is called only if customWindowToEnterFullScreenForWindow: returned non-nil. 
 */
-- (void)window:(NSWindow *)window startCustomAnimationToEnterFullScreenWithDuration:(NSTimeInterval)duration NS_AVAILABLE_MAC(10_7);
+- (void)window:(NSWindow *)window startCustomAnimationToEnterFullScreenWithDuration:(NSTimeInterval)duration API_AVAILABLE(macos(10.7));
 
 /* In some cases, the transition to enter fullscreen will fail, due to being in the midst of handling some other animation or user gesture.  We will attempt to minimize these cases, but believe there is a need for failure handling.  This method indicates that there was an error, and the application should clean up any work it may have done to prepare to enter fullscreen.  This message will be sent whether or not the delegate indicated a custom animation by returning non-nil from  customWindowsToEnterFullScreenForWindow:.
 */
-- (void)windowDidFailToEnterFullScreen:(NSWindow *)window NS_AVAILABLE_MAC(10_7);
+- (void)windowDidFailToEnterFullScreen:(NSWindow *)window API_AVAILABLE(macos(10.7));
 
 /* The window is about to exit fullscreen mode.  The following API allows a window delegate to customize the animation when the window is about to exit fullscreen.  In order to manage windows on spaces, we need the window delegate to provide a list of windows involved in the animation.  If an application does not do a custom animation, this method can be unimplemented or can return nil.  window:startCustomAnimationToExitFullScreenWithDuration: will be called only if customWindowsToExitFullScreenForWindow: returns non-nil. 
 */
-- (nullable NSArray<NSWindow *> *)customWindowsToExitFullScreenForWindow:(NSWindow *)window NS_AVAILABLE_MAC(10_7);
+- (nullable NSArray<NSWindow *> *)customWindowsToExitFullScreenForWindow:(NSWindow *)window API_AVAILABLE(macos(10.7));
 
 /* The system has started its animation out of fullscreen, including transitioning back to the desktop space.  Start the window animation immediately, and perform the animation with the given duration to  be in sync with the system animation.  This method is called only if customWindowsToExitFullScreenForWindow: returned non-nil. 
 */
-- (void)window:(NSWindow *)window startCustomAnimationToExitFullScreenWithDuration:(NSTimeInterval)duration NS_AVAILABLE_MAC(10_7);
+- (void)window:(NSWindow *)window startCustomAnimationToExitFullScreenWithDuration:(NSTimeInterval)duration API_AVAILABLE(macos(10.7));
 
 /* customWindowsToEnterFullScreenForWindow:onScreen: will be called in place of customWindowsToEnterFullScreenForWindow: if both are implemented */
-- (nullable NSArray<NSWindow *> *)customWindowsToEnterFullScreenForWindow:(NSWindow *)window onScreen:(NSScreen *)screen NS_AVAILABLE_MAC(10_9);
+- (nullable NSArray<NSWindow *> *)customWindowsToEnterFullScreenForWindow:(NSWindow *)window onScreen:(NSScreen *)screen API_AVAILABLE(macos(10.9));
 
 /* window:startCustomAnimationToEnterFullScreenOnScreen:withDuration: will be called in place of window:startCustomAnimationToEnterFullScreenWithDuration: if both are implemented */
-- (void)window:(NSWindow *)window startCustomAnimationToEnterFullScreenOnScreen:(NSScreen *)screen withDuration:(NSTimeInterval)duration NS_AVAILABLE_MAC(10_9);
+- (void)window:(NSWindow *)window startCustomAnimationToEnterFullScreenOnScreen:(NSScreen *)screen withDuration:(NSTimeInterval)duration API_AVAILABLE(macos(10.9));
 
 /* In some cases, the transition to exit fullscreen will fail, due to being in the midst of handling some other animation or user gesture.  We will attempt to minimize these cases, but believe there is a need for failure handling.  This method indicates that there was an error, and the application should clean up any work it may have done to prepare to exit fullscreen.  This message will be sent whether or not the delegate indicated a custom animation by returning non-nil from  customWindowsToExitFullScreenForWindow:.
 */
-- (void)windowDidFailToExitFullScreen:(NSWindow *)window NS_AVAILABLE_MAC(10_7);
+- (void)windowDidFailToExitFullScreen:(NSWindow *)window API_AVAILABLE(macos(10.7));
 
 /* Windows entering the version browser will be resized to the size returned by this method. If either dimension of the returned size is larger than the maxPreferredFrameSize, the window will also be scaled down to ensure it fits properly in the version browser. Returned sizes larger than maxAllowedSize will be constrained to that size. If this method is not implemented, the version browser will use -window:willUseStandardFrame: to determine the resulting window frame size.
 */
-- (NSSize)window:(NSWindow *)window willResizeForVersionBrowserWithMaxPreferredSize:(NSSize)maxPreferredFrameSize maxAllowedSize:(NSSize)maxAllowedFrameSize NS_AVAILABLE_MAC(10_7);
+- (NSSize)window:(NSWindow *)window willResizeForVersionBrowserWithMaxPreferredSize:(NSSize)maxPreferredFrameSize maxAllowedSize:(NSSize)maxAllowedFrameSize API_AVAILABLE(macos(10.7));
 
 /* Method called by -[NSWindow encodeRestorableStateWithCoder:] to give the delegate a chance to encode any additional state into the NSCoder.  This state is available in the NSCoder passed to restoreWindowWithIdentifier:state:handler: . See the header NSWindowRestoration.h for more information.
 */
-- (void)window:(NSWindow *)window willEncodeRestorableState:(NSCoder *)state NS_AVAILABLE_MAC(10_7);
+- (void)window:(NSWindow *)window willEncodeRestorableState:(NSCoder *)state API_AVAILABLE(macos(10.7));
 
 /* Method called by -[NSWindow restoreStateWithCoder:] to give the delegate a chance to restore its own state, which it may decode from the NSCoder. See the header NSWindowRestoration.h for more information.
 */
-- (void)window:(NSWindow *)window didDecodeRestorableState:(NSCoder *)state NS_AVAILABLE_MAC(10_7);
+- (void)window:(NSWindow *)window didDecodeRestorableState:(NSCoder *)state API_AVAILABLE(macos(10.7));
 
 /* Notifications
 */
@@ -831,20 +729,20 @@
 - (void)windowDidUpdate:(NSNotification *)notification;
 - (void)windowDidChangeScreen:(NSNotification *)notification;
 - (void)windowDidChangeScreenProfile:(NSNotification *)notification;
-- (void)windowDidChangeBackingProperties:(NSNotification *)notification NS_AVAILABLE_MAC(10_7); // added in 10.7.3
+- (void)windowDidChangeBackingProperties:(NSNotification *)notification API_AVAILABLE(macos(10.7)); // added in 10.7.3
 - (void)windowWillBeginSheet:(NSNotification *)notification;
 - (void)windowDidEndSheet:(NSNotification *)notification;
-- (void)windowWillStartLiveResize:(NSNotification *)notification NS_AVAILABLE_MAC(10_6);
-- (void)windowDidEndLiveResize:(NSNotification *)notification NS_AVAILABLE_MAC(10_6);
-- (void)windowWillEnterFullScreen:(NSNotification *)notification NS_AVAILABLE_MAC(10_7);
-- (void)windowDidEnterFullScreen:(NSNotification *)notification NS_AVAILABLE_MAC(10_7);
-- (void)windowWillExitFullScreen:(NSNotification *)notification NS_AVAILABLE_MAC(10_7);
-- (void)windowDidExitFullScreen:(NSNotification *)notification NS_AVAILABLE_MAC(10_7);
-- (void)windowWillEnterVersionBrowser:(NSNotification *)notification NS_AVAILABLE_MAC(10_7);
-- (void)windowDidEnterVersionBrowser:(NSNotification *)notification NS_AVAILABLE_MAC(10_7);
-- (void)windowWillExitVersionBrowser:(NSNotification *)notification NS_AVAILABLE_MAC(10_7);
-- (void)windowDidExitVersionBrowser:(NSNotification *)notification NS_AVAILABLE_MAC(10_7);
-- (void)windowDidChangeOcclusionState:(NSNotification *)notification NS_AVAILABLE_MAC(10_9);
+- (void)windowWillStartLiveResize:(NSNotification *)notification API_AVAILABLE(macos(10.6));
+- (void)windowDidEndLiveResize:(NSNotification *)notification API_AVAILABLE(macos(10.6));
+- (void)windowWillEnterFullScreen:(NSNotification *)notification API_AVAILABLE(macos(10.7));
+- (void)windowDidEnterFullScreen:(NSNotification *)notification API_AVAILABLE(macos(10.7));
+- (void)windowWillExitFullScreen:(NSNotification *)notification API_AVAILABLE(macos(10.7));
+- (void)windowDidExitFullScreen:(NSNotification *)notification API_AVAILABLE(macos(10.7));
+- (void)windowWillEnterVersionBrowser:(NSNotification *)notification API_AVAILABLE(macos(10.7));
+- (void)windowDidEnterVersionBrowser:(NSNotification *)notification API_AVAILABLE(macos(10.7));
+- (void)windowWillExitVersionBrowser:(NSNotification *)notification API_AVAILABLE(macos(10.7));
+- (void)windowDidExitVersionBrowser:(NSNotification *)notification API_AVAILABLE(macos(10.7));
+- (void)windowDidChangeOcclusionState:(NSNotification *)notification API_AVAILABLE(macos(10.9));
 @end
 
 
@@ -868,10 +766,10 @@
 
 /* NSWindowDidChangeBackingPropertiesNotification is posted on 10.7.3 and later, when a window's backingScaleFactor and/or its colorSpace changes.  When running on a system version where this new notification is available, applications should use it instead of NSWindowDidChangeScreenProfileNotification to watch for changes to either of these backing store properties.  Many applications won't have any need to watch for this notification, but those that perform sophisticated color handling or manually manage their own caches of window-resolution-and/or/colorspace-appropriate bitmapped images will find this notification useful, as a prompt to invalidate their caches or schedule other reassessment for the new resolution and/or color space as needed.  The notification's userInfo dictionary specifies the window's previous backingScaleFactor and colorSpace.  You can compare these with the window's new backingScaleFactor and colorSpace at the time of the notification, to determine which of these two properties (potentially both) changed.
 */
-APPKIT_EXTERN NSNotificationName const NSWindowDidChangeBackingPropertiesNotification NS_AVAILABLE_MAC(10_7); // added in 10.7.3; userInfo keys: NSBackingPropertyOldScaleFactorKey, NSBackingPropertyOldColorSpaceKey
+APPKIT_EXTERN NSNotificationName const NSWindowDidChangeBackingPropertiesNotification API_AVAILABLE(macos(10.7)); // added in 10.7.3; userInfo keys: NSBackingPropertyOldScaleFactorKey, NSBackingPropertyOldColorSpaceKey
 
-APPKIT_EXTERN NSString * const NSBackingPropertyOldScaleFactorKey NS_AVAILABLE_MAC(10_7); // added in 10.7.3; an NSNumber
-APPKIT_EXTERN NSString * const NSBackingPropertyOldColorSpaceKey NS_AVAILABLE_MAC(10_7);  // added in 10.7.3; an NSColorSpace
+APPKIT_EXTERN NSString * const NSBackingPropertyOldScaleFactorKey API_AVAILABLE(macos(10.7)); // added in 10.7.3; an NSNumber
+APPKIT_EXTERN NSString * const NSBackingPropertyOldColorSpaceKey API_AVAILABLE(macos(10.7));  // added in 10.7.3; an NSColorSpace
 
 
 /* NSWindowDidChangeScreenProfileNotification is posted when a window's display's color profile changes, or when the window moves to a display that has a different color profile.  When running on 10.7.3 or later, this notification is still posted for compatibility, but modern applications should instead watch for NSWindowDidChangeBackingPropertiesNotification, which is posted for both color space and resolution changes, and facilitates handling both in a single update and redisplay pass.
@@ -879,67 +777,67 @@
 APPKIT_EXTERN NSNotificationName NSWindowDidChangeScreenProfileNotification;
 
 /* NSWindowWillStartLiveResizeNotification is sent when the user starts a live resize operation via a mouseDown in the resize corner.  The notification will be sent before the window size is changed.  Note that this notification is sent once for a sequence of window resize operations */
-APPKIT_EXTERN NSNotificationName const NSWindowWillStartLiveResizeNotification  NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSNotificationName const NSWindowWillStartLiveResizeNotification  API_AVAILABLE(macos(10.6));
 /* NSWindowDidEndLiveResizeNotification is sent after the user ends a live resize operation via a mouseUp in the resize corner.  The notification will be sent after the final window size change.    Note that this notification is sent once for a sequence of window resize operations */
-APPKIT_EXTERN NSNotificationName const NSWindowDidEndLiveResizeNotification  NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSNotificationName const NSWindowWillEnterFullScreenNotification NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSNotificationName const NSWindowDidEnterFullScreenNotification NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSNotificationName const NSWindowWillExitFullScreenNotification NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSNotificationName const NSWindowDidExitFullScreenNotification NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSNotificationName const NSWindowWillEnterVersionBrowserNotification NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSNotificationName const NSWindowDidEnterVersionBrowserNotification NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSNotificationName const NSWindowWillExitVersionBrowserNotification NS_AVAILABLE_MAC(10_7);
-APPKIT_EXTERN NSNotificationName const NSWindowDidExitVersionBrowserNotification NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN NSNotificationName const NSWindowDidEndLiveResizeNotification  API_AVAILABLE(macos(10.6));
+APPKIT_EXTERN NSNotificationName const NSWindowWillEnterFullScreenNotification API_AVAILABLE(macos(10.7));
+APPKIT_EXTERN NSNotificationName const NSWindowDidEnterFullScreenNotification API_AVAILABLE(macos(10.7));
+APPKIT_EXTERN NSNotificationName const NSWindowWillExitFullScreenNotification API_AVAILABLE(macos(10.7));
+APPKIT_EXTERN NSNotificationName const NSWindowDidExitFullScreenNotification API_AVAILABLE(macos(10.7));
+APPKIT_EXTERN NSNotificationName const NSWindowWillEnterVersionBrowserNotification API_AVAILABLE(macos(10.7));
+APPKIT_EXTERN NSNotificationName const NSWindowDidEnterVersionBrowserNotification API_AVAILABLE(macos(10.7));
+APPKIT_EXTERN NSNotificationName const NSWindowWillExitVersionBrowserNotification API_AVAILABLE(macos(10.7));
+APPKIT_EXTERN NSNotificationName const NSWindowDidExitVersionBrowserNotification API_AVAILABLE(macos(10.7));
 /* Upon receiving this notification, you can query the NSWindow for its current occlusion state. Note that this only notifies about changes in the state of the occlusion, not when the occlusion region changes. You can use this notification to increase responsiveness and save power, by halting any expensive calculations that the user can not see. */
-APPKIT_EXTERN NSNotificationName const NSWindowDidChangeOcclusionStateNotification NS_AVAILABLE_MAC(10_9);
+APPKIT_EXTERN NSNotificationName const NSWindowDidChangeOcclusionStateNotification API_AVAILABLE(macos(10.9));
 
 @interface NSWindow(NSDeprecated)
 
-- (void)cacheImageInRect:(NSRect)rect NS_DEPRECATED_MAC(10_0, 10_13, "This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior");
-- (void)restoreCachedImage NS_DEPRECATED_MAC(10_0, 10_13, "This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior");
-- (void)discardCachedImage NS_DEPRECATED_MAC(10_0, 10_13, "This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior");
+- (void)cacheImageInRect:(NSRect)rect API_DEPRECATED("This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior", macos(10.0,10.13));
+- (void)restoreCachedImage API_DEPRECATED("This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior", macos(10.0,10.13));
+- (void)discardCachedImage API_DEPRECATED("This method shouldn’t be used as it doesn’t work in all drawing situations; instead, a subview should be used that implements the desired drawing behavior", macos(10.0,10.13));
 
-+ (void)menuChanged:(NSMenu *)menu NS_DEPRECATED_MAC(10_0, 10_11, "This method does not do anything and should not be called.");
++ (void)menuChanged:(NSMenu *)menu API_DEPRECATED("This method does not do anything and should not be called.", macos(10.0,10.11));
 
 /* gState is unused and should not be called.
  */
-- (NSInteger)gState NS_DEPRECATED_MAC(10_0, 10_10, "This method is unused and should not be called.");
+- (NSInteger)gState API_DEPRECATED("This method is unused and should not be called.", macos(10.0,10.10));
 
 /* The base/screen conversion methods are deprecated in 10.7 and later. Please use one of convertRectToScreen:, convertRectFromScreen:, convertPointToScreen:, or convertPointFromScreen: instead.  */
-- (NSPoint)convertBaseToScreen:(NSPoint)point NS_DEPRECATED_MAC(10_0, 10_7, "Use -convertRectToScreen: or -convertPointToScreen: instead");
-- (NSPoint)convertScreenToBase:(NSPoint)point NS_DEPRECATED_MAC(10_0, 10_7, "Use -convertRectFromScreen or -convertPointFromScreen: instead");
+- (NSPoint)convertBaseToScreen:(NSPoint)point API_DEPRECATED("Use -convertRectToScreen: or -convertPointToScreen: instead", macos(10.0,10.7));
+- (NSPoint)convertScreenToBase:(NSPoint)point API_DEPRECATED("Use -convertRectFromScreen or -convertPointFromScreen: instead", macos(10.0,10.7));
 
 /* This method is deprecated and should not be used by applications targeting Mac OS X 10.7 or later.
  The implementation of this method will always return 1.0.  Please use -convertRectToBacking: and -backingScaleFactor instead.
  */
-- (CGFloat)userSpaceScaleFactor NS_DEPRECATED_MAC(10_4, 10_7, "Use -convertRectToBacking: and -backingScaleFactor instead");
+- (CGFloat)userSpaceScaleFactor API_DEPRECATED("Use -convertRectToBacking: and -backingScaleFactor instead", macos(10.4,10.7));
 
-- (void)useOptimizedDrawing:(BOOL)flag NS_DEPRECATED_MAC(10_0, 10_10, "This method does not do anything and should not be called.");
+- (void)useOptimizedDrawing:(BOOL)flag API_DEPRECATED("This method does not do anything and should not be called.", macos(10.0,10.10));
 
 /* canStoreColor has not been needed or used in a while and is deprecated. */
-- (BOOL)canStoreColor NS_DEPRECATED_MAC(10_0, 10_10, "This method does not do anything and should not be called.");
+- (BOOL)canStoreColor API_DEPRECATED("This method does not do anything and should not be called.", macos(10.0,10.10));
 
-- (void)disableFlushWindow NS_DEPRECATED_MAC(10_0, 10_14, "Use +[NSAnimationContext runAnimationGroup:completionHandler:] to perform atomic updates across runloop invocations.");
-- (void)enableFlushWindow NS_DEPRECATED_MAC(10_0, 10_14, "Use +[NSAnimationContext runAnimationGroup:completionHandler:] to perform atomic updates across runloop invocations.");
-@property (getter=isFlushWindowDisabled, readonly) BOOL flushWindowDisabled NS_DEPRECATED_MAC(10_0, 10_14, "Use +[NSAnimationContext runAnimationGroup:completionHandler:] to perform atomic updates across runloop invocations.");
-- (void)flushWindow NS_DEPRECATED_MAC(10_0, 10_14, "Allow AppKit's automatic deferred display mechanism to take care of flushing any graphics contexts as needed.");
-- (void)flushWindowIfNeeded NS_DEPRECATED_MAC(10_0, 10_14, "Allow AppKit's automatic deferred display mechanism to take care of flushing any graphics contexts as needed.");
-@property (getter=isAutodisplay) BOOL autodisplay NS_DEPRECATED_MAC(10_0, 10_14, "Use +[NSAnimationContext runAnimationGroup:completionHandler:] to temporarily prevent AppKit's automatic deferred display mechanism from drawing.");
+- (void)disableFlushWindow API_DEPRECATED("Use +[NSAnimationContext runAnimationGroup:completionHandler:] to perform atomic updates across runloop invocations.", macos(10.0,10.14));
+- (void)enableFlushWindow API_DEPRECATED("Use +[NSAnimationContext runAnimationGroup:completionHandler:] to perform atomic updates across runloop invocations.", macos(10.0,10.14));
+@property (getter=isFlushWindowDisabled, readonly) BOOL flushWindowDisabled API_DEPRECATED("Use +[NSAnimationContext runAnimationGroup:completionHandler:] to perform atomic updates across runloop invocations.", macos(10.0,10.14));
+- (void)flushWindow API_DEPRECATED("Allow AppKit's automatic deferred display mechanism to take care of flushing any graphics contexts as needed.", macos(10.0,10.14));
+- (void)flushWindowIfNeeded API_DEPRECATED("Allow AppKit's automatic deferred display mechanism to take care of flushing any graphics contexts as needed.", macos(10.0,10.14));
+@property (getter=isAutodisplay) BOOL autodisplay API_DEPRECATED("Use +[NSAnimationContext runAnimationGroup:completionHandler:] to temporarily prevent AppKit's automatic deferred display mechanism from drawing.", macos(10.0,10.14));
 
 /* Returns NSGraphicsContext used to render the receiver's content on the screen for the calling thread.
  */
-@property (nullable, readonly, strong) NSGraphicsContext *graphicsContext NS_DEPRECATED_MAC(10_0, 10_14, "Add instances of NSView to display content in a window.");
+@property (nullable, readonly, strong) NSGraphicsContext *graphicsContext API_DEPRECATED("Add instances of NSView to display content in a window.", macos(10.0,10.14));
 
-@property (getter=isOneShot) BOOL oneShot NS_DEPRECATED_MAC(10_0, 10_14, "This property does not do anything and should not be used");
+@property (getter=isOneShot) BOOL oneShot API_DEPRECATED("This property does not do anything and should not be used", macos(10.0,10.14));
 
 typedef NS_ENUM(NSUInteger, NSWindowBackingLocation) {
     NSWindowBackingLocationDefault = 0,        // System determines if window backing store is in VRAM or main memory
     NSWindowBackingLocationVideoMemory = 1,        // Window backing store is in VRAM
     NSWindowBackingLocationMainMemory = 2        // Window backing store is in main memory
-} NS_ENUM_DEPRECATED_MAC(10_5, 10_14);
+} API_DEPRECATED("", macos(10.5,10.14));
 
-@property NSWindowBackingLocation preferredBackingLocation NS_DEPRECATED_MAC(10_5, 10_14, "This property does not do anything and should not be used");
-@property (readonly) NSWindowBackingLocation backingLocation NS_DEPRECATED_MAC(10_5, 10_14, "This property does not do anything and should not be used");
+@property NSWindowBackingLocation preferredBackingLocation API_DEPRECATED("This property does not do anything and should not be used", macos(10.5,10.14));
+@property (readonly) NSWindowBackingLocation backingLocation API_DEPRECATED("This property does not do anything and should not be used", macos(10.5,10.14));
 
 // showsResizeIndicator is soft-deprecated in 10.14. It is ignored on 10.7 and newer, and should not be used.
 @property BOOL showsResizeIndicator;
@@ -948,28 +846,31 @@
 
 /* Deprecated legacy style mask constants. Prefer to use NSWindowStyleMask values instead.
  */
-static const NSWindowStyleMask NSBorderlessWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskBorderless", 10_0, 10_12) = NSWindowStyleMaskBorderless;
-static const NSWindowStyleMask NSTitledWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskTitled", 10_0, 10_12) = NSWindowStyleMaskTitled;
-static const NSWindowStyleMask NSClosableWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskClosable", 10_0, 10_12) = NSWindowStyleMaskClosable;
-static const NSWindowStyleMask NSMiniaturizableWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskMiniaturizable", 10_0, 10_12) = NSWindowStyleMaskMiniaturizable;
-static const NSWindowStyleMask NSResizableWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskResizable", 10_0, 10_12) = NSWindowStyleMaskResizable;
-static const NSWindowStyleMask NSTexturedBackgroundWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskTexturedBackground", 10_0, 10_12) = NSWindowStyleMaskTexturedBackground;
-static const NSWindowStyleMask NSUnifiedTitleAndToolbarWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskUnifiedTitleAndToolbar", 10_0, 10_12) = NSWindowStyleMaskUnifiedTitleAndToolbar;
-static const NSWindowStyleMask NSFullScreenWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskFullScreen", 10_0, 10_12) = NSWindowStyleMaskFullScreen;
-static const NSWindowStyleMask NSFullSizeContentViewWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskFullSizeContentView", 10_0, 10_12) = NSWindowStyleMaskFullSizeContentView;
-static const NSWindowStyleMask NSUtilityWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskUtilityWindow", 10_0, 10_12) = NSWindowStyleMaskUtilityWindow;
-static const NSWindowStyleMask NSDocModalWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskDocModalWindow", 10_0, 10_12) = NSWindowStyleMaskDocModalWindow;
-static const NSWindowStyleMask NSNonactivatingPanelMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskNonactivatingPanel", 10_0, 10_12) = NSWindowStyleMaskNonactivatingPanel;
-static const NSWindowStyleMask NSHUDWindowMask NS_DEPRECATED_WITH_REPLACEMENT_MAC("NSWindowStyleMaskHUDWindow", 10_0, 10_12) = NSWindowStyleMaskHUDWindow;
-static const NSWindowStyleMask NSUnscaledWindowMask NS_DEPRECATED_MAC(10_0, 10_9, "NSUnscaledWindowMask is deprecated and has no effect. The scale factor for a window backing store is dynamic and dependent on the screen it is placed on.") = 1 << 11;
+static const NSWindowStyleMask NSBorderlessWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskBorderless", macos(10.0,10.12)) = NSWindowStyleMaskBorderless;
+static const NSWindowStyleMask NSTitledWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskTitled", macos(10.0,10.12)) = NSWindowStyleMaskTitled;
+static const NSWindowStyleMask NSClosableWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskClosable", macos(10.0,10.12)) = NSWindowStyleMaskClosable;
+static const NSWindowStyleMask NSMiniaturizableWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskMiniaturizable", macos(10.0,10.12)) = NSWindowStyleMaskMiniaturizable;
+static const NSWindowStyleMask NSResizableWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskResizable", macos(10.0,10.12)) = NSWindowStyleMaskResizable;
+static const NSWindowStyleMask NSTexturedBackgroundWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskTexturedBackground", macos(10.0,10.12)) = NSWindowStyleMaskTexturedBackground;
+static const NSWindowStyleMask NSUnifiedTitleAndToolbarWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskUnifiedTitleAndToolbar", macos(10.0,10.12)) = NSWindowStyleMaskUnifiedTitleAndToolbar;
+static const NSWindowStyleMask NSFullScreenWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskFullScreen", macos(10.0,10.12)) = NSWindowStyleMaskFullScreen;
+static const NSWindowStyleMask NSFullSizeContentViewWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskFullSizeContentView", macos(10.0,10.12)) = NSWindowStyleMaskFullSizeContentView;
+static const NSWindowStyleMask NSUtilityWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskUtilityWindow", macos(10.0,10.12)) = NSWindowStyleMaskUtilityWindow;
+static const NSWindowStyleMask NSDocModalWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskDocModalWindow", macos(10.0,10.12)) = NSWindowStyleMaskDocModalWindow;
+static const NSWindowStyleMask NSNonactivatingPanelMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskNonactivatingPanel", macos(10.0,10.12)) = NSWindowStyleMaskNonactivatingPanel;
+static const NSWindowStyleMask NSHUDWindowMask API_DEPRECATED_WITH_REPLACEMENT("NSWindowStyleMaskHUDWindow", macos(10.0,10.12)) = NSWindowStyleMaskHUDWindow;
+static const NSWindowStyleMask NSUnscaledWindowMask API_DEPRECATED("NSUnscaledWindowMask is deprecated and has no effect. The scale factor for a window backing store is dynamic and dependent on the screen it is placed on.", macos(10.0,10.9)) = 1 << 11;
 
 /* Deprecated window button constants
  */
-static const NSWindowButton NSWindowFullScreenButton NS_DEPRECATED_MAC(10_7, 10_12, "The standard window button for NSWindowFullScreenButton is always nil; use NSWindowZoomButton instead") = (NSWindowButton)7;
+static const NSWindowButton NSWindowFullScreenButton API_DEPRECATED("The standard window button for NSWindowFullScreenButton is always nil; use NSWindowZoomButton instead", macos(10.7,10.12)) = (NSWindowButton)7;
 
 /* Deprecated window levels
  */
-static const NSWindowLevel NSDockWindowLevel NS_DEPRECATED_MAC(10_0, 10_13) = kCGDockWindowLevel;
+static const NSWindowLevel NSDockWindowLevel API_DEPRECATED("", macos(10.0,10.13)) = kCGDockWindowLevel;
+
+
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSWindowController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSWindowController.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2019-05-29 21:44:40.000000000 -0700
@@ -12,30 +12,11 @@
 #import <AppKit/NSWindow.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @class NSArray, NSDocument, NSStoryboard, NSViewController, NSWindow;
 
-@interface NSWindowController : NSResponder <NSSeguePerforming> {
-@private
-    NSWindow *_window APPKIT_IVAR;
-    NSNibName _windowNibName APPKIT_IVAR;
-    NSDocument *_document APPKIT_IVAR;
-    NSArray *_topLevelObjects APPKIT_IVAR;
-    __weak id _owner APPKIT_IVAR;
-    struct __wcFlags {
-        unsigned int shouldCloseDocument:1;
-        unsigned int shouldCascade:1;
-        unsigned int nibIsLoaded:1;
-        unsigned int nibNameIsPath:1;
-        unsigned int settingWindowsContentViewController:1;
-        unsigned int didInitWithCoder:1;
-        unsigned int nibIsMakingConnections:1;
-        unsigned int sentWindowWillLoad:1;
-        unsigned int RESERVED:24;
-    } _wcFlags APPKIT_IVAR;
-    NSString *_frameAutosaveName APPKIT_IVAR;
-    id _moreVars APPKIT_IVAR;
-}
+@interface NSWindowController : NSResponder <NSSeguePerforming>
 
 /* Designated Initializer.  window can be nil.  All other -init... methods call this, and then possibly do other setup.
  */
@@ -105,7 +86,7 @@
 
 /* The view controller for the window's contentView. Tracks the window property of the same name.
  */
-@property (nullable, strong) NSViewController *contentViewController NS_AVAILABLE_MAC(10_10);
+@property (nullable, strong) NSViewController *contentViewController API_AVAILABLE(macos(10.10));
 
 /* The window getter will load the nib file (if there is one and it has not yet been loaded) and then return the window.  If it has to load the window, it will first call -windowWillLoad, then -loadWindow, then -windowDidLoad.  To affect nib loading or do something before or after it happens, you should always override those other methods.
  
@@ -143,7 +124,7 @@
 
 /* The Storyboard the WindowController was loaded from. Returns nil if the WindowController was not loaded from a Storyboard.
  */
-@property(nullable, readonly, strong) NSStoryboard *storyboard NS_AVAILABLE_MAC(10_10);
+@property(nullable, readonly, strong) NSStoryboard *storyboard API_AVAILABLE(macos(10.10));
 
 @end
 
@@ -151,10 +132,11 @@
 
 /* Dismisses the WindowController.  Does nothing if the receiver is not currently presented.
  */
-- (IBAction)dismissController:(nullable id)sender NS_AVAILABLE_MAC(10_10);
+- (IBAction)dismissController:(nullable id)sender API_AVAILABLE(macos(10.10));
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
 
 
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSWindowRestoration.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowRestoration.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSWindowRestoration.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowRestoration.h	2019-05-29 21:44:42.000000000 -0700
@@ -16,6 +16,7 @@
 
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @protocol NSWindowRestoration <NSObject>
 /* The following message is sent to request that a window be restored.  If the receiver knows how to restore the identified window, it should invoke the completion handler with the window, possibly creating it.  It is acceptable to invoke the completion handler with a pre-existing window, though you should not pass the same window to more than one completion handler.  If the receiver cannot restore the identified window (for example, the window referenced a document that has been deleted), it should invoke the completion handler with a nil window.  In Mac OS X 10.7, the error parameter is ignored.
@@ -25,7 +26,7 @@
  Note that the receiver may invoke the completion handler before or after the method returns, and on any queue.  If you plan to invoke the completion handler after the method returns, you must copy the completion handler via the -copy method, and -release it after you invoke it.  It is not necessary or recommended for implementations of this method to order restored windows onscreen (for example, the window may have been minimized, in which case it will not be ordered onscreen).
  
  */
-+ (void)restoreWindowWithIdentifier:(NSUserInterfaceItemIdentifier)identifier state:(NSCoder *)state completionHandler:(void (^)(NSWindow * __nullable, NSError * __nullable))completionHandler NS_AVAILABLE_MAC(10_7);
++ (void)restoreWindowWithIdentifier:(NSUserInterfaceItemIdentifier)identifier state:(NSCoder *)state completionHandler:(void (^)(NSWindow * _Nullable, NSError * _Nullable))completionHandler API_AVAILABLE(macos(10.7));
 @end
 
 /* NSDocumentController implements the NSWindowRestoration protocol.  It is set as the restoration class for document windows.  You may subclass it and override the restoreWindowWithIdentifier:state:completionHandler: method to control how documents are restored. */
@@ -40,24 +41,24 @@
  
  Unlike the class-level counterpart, this method returns BOOL.  A YES return means that the window is recognized and that the completion handler will be called (or has already been called).  A NO return means that the window was not recognized and the completion handler will not be called.  If you override this and return YES, it is important that the completion handler be called, even if the window you pass to it is nil; otherwise the app will never finish restoring its state.
 */
-- (BOOL)restoreWindowWithIdentifier:(NSUserInterfaceItemIdentifier)identifier state:(NSCoder *)state completionHandler:(void (^)(NSWindow * __nullable, NSError * __nullable))completionHandler NS_AVAILABLE_MAC(10_7);
+- (BOOL)restoreWindowWithIdentifier:(NSUserInterfaceItemIdentifier)identifier state:(NSCoder *)state completionHandler:(void (^)(NSWindow * _Nullable, NSError * _Nullable))completionHandler API_AVAILABLE(macos(10.7));
 
 @end
 
 /* NSApplicationDidFinishRestoringWindowsNotification is posted when the application is finished restoring windows, that is, when all the completion handlers from restoreWindowWithIdentifier:state:completionHandler: have been called.  This is always posted after NSApplicationWillFinishLaunching, but may be posted before or after NSApplicationDidFinishLaunching, depending on whether clients copy the completion handlers and invoke them later.  If there were no windows to restore, then this notification is still posted at the corresponding point in app launch (between NSApplicationWillFinishLaunchingNotification and NSApplicationDidFinishLaunchingNotification).  The object is NSApplication, and there is no user info.
  */
-APPKIT_EXTERN NSNotificationName const NSApplicationDidFinishRestoringWindowsNotification NS_AVAILABLE_MAC(10_7);
+APPKIT_EXTERN NSNotificationName const NSApplicationDidFinishRestoringWindowsNotification API_AVAILABLE(macos(10.7));
 
 
 @interface NSWindow (NSUserInterfaceRestoration)
 
 /* Determines whether the window should be restored on relaunch.  By default, windows with NSTitledWindowMask set in the styleMask are restorable, and windows without it set are not.
  */
-@property (getter=isRestorable) BOOL restorable NS_AVAILABLE_MAC(10_7);
+@property (getter=isRestorable) BOOL restorable API_AVAILABLE(macos(10.7));
 
 /* Set and get the class that is responsible for restoring the window.  The default implementation of -[NSWindowController setDocument:] will set the restoration class of the window to the shared NSDocumentController's class.
  */
-@property (nullable, assign) Class<NSWindowRestoration> restorationClass NS_AVAILABLE_MAC(10_7);
+@property (nullable, assign) Class<NSWindowRestoration> restorationClass API_AVAILABLE(macos(10.7));
 
 /* Disable or enable snapshot restoration. While snapshot restoration is disabled, the window will not be snapshotted for restorable state. */
 - (void)disableSnapshotRestoration;
@@ -71,26 +72,26 @@
 
 /* Method called on the main thread to save the receiver's restorable state.  The receiver is passed an NSCoder that supports keyed encoding (but not decoding), and should encode its restorable state. If you override this method, you should call through to super.  You should not otherwise invoke this method.  If you encode an object that implements the NSUserInterfaceItemIdentification protocol, the object itself is not archived; only its identifier is stored.  Thus, for example, a window may efficiently store its firstResponder as restorable state. If you have objects which may take a long time to fetch or encode, consider implementing encodeRestorableStateWithCoder:backgroundQueue: instead of this method.
  */
-- (void)encodeRestorableStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
+- (void)encodeRestorableStateWithCoder:(NSCoder *)coder API_AVAILABLE(macos(10.7));
 
 /* A variant of encodeRestorableStateWithCoder:. This method is also called on the main thread, and the receiver may use the provided thread-safe NSCoder to encode restorable state synchronously. In addition, the receiver may enqueue asynchronous work that will encode additional restorable state using the provided serial background NSOperationQueue, if that state is safe to be accessed and encoded in such a fashion. Encoding will be considered finished once the enqueued operations are finished. If you override this method, you should call through to super. You should not otherwise invoke this method.
  */
-- (void)encodeRestorableStateWithCoder:(NSCoder *)coder backgroundQueue:(NSOperationQueue *)queue NS_AVAILABLE_MAC(10_13);
+- (void)encodeRestorableStateWithCoder:(NSCoder *)coder backgroundQueue:(NSOperationQueue *)queue API_AVAILABLE(macos(10.13));
 
 
 /* Method called to restore state.  The receiver is passed an NSCoder that supports keyed decoding (but not encoding).  The receiver should decode any previously stored state.  If you override this method, you should call through to super.  You should not otherwise invoke this method.
 */
-- (void)restoreStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
+- (void)restoreStateWithCoder:(NSCoder *)coder API_AVAILABLE(macos(10.7));
 
 
 /* Method that you may call to indicate that the restorable state is invalid.  At some point in the future, encodeRestorableStateWithCoder: will be called to encode the restorable state.  You should not override this method.
 */
-- (void)invalidateRestorableState NS_AVAILABLE_MAC(10_7);
+- (void)invalidateRestorableState API_AVAILABLE(macos(10.7));
 
 
 /* Returns a set of key paths, representing paths of properties that should be persistent.  The frameworks will observe these key paths via KVO and automatically persist their values as part of the persistent state, and restore them on relaunch.  The values of the key paths should implement keyed archiving.  The base implementation returns an empty array.
 */
-@property (class, readonly, copy) NSArray<NSString *> *restorableStateKeyPaths NS_AVAILABLE_MAC(10_7);
+@property (class, readonly, copy) NSArray<NSString *> *restorableStateKeyPaths API_AVAILABLE(macos(10.7));
 
 @end
 
@@ -105,8 +106,8 @@
  
  These methods are thread safe.
  */
-- (void)extendStateRestoration NS_AVAILABLE_MAC(10_7);
-- (void)completeStateRestoration NS_AVAILABLE_MAC(10_7);
+- (void)extendStateRestoration API_AVAILABLE(macos(10.7));
+- (void)completeStateRestoration API_AVAILABLE(macos(10.7));
 
 @end
 
@@ -118,15 +119,16 @@
 
 If your document has variable or optional windows, you may override this to create the requested window, and then call the completion handler with it.  This allows you to use the default document reopening behavior, but intervene at the point of creating the windows.  The parameters are the same as in the class method +restoreWindowWithIdentifier:state:completionHandler:. 
 */
-- (void)restoreDocumentWindowWithIdentifier:(NSUserInterfaceItemIdentifier)identifier state:(NSCoder *)state completionHandler:(void (^)(NSWindow * __nullable, NSError * __nullable))completionHandler NS_AVAILABLE_MAC(10_7);
+- (void)restoreDocumentWindowWithIdentifier:(NSUserInterfaceItemIdentifier)identifier state:(NSCoder *)state completionHandler:(void (^)(NSWindow * _Nullable, NSError * _Nullable))completionHandler API_AVAILABLE(macos(10.7));
 
 /* NSDocument implements the NSRestorableState methods, even though it itself is not an NSResponder. */
-- (void)encodeRestorableStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
-- (void)encodeRestorableStateWithCoder:(NSCoder *)coder backgroundQueue:(NSOperationQueue *)queue NS_AVAILABLE_MAC(10_13);
-- (void)restoreStateWithCoder:(NSCoder *)coder NS_AVAILABLE_MAC(10_7);
-- (void)invalidateRestorableState NS_AVAILABLE_MAC(10_7);
-@property (class, readonly, copy) NSArray<NSString *> *restorableStateKeyPaths NS_AVAILABLE_MAC(10_7);
+- (void)encodeRestorableStateWithCoder:(NSCoder *)coder API_AVAILABLE(macos(10.7));
+- (void)encodeRestorableStateWithCoder:(NSCoder *)coder backgroundQueue:(NSOperationQueue *)queue API_AVAILABLE(macos(10.13));
+- (void)restoreStateWithCoder:(NSCoder *)coder API_AVAILABLE(macos(10.7));
+- (void)invalidateRestorableState API_AVAILABLE(macos(10.7));
+@property (class, readonly, copy) NSArray<NSString *> *restorableStateKeyPaths API_AVAILABLE(macos(10.7));
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSWindowScripting.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowScripting.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSWindowScripting.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowScripting.h	2019-05-29 21:44:40.000000000 -0700
@@ -8,6 +8,7 @@
 #import <AppKit/NSWindow.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 @class NSCloseCommand;
 @class NSScriptCommand;
@@ -36,4 +37,5 @@
 
 @end
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSWindowTab.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSWindowTab.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTab.h	2019-05-29 21:44:40.000000000 -0700
@@ -9,26 +9,14 @@
 #import <AppKit/AppKitDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
-@class NSWindow, NSView, NSTabBarItem, NSImage;
+@class NSWindow, NSView, NSImage;
 
 /* This class encapsulates all the state and properties for a window when it exists in a tabbed window environment. See [NSWindow allowsAutomaticWindowTabbing] and [NSWindow tabbingIdentifier]. These properties can be set at anytime, but will only take effect when the window is shown in a tab.
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
-@interface NSWindowTab : NSObject {
-@private
-    NSString *_title APPKIT_IVAR;
-    NSAttributedString *_attributedTitle APPKIT_IVAR;
-    NSString *_toolTip APPKIT_IVAR;
-    NSImage *_image APPKIT_IVAR;
-    NSView *_accessoryView APPKIT_IVAR;
-    NSTabBarItem *_tabBarItem APPKIT_IVAR;
-    __weak NSWindow *_window APPKIT_IVAR;
-
-#if !__OBJC2__
-    void *_extraReserved[2] __unused APPKIT_IVAR;
-#endif
-}
+API_AVAILABLE(macos(10.13))
+@interface NSWindowTab : NSObject
 
 /* The tab title for this window when in a tab. By default it follows the window.title. You can override this by explicitly setting it to something custom. Setting it to nil will make it follow the window.title again. */
 @property (copy, null_resettable) NSString *title;
@@ -47,4 +35,5 @@
 @end
 
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSWindowTabGroup.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSWindowTabGroup.h	2019-06-05 16:45:37.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowTabGroup.h	2019-05-29 21:44:39.000000000 -0700
@@ -9,14 +9,12 @@
 #import <AppKit/NSWindow.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
 /* NSWindowTabGroup represents a group of windows that are shown together in one tab group. See NSWindow's tabGroup property.
  */
-NS_CLASS_AVAILABLE_MAC(10_13)
-@interface NSWindowTabGroup : NSObject {
-@private
-    NSWindowTabbingIdentifier _identifier APPKIT_IVAR;
-}
+API_AVAILABLE(macos(10.13))
+@interface NSWindowTabGroup : NSObject
 
 /* The identifier for this group; all windows in the group will have the same identifier.
  */
@@ -48,4 +46,5 @@
 @end
 
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/AppKit.framework/Headers/NSWorkspace.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h
--- /tmp/70810-24984/AppKit.framework/Headers/NSWorkspace.h	2019-06-05 16:45:36.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h	2019-05-29 21:44:40.000000000 -0700
@@ -9,30 +9,14 @@
 #import <Foundation/NSArray.h>
 #import <Foundation/NSDictionary.h>
 #import <Foundation/NSGeometry.h>
-#import <Foundation/NSAppleEventDescriptor.h>
 #import <Foundation/NSFileManager.h>
 #import <AppKit/AppKitDefines.h>
+#import <mach/machine.h>
 
 NS_ASSUME_NONNULL_BEGIN
+API_UNAVAILABLE_BEGIN(ios)
 
-@class NSColor, NSError, NSImage, NSView, NSNotificationCenter, NSURL, NSScreen, NSRunningApplication;
-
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
+@class NSColor, NSError, NSImage, NSView, NSNotificationCenter, NSURL, NSScreen, NSRunningApplication, NSWorkspaceOpenConfiguration, NSAppleEventDescriptor;
 
 typedef NS_OPTIONS(NSUInteger, NSWorkspaceIconCreationOptions) {
     NSExcludeQuickDrawElementsIconCreationOption    = 1 << 1,
@@ -40,23 +24,7 @@
 };
 
 
-/* The following keys can be used in the configuration dictionary of the launchApplicationAtURL:, openURL:, and openURL:withApplicationAtURL: methods.  Each key is optional, and if omitted, default behavior is applied. */
-typedef NSString * NSWorkspaceLaunchConfigurationKey NS_TYPED_ENUM;
-APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationAppleEvent NS_AVAILABLE_MAC(10_6); //the first NSAppleEventDescriptor to send to the new app.  If an instance of the app is already running, this is sent to that app.
-APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationArguments NS_AVAILABLE_MAC(10_6); //an NSArray of NSStrings, passed to the new app in the argv parameter.  Ignored if a new instance is not launched.
-APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationEnvironment NS_AVAILABLE_MAC(10_6); //an NSDictionary, mapping NSStrings to NSStrings, containing environment variables to set for the new app.  Ignored if a new instance is not launched.
-APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationArchitecture NS_AVAILABLE_MAC(10_6); //an NSNumber containing an NSBundleExecutableArchitecture (from NSBundle.h).  Ignored if a new instance is not launched.
-
-@interface NSWorkspace : NSObject {
-  /*All instance variables are private*/
-  @private
-    NSNotificationCenter *notificationCenter APPKIT_IVAR;
-#if ! __LP64__
-    int deviceStatusCount APPKIT_IVAR;
-    int applicationStatusCount APPKIT_IVAR;
-    id _reservedWorkspace1 APPKIT_IVAR;
-#endif
-}
+@interface NSWorkspace : NSObject
 
 /* Get the shared instance of NSWorkspace.  This method will create an instance of NSWorkspace if it has not been created yet.  You should not attempt to instantiate instances of NSWorkspace yourself, and you should not attempt to subclass NSWorkspace. */
 @property (class, readonly, strong) NSWorkspace *sharedWorkspace;
@@ -64,52 +32,34 @@
 /* Returns the NSNotificationCenter for this NSWorkspace.  All notifications in this header file must be registered on this notification center.  If you register on other notification centers, you will not receive the notifications. */
 @property (readonly, strong) NSNotificationCenter *notificationCenter;
 
-/* Open a file at some path.  If you use the variant without the withApplication: parameter, or if you pass nil for this parameter, the default application is used.  The appName parameter may be a full path to an application, or just the application's name, with or without the .app extension.  If you pass YES for andDeactivate:, or call a variant without this parameter, the calling app is deactivated before the new app is launched, so that the new app may come to the foreground unless the user switches to another application in the interim.  Passing YES for andDeactivate: is generally recommended.
- */
-- (BOOL)openFile:(NSString *)fullPath;
-- (BOOL)openFile:(NSString *)fullPath withApplication:(nullable NSString *)appName;
-- (BOOL)openFile:(NSString *)fullPath withApplication:(nullable NSString *)appName andDeactivate:(BOOL)flag;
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
+/* Launch the application at the specified URL with the given configuration. The completion handler is called on a concurrent queue with either the NSRunningApplication on success, or an NSError on failure. */
+- (void)openApplicationAtURL:(NSURL *)applicationURL configuration:(NSWorkspaceOpenConfiguration *)configuration completionHandler:(void (^ _Nullable)(NSRunningApplication *_Nullable app, NSError *_Nullable error))completionHandler API_AVAILABLE(macos(10.15));
 
 /* Activate the Finder and open a window selecting the file at the given path.  If fullPath is nil, this will instead open the directory specified by rootFullPath, and not select any file. If rootFullPath is the empty string (@""), the file is selected in the main viewer. Otherwise, a new file viewer is opened.
  */
 - (BOOL)selectFile:(nullable NSString *)fullPath inFileViewerRootedAtPath:(NSString *)rootFullPath;
 
 /* Activate the Finder, and open one or more windows selecting the files at the given fileURLs. */
-- (void)activateFileViewerSelectingURLs:(NSArray<NSURL *> *)fileURLs NS_AVAILABLE_MAC(10_6);
+- (void)activateFileViewerSelectingURLs:(NSArray<NSURL *> *)fileURLs API_AVAILABLE(macos(10.6));
 
 /* Displays a Spotlight search results window in Finder for the specified query string. Finder becomes the active application, if possible. The user can further refine the search via the Finder UI. Returns YES if the communication with Finder was successful.
  */
-- (BOOL)showSearchResultsForQueryString:(NSString *)queryString NS_AVAILABLE_MAC(10_6);
+- (BOOL)showSearchResultsForQueryString:(NSString *)queryString API_AVAILABLE(macos(10.6));
 
 /* noteFileSystemChanged: informs listeners of a filesystem change, using the FNNotifyByPath() API.  As the FNNotify API has been supplanted by the FSEvents API, the use of this method is discouraged. */
 - (void)noteFileSystemChanged:(NSString *)path;
 
 /* Get, by reference, the name of the app used to open a file at the given path, and the type of the file.  The type of the file will either be a filename extension or an HFS type encoded with NSFileTypeForHFSTypeCode(). Both strings are returned autoreleased.  The method returns YES if successful, NO if not. */
-- (BOOL)getInfoForFile:(NSString *)fullPath application:(NSString * __nullable* __nullable)appName type:(NSString * __nullable* __nullable)type;
+- (BOOL)getInfoForFile:(NSString *)fullPath application:(NSString * _Nullable* _Nullable)appName type:(NSString * _Nullable* _Nullable)type;
 
 /* Indicates whether a given directory is a package.  Returns YES if the file is a package, NO if not, or if the file does not exist or the operation otherwise failed.  A file may be a package because its filename extension indicates so (for example, .framework) or because it has the package bit set. */
 - (BOOL)isFilePackageAtPath:(NSString *)fullPath;
@@ -128,10 +78,10 @@
 - (BOOL)setIcon:(nullable NSImage *)image forFile:(NSString *)fullPath options:(NSWorkspaceIconCreationOptions)options;
 
 /* Get the array of file labels as NSStrings.  The file label index for a particular file is available as a property on the URL.  You may listen for NSWorkspaceDidChangeFileLabelsNotification to be notified when these change. */
-@property (readonly, copy) NSArray<NSString *> *fileLabels NS_AVAILABLE_MAC(10_6);
+@property (readonly, copy) NSArray<NSString *> *fileLabels API_AVAILABLE(macos(10.6));
 
 /* Get the corresponding array of file label colors.  This array has the same number of elements as fileLabels, and the color at a given index corresponds to the label at the same index . You may listen for NSWorkspaceDidChangeFileLabelsNotification to be notified when these change. */
-@property (readonly, copy) NSArray<NSColor *> *fileLabelColors NS_AVAILABLE_MAC(10_6);
+@property (readonly, copy) NSArray<NSColor *> *fileLabelColors API_AVAILABLE(macos(10.6));
 
 /* Asynchronous file operations.  recycleURLs moves the given files to the trash, and duplicateURLs duplicates them in the same manner as the Finder.  If completionHandler is not nil, it will be called when the operation is complete, on the same dispatch queue that was used for the recycleURLs: call.  Within the completion handler, the newURLs dictionary parameter maps the given URLs to their new URLs in the Trash.  Files that could not be moved to the Trash will not be present in the dictionary.
  
@@ -139,8 +89,8 @@
  
  These methods may show a progress indicator, or other user interface elements, at AppKit's discretion.  In Mac OS X 10.6, these methods require that the main run loop be run in a common mode.
 */
-- (void)recycleURLs:(NSArray<NSURL *> *)URLs completionHandler:(void (^ __nullable)(NSDictionary<NSURL *, NSURL *> * newURLs, NSError * __nullable error))handler NS_AVAILABLE_MAC(10_6);
-- (void)duplicateURLs:(NSArray<NSURL *> *)URLs completionHandler:(void (^ __nullable)(NSDictionary<NSURL *, NSURL *> * newURLs, NSError * __nullable error))handler NS_AVAILABLE_MAC(10_6);
+- (void)recycleURLs:(NSArray<NSURL *> *)URLs completionHandler:(void (^ _Nullable)(NSDictionary<NSURL *, NSURL *> * newURLs, NSError * _Nullable error))handler API_AVAILABLE(macos(10.6));
+- (void)duplicateURLs:(NSArray<NSURL *> *)URLs completionHandler:(void (^ _Nullable)(NSDictionary<NSURL *, NSURL *> * newURLs, NSError * _Nullable error))handler API_AVAILABLE(macos(10.6));
 
 /* Gets information about the filesystem.  fullPath is the path to any file or directory on the filesystem, including the filesystem's mount point.  The returned values have the following significance:
    - isRemovable: whether the filesystem is backed by removable media, such as a CD or floppy disk.
@@ -149,13 +99,13 @@
    - description: typically the type of the volume or the name of the filesystem
    - the file system type, for example, 'hfs'
 */
-- (BOOL)getFileSystemInfoForPath:(NSString *)fullPath isRemovable:(nullable BOOL *)removableFlag isWritable:(nullable BOOL *)writableFlag isUnmountable:(nullable BOOL *)unmountableFlag description:(NSString * __nullable * __nullable)description type:(NSString * __nullable * __nullable)fileSystemType;
+- (BOOL)getFileSystemInfoForPath:(NSString *)fullPath isRemovable:(nullable BOOL *)removableFlag isWritable:(nullable BOOL *)writableFlag isUnmountable:(nullable BOOL *)unmountableFlag description:(NSString * _Nullable * _Nullable)description type:(NSString * _Nullable * _Nullable)fileSystemType;
 
 /* Attempt to eject the volume mounted at the given path.  Returns YES if successful, NO if not, for example, if the volume is not ejectable. */
 - (BOOL)unmountAndEjectDeviceAtPath:(NSString *)path;
 
 /* Same as unmountAndEjectDeviceAtPath, except it takes an NSURL and returns an NSError. */
-- (BOOL)unmountAndEjectDeviceAtURL:(NSURL *)url error:(NSError **)error NS_AVAILABLE_MAC(10_6);
+- (BOOL)unmountAndEjectDeviceAtURL:(NSURL *)url error:(NSError **)error API_AVAILABLE(macos(10.6));
 
 /* extendPowerOffBy: is currently not implemented.  Do not use it. */
 - (NSInteger)extendPowerOffBy:(NSInteger)requested;
@@ -164,52 +114,41 @@
 - (void)hideOtherApplications;
 
 /* Get the URL for the application with the given identifier.  This uses various heuristics in case multiple apps have the same bundle ID.  This returns nil if no app has the bundle identifier.*/
-- (nullable NSURL *)URLForApplicationWithBundleIdentifier:(NSString *)bundleIdentifier NS_AVAILABLE_MAC(10_6);
+- (nullable NSURL *)URLForApplicationWithBundleIdentifier:(NSString *)bundleIdentifier API_AVAILABLE(macos(10.6));
 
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
-
+- (nullable NSURL *)URLForApplicationToOpenURL:(NSURL *)url API_AVAILABLE(macos(10.6));
 
 /* Gets the frontmost application, which is the application that will receive key events.  This is observable through KVO. */
-@property (nullable, readonly, strong) NSRunningApplication *frontmostApplication NS_AVAILABLE_MAC(10_7);
+@property (nullable, readonly, strong) NSRunningApplication *frontmostApplication API_AVAILABLE(macos(10.7));
 
 /* Gets the menu bar owning application, which is the application that currently owns and draws the menu bar. This is observable through KVO. */
-@property (nullable, readonly, strong) NSRunningApplication *menuBarOwningApplication NS_AVAILABLE_MAC(10_7);
+@property (nullable, readonly, strong) NSRunningApplication *menuBarOwningApplication API_AVAILABLE(macos(10.7));
 
 
 /* Given an absolute file path, return the uniform type identifier (UTI) of the file, if one can be determined. Otherwise, return nil after setting *outError to an NSError that encapsulates the reason why the file's type could not be determined. If the file at the end of the path is a symbolic link the type of the symbolic link will be returned.
 
 You can invoke this method to get the UTI of an existing file.  To get the UTI of a URL, use the NSURLTypeIdentifierKey file system resource key from NSURL.h.
 */
-- (nullable NSString *)typeOfFile:(NSString *)absoluteFilePath error:(NSError **)outError NS_AVAILABLE_MAC(10_5);
+- (nullable NSString *)typeOfFile:(NSString *)absoluteFilePath error:(NSError **)outError API_AVAILABLE(macos(10.5));
 
 /* Given a UTI, return a string that describes the document type and is fit to present to the user, or nil for failure.
 
 You can invoke this method to get the name of a type that must be shown to the user, in an alert about your application's inability to handle the type, for instance.
 */
-- (nullable NSString *)localizedDescriptionForType:(NSString *)typeName NS_AVAILABLE_MAC(10_5);
+- (nullable NSString *)localizedDescriptionForType:(NSString *)typeName API_AVAILABLE(macos(10.5));
 
 /* Given a UTI, return the best file name extension to use when creating a file of that type, or nil for failure.
 
 You can invoke this method when your application has only the base name of a file that's being written and it has to append a file name extension so that the file's type can be reliably identified later on.
 */
-- (nullable NSString *)preferredFilenameExtensionForType:(NSString *)typeName NS_AVAILABLE_MAC(10_5);
+- (nullable NSString *)preferredFilenameExtensionForType:(NSString *)typeName API_AVAILABLE(macos(10.5));
 
 /* Given a file name extension and a UTI, return YES if the file name extension is a valid tag for the identified type, NO otherwise.
 
 You can invoke this method when your application needs to check if a file name extension can be used to reliably identify the type later on. For example, NSSavePanel uses this method to validate any extension that the user types in the panel's file name field.  
 */
-- (BOOL)filenameExtension:(NSString *)filenameExtension isValidForType:(NSString *)typeName NS_AVAILABLE_MAC(10_5);
+- (BOOL)filenameExtension:(NSString *)filenameExtension isValidForType:(NSString *)typeName API_AVAILABLE(macos(10.5));
 
 /* Given two UTIs, return YES if the first "conforms to" to the second in the uniform type identifier hierarchy, NO otherwise. This method will always return YES if the two strings are equal, so you can also use it with other kinds of type name, including those declared in CFBundleTypeName Info.plist entries in apps that don't take advantage of the support for UTIs that was added to Cocoa in Mac OS 10.5.
 
@@ -217,8 +156,58 @@
     
 Use this method instead of merely comparing UTIs for equality.
 */
-- (BOOL)type:(NSString *)firstTypeName conformsToType:(NSString *)secondTypeName NS_AVAILABLE_MAC(10_5);
+- (BOOL)type:(NSString *)firstTypeName conformsToType:(NSString *)secondTypeName API_AVAILABLE(macos(10.5));
+
+
+@end
+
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
 
 @end
 
@@ -228,15 +217,15 @@
 
 /* The value is an NSNumber containing an NSImageScaling.  If this is not specified, NSImageScaleProportionallyUpOrDown is used.  Note: NSImageScaleProportionallyDown is not currently supported.
  */
-APPKIT_EXTERN NSWorkspaceDesktopImageOptionKey const NSWorkspaceDesktopImageScalingKey NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSWorkspaceDesktopImageOptionKey const NSWorkspaceDesktopImageScalingKey API_AVAILABLE(macos(10.6));
 
 /* The value is an NSNumber containing a BOOL, which affects the interpretation of Proportional scaling types.  A NO value will make the image fully visible, but there may be empty space on the sides or top and bottom.  A YES value will cause the image to fill the entire screen, but the image may be clipped.  If this is not specified, NO is assumed.  Non-proportional scaling types ignore this value.
  */
-APPKIT_EXTERN NSWorkspaceDesktopImageOptionKey const NSWorkspaceDesktopImageAllowClippingKey NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSWorkspaceDesktopImageOptionKey const NSWorkspaceDesktopImageAllowClippingKey API_AVAILABLE(macos(10.6));
 
 /* The value is an NSColor, which is used to fill any empty space around the image.  If not specified, a default value is used.  Currently, only colors that use or can be converted to use NSCalibratedRGBColorSpace are supported, and any alpha value is ignored.
  */
-APPKIT_EXTERN NSWorkspaceDesktopImageOptionKey const NSWorkspaceDesktopImageFillColorKey NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSWorkspaceDesktopImageOptionKey const NSWorkspaceDesktopImageFillColorKey API_AVAILABLE(macos(10.6));
 
 
 /* Desktop images */
@@ -246,15 +235,15 @@
 
   You should normally NOT present a user interface for picking the options.  Instead, just choose appropriate defaults and allow the user to adjust them in the System Preference Pane.
  */
-- (BOOL)setDesktopImageURL:(NSURL *)url forScreen:(NSScreen *)screen options:(NSDictionary<NSWorkspaceDesktopImageOptionKey, id> *)options error:(NSError **)error NS_AVAILABLE_MAC(10_6);
+- (BOOL)setDesktopImageURL:(NSURL *)url forScreen:(NSScreen *)screen options:(NSDictionary<NSWorkspaceDesktopImageOptionKey, id> *)options error:(NSError **)error API_AVAILABLE(macos(10.6));
 
 /* Returns the URL for the desktop image for the given screen.
  */
-- (nullable NSURL *)desktopImageURLForScreen:(NSScreen *)screen NS_AVAILABLE_MAC(10_6);
+- (nullable NSURL *)desktopImageURLForScreen:(NSScreen *)screen API_AVAILABLE(macos(10.6));
 
 /* Returns the options dictionary for the desktop image for the given screen.
  */
-- (nullable NSDictionary<NSWorkspaceDesktopImageOptionKey, id> *)desktopImageOptionsForScreen:(NSScreen *)screen NS_AVAILABLE_MAC(10_6);
+- (nullable NSDictionary<NSWorkspaceDesktopImageOptionKey, id> *)desktopImageOptionsForScreen:(NSScreen *)screen API_AVAILABLE(macos(10.6));
 
 @end
 
@@ -263,17 +252,14 @@
     NSWorkspaceAuthorizationTypeCreateSymbolicLink,
     NSWorkspaceAuthorizationTypeSetAttributes,
     NSWorkspaceAuthorizationTypeReplaceFile,
-} NS_AVAILABLE_MAC(10_14);
+} API_AVAILABLE(macos(10.14));
 
-NS_AVAILABLE_MAC(10_14)
-@interface NSWorkspaceAuthorization : NSObject {
-@private
-    id _private;
-}
+API_AVAILABLE(macos(10.14))
+@interface NSWorkspaceAuthorization : NSObject
 @end
 
 @interface NSWorkspace (NSWorkspaceAuthorization)
-- (void)requestAuthorizationOfType:(NSWorkspaceAuthorizationType)type completionHandler:(void (^)(NSWorkspaceAuthorization * _Nullable authorization, NSError * _Nullable error))completionHandler NS_AVAILABLE_MAC(10_14);
+- (void)requestAuthorizationOfType:(NSWorkspaceAuthorizationType)type completionHandler:(void (^)(NSWorkspaceAuthorization * _Nullable authorization, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(10.14));
 @end
 
 @interface NSFileManager (NSWorkspaceAuthorization)
@@ -301,7 +287,7 @@
  
  All other NSFileManager methods invoked on this instance will behave normally.
  */
-+ (instancetype)fileManagerWithAuthorization:(NSWorkspaceAuthorization *)authorization NS_AVAILABLE_MAC(10_14);
++ (instancetype)fileManagerWithAuthorization:(NSWorkspaceAuthorization *)authorization API_AVAILABLE(macos(10.14));
 
 @end
 
@@ -309,28 +295,28 @@
 
 /* In Mac OS X 10.6 and later, all application notifications have the following key in their userInfo.  Its value is an instance of NSRunningApplication, representing the affected app.
  */
-APPKIT_EXTERN NSString * const NSWorkspaceApplicationKey NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSString * const NSWorkspaceApplicationKey API_AVAILABLE(macos(10.6));
 
 APPKIT_EXTERN NSNotificationName NSWorkspaceWillLaunchApplicationNotification;	//	see above
 APPKIT_EXTERN NSNotificationName NSWorkspaceDidLaunchApplicationNotification;	//	see above
 APPKIT_EXTERN NSNotificationName NSWorkspaceDidTerminateApplicationNotification;	//	see above
-APPKIT_EXTERN NSNotificationName const NSWorkspaceDidHideApplicationNotification NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSNotificationName const NSWorkspaceDidUnhideApplicationNotification NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSNotificationName const NSWorkspaceDidActivateApplicationNotification NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSNotificationName const NSWorkspaceDidDeactivateApplicationNotification NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSNotificationName const NSWorkspaceDidHideApplicationNotification API_AVAILABLE(macos(10.6));
+APPKIT_EXTERN NSNotificationName const NSWorkspaceDidUnhideApplicationNotification API_AVAILABLE(macos(10.6));
+APPKIT_EXTERN NSNotificationName const NSWorkspaceDidActivateApplicationNotification API_AVAILABLE(macos(10.6));
+APPKIT_EXTERN NSNotificationName const NSWorkspaceDidDeactivateApplicationNotification API_AVAILABLE(macos(10.6));
 
 
 /* Volume notifications */
 
 /* In Mac OS X 10.6 and later, the following keys are available in the userInfo of NSWorkspaceDidMountNotification, NSWorkspaceWillUnmountNotification, NSWorkspaceDidUnmountNotification, and NSWorkspaceDidRenameVolumeNotification.
 */
-APPKIT_EXTERN NSString * const NSWorkspaceVolumeLocalizedNameKey NS_AVAILABLE_MAC(10_6); //NSString containing the user-visible name of the volume
-APPKIT_EXTERN NSString * const NSWorkspaceVolumeURLKey NS_AVAILABLE_MAC(10_6);  //NSURL containing the mount path of the volume
+APPKIT_EXTERN NSString * const NSWorkspaceVolumeLocalizedNameKey API_AVAILABLE(macos(10.6)); //NSString containing the user-visible name of the volume
+APPKIT_EXTERN NSString * const NSWorkspaceVolumeURLKey API_AVAILABLE(macos(10.6));  //NSURL containing the mount path of the volume
 
 /* The following additional keys are provided in the userInfo of NSWorkspaceDidRenameVolumeNotification.
  */
-APPKIT_EXTERN NSString * const NSWorkspaceVolumeOldLocalizedNameKey NS_AVAILABLE_MAC(10_6); //NSString containing the old user-visible name of the volume
-APPKIT_EXTERN NSString * const NSWorkspaceVolumeOldURLKey NS_AVAILABLE_MAC(10_6);  //NSURL containing the old mount path of the volume
+APPKIT_EXTERN NSString * const NSWorkspaceVolumeOldLocalizedNameKey API_AVAILABLE(macos(10.6)); //NSString containing the old user-visible name of the volume
+APPKIT_EXTERN NSString * const NSWorkspaceVolumeOldURLKey API_AVAILABLE(macos(10.6));  //NSURL containing the old mount path of the volume
 
 APPKIT_EXTERN NSNotificationName NSWorkspaceDidMountNotification;		//	@"NSDevicePath"
 APPKIT_EXTERN NSNotificationName NSWorkspaceDidUnmountNotification;		//	@"NSDevicePath"
@@ -338,7 +324,7 @@
 
 /* NSWorkspaceDidRenameVolumeNotification is posted when a volume changes its name and/or mount path.  These typically change simultaneously, in which case only one notification is posted.
  */
-APPKIT_EXTERN NSNotificationName const NSWorkspaceDidRenameVolumeNotification NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSNotificationName const NSWorkspaceDidRenameVolumeNotification API_AVAILABLE(macos(10.6));
 
 
 /* Power notifications */
@@ -347,8 +333,8 @@
 APPKIT_EXTERN NSNotificationName NSWorkspaceWillSleepNotification;
 APPKIT_EXTERN NSNotificationName NSWorkspaceDidWakeNotification;
 
-APPKIT_EXTERN NSNotificationName const NSWorkspaceScreensDidSleepNotification	NS_AVAILABLE_MAC(10_6);
-APPKIT_EXTERN NSNotificationName const NSWorkspaceScreensDidWakeNotification	NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSNotificationName const NSWorkspaceScreensDidSleepNotification	API_AVAILABLE(macos(10.6));
+APPKIT_EXTERN NSNotificationName const NSWorkspaceScreensDidWakeNotification	API_AVAILABLE(macos(10.6));
 
 /* Session notifications */
 APPKIT_EXTERN NSNotificationName NSWorkspaceSessionDidBecomeActiveNotification;
@@ -359,24 +345,86 @@
 
 /* NSWorkspaceDidChangeFileLabelsNotification is posted when the user changes a file label color name or the color itself.  The notification object is always NSWorkspace, and there is no user info.
  */
-APPKIT_EXTERN NSNotificationName const NSWorkspaceDidChangeFileLabelsNotification NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSNotificationName const NSWorkspaceDidChangeFileLabelsNotification API_AVAILABLE(macos(10.6));
 
-APPKIT_EXTERN NSNotificationName const NSWorkspaceActiveSpaceDidChangeNotification NS_AVAILABLE_MAC(10_6);
+APPKIT_EXTERN NSNotificationName const NSWorkspaceActiveSpaceDidChangeNotification API_AVAILABLE(macos(10.6));
 
 
 /* Everything remaining in this header is deprecated and should not be used. */
-typedef NSString * NSWorkspaceFileOperationName NS_DEPRECATED_MAC(10_0, 10_11) NS_TYPED_ENUM;
+typedef NSString * NSWorkspaceFileOperationName API_DEPRECATED("", macos(10.0,10.11)) NS_TYPED_ENUM;
+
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
+
+/* The following keys can be used in the configuration dictionary of the launchApplicationAtURL:, openURL:, and openURL:withApplicationAtURL: methods. Each key is optional, and if omitted, default behavior is applied. */
+typedef NSString * NSWorkspaceLaunchConfigurationKey API_DEPRECATED("Use NSWorkspaceOpenConfiguration instead.", macos(10.6,API_TO_BE_DEPRECATED)) NS_TYPED_ENUM;
+APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationAppleEvent API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setAppleEvent:] instead.", macos(10.6,API_TO_BE_DEPRECATED)); //the first NSAppleEventDescriptor to send to the new app. If an instance of the app is already running, this is sent to that app.
+APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationArguments API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setArguments:] instead.", macos(10.6,API_TO_BE_DEPRECATED)); //an NSArray of NSStrings, passed to the new app in the argv parameter. Ignored if a new instance is not launched.
+APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationEnvironment API_DEPRECATED("Use -[NSWorkspaceOpenConfiguration setEnvironment:] instead.", macos(10.6,API_TO_BE_DEPRECATED)); //an NSDictionary, mapping NSStrings to NSStrings, containing environment variables to set for the new app. Ignored if a new instance is not launched.
+APPKIT_EXTERN NSWorkspaceLaunchConfigurationKey const NSWorkspaceLaunchConfigurationArchitecture API_DEPRECATED("Do not specify an architecutre. When unspecified, the architecture for a new application instance will be determined based on the available architectures in its executable.", macos(10.6,API_TO_BE_DEPRECATED)); //an NSNumber containing an NSBundleExecutableArchitecture (from NSBundle.h). Ignored if a new instance is not launched.
+
 
 @interface NSWorkspace (NSDeprecated)
-- (BOOL)openTempFile:(NSString *)fullPath NS_DEPRECATED_MAC(10_0, 10_6);
-- (void)findApplications NS_DEPRECATED_MAC(10_0, 10_6);
-- (void)noteUserDefaultsChanged NS_DEPRECATED_MAC(10_0, 10_6);
-- (void)slideImage:(NSImage *)image from:(NSPoint)fromPoint to:(NSPoint)toPoint NS_DEPRECATED_MAC(10_0, 10_6);
-- (void)checkForRemovableMedia NS_DEPRECATED_MAC(10_0, 10_6);
-- (void)noteFileSystemChanged NS_DEPRECATED_MAC(10_0, 10_6);
-- (BOOL)fileSystemChanged NS_DEPRECATED_MAC(10_0, 10_6);
-- (BOOL)userDefaultsChanged NS_DEPRECATED_MAC(10_0, 10_6);
-- (nullable NSArray *)mountNewRemovableMedia NS_DEPRECATED_MAC(10_0, 10_6);
+
+/* Open a file at some path. If you use the variant without the withApplication: parameter, or if you pass nil for this parameter, the default application is used. The appName parameter may be a full path to an application, or just the application's name, with or without the .app extension. If you pass YES for andDeactivate:, or call a variant without this parameter, the calling app is deactivated before the new app is launched, so that the new app may come to the foreground unless the user switches to another application in the interim. Passing YES for andDeactivate: is generally recommended.
+ */
+- (BOOL)openFile:(NSString *)fullPath API_DEPRECATED("Use -[NSWorkspace openURL:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+- (BOOL)openFile:(NSString *)fullPath withApplication:(nullable NSString *)appName API_DEPRECATED("Use -[NSWorkspace openURLs:withApplicationURL:configuration:completionHandler:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+- (BOOL)openFile:(NSString *)fullPath withApplication:(nullable NSString *)appName andDeactivate:(BOOL)flag API_DEPRECATED("Use -[NSWorkspace openURLs:withApplicationURL:configuration:completionHandler:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+
+/* Launches an application. The appName may be a full path to the app, or the name alone, with or without the .app extension. */
+- (BOOL)launchApplication:(NSString *)appName API_DEPRECATED("Use -[NSWorkspace openApplicationAtURL:configuration:completionHandler:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+
+/* Launches the app at the given URL. If the app is successfully launched, a reference to the new running app is returned. If the app is already running, and NSWorkspaceLaunchNewInstance is not specified, then a reference to the existing app is returned. If the app could not be launched, nil is returned and an NSError is returned by reference.
+ 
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
+/* Get the path for the application with the given identifier. This uses various heuristics in case multiple apps have the same bundle ID. */
+- (nullable NSString *)absolutePathForAppBundleWithIdentifier:(NSString *)bundleIdentifier API_DEPRECATED("Use -[NSWorkspace URLForApplicationWithBundleIdentifier:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+
+/* The following methods launch an app with the given bundle identifier. The descriptor describes the first AppleEvent to be sent to the process. The launchIdentifier is currently of no significance.
+ If the application is already running, and NSWorkspaceLaunchNewInstance is not specified in the options, then the descriptor is delivered to the currently running app, and YES is returned.
+ */
+- (BOOL)launchAppWithBundleIdentifier:(NSString *)bundleIdentifier options:(NSWorkspaceLaunchOptions)options additionalEventParamDescriptor:(nullable NSAppleEventDescriptor *)descriptor launchIdentifier:(NSNumber * _Nullable * _Nullable)identifier API_DEPRECATED("Use -[NSWorkspace openApplicationAtURL:configuration:completionHandler:] instead.", macos(10.0,API_TO_BE_DEPRECATED));
+- (BOOL)openURLs:(NSArray<NSURL *> *)urls withAppBundleIdentifier:(nullable NSString *)bundleIdentifier options:(NSWorkspaceLaunchOptions)options additionalEventParamDescriptor:(nullable NSAppleEventDescriptor *)descriptor launchIdentifiers:(NSArray<NSNumber *> * _Nullable * _Nullable)identifiers API_DEPRECATED("Use -[NSWorkspace openURLs:withApplicationURL:configuration:completionHandler:] instead.", macos(10.10,API_TO_BE_DEPRECATED));
+
+- (BOOL)openTempFile:(NSString *)fullPath API_DEPRECATED("", macos(10.0,10.6));
+- (void)findApplications API_DEPRECATED("", macos(10.0,10.6));
+- (void)noteUserDefaultsChanged API_DEPRECATED("", macos(10.0,10.6));
+- (void)slideImage:(NSImage *)image from:(NSPoint)fromPoint to:(NSPoint)toPoint API_DEPRECATED("", macos(10.0,10.6));
+- (void)checkForRemovableMedia API_DEPRECATED("", macos(10.0,10.6));
+- (void)noteFileSystemChanged API_DEPRECATED("", macos(10.0,10.6));
+- (BOOL)fileSystemChanged API_DEPRECATED("", macos(10.0,10.6));
+- (BOOL)userDefaultsChanged API_DEPRECATED("", macos(10.0,10.6));
+- (nullable NSArray *)mountNewRemovableMedia API_DEPRECATED("", macos(10.0,10.6));
 
 
 /* The following methods return information about an application as a dictionary containing as many of the following keys as are available:
@@ -390,49 +438,50 @@
  */
 
 /* Get an NSDictionary representing the currently frontmost app, with the above keys.  The NSWorkspaceApplicationKey is also provided.  On Mac OS X 10.7 and later, use -frontmostApplication. */
-- (nullable NSDictionary *)activeApplication NS_DEPRECATED_MAC(10_0, 10_11, "Use -[NSWorkspace frontmostApplication] instead.");
+- (nullable NSDictionary *)activeApplication API_DEPRECATED("Use -[NSWorkspace frontmostApplication] instead.", macos(10.0,10.11));
 
 /* Get the mount paths of all volumes. Despite its name, this method returns URLs for network volumes as well. On Mac OS X 10.6 and later, use -[NSFileManager mountedVolumeURLsIncludingResourceValuesForKeys:options:] instead. */
-- (nullable NSArray *)mountedLocalVolumePaths NS_DEPRECATED_MAC(10_0, 10_11, "Use -[NSFileManager mountedVolumeURLsIncludingResourceValuesForKeys:options:] instead.");
+- (nullable NSArray *)mountedLocalVolumePaths API_DEPRECATED("Use -[NSFileManager mountedVolumeURLsIncludingResourceValuesForKeys:options:] instead.", macos(10.0,10.11));
 
 /* Get the mount paths of all volumes backed by removable media, such as DVDs. On Mac OS X 10.6 and later, use -[NSFileManager mountedVolumeURLsIncludingResourceValuesForKeys:options:] instead. */
-- (nullable NSArray *)mountedRemovableMedia NS_DEPRECATED_MAC(10_0, 10_11, "Use -[NSFileManager mountedVolumeURLsIncludingResourceValuesForKeys:options:] instead.");
+- (nullable NSArray *)mountedRemovableMedia API_DEPRECATED("Use -[NSFileManager mountedVolumeURLsIncludingResourceValuesForKeys:options:] instead.", macos(10.0,10.11));
 
 
 /* Gets an array of NSDictionaries with the above keys.  In addition, the NSWorkspaceApplicationKey is provided, and vends an instance of NSRunningApplication.  This method does not return applications that are UIElement or BackgroundOnly.  To access the entire list of running applications, use the -[NSWorkspace runningApplications] method, declared in NSRunningApplication.h.
  */
-- (nullable NSArray *)launchedApplications NS_DEPRECATED_MAC(10_0, 10_7, "Use -[NSWorkspace runningApplications] instead.");
+- (nullable NSArray *)launchedApplications API_DEPRECATED("Use -[NSWorkspace runningApplications] instead.", macos(10.0,10.7));
 
 /* Open a file with an animation.  This currently does the same thing as openFile: and its use is discouraged. */
-- (BOOL)openFile:(NSString *)fullPath fromImage:(nullable NSImage *)image at:(NSPoint)point inView:(nullable NSView *)view NS_DEPRECATED_MAC(10_0, 10_11, "Use -[NSWorkspace openURL:] instead.");
+- (BOOL)openFile:(NSString *)fullPath fromImage:(nullable NSImage *)image at:(NSPoint)point inView:(nullable NSView *)view API_DEPRECATED("Use -[NSWorkspace openURL:] instead.", macos(10.0,10.11));
 
 
 /* Performs the given file operation, blocking until complete.  source should be the directory containing the file(s).  For operations that require a destination, such as Move and Copy, destination should be the destination directory; otherwise it should be nil.  files is an array of file names that are in the source directory.
  A value is returned by reference in the tag parameter, either 0 for success, or -1 for failure.  tag may be NULL.
  */
-- (BOOL)performFileOperation:(NSWorkspaceFileOperationName)operation source:(NSString *)source destination:(NSString *)destination files:(NSArray *)files tag:(nullable NSInteger *)tag NS_DEPRECATED_MAC(10_0, 10_11);
+- (BOOL)performFileOperation:(NSWorkspaceFileOperationName)operation source:(NSString *)source destination:(NSString *)destination files:(NSArray *)files tag:(nullable NSInteger *)tag API_DEPRECATED("", macos(10.0,10.11));
 
 @end
 
 /* Possible values for operation in performFileOperation:...
  */
-APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceMoveOperation NS_DEPRECATED_MAC(10_0, 10_11, "Use -[NSFileManager moveItemAtURL:toURL:error:] instead.");
-APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceCopyOperation NS_DEPRECATED_MAC(10_0, 10_11, "Use -[NSFileManager copyItemAtURL:toURL:error:] instead.");
-APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceLinkOperation NS_DEPRECATED_MAC(10_0, 10_11, "Use -[NSFileManager linkItemAtURL:toURL:error:] instead.");
-APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceCompressOperation NS_DEPRECATED_MAC(10_0, 10_11, "This operation is unimplemented.");
-APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceDecompressOperation NS_DEPRECATED_MAC(10_0, 10_11, "This operation is unimplemented.");
-APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceEncryptOperation NS_DEPRECATED_MAC(10_0, 10_11, "This operation is unimplemented.");
-APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceDecryptOperation NS_DEPRECATED_MAC(10_0, 10_11, "This operation is unimplemented.");
-APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceDestroyOperation NS_DEPRECATED_MAC(10_0, 10_11, "Use -[NSFileManager removeItemAtURL:error:] instead.");
-APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceRecycleOperation NS_DEPRECATED_MAC(10_0, 10_11, "Use -[NSWorkspace recycleURLs:completionHandler:] instead.");
-APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceDuplicateOperation NS_DEPRECATED_MAC(10_0, 10_11, "Use -[NSWorkspace duplicateURLs:completionHandler:] instead.");
-
-APPKIT_EXTERN NSNotificationName NSWorkspaceDidPerformFileOperationNotification NS_DEPRECATED_MAC(10_0, 10_11);	//	@"NSOperationNumber"
-
-APPKIT_EXTERN NSString * NSPlainFileType NS_DEPRECATED_MAC(10_0, 10_6);
-APPKIT_EXTERN NSString * NSDirectoryFileType NS_DEPRECATED_MAC(10_0, 10_6);
-APPKIT_EXTERN NSString * NSApplicationFileType NS_DEPRECATED_MAC(10_0, 10_6);
-APPKIT_EXTERN NSString * NSFilesystemFileType NS_DEPRECATED_MAC(10_0, 10_6);
-APPKIT_EXTERN NSString * NSShellCommandFileType NS_DEPRECATED_MAC(10_0, 10_6);
+APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceMoveOperation API_DEPRECATED("Use -[NSFileManager moveItemAtURL:toURL:error:] instead.", macos(10.0,10.11));
+APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceCopyOperation API_DEPRECATED("Use -[NSFileManager copyItemAtURL:toURL:error:] instead.", macos(10.0,10.11));
+APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceLinkOperation API_DEPRECATED("Use -[NSFileManager linkItemAtURL:toURL:error:] instead.", macos(10.0,10.11));
+APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceCompressOperation API_DEPRECATED("This operation is unimplemented.", macos(10.0,10.11));
+APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceDecompressOperation API_DEPRECATED("This operation is unimplemented.", macos(10.0,10.11));
+APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceEncryptOperation API_DEPRECATED("This operation is unimplemented.", macos(10.0,10.11));
+APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceDecryptOperation API_DEPRECATED("This operation is unimplemented.", macos(10.0,10.11));
+APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceDestroyOperation API_DEPRECATED("Use -[NSFileManager removeItemAtURL:error:] instead.", macos(10.0,10.11));
+APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceRecycleOperation API_DEPRECATED("Use -[NSWorkspace recycleURLs:completionHandler:] instead.", macos(10.0,10.11));
+APPKIT_EXTERN NSWorkspaceFileOperationName NSWorkspaceDuplicateOperation API_DEPRECATED("Use -[NSWorkspace duplicateURLs:completionHandler:] instead.", macos(10.0,10.11));
+
+APPKIT_EXTERN NSNotificationName NSWorkspaceDidPerformFileOperationNotification API_DEPRECATED("", macos(10.0,10.11));	//	@"NSOperationNumber"
+
+APPKIT_EXTERN NSString * NSPlainFileType API_DEPRECATED("", macos(10.0,10.6));
+APPKIT_EXTERN NSString * NSDirectoryFileType API_DEPRECATED("", macos(10.0,10.6));
+APPKIT_EXTERN NSString * NSApplicationFileType API_DEPRECATED("", macos(10.0,10.6));
+APPKIT_EXTERN NSString * NSFilesystemFileType API_DEPRECATED("", macos(10.0,10.6));
+APPKIT_EXTERN NSString * NSShellCommandFileType API_DEPRECATED("", macos(10.0,10.6));
 
+API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END

```
