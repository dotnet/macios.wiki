#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6553

``` diff
diff -ruN /tmp/3537-13420/UIKit.framework/Headers/UIAccessibilityConstants.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h
--- /tmp/3537-13420/UIKit.framework/Headers/UIAccessibilityConstants.h	2019-07-02 15:25:10.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h	2019-06-28 06:31:22.000000000 -0400
@@ -268,6 +268,9 @@
 // Controls the pronunciation of a word or phrase, e.g. a proper name.
 UIKIT_EXTERN NSAttributedStringKey const UIAccessibilitySpeechAttributeIPANotation API_AVAILABLE(ios(11.0));
 
+// Use an NSNumber with a YES or NO value to specify whether each letter in the string should be spoken separately.
+UIKIT_EXTERN NSAttributedStringKey const UIAccessibilitySpeechAttributeSpellOut API_AVAILABLE(ios(13.0));
+
 /*
  Accessibility Text Attributes
  
diff -ruN /tmp/3537-13420/UIKit.framework/Headers/UIGeometry.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h
--- /tmp/3537-13420/UIKit.framework/Headers/UIGeometry.h	2019-07-02 15:25:11.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2019-06-28 09:41:29.000000000 -0400
@@ -20,12 +20,18 @@
     CGFloat top, left, bottom, right;  // specify amount to inset (positive) for each of the edges. values can be negative to 'outset'
 } UIEdgeInsets;
 
+/* Geometry type declarations marked with `#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY` are being relocated to Foundation/NSGeometry.h */
+
+#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
+
 /* Specifically for use in methods and functions supporting user interface layout direction
  */
 typedef struct __attribute__((objc_boxable)) NSDirectionalEdgeInsets {
     CGFloat top, leading, bottom, trailing;  // specify amount to inset (positive) for each of the edges. values can be negative to 'outset'
 } NSDirectionalEdgeInsets API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
 
+#endif
+
 typedef struct __attribute__((objc_boxable)) UIOffset {
     CGFloat horizontal, vertical; // specify amount to offset a position, positive for right or down, negative for left or up
 } UIOffset;
@@ -47,6 +53,21 @@
     UIRectCornerAllCorners  = ~0UL
 };
 
+#ifdef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
+
+typedef NSDirectionalRectEdge UIDirectionalRectEdge;
+
+enum {
+    UIDirectionalRectEdgeNone       = NSDirectionalRectEdgeNone,
+    UIDirectionalRectEdgeTop        = NSDirectionalRectEdgeTop,
+    UIDirectionalRectEdgeLeading    = NSDirectionalRectEdgeLeading,
+    UIDirectionalRectEdgeBottom     = NSDirectionalRectEdgeBottom,
+    UIDirectionalRectEdgeTrailing   = NSDirectionalRectEdgeTrailing,
+    UIDirectionalRectEdgeAll        = NSDirectionalRectEdgeAll
+};
+
+#else
+
 typedef NS_OPTIONS(NSUInteger, NSDirectionalRectEdge) {
     NSDirectionalRectEdgeNone       = 0,
     NSDirectionalRectEdgeTop        = 1 << 0,
@@ -78,16 +99,20 @@
     NSRectAlignmentTopTrailing,
 } API_AVAILABLE(ios(13.0));
 
+#endif
+
 UIKIT_STATIC_INLINE UIEdgeInsets UIEdgeInsetsMake(CGFloat top, CGFloat left, CGFloat bottom, CGFloat right) {
     UIEdgeInsets insets = {top, left, bottom, right};
     return insets;
 }
 
+#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 UIKIT_STATIC_INLINE NSDirectionalEdgeInsets NSDirectionalEdgeInsetsMake(CGFloat top, CGFloat leading, CGFloat bottom, CGFloat trailing) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0))
 {
     NSDirectionalEdgeInsets insets = {top, leading, bottom, trailing};
     return insets;
 }
+#endif
 
 UIKIT_STATIC_INLINE CGRect UIEdgeInsetsInsetRect(CGRect rect, UIEdgeInsets insets) {
     rect.origin.x    += insets.left;
@@ -106,17 +131,21 @@
     return insets1.left == insets2.left && insets1.top == insets2.top && insets1.right == insets2.right && insets1.bottom == insets2.bottom;
 }
 
+#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 UIKIT_STATIC_INLINE BOOL NSDirectionalEdgeInsetsEqualToDirectionalEdgeInsets(NSDirectionalEdgeInsets insets1, NSDirectionalEdgeInsets insets2) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0))
 {
     return insets1.leading == insets2.leading && insets1.top == insets2.top && insets1.trailing == insets2.trailing && insets1.bottom == insets2.bottom;
 }
+#endif
 
 UIKIT_STATIC_INLINE BOOL UIOffsetEqualToOffset(UIOffset offset1, UIOffset offset2) {
     return offset1.horizontal == offset2.horizontal && offset1.vertical == offset2.vertical;
 }
 
 UIKIT_EXTERN const UIEdgeInsets UIEdgeInsetsZero;
+#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 UIKIT_EXTERN const NSDirectionalEdgeInsets NSDirectionalEdgeInsetsZero API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
+#endif
 UIKIT_EXTERN const UIOffset UIOffsetZero;
 
 UIKIT_EXTERN NSString *NSStringFromCGPoint(CGPoint point);
