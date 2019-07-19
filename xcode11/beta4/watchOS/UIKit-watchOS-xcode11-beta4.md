#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6618

``` diff
diff -ruN /tmp/27796-23240/UIKit.framework/Headers/NSDataAsset.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDataAsset.h
--- /tmp/27796-23240/UIKit.framework/Headers/NSDataAsset.h	2019-07-17 15:23:05.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSDataAsset.h	2019-07-11 10:42:11.000000000 -0400
@@ -11,19 +11,24 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+#if !__NSDATAASSET_SHARED_SECTION__
+#define __NSDATAASSET_SHARED_SECTION__ 1
+
+typedef NSString * NSDataAssetName NS_SWIFT_BRIDGED_TYPEDEF API_AVAILABLE(ios(9.0), macos(10.11), tvos(9.0), watchos(2.0));
+
 /// NSDataAsset represents the contents of data entries in your asset catalog.
 /// Data assets are not in the same class of stored content as images, so you cannot use a data asset to get image data for an image.
-UIKIT_EXTERN API_AVAILABLE(ios(9.0)) @interface NSDataAsset : NSObject<NSCopying>
+UIKIT_EXTERN API_AVAILABLE(ios(9.0), macos(10.11), tvos(9.0), watchos(2.0)) @interface NSDataAsset : NSObject<NSCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
 
 /// Equivalent to -initWithName:name bundle:[NSBundle mainBundle];
-- (nullable instancetype)initWithName:(NSString *)name;
+- (nullable instancetype)initWithName:(NSDataAssetName)name;
 /// Create a data asset with the given name from the given bundle. Returns nil if the asset was not found.
-- (nullable instancetype)initWithName:(NSString *)name bundle:(NSBundle *)bundle NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithName:(NSDataAssetName)name bundle:(NSBundle *)bundle NS_DESIGNATED_INITIALIZER;
 
 /// The name used to reference the data asset
-@property (nonatomic, readonly, copy) NSString *name;
+@property (nonatomic, readonly, copy) NSDataAssetName name;
 /// The data for this asset, as stored in the asset catalog
 @property (nonatomic, readonly, copy) NSData *data;
 /// The Uniform Type Identifier for this data object.
@@ -31,6 +36,8 @@
 
 @end
 
+#endif // __NSDATAASSET_SHARED_SECTION__
+
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/27796-23240/UIKit.framework/Headers/UIColor.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h
--- /tmp/27796-23240/UIKit.framework/Headers/UIColor.h	2019-07-17 15:23:05.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIColor.h	2019-07-12 11:20:23.000000000 -0400
@@ -115,8 +115,8 @@
  * As much as possible, use the given trait collection to make that decision, not other state.
  */
 
-+ (UIColor *)colorWithDynamicProvider:(UIColor * (^)(UITraitCollection *))dynamicProvider API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
-- (UIColor *)initWithDynamicProvider:(UIColor * (^)(UITraitCollection *))dynamicProvider API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
++ (UIColor *)colorWithDynamicProvider:(UIColor * (^)(UITraitCollection *traitCollection))dynamicProvider API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
+- (UIColor *)initWithDynamicProvider:(UIColor * (^)(UITraitCollection *traitCollection))dynamicProvider API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 /* Resolve any color to its most fundamental form (a non-dynamic color) for a specific trait collection.
  */
diff -ruN /tmp/27796-23240/UIKit.framework/Headers/UIGeometry.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h
--- /tmp/27796-23240/UIKit.framework/Headers/UIGeometry.h	2019-07-17 15:23:05.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2019-07-11 10:32:55.000000000 -0400
@@ -16,9 +16,13 @@
 UIKIT_SWIFT_FORWARD_DECLARE(@class NSCoder)
 UIKIT_SWIFT_FORWARD_DECLARE(struct CGRect)
 
+#ifdef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
+typedef NSEdgeInsets UIEdgeInsets;
+#else
 typedef struct __attribute__((objc_boxable)) UIEdgeInsets {
     CGFloat top, left, bottom, right;  // specify amount to inset (positive) for each of the edges. values can be negative to 'outset'
 } UIEdgeInsets;
+#endif
 
 /* Geometry type declarations marked with `#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY` are being relocated to Foundation/NSGeometry.h */
 
