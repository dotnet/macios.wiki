#AppKit.framework

https://github.com/xamarin/xamarin-macios/pull/7295

``` diff
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/AppKit.apinotes /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes
--- /tmp/94691-22895/AppKit.framework/Headers/AppKit.apinotes	2019-07-23 02:00:13.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/AppKit.apinotes	2019-08-08 00:43:26.000000000 -0400
@@ -5111,6 +5111,7 @@
     SwiftName: isFlexible
 - Name: NSCollectionViewDiffableDataSource
   SwiftName: NSCollectionViewDiffableDataSourceReference
+  SwiftImportAsNonGeneric: true
 - Name: NSColor
   Methods:
   - Selector: "blendedColorWithFraction:ofColor:"
@@ -5349,6 +5350,7 @@
     SwiftName: mouseExited(with:)
 - Name: NSDiffableDataSourceSnapshot
   SwiftName: NSDiffableDataSourceSnapshotReference
+  SwiftImportAsNonGeneric: true
 - Name: NSDocument
   Methods:
   - Selector: "browseDocumentVersions:"
@@ -7130,9 +7132,9 @@
 - Name: NSCollectionViewDecorationElementKind
   SwiftName: NSCollectionView.DecorationElementKind
 - Name: NSCollectionViewDiffableDataSourceItemProvider
-  SwiftName: NSCollectionViewDiffableDataSourceReference.ItemProvider
+  SwiftName: NSCollectionViewDiffableDataSourceReferenceItemProvider
 - Name: NSCollectionViewDiffableDataSourceSupplementaryViewProvider
-  SwiftName: NSCollectionViewDiffableDataSourceReference.SupplementaryViewProvider
+  SwiftName: NSCollectionViewDiffableDataSourceReferenceSupplementaryViewProvider
 - Name: NSCollectionViewReusableItemIdentifier
   SwiftName: NSCollectionView.ReusableItemIdentifier
 - Name: NSCollectionViewReusableSupplementaryViewIdentifier
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSApplication.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSApplication.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2019-08-08 00:52:20.000000000 -0400
@@ -18,6 +18,8 @@
 #import <AppKit/NSAppearance.h>
 #import <AppKit/NSMenu.h>
 
+@protocol NSUserActivityRestoring;
+
 NS_ASSUME_NONNULL_BEGIN
 API_UNAVAILABLE_BEGIN(ios)
 
@@ -27,7 +29,6 @@
 @class NSUserActivity;
 @class CKShareMetadata;
 @protocol NSApplicationDelegate;
-@protocol NSUserActivityRestoring;
 
 typedef double NSAppKitVersion NS_TYPED_EXTENSIBLE_ENUM;
 /* The version of the AppKit framework */
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSCell.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSCell.h	2019-08-19 19:26:36.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCell.h	2019-08-08 00:52:19.000000000 -0400
@@ -122,7 +122,9 @@
 @property (getter=isBezeled) BOOL bezeled;
 @property (getter=isScrollable) BOOL scrollable; /* If YES, sets wraps to NO */
 @property (getter=isHighlighted) BOOL highlighted;
+#if !TARGET_OS_IPHONE
 @property NSTextAlignment alignment;
+#endif
 @property BOOL wraps;    /* If YES, sets scrollable to NO */
 @property (nullable, strong) NSFont *font;
 @property (readonly, copy) NSString *keyEquivalent;
@@ -174,9 +176,13 @@
 
 @property BOOL sendsActionOnEndEditing;
 
+#if !TARGET_OS_IPHONE
 @property NSWritingDirection baseWritingDirection;
+#endif
 
+#if !TARGET_OS_IPHONE
 @property NSLineBreakMode lineBreakMode;
+#endif
 
 @property BOOL allowsUndo;
 
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSCollectionView.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSCollectionView.h	2019-08-19 19:26:38.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionView.h	2019-08-08 00:52:20.000000000 -0400
@@ -621,6 +621,7 @@
 
 @end
 
+#if !TARGET_OS_IPHONE
 @interface NSIndexPath (NSCollectionViewAdditions)
 
 + (NSIndexPath *)indexPathForItem:(NSInteger)item inSection:(NSInteger)section API_AVAILABLE(macos(10.11));
@@ -629,6 +630,7 @@
 @property (readonly) NSInteger section API_AVAILABLE(macos(10.11));
 
 @end
+#endif // !TARGET_OS_IPHONE
 
 @interface NSSet (NSCollectionViewAdditions)
 
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSCollectionViewCompositionalLayout.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewCompositionalLayout.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSCollectionViewCompositionalLayout.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSCollectionViewCompositionalLayout.h	2019-08-08 00:52:17.000000000 -0400
@@ -5,11 +5,15 @@
     All rights reserved.
 */
 
-#if !__has_include(<UIKit/UIKit.h>)
+#if !TARGET_OS_IPHONE
 
 #import <AppKit/NSCollectionViewLayout.h>
 #import <AppKit/NSCollectionViewFlowLayout.h> // for NSCollectionViewScrollDirection
 
+@protocol NSCollectionLayoutEnvironment;
+@protocol NSCollectionLayoutContainer;
+@protocol NSCollectionLayoutVisibleItem;
+
 NS_ASSUME_NONNULL_BEGIN
 API_UNAVAILABLE_BEGIN(ios)
 
@@ -26,10 +30,6 @@
 @class NSCollectionLayoutEdgeSpacing;
 @class NSCollectionLayoutAnchor;
 
-@protocol NSCollectionLayoutEnvironment;
-@protocol NSCollectionLayoutContainer;
-@protocol NSCollectionLayoutVisibleItem;
-
 
 /* These geometry type declarations are being relocated to Foundation/NSGeometry.h */
 
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSControl.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSControl.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSControl.h	2019-08-08 00:52:20.000000000 -0400
@@ -61,12 +61,14 @@
  */
 @interface NSControl(NSControlTextMethods)
 
-@property NSTextAlignment alignment;
 @property (nullable, copy) NSFont *font;
-@property NSLineBreakMode lineBreakMode API_AVAILABLE(macos(10.10));
 @property BOOL usesSingleLineMode API_AVAILABLE(macos(10.10));
 
+#if !TARGET_OS_IPHONE
+@property NSLineBreakMode lineBreakMode API_AVAILABLE(macos(10.10));
+@property NSTextAlignment alignment;
 @property NSWritingDirection baseWritingDirection;
+#endif
 
 /* Gets and sets the ability for expansion tool tips to be shown or not. Expansion tooltips are automatically shown when the cell can not show the full content. This is controlled by the NSCell API expansionFrameWithFrame:inView: and is drawn by drawWithExpansionFrame:inView:. The default value is NO.
     This value is encoded along with the control. In general, it is recommended to turn this on for NSTextFields in a View Based NSTableView.
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSDataAsset.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSDataAsset.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDataAsset.h	2019-08-08 00:52:19.000000000 -0400
@@ -10,8 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#if !__NSDATAASSET_SHARED_SECTION__
-#define __NSDATAASSET_SHARED_SECTION__ 1
+#if !TARGET_OS_IPHONE
 
 typedef NSString * NSDataAssetName NS_SWIFT_BRIDGED_TYPEDEF API_AVAILABLE(ios(9.0), macos(10.11), tvos(9.0), watchos(2.0));
 
@@ -35,6 +34,6 @@
 @property (readonly, copy) NSString *typeIdentifier;
 
 @end
-#endif // __NSDATAASSET_SHARED_SECTION__
+#endif // !TARGET_OS_IPHONE
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSDragging.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSDragging.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDragging.h	2019-08-08 00:52:16.000000000 -0400
@@ -14,13 +14,13 @@
 
 #import <AppKit/NSPasteboard.h>
 
+@protocol NSPasteboardWriting;
+
 NS_ASSUME_NONNULL_BEGIN
 API_UNAVAILABLE_BEGIN(ios)
 
 @class NSDraggingItem, NSDraggingSession, NSImage, NSPasteboard, NSView, NSWindow;
 @class NSURL;
-@protocol NSPasteboardWriting;
-
 
 typedef NS_OPTIONS(NSUInteger, NSDragOperation) {
     NSDragOperationNone		= 0,
@@ -174,7 +174,7 @@
 
 @protocol NSSpringLoadingDestination <NSObject>
 @required
-/* Perform the spring loading action (For example, the button's action, or select the tab). Normally, spring loading is a discreet action that only activates after the user completes the spring loading input. When the NSSpringLoadingContinuousActivation option set, spring loading become a continuous action that activates (YES) when the user starts spring loading and then deactivates (NO) when the user releases spring loading. See NSSpringLoadingContinuousActivation for more information.
+/* Perform the spring loading action (For example, the button's action, or select the tab). Normally, spring loading is a discrete action that only activates after the user completes the spring loading input. When the NSSpringLoadingContinuousActivation option set, spring loading become a continuous action that activates (YES) when the user starts spring loading and then deactivates (NO) when the user releases spring loading. See NSSpringLoadingContinuousActivation for more information.
  */
 - (void)springLoadingActivated:(BOOL)activated draggingInfo:(id <NSDraggingInfo>)draggingInfo API_AVAILABLE(macos(10.11));
 
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSDraggingItem.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingItem.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSDraggingItem.h	2019-08-19 19:26:38.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingItem.h	2019-08-08 00:52:19.000000000 -0400
@@ -10,12 +10,12 @@
 #import <Foundation/NSGeometry.h>
 #import <AppKit/AppKitDefines.h>
 
+@protocol NSPasteboardWriting;
+
 NS_ASSUME_NONNULL_BEGIN
 API_UNAVAILABLE_BEGIN(ios)
 
 @class NSString;
-@protocol NSPasteboardWriting;
-
 
 typedef NSString * NSDraggingImageComponentKey NS_TYPED_EXTENSIBLE_ENUM;
 APPKIT_EXTERN NSDraggingImageComponentKey const NSDraggingImageComponentIconKey API_AVAILABLE(macos(10.7));
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSDraggingSession.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingSession.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSDraggingSession.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSDraggingSession.h	2019-08-08 00:52:18.000000000 -0400
@@ -11,12 +11,12 @@
 #import <Foundation/NSGeometry.h>
 #import <AppKit/NSDragging.h>
 
+@protocol NSDraggingSource, NSPasteboardWriting;
+
 NS_ASSUME_NONNULL_BEGIN
 API_UNAVAILABLE_BEGIN(ios)
 
 @class NSPasteboard, NSImage, NSDraggingItem;
-@protocol NSDraggingSource, NSPasteboardWriting;
-
 API_AVAILABLE(macos(10.7))
 @interface NSDraggingSession : NSObject
 /* Controls the dragging formation when the drag is over the source. The default value is NSDraggingFormationNone. */
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSForm.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSForm.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSForm.h	2019-08-19 19:26:38.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSForm.h	2019-08-08 00:52:25.000000000 -0400
@@ -20,8 +20,10 @@
 - (void)setInterlineSpacing:(CGFloat)spacing;
 - (void)setBordered:(BOOL)flag;
 - (void)setBezeled:(BOOL)flag;
+#if !TARGET_OS_IPHONE
 - (void)setTitleAlignment:(NSTextAlignment)mode;
 - (void)setTextAlignment:(NSTextAlignment)mode;
+#endif
 - (void)setTitleFont:(NSFont *)fontObj;
 - (void)setTextFont:(NSFont *)fontObj;
 - (null_unspecified id)cellAtIndex:(NSInteger)index;
@@ -32,8 +34,10 @@
 - (NSInteger)indexOfCellWithTag:(NSInteger)tag;
 - (void)selectTextAtIndex:(NSInteger)index;
 - (void)setFrameSize:(NSSize)newSize;
+#if !TARGET_OS_IPHONE
 - (void)setTitleBaseWritingDirection:(NSWritingDirection)writingDirection;
 - (void)setTextBaseWritingDirection:(NSWritingDirection)writingDirection;
+#endif
 
 /* Determine the preferred width of the text field portion of the receiver's cells. The preferred width is reflected in the cell's cellSize, which will be large enough to accommodate the title, bezel, and a text field of width preferredTextWidth. It is also reflected in the intrinsicContentSize of the NSForm. That is, under autolayout, the NSForm will try to size itself so that the text field cell is the given width, according to the usual content size constraint priorities.
  
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSFormCell.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFormCell.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSFormCell.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSFormCell.h	2019-08-08 00:52:16.000000000 -0400
@@ -20,14 +20,15 @@
 @property CGFloat titleWidth;
 @property (copy) NSString *title;
 @property (strong) NSFont *titleFont;
-@property NSTextAlignment titleAlignment;
 @property (getter=isOpaque, readonly) BOOL opaque;
 
 @property (nullable, copy) NSString *placeholderString;
 @property (nullable, copy) NSAttributedString *placeholderAttributedString;
 
+#if !TARGET_OS_IPHONE
+@property NSTextAlignment titleAlignment;
 @property NSWritingDirection titleBaseWritingDirection;
-
+#endif
 
 /* Determine the preferred width of the text field portion of the receiver. The preferred width is reflected in the cell's cellSize, which will be large enough to accommodate the title, bezel, and a text field of width preferredTextWidth. It is also reflected in the intrinsicContentSize of the NSForm. That is, under autolayout, the NSForm will try to size itself so that the text field cell is the given width, according to the usual content size constraint priorities.
  
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSItemProvider.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSItemProvider.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSItemProvider.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSItemProvider.h	2019-08-08 00:52:25.000000000 -0400
@@ -27,10 +27,10 @@
 @end
 
 // UTI subtypes for data detector types. They are sub-UTIs of com.apple.structured-text which conforms to public.plain-text
-APPKIT_EXTERN NSString * const NSTypeIdentifierDateText API_AVAILABLE(macos(10.10), ios(8.0)); // NSTextCheckingTypeDate, com.apple.structured-text.date
-APPKIT_EXTERN NSString * const NSTypeIdentifierAddressText API_AVAILABLE(macos(10.10), ios(8.0)); // NSTextCheckingTypeAddress, com.apple.structured-text.address
-APPKIT_EXTERN NSString * const NSTypeIdentifierPhoneNumberText API_AVAILABLE(macos(10.10), ios(8.0)); // NSTextCheckingTypePhoneNumber, com.apple.structured-text.telephone-number
-APPKIT_EXTERN NSString * const NSTypeIdentifierTransitInformationText API_AVAILABLE(macos(10.10), ios(8.0)); // NSTextCheckingTypeTransitInformation, com.apple.structured-text.transit-information
+APPKIT_EXTERN NSString * const NSTypeIdentifierDateText NS_AVAILABLE(10_10, 8_0); // NSTextCheckingTypeDate, com.apple.structured-text.date
+APPKIT_EXTERN NSString * const NSTypeIdentifierAddressText NS_AVAILABLE(10_10, 8_0); // NSTextCheckingTypeAddress, com.apple.structured-text.address
+APPKIT_EXTERN NSString * const NSTypeIdentifierPhoneNumberText NS_AVAILABLE(10_10, 8_0); // NSTextCheckingTypePhoneNumber, com.apple.structured-text.telephone-number
+APPKIT_EXTERN NSString * const NSTypeIdentifierTransitInformationText NS_AVAILABLE(10_10, 8_0); // NSTextCheckingTypeTransitInformation, com.apple.structured-text.transit-information
 
 API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSLayoutAnchor.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSLayoutAnchor.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutAnchor.h	2019-08-08 00:52:18.000000000 -0400
@@ -11,8 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#if !NSLAYOUTANCHOR_H
-#define NSLAYOUTANCHOR_H 1
+#if !TARGET_OS_IPHONE
 
 #if __cplusplus
 #define NSLAYOUTANCHOR_EXTERN extern "C" __attribute((visibility("default")))
@@ -97,8 +96,7 @@
 
 @end
 
-#endif // NSLAYOUTANCHOR_H
-
 
+#endif // !TARGET_OS_IPHONE
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSLayoutConstraint.h	2019-08-19 19:26:38.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2019-08-08 00:52:19.000000000 -0400
@@ -16,6 +16,7 @@
 #import <AppKit/NSLayoutAnchor.h>
 
 NS_ASSUME_NONNULL_BEGIN
+#if !TARGET_OS_IPHONE
 
 /* Where AppKit's use of priority levels interacts with the user's use, we must define the priority levels involved.  Note that most of the time there is no interaction.  The use of priority levels is likely to be local to one sub-area of the window that is under the control of one author.  
  */
@@ -30,17 +31,11 @@
 static const NSLayoutPriority NSLayoutPriorityDefaultLow API_AVAILABLE(macos(10.7)) = 250; // this is the priority level at which a button hugs its contents horizontally.
 static const NSLayoutPriority NSLayoutPriorityFittingSizeCompression API_AVAILABLE(macos(10.7)) = 50; // When you issue -[NSView fittingSize], the smallest size that is large enough for the view's contents is computed.  This is the priority level with which the view wants to be as small as possible in that computation.  It's quite low.  It is generally not appropriate to make a constraint at exactly this priority.  You want to be higher or lower.
 
-#if TARGET_OS_IPHONE
-typedef float UILayoutPriority NS_TYPED_EXTENSIBLE_ENUM;
-#endif
-
 typedef NS_ENUM(NSInteger, NSLayoutConstraintOrientation) {
     NSLayoutConstraintOrientationHorizontal = 0,
     NSLayoutConstraintOrientationVertical = 1
 };
 
-#if !NSLAYOUTCONSTRAINT_H
-#define NSLAYOUTCONSTRAINT_H 1
 
 #if __cplusplus
 #define NSLAYOUTCONSTRAINT_EXTERN extern "C" __attribute((visibility("default")))
@@ -207,8 +202,6 @@
 
 @end
 
-#endif // NSLAYOUTCONSTRAINT_H
-
 @interface NSLayoutConstraint () <NSAnimatablePropertyContainer>
 @end
 
@@ -402,5 +395,6 @@
 @end
 
 
+#endif // !TARGET_OS_IPHONE
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSLayoutGuide.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutGuide.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSLayoutGuide.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutGuide.h	2019-08-08 00:52:17.000000000 -0400
@@ -10,6 +10,11 @@
 #import <AppKit/NSLayoutAnchor.h>
 #import <AppKit/NSUserInterfaceItemIdentification.h>
 
+@class NSLayoutXAxisAnchor;
+@class NSLayoutYAxisAnchor;
+@class NSLayoutDimension;
+@class NSLayoutConstraint;
+
 NS_ASSUME_NONNULL_BEGIN
 API_UNAVAILABLE_BEGIN(ios)
 
@@ -45,11 +50,11 @@
 @property (readonly, strong) NSLayoutXAxisAnchor *centerXAnchor;
 @property (readonly, strong) NSLayoutYAxisAnchor *centerYAnchor;
 
-
+#if !TARGET_OS_IPHONE
 // For debugging purposes:
 @property (readonly) BOOL hasAmbiguousLayout API_AVAILABLE(macos(10.12));
 - (NSArray<NSLayoutConstraint *> *)constraintsAffectingLayoutForOrientation:(NSLayoutConstraintOrientation)orientation API_AVAILABLE(macos(10.12));
-
+#endif
 
 @end
 
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSLayoutManager.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSLayoutManager.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutManager.h	2019-08-08 04:09:15.000000000 -0400
@@ -25,15 +25,12 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#if !__NSLAYOUT_MANAGER_SHARED_SECTION__
-#define __NSLAYOUT_MANAGER_SHARED_SECTION__ 1
+#if !TARGET_OS_IPHONE
+
 typedef NS_ENUM(NSInteger, NSTextLayoutOrientation) {
     NSTextLayoutOrientationHorizontal = 0, // Lines rendered horizontally, grow top to bottom
     NSTextLayoutOrientationVertical = 1, // Lines rendered vertically, grow right to left
 } API_AVAILABLE(macos(10.0), ios(7.0), tvos(9.0));
-#endif // !__NSLAYOUT_MANAGER_SHARED_SECTION__
-
-#if !TARGET_OS_IPHONE
 
 typedef NS_OPTIONS(NSInteger, NSGlyphProperty) {
     NSGlyphPropertyNull = (1 << 0), // null glyph ignored for layout and display
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSParagraphStyle.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSParagraphStyle.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSParagraphStyle.h	2019-08-08 00:52:21.000000000 -0400
@@ -15,8 +15,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#if !__NSPARAGRAPH_STYLE_SHARED_SECTION__
-#define __NSPARAGRAPH_STYLE_SHARED_SECTION__ 1
+#if !TARGET_OS_IPHONE
+
 typedef NS_ENUM(NSUInteger, NSLineBreakMode) {
     NSLineBreakByWordWrapping = 0,         // Wrap at word boundaries, default
     NSLineBreakByCharWrapping,        // Wrap at character boundaries
@@ -25,9 +25,6 @@
     NSLineBreakByTruncatingTail,    // Truncate at tail of line: "abcd..."
     NSLineBreakByTruncatingMiddle    // Truncate middle of line:  "ab...yz"
 } API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));
-#endif // !__NSPARAGRAPH_STYLE_SHARED_SECTION__
-
-#if !TARGET_OS_IPHONE
 
 // NSTextTab
 typedef NSString * NSTextTabOptionKey NS_TYPED_ENUM;
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSScrubberLayout.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSScrubberLayout.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSScrubberLayout.h	2019-08-08 00:52:17.000000000 -0400
@@ -8,12 +8,12 @@
 #import <Foundation/NSGeometry.h>
 #import <AppKit/AppKitDefines.h>
 
+@protocol NSScrubberDelegate;
+
 NS_ASSUME_NONNULL_BEGIN
 API_UNAVAILABLE_BEGIN(ios)
 
 @class NSScrubber, NSScrubberFlowLayout, NSIndexSet;
-@protocol NSScrubberDelegate;
-
 #pragma mark - Layout Attributes
 
 /*!
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSSegmentedControl.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSSegmentedControl.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSegmentedControl.h	2019-08-08 00:52:18.000000000 -0400
@@ -101,8 +101,10 @@
 
 @property (readonly) NSInteger indexOfSelectedItem API_AVAILABLE(macos(10.4)); // same as selectedSegment, but useful for connecting a segmented control to -[NSTabView takeSelectedTabViewItemFromSender:]
 
+#if !TARGET_OS_IPHONE
 - (void)setAlignment:(NSTextAlignment)alignment forSegment:(NSInteger)segment API_AVAILABLE(macos(10.13)); // Controls the content alignment of the specified segment. Defaults to NSTextAlignmentCenter and results in the standard centered cluster of content
 - (NSTextAlignment)alignmentForSegment:(NSInteger)segment API_AVAILABLE(macos(10.13));
+#endif
 
 @property NSSegmentDistribution segmentDistribution API_AVAILABLE(macos(10.13)); // Defaults to NSSegmentDistributionFill on 10.13, older systems will continue to behave similarly to NSSegmentDistributionFit
 
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSSplitView.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitView.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSSplitView.h	2019-08-19 19:26:38.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitView.h	2019-08-08 00:52:17.000000000 -0400
@@ -83,8 +83,10 @@
  
    There is no reason to use the default, but you should use priorities less than NSLayoutPriorityDragThatCannotResizeWindow (490)
  */
+#if !TARGET_OS_IPHONE
 - (NSLayoutPriority)holdingPriorityForSubviewAtIndex:(NSInteger)subviewIndex API_AVAILABLE(macos(10.8));
 - (void)setHoldingPriority:(NSLayoutPriority)priority forSubviewAtIndex:(NSInteger)subviewIndex API_AVAILABLE(macos(10.8));
+#endif
 
 @end
 
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSSplitViewItem.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewItem.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSSplitViewItem.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSSplitViewItem.h	2019-08-08 00:52:20.000000000 -0400
@@ -99,8 +99,10 @@
 /// The percentage of the contained NSSplitView that the NSSplitViewItem prefers to encompass. This is used when double-clicking on a neighbor divider to return to that standard ratio. As well as after entering fullscreen to determine the initial size of the receiver. Defaults to NSSplitViewItemUnspecifiedDimension, which means no resize will occur on double-clicks, and the absolute size is preserved when entering fullscreen.
 @property CGFloat preferredThicknessFraction API_AVAILABLE(macos(10.11));
 
+#if !TARGET_OS_IPHONE
 /// Sets the priority under which a SplitViewItem will hold its width (for a vertical split view) or height (for a horizontal split view). The view with the lowest priority will be the first to take on additional width if the split view grows or shrinks. The default is \c NSLayoutPriorityDefaultLow.
 @property NSLayoutPriority holdingPriority;
+#endif
 
 /// The maximum thickness of the split view item when resizing due to automatic sizing, such as entering fullscreen with a set preferredThicknessFraction or proportional sizing. The user can still resize up to the absolute maximum size by dragging the divider or otherwise. If NSSplitViewItemUnspecifiedDimension, no automatic maximum is enforced. Defaults to NSSplitViewItemUnspecifiedDimension.
 @property CGFloat automaticMaximumThickness API_AVAILABLE(macos(10.11));
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSStackView.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStackView.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSStackView.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStackView.h	2019-08-08 00:52:17.000000000 -0400
@@ -111,8 +111,11 @@
 /// Orientation of the StackView, defaults to NSUserInterfaceLayoutOrientationHorizontal
 @property NSUserInterfaceLayoutOrientation orientation;
 
+#if !TARGET_OS_IPHONE
+
 /// Describes how subviews are aligned within the StackView, defaults to `NSLayoutAttributeCenterY` for horizontal stacks, `NSLayoutAttributeCenterX` for vertical stacks. Setting `NSLayoutAttributeNotAnAttribute` will cause the internal alignment constraints to not be created, and could result in an ambiguous layout. Setting an inapplicable attribute for the set orientation will result in the alignment being ignored (similar to its handling with NSLayoutAttributeNotAnAttribute). The alignment constraints are established at a priority of `NSLayoutPriorityDefaultLow` and are overridable for individual views using external constraints.
 @property NSLayoutAttribute alignment;
+#endif
 
 /// Default padding inside the StackView, around all of the subviews.
 @property NSEdgeInsets edgeInsets;
@@ -182,6 +185,7 @@
  Priority at which the StackView will not clip its views, defaults to NSLayoutPriorityRequired
  Clipping begins from the trailing and bottom sides of the StackView.
  */
+#if !TARGET_OS_IPHONE
 - (NSLayoutPriority)clippingResistancePriorityForOrientation:(NSLayoutConstraintOrientation)orientation;
 - (void)setClippingResistancePriority:(NSLayoutPriority)clippingResistancePriority forOrientation:(NSLayoutConstraintOrientation)orientation;
 
@@ -198,6 +202,7 @@
  */
 - (NSLayoutPriority)huggingPriorityForOrientation:(NSLayoutConstraintOrientation)orientation;
 - (void)setHuggingPriority:(NSLayoutPriority)huggingPriority forOrientation:(NSLayoutConstraintOrientation)orientation;
+#endif
 
 @end
 
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSStepperTouchBarItem.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepperTouchBarItem.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSStepperTouchBarItem.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepperTouchBarItem.h	2019-08-08 00:52:18.000000000 -0400
@@ -19,9 +19,7 @@
 
 /// Creates an `NSStepperTouchBarItem` using the result of `drawingHandler` to display the stepper's value as an image
 ///
-/// @param drawingHandler A block that draws a graphical representation of the stepper's value
-/// @param rect The rectangle in which to draw. The coordinates of this rectangle are specified in points.
-/// @param value The value of the stepper to represent
+/// @param drawingHandler A block that draws a graphical representation of the stepper's value in the specified rectangle. The coordinates of this rectangle are specified in points.
 + (instancetype)stepperTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier drawingHandler:(void (^)(NSRect rect, double value))drawingHandler;
 
 /// The stepper's maximum value. The default is 59.0.
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSText.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSText.h	2019-08-19 19:26:38.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSText.h	2019-08-08 00:52:23.000000000 -0400
@@ -14,8 +14,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#if !__NSTEXT_SHARED_SECTION__
-#define __NSTEXT_SHARED_SECTION__ 1
+#if !TARGET_OS_IPHONE
 
 /* Values for NSTextAlignment */
 typedef NS_ENUM(NSInteger, NSTextAlignment) {
@@ -37,7 +36,7 @@
     NSWritingDirectionLeftToRight   = 0,    // Left to right writing direction
     NSWritingDirectionRightToLeft   = 1     // Right to left writing direction
 } API_AVAILABLE(macos(10.0), ios(6.0), watchos(2.0), tvos(9.0));
-#endif // !__NSTEXT_SHARED_SECTION__
+#endif // !TARGET_OS_IPHONE
 
 API_UNAVAILABLE_BEGIN(ios)
 @interface NSText : NSView <NSChangeSpelling, NSIgnoreMisspelledWords>
@@ -76,8 +75,11 @@
 
 @property (nullable, strong) NSFont *font;
 @property (nullable, copy) NSColor *textColor; // Default is nil. If nil, draws with blackColor
+
+#if !TARGET_OS_IPHONE
 @property NSTextAlignment alignment;
 @property NSWritingDirection baseWritingDirection;
+#endif // !TARGET_OS_IPHONE
 
 - (void)setTextColor:(nullable NSColor *)color range:(NSRange)range; // Passing nil removes NSForegroundColorAttributeName from range
 - (void)setFont:(NSFont *)font range:(NSRange)range;
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSTextContainer.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSTextContainer.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h	2019-08-08 00:52:17.000000000 -0400
@@ -58,7 +58,7 @@
 - (NSRect)lineFragmentRectForProposedRect:(NSRect)proposedRect atIndex:(NSUInteger)characterIndex writingDirection:(NSWritingDirection)baseWritingDirection remainingRect:(nullable NSRect *)remainingRect API_AVAILABLE(macos(10.11), ios(7.0), tvos(9.0));
 
 // Returns YES if the receiver is a rectangular shape defined simply by -size. TextKit utilizes this information for enabling various layout optimizations. NSLayoutManager disables non-contiguous layout when this property is NO. The default implementation returns NO when -exclusionPaths has 1 or more items, -maximumNumberOfLines is not 0, or -lineFragmentRectForProposedRect:atIndex:writingDirection:remainingRect: is overridden. It's recommended to override this property when -lineFragmentRectForProposedRect:atIndex:writingDirection:remainingRect: is overridden.
-@property (getter=isSimpleRectangularTextContainer, readonly) BOOL simpleRectangularTextContainer API_AVAILABLE(macos(10.0), ios(9.0));
+@property (getter=isSimpleRectangularTextContainer, readonly) BOOL simpleRectangularTextContainer NS_AVAILABLE(10_0, 9_0);
 
 
 /**************************** View synchronization ****************************/
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSTextView.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSTextView.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextView.h	2019-08-08 00:52:18.000000000 -0400
@@ -27,6 +27,11 @@
 #import <AppKit/NSColorPanel.h>
 #import <AppKit/NSMenu.h>
 
+@protocol NSTextViewDelegate;
+@protocol NSTextLayoutOrientationProvider;
+@protocol NSTextAttachmentCell;
+@protocol QLPreviewItem;
+
 NS_ASSUME_NONNULL_BEGIN
 API_UNAVAILABLE_BEGIN(ios)
 
@@ -41,10 +46,6 @@
 @class NSSharingServicePicker;
 @class NSValue;
 @class NSTextAttachment;
-@protocol NSTextViewDelegate;
-@protocol NSTextLayoutOrientationProvider;
-@protocol NSTextAttachmentCell;
-@protocol QLPreviewItem;
 
 /* Values for NSSelectionGranularity */
 typedef NS_ENUM(NSUInteger, NSSelectionGranularity) {
@@ -112,8 +113,10 @@
 /***************** New miscellaneous API above and beyond NSText *****************/
 
 // These two complete the set of range: type set methods. to be equivalent to the set of non-range taking varieties.
+#if !TARGET_OS_IPHONE
 - (void)setAlignment:(NSTextAlignment)alignment range:(NSRange)range;
 - (void)setBaseWritingDirection:(NSWritingDirection)writingDirection range:(NSRange)range;
+#endif
 
 /*************************** New Font menu commands ***************************/
 
@@ -189,8 +192,10 @@
 
 /************************* Vertical text support *************************/
 
+#if !TARGET_OS_IPHONE
 // Changes the receiver's layout orientation and invalidates the contents.  Unlike other NSTextView properties, this is not shared by sibling views.  It also rotates the bounds 90 degrees, swaps horizontal and vertical bits of the autoresizing mask, and reconfigures isHorizontallyResizable and isVerticallyResizable properties accordingly.  Also, if -enclosingScrollView returns non-nil, it reconfigures horizontal and vertical ruler views, horizontal and vertical scrollers, and the frame.
 - (void)setLayoutOrientation:(NSTextLayoutOrientation)orientation API_AVAILABLE(macos(10.7));
+#endif
 
 // An action method that calls -setLayoutOrientation: with the sender's tag as the orientation.
 - (void)changeLayoutOrientation:(nullable id)sender API_AVAILABLE(macos(10.7));
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSTitlebarAccessoryViewController.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTitlebarAccessoryViewController.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSTitlebarAccessoryViewController.h	2019-08-19 19:26:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTitlebarAccessoryViewController.h	2019-08-08 00:52:17.000000000 -0400
@@ -17,6 +17,7 @@
 API_AVAILABLE(macos(10.10))
 @interface NSTitlebarAccessoryViewController : NSViewController <NSAnimationDelegate, NSAnimatablePropertyContainer>
 
+#if !TARGET_OS_IPHONE
 /* The layoutAttribute defaults to NSLayoutAttributeBottom, telling the window to place this view controller's view under the titlebar. NSLayoutAttributeRight is also supported, telling the window to place the view controller's view on the right side of the window. For applications linked on Mac OS 10.11 or later, NSLayoutAttributeLeft is also supported; placing the item on the left side of the window (adjacent and to the right of the close/minimize/maximize buttons). All other values are currently invalid and will assert.
  
     For applications linked on 10.11 and higher, a layoutAttribute== NSLayoutAttributeRight will no longer right indent toolbar items (previously it would leave a space), unless  the titleVisibility == NSWindowTitleHidden. 
@@ -27,6 +28,7 @@
 
  */
 @property NSLayoutAttribute layoutAttribute;
+#endif
 
 /* The fullScreenMinHeight controls the visual minimum height of the view when it is in full screen. It only applies to controllers with the layoutAttribute set to NSLayoutAttributeBottom. Note that the view's height is never actually changed, and it is automatically clipped by an internal clip view.
  
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSTouchBar.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSTouchBar.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTouchBar.h	2019-08-08 00:52:19.000000000 -0400
@@ -11,7 +11,7 @@
 #import <AppKit/NSResponder.h>
 #endif
 
-NS_ASSUME_NONNULL_BEGIN;
+NS_ASSUME_NONNULL_BEGIN
 
 typedef NSString * NSTouchBarCustomizationIdentifier NS_SWIFT_BRIDGED_TYPEDEF API_AVAILABLE(ios(13.0));
 
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSView.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSView.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h	2019-08-08 00:52:19.000000000 -0400
@@ -21,12 +21,13 @@
 #import <AppKit/NSUserInterfaceItemIdentification.h>
 #import <AppKit/NSUserInterfaceLayout.h>
 
+@protocol NSDraggingSource;
+
 NS_ASSUME_NONNULL_BEGIN
 API_UNAVAILABLE_BEGIN(ios)
 
 @class NSBitmapImageRep, NSCursor, NSDraggingSession, NSGestureRecognizer, NSGraphicsContext, NSImage, NSScrollView, NSTextInputContext, NSWindow, NSAttributedString;
 @class CIFilter, CALayer, NSScreen, NSShadow, NSTrackingArea;
-@protocol NSDraggingSource;
 
 // Bitset options for the autoresizingMask
 typedef NS_OPTIONS(NSUInteger, NSAutoresizingMaskOptions) {
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSViewController.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSViewController.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSViewController.h	2019-08-08 00:52:20.000000000 -0400
@@ -15,12 +15,13 @@
 #import <AppKit/NSStoryboardSegue.h>
 #import <AppKit/NSUserInterfaceItemIdentification.h>
 
+@protocol NSExtensionRequestHandling;
+
 NS_ASSUME_NONNULL_BEGIN
 API_UNAVAILABLE_BEGIN(ios)
 
 @class NSBundle, NSPointerArray, NSView;
 @protocol NSViewControllerPresentationAnimator;
-@protocol NSExtensionRequestHandling;
 
 typedef NS_OPTIONS(NSUInteger, NSViewControllerTransitionOptions) {
     /* No animation (the default).  Specifying any animation from the options below negates the "None" option.
diff -ruN /tmp/94691-22895/AppKit.framework/Headers/NSWorkspace.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h
--- /tmp/94691-22895/AppKit.framework/Headers/NSWorkspace.h	2019-08-19 19:26:37.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWorkspace.h	2019-08-08 00:52:18.000000000 -0400
@@ -186,9 +186,12 @@
 /* Print documents and URLs instead of opening them. Defaults to NO. */
 @property (getter=isForPrinting) BOOL forPrinting;
 
-/* Ignore any running instance of the application and launch a new one. Defaults to NO (i.e. prefers to reuse a running instance). */
+/* Ignore any running instance of the application and launch a new one. Defaults to NO (i.e. prefers to reuse a running instance). When createsNewApplicationInstance is YES, the value of allowsRunningApplicationSubstitution is not consulted. */
 @property BOOL createsNewApplicationInstance;
 
+/* If an instance of an application is already running, but the running instance is at a different URL (and is capable of opening the provided URLs), use the running application. Defaults to YES. Set this to NO if you are letting the user select between specific versions of an application or letting them choose a particular installation. */
+@property BOOL allowsRunningApplicationSubstitution;
+
 /* Command-line arguments to pass to a new application instance. Defaults to @[].
  Only applies when a new application instance is created.
  The path to the application instance is always automatically inserted as the first argument.

```