@@ -125,7 +154,9 @@
 UIKIT_EXTERN NSString *NSStringFromCGRect(CGRect rect);
 UIKIT_EXTERN NSString *NSStringFromCGAffineTransform(CGAffineTransform transform);
 UIKIT_EXTERN NSString *NSStringFromUIEdgeInsets(UIEdgeInsets insets);
+#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 UIKIT_EXTERN NSString *NSStringFromDirectionalEdgeInsets(NSDirectionalEdgeInsets insets) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
+#endif
 UIKIT_EXTERN NSString *NSStringFromUIOffset(UIOffset offset);
 
 UIKIT_EXTERN CGPoint CGPointFromString(NSString *string);
@@ -134,7 +165,9 @@
 UIKIT_EXTERN CGRect CGRectFromString(NSString *string);
 UIKIT_EXTERN CGAffineTransform CGAffineTransformFromString(NSString *string);
 UIKIT_EXTERN UIEdgeInsets UIEdgeInsetsFromString(NSString *string);
+#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 UIKIT_EXTERN NSDirectionalEdgeInsets NSDirectionalEdgeInsetsFromString(NSString *string) API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
+#endif
 UIKIT_EXTERN UIOffset UIOffsetFromString(NSString *string);
 
 @interface NSValue (NSValueUIGeometryExtensions)
@@ -145,7 +178,9 @@
 + (NSValue *)valueWithCGRect:(CGRect)rect;
 + (NSValue *)valueWithCGAffineTransform:(CGAffineTransform)transform;
 + (NSValue *)valueWithUIEdgeInsets:(UIEdgeInsets)insets;
+#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 + (NSValue *)valueWithDirectionalEdgeInsets:(NSDirectionalEdgeInsets)insets API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
+#endif
 + (NSValue *)valueWithUIOffset:(UIOffset)insets API_AVAILABLE(ios(5.0));
 
 @property(nonatomic, readonly) CGPoint CGPointValue;
@@ -154,7 +189,9 @@
 @property(nonatomic, readonly) CGRect CGRectValue;
 @property(nonatomic, readonly) CGAffineTransform CGAffineTransformValue;
 @property(nonatomic, readonly) UIEdgeInsets UIEdgeInsetsValue;
+#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 @property(nonatomic, readonly) NSDirectionalEdgeInsets directionalEdgeInsetsValue API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
+#endif
 @property(nonatomic, readonly) UIOffset UIOffsetValue API_AVAILABLE(ios(5.0));
 
 @end
@@ -167,7 +204,9 @@
 - (void)encodeCGRect:(CGRect)rect forKey:(NSString *)key;
 - (void)encodeCGAffineTransform:(CGAffineTransform)transform forKey:(NSString *)key;
 - (void)encodeUIEdgeInsets:(UIEdgeInsets)insets forKey:(NSString *)key;
+#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 - (void)encodeDirectionalEdgeInsets:(NSDirectionalEdgeInsets)insets forKey:(NSString *)key API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
+#endif
 - (void)encodeUIOffset:(UIOffset)offset forKey:(NSString *)key API_AVAILABLE(ios(5.0));
 
 - (CGPoint)decodeCGPointForKey:(NSString *)key;
@@ -176,7 +215,9 @@
 - (CGRect)decodeCGRectForKey:(NSString *)key;
 - (CGAffineTransform)decodeCGAffineTransformForKey:(NSString *)key;
 - (UIEdgeInsets)decodeUIEdgeInsetsForKey:(NSString *)key;
+#ifndef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 - (NSDirectionalEdgeInsets)decodeDirectionalEdgeInsetsForKey:(NSString *)key API_AVAILABLE(ios(11.0),tvos(11.0),watchos(4.0));
+#endif
 - (UIOffset)decodeUIOffsetForKey:(NSString *)key API_AVAILABLE(ios(5.0));
 
 @end
diff -ruN /tmp/3537-13420/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /tmp/3537-13420/UIKit.framework/Headers/UIKit.apinotes	2019-06-12 22:32:01.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-06-28 00:35:06.000000000 -0400
@@ -11,6 +11,12 @@
   SwiftName: UICollectionViewDiffableDataSourceReference
 - Name: UITableViewDiffableDataSource
   SwiftName: UITableViewDiffableDataSourceReference
+- Name: UITableViewDiffableDataSourceCellProvider
+  SwiftName: UITableViewDiffableDataSourceReference.CellProvider
+- Name: UICollectionViewDiffableDataSourceSupplementaryViewProvider
+  SwiftName: UICollectionViewDiffableDataSourceReference.SupplementaryViewProvider
+- Name: UICollectionViewDiffableDataSourceCellProvider
+  SwiftName: UICollectionViewDiffableDataSourceReference.CellProvider
 - Name: NSCollectionLayoutDimension
   Methods:
   - Selector: "fractionalWidthDimension:"
@@ -519,10 +525,6 @@
   SwiftName: UIScene.OpenExternalURLOptions
 - Name: UISceneActivationRequestOptions
   SwiftName: UIScene.ActivationRequestOptions
-- Name: UISceneDestructionRequestOptions
-  SwiftName: UIScene.DestructionRequestOptions
-- Name: UIWindowSceneDestructionRequestOptions
-  SwiftName: UIWindowScene.DestructionRequestOptions
 - Name: UITraitCollection
   Methods:
   - Selector: 'performAsCurrentTraitCollection:'

```