diff -ruN /tmp/27796-23240/UIKit.framework/Headers/UIImage.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /tmp/27796-23240/UIKit.framework/Headers/UIImage.h	2019-07-17 15:23:05.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2019-07-11 10:31:32.000000000 -0400
@@ -263,6 +263,8 @@
 @property (class, readonly, strong) UIImage *addImage; // currently: white + on green filled cirlce
 @property (class, readonly, strong) UIImage *closeImage; // currently: x-mark
 @property (class, readonly, strong) UIImage *removeImage; // currently: white - on red filled circle
+@property (class, readonly, strong) UIImage *checkmarkImage; // currently: white ✓ on tinted filled circle
+@property (class, readonly, strong) UIImage *strokedCheckmarkImage; // currently: white ✓ on tinted filled and white stroked circle
 
 @end
 
diff -ruN /tmp/27796-23240/UIKit.framework/Headers/UIImageSymbolConfiguration.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h
--- /tmp/27796-23240/UIKit.framework/Headers/UIImageSymbolConfiguration.h	2019-07-17 15:23:05.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImageSymbolConfiguration.h	2019-07-11 10:42:11.000000000 -0400
@@ -59,14 +59,12 @@
 + (instancetype)configurationWithPointSize:(CGFloat)pointSize weight:(UIImageSymbolWeight)weight scale:(UIImageSymbolScale)scale;
 
 // Dynamic type size configurations
-// You can pass nil here which means that the style is undefined until it is actually
-// going to be used. The target will define the actual style or will default to .body.
 + (instancetype)configurationWithTextStyle:(UIFontTextStyle)textStyle;
 + (instancetype)configurationWithTextStyle:(UIFontTextStyle)textStyle scale:(UIImageSymbolScale)scale;
 
 // Derive a configuration from a font
-+ (instancetype)configurationWithFont:(UIFont *)font;
-+ (instancetype)configurationWithFont:(UIFont *)font scale:(UIImageSymbolScale)scale;
++ (instancetype)configurationWithFont:(UIFont *)font; // Adjusts for Dynamic Type. Use UIFontMetrics to get automatic adjustment with a custom font.
++ (instancetype)configurationWithFont:(UIFont *)font scale:(UIImageSymbolScale)scale; // Adjusts for Dynamic Type. Use UIFontMetrics to get automatic adjustment with a custom font.
 
 // Removes attributes from the configuration if they are set
 - (instancetype)configurationWithoutTextStyle;
diff -ruN /tmp/27796-23240/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /tmp/27796-23240/UIKit.framework/Headers/UIKit.apinotes	2019-06-28 00:35:06.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-07-09 21:45:16.000000000 -0400
@@ -7,16 +7,19 @@
 Classes:
 - Name: NSDiffableDataSourceSnapshot
   SwiftName: NSDiffableDataSourceSnapshotReference
+  SwiftImportAsNonGeneric: true
 - Name: UICollectionViewDiffableDataSource
   SwiftName: UICollectionViewDiffableDataSourceReference
+  SwiftImportAsNonGeneric: true
 - Name: UITableViewDiffableDataSource
   SwiftName: UITableViewDiffableDataSourceReference
+  SwiftImportAsNonGeneric: true
 - Name: UITableViewDiffableDataSourceCellProvider
-  SwiftName: UITableViewDiffableDataSourceReference.CellProvider
+  SwiftName: UITableViewDiffableDataSourceReferenceCellProvider
 - Name: UICollectionViewDiffableDataSourceSupplementaryViewProvider
-  SwiftName: UICollectionViewDiffableDataSourceReference.SupplementaryViewProvider
+  SwiftName: UICollectionViewDiffableDataSourceReferenceSupplementaryViewProvider
 - Name: UICollectionViewDiffableDataSourceCellProvider
-  SwiftName: UICollectionViewDiffableDataSourceReference.CellProvider
+  SwiftName: UICollectionViewDiffableDataSourceReferenceCellProvider
 - Name: NSCollectionLayoutDimension
   Methods:
   - Selector: "fractionalWidthDimension:"
diff -ruN /tmp/27796-23240/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /tmp/27796-23240/UIKit.framework/Headers/UIKitCore.h	2019-07-17 15:23:05.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-07-11 18:42:21.000000000 -0400
@@ -59,11 +59,6 @@
 
 #if __has_include(<UIKit/UICommand.h>)
 #import <UIKit/UICommand.h>
-#import <UIKit/UICommandBuilder.h>
-#import <UIKit/UICommandGroup.h>
-#import <UIKit/UICommandGroupable.h>
-#import <UIKit/UICommandSystem.h>
-#import <UIKit/UICommandValidation.h>
 #import <UIKit/UIKeyCommand.h>
 #endif
 

```