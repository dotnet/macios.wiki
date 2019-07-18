#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6553

``` diff
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/NSLayoutAnchor.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h
--- /tmp/1499-6498/UIKit.framework/Headers/NSLayoutAnchor.h	2019-07-02 15:23:36.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutAnchor.h	2019-06-26 21:14:09.000000000 -0400
@@ -9,72 +9,113 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class NSLayoutConstraint;
+#if !NSLAYOUTANCHOR_H
+#define NSLAYOUTANCHOR_H 1
 
-/* An NSLayoutAnchor represents an edge or dimension of a layout item.  Its concrete 
- subclasses allow concise creation of constraints.  
-    Instead of invoking 
- 
- +[NSLayoutConstraint constraintWithItem:attribute:relatedBy:toItem:attribute:multiplier:constant:] 
- 
- directly, you can instead do something like this:
+#if __cplusplus
+#define NSLAYOUTANCHOR_EXTERN extern "C" __attribute((visibility("default")))
+#else
+#define NSLAYOUTANCHOR_EXTERN extern __attribute((visibility("default")))
+#endif
+
+@class NSLayoutConstraint, NSLayoutDimension;
+
+/*
+ An NSLayoutAnchor represents an edge or dimension of a layout item.  Its concrete subclasses allow concise creation of constraints.  The idea is that instead of invoking +[NSLayoutConstraint constraintWithItem: attribute: relatedBy: toItem: attribute: multiplier: constant:] directly, you can instead do something like this:
  
  [myView.topAnchor constraintEqualToAnchor:otherView.topAnchor constant:10];
  
- The -constraint* methods are available in multiple flavors to support use of different
- relations and omission of unused options.
+ The -constraint* methods are available in multiple flavors to support use of different relations and omission of unused options.
+ 
  */
-UIKIT_EXTERN API_AVAILABLE(ios(9.0))
+NSLAYOUTANCHOR_EXTERN API_AVAILABLE(macos(10.11), ios(9.0))
 @interface NSLayoutAnchor<AnchorType> : NSObject
+// NSLayoutAnchor conforms to <NSCopying> and <NSCoding> on macOS 10.12, iOS 10, and tvOS 10
+#if (__MAC_OS_X_VERSION_MIN_REQUIRED >= 101200) || \
+    (__IPHONE_OS_VERSION_MIN_REQUIRED >= 100000) || \
+    (__TV_OS_VERSION_MIN_REQUIRED >= 100000)
+        <NSCopying, NSCoding>
+#endif
 
-/* These methods return an inactive constraint of the form thisAnchor = otherAnchor.
- */
-- (NSLayoutConstraint *)constraintEqualToAnchor:(NSLayoutAnchor<AnchorType> *)anchor __attribute((warn_unused_result));
+// These methods return an inactive constraint of the form thisAnchor = otherAnchor.
+- (NSLayoutConstraint *)constraintEqualToAnchor:(NSLayoutAnchor<AnchorType> *)anchor __attribute__((warn_unused_result));
 - (NSLayoutConstraint *)constraintGreaterThanOrEqualToAnchor:(NSLayoutAnchor<AnchorType> *)anchor __attribute__((warn_unused_result));
 - (NSLayoutConstraint *)constraintLessThanOrEqualToAnchor:(NSLayoutAnchor<AnchorType> *)anchor __attribute__((warn_unused_result));
 
-/* These methods return an inactive constraint of the form thisAnchor = otherAnchor + constant.
- */
+// These methods return an inactive constraint of the form thisAnchor = otherAnchor + constant.
 - (NSLayoutConstraint *)constraintEqualToAnchor:(NSLayoutAnchor<AnchorType> *)anchor constant:(CGFloat)c __attribute__((warn_unused_result));
 - (NSLayoutConstraint *)constraintGreaterThanOrEqualToAnchor:(NSLayoutAnchor<AnchorType> *)anchor constant:(CGFloat)c __attribute__((warn_unused_result));
 - (NSLayoutConstraint *)constraintLessThanOrEqualToAnchor:(NSLayoutAnchor<AnchorType> *)anchor constant:(CGFloat)c __attribute__((warn_unused_result));
-@end
 
+// These properties are for debugging only:
+@property (readonly, copy) NSString *name API_AVAILABLE(macos(10.12)) API_UNAVAILABLE(ios, watchos, tvos);
+@property (readonly, nullable, weak) id item API_AVAILABLE(macos(10.12)) API_UNAVAILABLE(ios, watchos, tvos);
+@property (readonly) BOOL hasAmbiguousLayout API_AVAILABLE(macos(10.12)) API_UNAVAILABLE(ios, watchos, tvos);
+@property (readonly) NSArray<NSLayoutConstraint *> *constraintsAffectingLayout API_AVAILABLE(macos(10.12)) API_UNAVAILABLE(ios, watchos, tvos);
 
-/* Axis-specific subclasses for location anchors: top/bottom, leading/trailing, baseline, etc.
- */
+@end
+
+// Axis-specific subclasses for location anchors: top/bottom, leading/trailing, baseline, etc.
 @class NSLayoutXAxisAnchor, NSLayoutYAxisAnchor, NSLayoutDimension;
-UIKIT_EXTERN API_AVAILABLE(ios(9.0))
+
+NSLAYOUTANCHOR_EXTERN API_AVAILABLE(macos(10.11), ios(9.0))
 @interface NSLayoutXAxisAnchor : NSLayoutAnchor<NSLayoutXAxisAnchor *>
+
 // A composite anchor for creating constraints relating horizontal distances between locations.
-- (NSLayoutDimension *)anchorWithOffsetToAnchor:(NSLayoutXAxisAnchor *)otherAnchor API_AVAILABLE(ios(10.0),tvos(10.0));
+- (NSLayoutDimension *)anchorWithOffsetToAnchor:(NSLayoutXAxisAnchor *)otherAnchor API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0));
+
+@end
+
+NSLAYOUTANCHOR_EXTERN API_AVAILABLE(macos(10.11), ios(9.0))
+@interface NSLayoutYAxisAnchor : NSLayoutAnchor<NSLayoutYAxisAnchor *>
+
+// A composite anchor for creating constraints relating vertical distances between locations.
+- (NSLayoutDimension *)anchorWithOffsetToAnchor:(NSLayoutYAxisAnchor *)otherAnchor API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0));
+
+@end
+
+// This layout anchor subclass is used for sizes (width & height).
+NSLAYOUTANCHOR_EXTERN API_AVAILABLE(macos(10.11), ios(9.0))
+@interface NSLayoutDimension : NSLayoutAnchor<NSLayoutDimension *>
+
+// These methods return an inactive constraint of the form thisVariable = constant.
+- (NSLayoutConstraint *)constraintEqualToConstant:(CGFloat)c __attribute__((warn_unused_result));
+- (NSLayoutConstraint *)constraintGreaterThanOrEqualToConstant:(CGFloat)c __attribute__((warn_unused_result));
+- (NSLayoutConstraint *)constraintLessThanOrEqualToConstant:(CGFloat)c __attribute__((warn_unused_result));
+
+// These methods return an inactive constraint of the form thisAnchor = otherAnchor * multiplier.
+- (NSLayoutConstraint *)constraintEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m __attribute__((warn_unused_result));
+- (NSLayoutConstraint *)constraintGreaterThanOrEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m __attribute__((warn_unused_result));
+- (NSLayoutConstraint *)constraintLessThanOrEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m __attribute__((warn_unused_result));
+
+// These methods return an inactive constraint of the form thisAnchor = otherAnchor * multiplier + constant.
+- (NSLayoutConstraint *)constraintEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m constant:(CGFloat)c __attribute__((warn_unused_result));
+- (NSLayoutConstraint *)constraintGreaterThanOrEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m constant:(CGFloat)c __attribute__((warn_unused_result));
+- (NSLayoutConstraint *)constraintLessThanOrEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m constant:(CGFloat)c __attribute__((warn_unused_result));
 
 @end
 
+#endif // NSLAYOUTANCHOR_H
+
 @interface NSLayoutXAxisAnchor (UIViewDynamicSystemSpacingSupport)
 /* Constraints of the form,
-        receiver [= | ≥ | ≤] 'anchor' + 'multiplier' * system space, 
+ receiver [= | ≥ | ≤] 'anchor' + 'multiplier' * system space, 
  where the value of the system space is determined from information available from the anchors.
-    The constraint affects how far the receiver will be positioned trailing 'anchor', per the effective user interface layout direction.
+ The constraint affects how far the receiver will be positioned trailing 'anchor', per the effective user interface layout direction.
  */
 - (NSLayoutConstraint *)constraintEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
 - (NSLayoutConstraint *)constraintGreaterThanOrEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
 - (NSLayoutConstraint *)constraintLessThanOrEqualToSystemSpacingAfterAnchor:(NSLayoutXAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
 
 @end
-UIKIT_EXTERN API_AVAILABLE(ios(9.0))
-@interface NSLayoutYAxisAnchor : NSLayoutAnchor<NSLayoutYAxisAnchor *>
-// A composite anchor for creating constraints relating vertical distances between locations.
-- (NSLayoutDimension *)anchorWithOffsetToAnchor:(NSLayoutYAxisAnchor *)otherAnchor API_AVAILABLE(ios(10.0),tvos(10.0));
 
-@end
 
 @interface NSLayoutYAxisAnchor (UIViewDynamicSystemSpacingSupport)
 /* Constraints of the form,
-        receiver [= | ≥ | ≤] 'anchor' + 'multiplier' * system space, 
+ receiver [= | ≥ | ≤] 'anchor' + 'multiplier' * system space, 
  where the value of the system space is determined from information available from the anchors.
-    The constraint affects how far the receiver will be positioned below 'anchor'. 
-    If either the receiver or 'anchor' is the firstBaselineAnchor or lastBaselineAnchor of a view with text content
+ The constraint affects how far the receiver will be positioned below 'anchor'. 
+ If either the receiver or 'anchor' is the firstBaselineAnchor or lastBaselineAnchor of a view with text content
  then the spacing will depend on the fonts involved and will change when those do.
  */
 - (NSLayoutConstraint *)constraintEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
@@ -82,33 +123,6 @@
 - (NSLayoutConstraint *)constraintLessThanOrEqualToSystemSpacingBelowAnchor:(NSLayoutYAxisAnchor *)anchor multiplier:(CGFloat)multiplier __attribute__((warn_unused_result)) API_AVAILABLE(ios(11.0),tvos(11.0));
 @end
 
-
-/* This layout anchor subclass is used for sizes (width & height).
- */
-UIKIT_EXTERN API_AVAILABLE(ios(9.0))
-@interface NSLayoutDimension : NSLayoutAnchor<NSLayoutDimension *>
-
-/* These methods return an inactive constraint of the form 
-    thisVariable = constant.
-*/
-- (NSLayoutConstraint *)constraintEqualToConstant:(CGFloat)c __attribute__((warn_unused_result));
-- (NSLayoutConstraint *)constraintGreaterThanOrEqualToConstant:(CGFloat)c __attribute__((warn_unused_result));
-- (NSLayoutConstraint *)constraintLessThanOrEqualToConstant:(CGFloat)c __attribute__((warn_unused_result));
-
-/* These methods return an inactive constraint of the form 
-    thisAnchor = otherAnchor * multiplier.
-*/
-- (NSLayoutConstraint *)constraintEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m __attribute__((warn_unused_result));
-- (NSLayoutConstraint *)constraintGreaterThanOrEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m __attribute__((warn_unused_result));
-- (NSLayoutConstraint *)constraintLessThanOrEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m __attribute__((warn_unused_result));
-
-/* These methods return an inactive constraint of the form 
-    thisAnchor = otherAnchor * multiplier + constant.
-*/
-- (NSLayoutConstraint *)constraintEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m constant:(CGFloat)c __attribute__((warn_unused_result));
-- (NSLayoutConstraint *)constraintGreaterThanOrEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m constant:(CGFloat)c __attribute__((warn_unused_result));
-- (NSLayoutConstraint *)constraintLessThanOrEqualToAnchor:(NSLayoutDimension *)anchor multiplier:(CGFloat)m constant:(CGFloat)c __attribute__((warn_unused_result));
-@end
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h
--- /tmp/1499-6498/UIKit.framework/Headers/NSLayoutConstraint.h	2019-07-02 15:23:40.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h	2019-06-28 06:31:24.000000000 -0400
@@ -14,6 +14,24 @@
 
 @class NSArray, NSDictionary, NSLayoutAnchor;
 
+typedef float UILayoutPriority NS_TYPED_EXTENSIBLE_ENUM;
+static const UILayoutPriority UILayoutPriorityRequired API_AVAILABLE(ios(6.0)) = 1000; // A required constraint.  Do not exceed this.
+static const UILayoutPriority UILayoutPriorityDefaultHigh API_AVAILABLE(ios(6.0)) = 750; // This is the priority level with which a button resists compressing its content.
+static const UILayoutPriority UILayoutPriorityDefaultLow API_AVAILABLE(ios(6.0)) = 250; // This is the priority level at which a button hugs its contents horizontally.
+static const UILayoutPriority UILayoutPriorityFittingSizeLevel API_AVAILABLE(ios(6.0)) = 50; // When you send -[UIView systemLayoutSizeFittingSize:], the size fitting most closely to the target size (the argument) is computed.  UILayoutPriorityFittingSizeLevel is the priority level with which the view wants to conform to the target size in that computation.  It's quite low.  It is generally not appropriate to make a constraint at exactly this priority.  You want to be higher or lower.
+
+#if !TARGET_OS_IPHONE
+typedef float NSLayoutPriority NS_TYPED_EXTENSIBLE_ENUM;
+#endif /* !TARGET_OS_IPHONE */
+
+#if !NSLAYOUTCONSTRAINT_H
+#define NSLAYOUTCONSTRAINT_H 1
+
+#if __cplusplus
+#define NSLAYOUTCONSTRAINT_EXTERN extern "C" __attribute((visibility("default")))
+#else
+#define NSLAYOUTCONSTRAINT_EXTERN extern __attribute((visibility("default")))
+#endif
 
 typedef NS_ENUM(NSInteger, NSLayoutRelation) {
     NSLayoutRelationLessThanOrEqual = -1,
@@ -33,10 +51,14 @@
     NSLayoutAttributeCenterX,
     NSLayoutAttributeCenterY,
     NSLayoutAttributeLastBaseline,
+#if TARGET_OS_IPHONE
     NSLayoutAttributeBaseline NS_SWIFT_UNAVAILABLE("Use 'lastBaseline' instead") = NSLayoutAttributeLastBaseline,
-    NSLayoutAttributeFirstBaseline API_AVAILABLE(ios(8.0)),
-    
-    
+#else
+    NSLayoutAttributeBaseline = NSLayoutAttributeLastBaseline,
+#endif
+    NSLayoutAttributeFirstBaseline API_AVAILABLE(macos(10.11), ios(8.0)),
+
+#if TARGET_OS_IPHONE
     NSLayoutAttributeLeftMargin API_AVAILABLE(ios(8.0)),
     NSLayoutAttributeRightMargin API_AVAILABLE(ios(8.0)),
     NSLayoutAttributeTopMargin API_AVAILABLE(ios(8.0)),
@@ -45,6 +67,7 @@
     NSLayoutAttributeTrailingMargin API_AVAILABLE(ios(8.0)),
     NSLayoutAttributeCenterXWithinMargins API_AVAILABLE(ios(8.0)),
     NSLayoutAttributeCenterYWithinMargins API_AVAILABLE(ios(8.0)),
+#endif
     
     NSLayoutAttributeNotAnAttribute = 0
 };
@@ -59,8 +82,12 @@
     NSLayoutFormatAlignAllCenterX = (1 << NSLayoutAttributeCenterX),
     NSLayoutFormatAlignAllCenterY = (1 << NSLayoutAttributeCenterY),
     NSLayoutFormatAlignAllLastBaseline = (1 << NSLayoutAttributeLastBaseline),
+    NSLayoutFormatAlignAllFirstBaseline API_AVAILABLE(macos(10.11), ios(8.0)) = (1 << NSLayoutAttributeFirstBaseline),
+#if TARGET_OS_IPHONE
     NSLayoutFormatAlignAllBaseline NS_SWIFT_UNAVAILABLE("Use 'alignAllLastBaseline' instead") = NSLayoutFormatAlignAllLastBaseline,
-    NSLayoutFormatAlignAllFirstBaseline API_AVAILABLE(ios(8.0)) = (1 << NSLayoutAttributeFirstBaseline),
+#else
+    NSLayoutFormatAlignAllBaseline = NSLayoutFormatAlignAllLastBaseline,
+#endif
     
     NSLayoutFormatAlignmentMask = 0xFFFF,
     
@@ -68,10 +95,11 @@
      */
     NSLayoutFormatDirectionLeadingToTrailing = 0 << 16, // default
     NSLayoutFormatDirectionLeftToRight = 1 << 16,
-    NSLayoutFormatDirectionRightToLeft = 2 << 16,  
-    
-    NSLayoutFormatDirectionMask = 0x3 << 16,  
+    NSLayoutFormatDirectionRightToLeft = 2 << 16,
     
+    NSLayoutFormatDirectionMask = 0x3 << 16,
+
+#if TARGET_OS_IPHONE
     /* choose only one spacing format
      */
     NSLayoutFormatSpacingEdgeToEdge API_AVAILABLE(ios(11.0),tvos(11.0)) = 0 << 19, // default
@@ -86,40 +114,39 @@
     NSLayoutFormatSpacingBaselineToBaseline API_AVAILABLE(ios(11.0),tvos(11.0)) = 1 << 19,
     
     NSLayoutFormatSpacingMask API_AVAILABLE(ios(11.0),tvos(11.0)) = 0x1 << 19,
+#endif
 };
 
-typedef float UILayoutPriority NS_TYPED_EXTENSIBLE_ENUM;
-static const UILayoutPriority UILayoutPriorityRequired API_AVAILABLE(ios(6.0)) = 1000; // A required constraint.  Do not exceed this.
-static const UILayoutPriority UILayoutPriorityDefaultHigh API_AVAILABLE(ios(6.0)) = 750; // This is the priority level with which a button resists compressing its content.
-static const UILayoutPriority UILayoutPriorityDefaultLow API_AVAILABLE(ios(6.0)) = 250; // This is the priority level at which a button hugs its contents horizontally.
-static const UILayoutPriority UILayoutPriorityFittingSizeLevel API_AVAILABLE(ios(6.0)) = 50; // When you send -[UIView systemLayoutSizeFittingSize:], the size fitting most closely to the target size (the argument) is computed.  UILayoutPriorityFittingSizeLevel is the priority level with which the view wants to conform to the target size in that computation.  It's quite low.  It is generally not appropriate to make a constraint at exactly this priority.  You want to be higher or lower.
-
-UIKIT_EXTERN API_AVAILABLE(ios(6.0))
+NSLAYOUTCONSTRAINT_EXTERN API_AVAILABLE(macos(10.7), ios(6.0), tvos(9.0))
 @interface NSLayoutConstraint : NSObject
 
-/* Create an array of constraints using an ASCII art-like visual format string.
+/* Create an array of constraints using an ASCII-art-like visual format string.  The values of the `metrics` dictionary should be NSNumber (or some other type that responds to -doubleValue and returns a double).
  */
-+ (NSArray<__kindof NSLayoutConstraint *> *)constraintsWithVisualFormat:(NSString *)format options:(NSLayoutFormatOptions)opts metrics:(nullable NSDictionary<NSString *,id> *)metrics views:(NSDictionary<NSString *, id> *)views;
++ (NSArray<NSLayoutConstraint *> *)constraintsWithVisualFormat:(NSString *)format options:(NSLayoutFormatOptions)opts metrics:(nullable NSDictionary<NSString *, id> *)metrics views:(NSDictionary<NSString *, id> *)views API_AVAILABLE(macos(10.7), ios(6.0), tvos(9.0));
 
-/* This macro is a helper for making view dictionaries for +constraintsWithVisualFormat:options:metrics:views:.  
+/* This macro is a helper for making view dictionaries for +constraintsWithVisualFormat:options:metrics:views:.
  NSDictionaryOfVariableBindings(v1, v2, v3) is equivalent to [NSDictionary dictionaryWithObjectsAndKeys:v1, @"v1", v2, @"v2", v3, @"v3", nil];
  */
 #define NSDictionaryOfVariableBindings(...) _NSDictionaryOfVariableBindings(@"" # __VA_ARGS__, __VA_ARGS__, nil)
-UIKIT_EXTERN  NSDictionary *_NSDictionaryOfVariableBindings(NSString *commaSeparatedKeysString, __nullable id firstValue, ...) API_AVAILABLE(ios(6.0)); // not for direct use
+NSLAYOUTCONSTRAINT_EXTERN NSDictionary<NSString *, id> *_NSDictionaryOfVariableBindings(NSString *commaSeparatedKeysString, __nullable id firstValue, ...) API_AVAILABLE(macos(10.7), ios(6.0)); // not for direct use
 
-
-/* Create constraints explicitly.  Constraints are of the form "view1.attr1 = view2.attr2 * multiplier + constant" 
+/* Create constraints explicitly.  Constraints are of the form "view1.attr1 = view2.attr2 * multiplier + constant"
  If your equation does not have a second view and attribute, use nil and NSLayoutAttributeNotAnAttribute.
+ Use of this method is not recommended. Constraints should be created using anchor objects on views and layout guides.
  */
-+(instancetype)constraintWithItem:(id)view1 attribute:(NSLayoutAttribute)attr1 relatedBy:(NSLayoutRelation)relation toItem:(nullable id)view2 attribute:(NSLayoutAttribute)attr2 multiplier:(CGFloat)multiplier constant:(CGFloat)c;
++ (instancetype)constraintWithItem:(id)view1 attribute:(NSLayoutAttribute)attr1 relatedBy:(NSLayoutRelation)relation toItem:(nullable id)view2 attribute:(NSLayoutAttribute)attr2 multiplier:(CGFloat)multiplier constant:(CGFloat)c API_AVAILABLE(macos(10.7), ios(6.0), tvos(9.0));
 
-/* If a constraint's priority level is less than UILayoutPriorityRequired, then it is optional.  Higher priority constraints are met before lower priority constraints.
+/* If a constraint's priority level is less than required, then it is optional.  Higher priority constraints are met before lower priority constraints.
  Constraint satisfaction is not all or nothing.  If a constraint 'a == b' is optional, that means we will attempt to minimize 'abs(a-b)'.
  This property may only be modified as part of initial set up or when optional.  After a constraint has been added to a view, an exception will be thrown if the priority is changed from/to NSLayoutPriorityRequired.
  */
+#if TARGET_OS_IPHONE
 @property UILayoutPriority priority;
+#else
+@property NSLayoutPriority priority;
+#endif
 
-/* When a view is archived, it archives some but not all constraints in its -constraints array.  The value of shouldBeArchived informs UIView if a particular constraint should be archived by UIView.
+/* When a view is archived, it archives some but not all constraints in its -constraints array.  The value of shouldBeArchived informs the view if a particular constraint should be archived by the view.
  If a constraint is created at runtime in response to the state of the object, it isn't appropriate to archive the constraint - rather you archive the state that gives rise to the constraint.  Since the majority of constraints that should be archived are created in Interface Builder (which is smart enough to set this prop to YES), the default value for this property is NO.
  */
 @property BOOL shouldBeArchived;
@@ -129,8 +156,8 @@
  Access to these properties is not recommended. Use the `firstAnchor` and `secondAnchor` properties instead.
  */
 @property (nullable, readonly, assign) id firstItem;
-@property (readonly) NSLayoutAttribute firstAttribute;
 @property (nullable, readonly, assign) id secondItem;
+@property (readonly) NSLayoutAttribute firstAttribute;
 @property (readonly) NSLayoutAttribute secondAttribute;
 
 /* accessors
@@ -153,16 +180,20 @@
 
 /* Convenience method that deactivates each constraint in the contained array, in the same manner as setting active=NO. This is often more efficient than deactivating each constraint individually. */
 + (void)deactivateConstraints:(NSArray<NSLayoutConstraint *> *)constraints API_AVAILABLE(macos(10.10), ios(8.0));
+
 @end
 
 @interface NSLayoutConstraint (NSIdentifier)
+
 /* For ease in debugging, name a constraint by setting its identifier, which will be printed in the constraint's description.
- Identifiers starting with UI and NS are reserved by the system.
+   Identifiers starting with NS or UI are reserved by the system.
  */
-@property (nullable, copy) NSString *identifier API_AVAILABLE(ios(7.0));
+@property (nullable, copy) NSString *identifier API_AVAILABLE(macos(10.7), ios(7.0));
 
 @end
 
+#endif // NSLAYOUTCONSTRAINT_H
+
 /*
  UILayoutSupport protocol is implemented by layout guide objects
  returned by UIViewController properties topLayoutGuide and bottomLayoutGuide.
@@ -182,7 +213,6 @@
 
 NS_ASSUME_NONNULL_END
 
-
 #else
 #import <UIKitCore/NSLayoutConstraint.h>
 #endif
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIAccessibilityConstants.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIAccessibilityConstants.h	2019-07-02 15:23:37.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAccessibilityConstants.h	2019-06-28 06:31:22.000000000 -0400
@@ -268,6 +268,9 @@
 // Controls the pronunciation of a word or phrase, e.g. a proper name.
 UIKIT_EXTERN NSAttributedStringKey const UIAccessibilitySpeechAttributeIPANotation API_AVAILABLE(ios(11.0));
 
+// Use an NSNumber with a YES or NO value to specify whether each letter in the string should be spoken separately.
+UIKIT_EXTERN NSAttributedStringKey const UIAccessibilitySpeechAttributeSpellOut API_AVAILABLE(ios(13.0));
+
 /*
  Accessibility Text Attributes
  
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIAction.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIAction.h	2019-07-02 15:23:37.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIAction.h	2019-06-28 06:31:26.000000000 -0400
@@ -11,11 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NS_OPTIONS(NSUInteger, UIActionOptions) {
-    UIActionOptionsDisabled     = 1 << 0,
-    UIActionOptionsSelected     = 1 << 1,
-    UIActionOptionsDestructive  = 1 << 2
-} NS_SWIFT_NAME(UIAction.Options) API_AVAILABLE(ios(13.0));
+typedef NSString *UIActionIdentifier NS_SWIFT_NAME(UIAction.Identifier) NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(ios(13.0));
 
 @class UIAction;
 
@@ -23,22 +19,37 @@
 
 UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIAction : UIMenuElement
 
-/// This action's options
-@property (nonatomic, readonly) UIActionOptions options;
+/// Short display title.
+@property (nonatomic, copy) NSString *title;
+
+/// Image that can appear next to this action.
+@property (nullable, nonatomic, copy) UIImage *image;
+
+/// Elaborated title, if any.
+@property (nullable, nonatomic, copy) NSString *discoverabilityTitle;
+
+/// This action's identifier.
+@property (nonatomic, readonly) UIActionIdentifier identifier;
+
+/// This action's style.
+@property (nonatomic) UIMenuElementAttributes attributes;
+
+/// State that can appear next to this action.
+@property (nonatomic) UIMenuElementState state;
 
 /*!
  * @abstract Creates a UIAction with the given arguments.
  *
  * @param title    The action's title.
- * @param image    Image to be displayed alongside the action's title.
- * @param options  The action's options.
+ * @param image    Image that can appear next to this action, if needed.
+ * @param identifier  The action's identifier. Pass nil to use an auto-generated identifier.
  * @param handler  Handler block. Called when the user selects the action.
  *
  * @return A new UIAction.
  */
 + (instancetype)actionWithTitle:(NSString *)title
                           image:(nullable UIImage *)image
-                        options:(UIActionOptions)options
+                     identifier:(nullable UIActionIdentifier)identifier
                         handler:(UIActionHandler)handler NS_REFINED_FOR_SWIFT;
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIApplication.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIApplication.h	2019-07-02 15:23:42.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2019-06-28 09:41:30.000000000 -0400
@@ -114,9 +114,9 @@
 
 @property(nullable, nonatomic, assign) id<UIApplicationDelegate> delegate;
 
-- (void)beginIgnoringInteractionEvents NS_EXTENSION_UNAVAILABLE_IOS("");               // nested. set should be set during animations & transitions to ignore touch and other events
-- (void)endIgnoringInteractionEvents NS_EXTENSION_UNAVAILABLE_IOS("");
-@property(nonatomic, readonly, getter=isIgnoringInteractionEvents) BOOL ignoringInteractionEvents;                  // returns YES if we are at least one deep in ignoring events
+- (void)beginIgnoringInteractionEvents API_DEPRECATED("Use UIView's userInteractionEnabled property instead", ios(2.0, 13.0)) NS_EXTENSION_UNAVAILABLE_IOS("");               // nested. set should be set during animations & transitions to ignore touch and other events
+- (void)endIgnoringInteractionEvents API_DEPRECATED("Use UIView's userInteractionEnabled property instead", ios(2.0, 13.0)) NS_EXTENSION_UNAVAILABLE_IOS("");
+@property(nonatomic, readonly, getter=isIgnoringInteractionEvents) BOOL ignoringInteractionEvents API_DEPRECATED("Use UIView's userInteractionEnabled property instead", ios(2.0, 13.0));                  // returns YES if we are at least one deep in ignoring events
 
 @property(nonatomic,getter=isIdleTimerDisabled)       BOOL idleTimerDisabled;	  // default is NO
 
@@ -131,7 +131,7 @@
 
 - (void)sendEvent:(UIEvent *)event;
 
-@property(nullable, nonatomic,readonly) UIWindow *keyWindow;
+@property(nullable, nonatomic,readonly) UIWindow *keyWindow API_DEPRECATED("Should not be used for applications that support multiple scenes as it returns a key window across all connected scenes", ios(2.0, 13.0));
 @property(nonatomic,readonly) NSArray<__kindof UIWindow *>  *windows;
 
 - (BOOL)sendAction:(SEL)action to:(nullable id)target from:(nullable id)sender forEvent:(nullable UIEvent *)event;
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIBarAppearance.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarAppearance.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIBarAppearance.h	2019-07-02 15:23:39.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarAppearance.h	2019-06-28 06:31:27.000000000 -0400
@@ -56,15 +56,6 @@
 
 @end
 
-// Original names, temporarily left for compatibility
-@interface UIBarAppearance (Renamed)
-
-- (void)setupDefaultBackground API_DEPRECATED_WITH_REPLACEMENT("configureWithDefaultBackground", ios(13.0, 13.0), tvos(13.0, 13.0));
-- (void)setupOpaqueBackground API_DEPRECATED_WITH_REPLACEMENT("configureWithOpaqueBackground", ios(13.0, 13.0), tvos(13.0, 13.0));
-- (void)setupTransparentBackground API_DEPRECATED_WITH_REPLACEMENT("configureWithTransparentBackground", ios(13.0, 13.0), tvos(13.0, 13.0));
-
-@end
-
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIBarButtonItemAppearance.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItemAppearance.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIBarButtonItemAppearance.h	2019-07-02 15:23:38.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItemAppearance.h	2019-06-28 06:31:21.000000000 -0400
@@ -60,14 +60,6 @@
 
 @end
 
-// Original names, temporarily left for compatibility
-@interface UIBarButtonItemAppearance (Renamed)
-
-- (instancetype)initWithBarButtonItemStyle:(UIBarButtonItemStyle)style API_DEPRECATED_WITH_REPLACEMENT("initWithStyle:", ios(13.0, 13.0), tvos(13.0, 13.0));
-- (void)setupDefaultAppearanceForStyle:(UIBarButtonItemStyle)style API_DEPRECATED_WITH_REPLACEMENT("configureWithDefaultForStyle:", ios(13.0, 13.0), tvos(13.0, 13.0));
-
-@end
-
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIButton.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIButton.h	2019-07-02 15:23:43.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2019-06-28 06:34:12.000000000 -0400
@@ -51,7 +51,7 @@
 // by other states which don't have a custom value set
 
 - (void)setTitle:(nullable NSString *)title forState:(UIControlState)state;                     // default is nil. title is assumed to be single line
-- (void)setTitleColor:(nullable UIColor *)color forState:(UIControlState)state UI_APPEARANCE_SELECTOR; // default if nil. use opaque white
+- (void)setTitleColor:(nullable UIColor *)color forState:(UIControlState)state UI_APPEARANCE_SELECTOR; // default is nil. use opaque white
 - (void)setTitleShadowColor:(nullable UIColor *)color forState:(UIControlState)state UI_APPEARANCE_SELECTOR; // default is nil. use 50% black
 - (void)setImage:(nullable UIImage *)image forState:(UIControlState)state;                      // default is nil. should be same size if different for different states
 - (void)setBackgroundImage:(nullable UIImage *)image forState:(UIControlState)state UI_APPEARANCE_SELECTOR; // default is nil
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UICollectionViewCompositionalLayout.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCompositionalLayout.h
--- /tmp/1499-6498/UIKit.framework/Headers/UICollectionViewCompositionalLayout.h	2019-07-02 15:23:44.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICollectionViewCompositionalLayout.h	2019-06-28 06:34:13.000000000 -0400
@@ -31,8 +31,8 @@
 
 UIKIT_EXTERN API_AVAILABLE(ios(13.0), tvos(13.0), watchos(6.0))
 @interface UICollectionViewCompositionalLayoutConfiguration : NSObject<NSCopying>
-@property(nonatomic) UICollectionViewScrollDirection scrollDirection;
-@property(nonatomic) CGFloat interSectionSpacing;
+@property(nonatomic) UICollectionViewScrollDirection scrollDirection;           // default is UICollectionViewScrollDirectionVertical
+@property(nonatomic) CGFloat interSectionSpacing;                               // default is 0
 @property(nonatomic,copy) NSArray<NSCollectionLayoutBoundarySupplementaryItem*> *boundarySupplementaryItems;
 @end
 
@@ -124,7 +124,7 @@
 //  Use contentInsets on an item to adjust the final size of the item after layout is computed.
 //    useful for grid style layouts to apply even spacing around each the edges of each item.
 //
-//  Note: contentInsets are ignored for items with .estimated dimension(s)
+//  Note: contentInsets are ignored for any axis with an .estimated dimension
 
 @property(nonatomic) NSDirectionalEdgeInsets contentInsets;
 
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UICommand.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h
--- /tmp/1499-6498/UIKit.framework/Headers/UICommand.h	2019-07-02 15:23:38.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h	2019-06-28 09:39:20.000000000 -0400
@@ -11,15 +11,17 @@
 #import <UIKit/UIMenuElement.h>
 #import <UIKit/UIMenu.h>
 
-typedef NS_ENUM(NSInteger, UICommandState) {
-    UICommandStateOff,
-    UICommandStateOn,
-    UICommandStateMixed,
-    UICommandStateHidden
-} NS_SWIFT_NAME(UICommand.State) API_AVAILABLE(ios(13.0));
-
 /** START OF V1 API, TO REMOVE **/
 
+typedef UIMenuElementState UICommandState;
+
+enum {
+    UICommandStateOff API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementStateOff", ios(13.0, 13.0)),
+    UICommandStateOn API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementStateOn", ios(13.0, 13.0)),
+    UICommandStateMixed API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementStateMixed", ios(13.0, 13.0)),
+    UICommandStateHidden API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementOptionsHidden", ios(13.0, 13.0))
+};
+
 typedef NS_OPTIONS(NSUInteger, UICommandStateMask) {
     UICommandStateMaskOn = 1 << UICommandStateOn,
     UICommandStateMaskMixed = 1 << UICommandStateMixed,
@@ -74,10 +76,16 @@
 @end
 
 /// Represents an action to take.
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UICommand : UIMenuElement <NSCopying, NSMutableCopying, NSSecureCoding>
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UICommand : UIMenuElement
+
+/// Short display title.
+@property (nonatomic, copy) NSString *title;
+
+/// Image that can appear next to this command
+@property (nullable, nonatomic, copy) UIImage *image;
 
 /// Elaborated title, if any.
-@property (nullable, nonatomic, readonly) NSString *discoverabilityTitle;
+@property (nullable, nonatomic, copy) NSString *discoverabilityTitle;
 
 /// Action to take on choosing this command.
 @property (nonatomic, readonly) SEL action;
@@ -85,11 +93,11 @@
 /// Property list object to distinguish commands, if needed.
 @property (nullable, nonatomic, readonly) id propertyList;
 
-/// Whether to enable or disable the command.
-@property (nonatomic, readonly, getter=isEnabled) BOOL enabled;
+/// Command attributes.
+@property (nonatomic) UIMenuElementAttributes attributes;
 
 /// State that can appear next to the command.
-@property (nonatomic, readonly) UICommandState state;
+@property (nonatomic) UIMenuElementState state;
 
 /// Alternates that differ in modifier flags, if any.
 @property (nonatomic, readonly) NSArray<UICommandAlternate *> *alternates;
@@ -97,27 +105,34 @@
 /// Initializes a keyless command.
 ///
 /// @param title Short display title. This should be localized.
-/// @param action Action to take on choosing this command alternate.
+/// @param image Image that can appear next to this command, if needed.
+/// @param action Action to take on choosing this command.
 /// @param propertyList Property list object to distinguish commands, if needed.
 /// @return A new keyless command.
 + (instancetype)commandWithTitle:(NSString *)title
+                           image:(nullable UIImage *)image
                           action:(SEL)action
                     propertyList:(nullable id)propertyList NS_REFINED_FOR_SWIFT;
 
 /// Initializes a keyless command with alternates.
 ///
 /// @param title Short display title. This should be localized.
-/// @param action Action to take on choosing this command alternate.
+/// @param image Image that can appear next to this command, if needed.
+/// @param action Action to take on choosing this command.
 /// @param propertyList Property list object to distinguish commands, if needed.
 /// @param alternates Alternates that differ in modifier flags.
 /// @return A new keyless command with alternates.
 + (instancetype)commandWithTitle:(NSString *)title
+                           image:(nullable UIImage *)image
                           action:(SEL)action
                     propertyList:(nullable id)propertyList
                       alternates:(NSArray<UICommandAlternate *> *)alternates NS_REFINED_FOR_SWIFT;
 
 /** START OF V1 API, TO REMOVE **/
 
+/// Whether to enable or disable the command.
+@property (nonatomic, getter=isEnabled) BOOL enabled API_DEPRECATED_WITH_REPLACEMENT("attributes", ios(13.0, 13.0));
+
 /// Property list object to distinguish commands, if needed.
 @property (nullable, nonatomic, readonly) id __propertyList API_DEPRECATED_WITH_REPLACEMENT("propertyList", ios(13.0, 13.0));
 
@@ -127,6 +142,30 @@
 /// Initializes a keyless command.
 ///
 /// @param title Short display title. This should be localized.
+/// @param image Image that can appear next to this command, if needed.
+/// @param action Action to take on choosing this command.
+/// @param propertyList Property list object to distinguish commands, if needed.
+/// @return A new keyless command.
++ (instancetype)commandWithTitle:(NSString *)title
+                          action:(SEL)action
+                    propertyList:(nullable id)propertyList NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("commandWithTitle:action:propertyList:", ios(13.0, 13.0));
+
+/// Initializes a keyless command with alternates.
+///
+/// @param title Short display title. This should be localized.
+/// @param image Image that can appear next to this command, if needed.
+/// @param action Action to take on choosing this command.
+/// @param propertyList Property list object to distinguish commands, if needed.
+/// @param alternates Alternates that differ in modifier flags.
+/// @return A new keyless command with alternates.
++ (instancetype)commandWithTitle:(NSString *)title
+                          action:(SEL)action
+                    propertyList:(nullable id)propertyList
+                      alternates:(NSArray<UICommandAlternate *> *)alternates NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("commandWithTitle:image:action:propertyList:", ios(13.0, 13.0));
+
+/// Initializes a keyless command.
+///
+/// @param title Short display title. This should be localized.
 /// @param discoverabilityTitle Elaborated title, if any. This should be localized.
 /// @param action Action to take on choosing this command alternate.
 /// @param propertyList Property list object to distinguish commands, if needed.
@@ -201,26 +240,6 @@
 
 @end
 
-/// Represents an action to take, with mutable properties.
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMutableCommand : UICommand
-
-/// Short display title.
-@property (nonatomic, copy) NSString *title;
-
-/// Image that can appear next to the command.
-@property (nullable, nonatomic, retain) UIImage *image;
-
-/// Elaborated title, if any.
-@property (nullable, nonatomic, copy) NSString *discoverabilityTitle;
-
-/// Whether to enable or disable the command.
-@property (nonatomic, getter=isEnabled) BOOL enabled;
-
-/// State that can appear next to the command.
-@property (nonatomic) UICommandState state;
-
-@end
-
 /// -- Group identifiers for top-level menus
 
 /// Application menu top-level command group
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIFocus.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIFocus.h	2019-07-02 15:23:40.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIFocus.h	2019-06-28 09:39:18.000000000 -0400
@@ -84,7 +84,7 @@
 
 /// Called whenever this focus item is hinting to the user a focus movement might occur.
 /// The provided object is mutated by the focus engine whenever the user's finger moves.
-- (void)didHintFocusMovement:(UIFocusMovementHint *)hint;
+- (void)didHintFocusMovement:(UIFocusMovementHint *)hint API_AVAILABLE(ios(12.0));
 
 @end
 
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIGeometry.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIGeometry.h	2019-07-02 15:23:44.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2019-06-28 09:41:29.000000000 -0400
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
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIKeyCommand.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIKeyCommand.h	2019-07-02 15:23:37.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h	2019-06-28 09:39:23.000000000 -0400
@@ -12,40 +12,61 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-UIKIT_EXTERN API_AVAILABLE(ios(7.0)) @interface UIKeyCommand :
-#if __IPHONE_OS_VERSION_MIN_REQUIRED >= __IPHONE_13_0 || __TV_OS_VERSION_MIN_REQUIRED || __WATCH_OS_VERSION_MIN_REQUIRED
-UICommand
-#else
-NSObject <NSCopying, NSSecureCoding>
-#endif
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wunguarded-availability"
+UIKIT_EXTERN API_AVAILABLE(ios(7.0)) @interface UIKeyCommand : UICommand <NSMutableCopying>
+#pragma clang diagnostic pop
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
 - (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
-@property (nullable, nonatomic, readonly) NSString *input;
-@property (nonatomic, readonly) UIKeyModifierFlags modifierFlags;
+/// Short display title.
+@property (nonatomic, copy) NSString *title API_AVAILABLE(ios(13.0));
+
+/// Image that can appear next to this command.
+@property (nullable, nonatomic, copy) UIImage *image API_AVAILABLE(ios(13.0));
+
+/// Elaborated title, if any.
 @property (nullable, nonatomic, copy) NSString *discoverabilityTitle API_AVAILABLE(ios(9.0));
+
+/// Action to take on choosing this command.
 @property (nullable, nonatomic, readonly) SEL action;
 
-- (void)setDiscoverabilityTitle:(NSString *_Nullable)discoverabilityTitle API_DEPRECATED_WITH_REPLACEMENT("UIMutableKeyCommand", ios(9.0, 13.0));
+@property (nullable, nonatomic, readonly) NSString *input;
+@property (nonatomic, readonly) UIKeyModifierFlags modifierFlags;
+
+/// Property list object to distinguish commands, if needed.
+@property (nullable, nonatomic, readonly) id propertyList API_AVAILABLE(ios(13.0));
+
+/// Command attributes.
+@property (nonatomic) UIMenuElementAttributes attributes API_AVAILABLE(ios(13.0));
+
+/// State that can appear next to this command.
+@property (nonatomic) UIMenuElementState state API_AVAILABLE(ios(13.0));
+
+/// Alternates that differ in modifier flags, if any.
+@property (nonatomic, readonly) NSArray<UICommandAlternate *> *alternates API_AVAILABLE(ios(13.0));
 
 /// Initializes a key command.
 ///
 /// @param title Short display title. This should be localized.
+/// @param image Image that can appear next to this command, if needed.
 /// @param action Action to take on choosing this command.
 /// @param input Keys that must be pressed to choose this command.
 /// @param modifierFlags Bit mask of key modifier flags to choose this command.
 /// @param propertyList Property list object to distinguish commands, if needed.
 /// @return A new key command.
 + (instancetype)commandWithTitle:(NSString *)title
+                           image:(nullable UIImage *)image
                           action:(SEL)action
                            input:(NSString *)input
                    modifierFlags:(UIKeyModifierFlags)modifierFlags
-                    propertyList:(nullable id)propertyList NS_SWIFT_UNAVAILABLE("Use init(title:action:input:modifierFlags:propertyList:alternates:) instead");
+                    propertyList:(nullable id)propertyList NS_REFINED_FOR_SWIFT;
 
 /// Initializes a key command with alternates.
 ///
 /// @param title Short display title. This should be localized.
+/// @param image Image that can appear next to this command, if needed.
 /// @param action Action to take on choosing this command.
 /// @param input Keys that must be pressed to choose this command.
 /// @param modifierFlags Bit mask of key modifier flags to choose this command.
@@ -53,6 +74,7 @@
 /// @param alternates Alternates that differ in modifier flags.
 /// @return A new key command.
 + (instancetype)commandWithTitle:(NSString *)title
+                           image:(nullable UIImage *)image
                           action:(SEL)action
                            input:(NSString *)input
                    modifierFlags:(UIKeyModifierFlags)modifierFlags
@@ -65,18 +87,48 @@
 + (instancetype)keyCommandWithInput:(NSString *)input modifierFlags:(UIKeyModifierFlags)modifierFlags action:(SEL)action;
 
 // Key Commands with a discoverabilityTitle _will_ be discoverable in the UI.
-+ (instancetype)keyCommandWithInput:(NSString *)input modifierFlags:(UIKeyModifierFlags)modifierFlags action:(SEL)action discoverabilityTitle:(NSString *)discoverabilityTitle API_DEPRECATED_WITH_REPLACEMENT("UIMutableKeyCommand", ios(9.0, 13.0));
++ (instancetype)keyCommandWithInput:(NSString *)input modifierFlags:(UIKeyModifierFlags)modifierFlags action:(SEL)action discoverabilityTitle:(NSString *)discoverabilityTitle API_DEPRECATED_WITH_REPLACEMENT("keyCommandWithInput:modifierFlags:action:", ios(9.0, 13.0));
 
-@end
+/** START OF V1 API, TO REMOVE **/
 
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMutableKeyCommand : UIKeyCommand
+/// Initializes a key command.
+///
+/// @param title Short display title. This should be localized.
+/// @param action Action to take on choosing this command.
+/// @param input Keys that must be pressed to choose this command.
+/// @param modifierFlags Bit mask of key modifier flags to choose this command.
+/// @param propertyList Property list object to distinguish commands, if needed.
+/// @return A new key command.
++ (instancetype)commandWithTitle:(NSString *)title
+                          action:(SEL)action
+                           input:(NSString *)input
+                   modifierFlags:(UIKeyModifierFlags)modifierFlags
+                    propertyList:(nullable id)propertyList API_DEPRECATED_WITH_REPLACEMENT("commandWithTitle:image:action:input:modifierFlags:propertyList:", ios(9.0, 13.0));
+
+/// Initializes a key command with alternates.
+///
+/// @param title Short display title. This should be localized.
+/// @param action Action to take on choosing this command.
+/// @param input Keys that must be pressed to choose this command.
+/// @param modifierFlags Bit mask of key modifier flags to choose this command.
+/// @param propertyList Property list object to distinguish commands, if needed.
+/// @param alternates Alternates that differ in modifier flags.
+/// @return A new key command.
++ (instancetype)commandWithTitle:(NSString *)title
+                          action:(SEL)action
+                           input:(NSString *)input
+                   modifierFlags:(UIKeyModifierFlags)modifierFlags
+                    propertyList:(nullable id)propertyList
+                      alternates:(NSArray<UICommandAlternate *> *)alternates NS_REFINED_FOR_SWIFT API_DEPRECATED_WITH_REPLACEMENT("commandWithTitle:image:action:input:modifierFlags:propertyList:alternates:", ios(9.0, 13.0));
+
+- (id)mutableCopy API_DEPRECATED_WITH_REPLACEMENT("UIKeyCommand", ios(13.0, 13.0));
+
+/** END OF V1 API, TO REMOVE **/
 
-@property (nonatomic, copy) NSString *title;
-@property (nullable, nonatomic, retain) UIImage *image;
-@property (nullable, nonatomic, copy) NSString *discoverabilityTitle;
 
-@property (nonatomic, getter=isEnabled) BOOL enabled;
-@property (nonatomic) UICommandState state;
+@end
+
+UIKIT_EXTERN API_DEPRECATED_WITH_REPLACEMENT("UIKeyCommand", ios(13.0, 13.0))  @interface UIMutableKeyCommand : UIKeyCommand
 
 @end
 
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /tmp/1499-6498/UIKit.framework/Headers/UIKit.apinotes	2019-06-12 22:32:01.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-06-28 00:35:06.000000000 -0400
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
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIMenu.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIMenu.h	2019-07-02 15:23:37.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenu.h	2019-06-28 06:31:24.000000000 -0400
@@ -22,7 +22,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenu : UIMenuElement <NSSecureCoding>
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenu : UIMenuElement
 
 /// Unique identifier.
 @property (nonatomic, readonly) UIMenuIdentifier identifier;
@@ -30,7 +30,7 @@
 /// Options.
 @property (nonatomic, readonly) UIMenuOptions options;
 
-/// The menu's sub-elements and sub-menus.
+/// The menu's sub-elements and sub-menus. All children are immutable.
 @property (nonatomic, readonly) NSArray<UIMenuElement *> *children;
 
 /*!
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIMenuBuilder.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIMenuBuilder.h	2019-07-02 15:23:37.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuBuilder.h	2019-06-28 06:31:18.000000000 -0400
@@ -8,6 +8,7 @@
 
 #import <Foundation/Foundation.h>
 
+#import <UIKit/UIAction.h>
 #import <UIKit/UIMenu.h>
 
 @class UICommand;
@@ -27,9 +28,15 @@
 /// @return The menu with the given identifier, or `nil` if no such menu.
 - (nullable UIMenu *)menuForIdentifier:(UIMenuIdentifier)identifier NS_SWIFT_NAME(menu(for:));
 
+/// Fetch the identified action.
+///
+/// @param identifier The identifier of the action to fetch.
+/// @return The action with the given identifier, or `nil` if no such action.
+- (nullable UIAction *)actionForIdentifier:(UIActionIdentifier)identifier NS_SWIFT_NAME(action(for:));
+
 /// Fetch the identified command.
 ///
-/// @param action The action of the command to find.
+/// @param action The action of the command to fetch.
 /// @param propertyList Property list object to distinguish commands, if needed.
 /// @return The command with the given action and property list, or `nil` if no such command.
 - (nullable UICommand *)commandForAction:(SEL)action propertyList:(nullable id)propertyList NS_REFINED_FOR_SWIFT;
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIMenuElement.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuElement.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIMenuElement.h	2019-07-02 15:23:38.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIMenuElement.h	2019-06-28 06:31:20.000000000 -0400
@@ -12,11 +12,23 @@
 
 @class UIImage;
 
+typedef NS_ENUM(NSInteger, UIMenuElementState) {
+    UIMenuElementStateOff,
+    UIMenuElementStateOn,
+    UIMenuElementStateMixed
+} NS_SWIFT_NAME(UIMenuElement.State) API_AVAILABLE(ios(13.0));
+
+typedef NS_OPTIONS(NSUInteger, UIMenuElementAttributes) {
+    UIMenuElementAttributesDisabled     = 1 << 0,
+    UIMenuElementAttributesDestructive  = 1 << 1,
+    UIMenuElementAttributesHidden       = 1 << 2
+} NS_SWIFT_NAME(UIMenuElement.Attributes) API_AVAILABLE(ios(13.0));
+
 NS_ASSUME_NONNULL_BEGIN
 
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
-UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenuElement : NSObject <NSCopying, UICommandGroupable>
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIMenuElement : NSObject <NSCopying, NSSecureCoding, UICommandGroupable>
 #pragma clang diagnostic pop
 
 /// The element's title.
@@ -25,6 +37,8 @@
 /// Image to be displayed alongside the element's title.
 @property (nonatomic, nullable, readonly) UIImage *image;
 
+- (nullable instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UINavigationBarAppearance.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationBarAppearance.h
--- /tmp/1499-6498/UIKit.framework/Headers/UINavigationBarAppearance.h	2019-07-02 15:23:43.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UINavigationBarAppearance.h	2019-06-28 06:31:24.000000000 -0400
@@ -39,13 +39,6 @@
 
 @end
 
-// Original names, temporarily left for compatibility
-@interface UINavigationBarAppearance (Renamed)
-
-@property (nonatomic, readwrite, copy) UIBarButtonItemAppearance *plainButtonAppearance API_DEPRECATED_WITH_REPLACEMENT("buttonAppearance", ios(13.0, 13.0), tvos(13.0, 13.0));
-
-@end
-
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIResponder.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIResponder.h	2019-07-02 15:23:38.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder.h	2019-06-28 06:34:12.000000000 -0400
@@ -97,7 +97,7 @@
 
 // Overrides for menu building and validation
 - (void)buildMenuWithBuilder:(id<UIMenuBuilder>)builder;
-- (void)validateCommand:(UIMutableCommand *)command;
+- (void)validateCommand:(UICommand *)command;
 
 /** START OF V1 API, TO REMOVE **/
 - (void)buildCommandsWithBuilder:(id<UICommandBuilder>)builder API_DEPRECATED_WITH_REPLACEMENT("buildMenuWithBuilder:", ios(13.0, 13.0));
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UISegmentedControl.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h
--- /tmp/1499-6498/UIKit.framework/Headers/UISegmentedControl.h	2019-07-02 15:23:44.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISegmentedControl.h	2019-06-28 06:31:25.000000000 -0400
@@ -74,8 +74,8 @@
 // the UIControlEventValueChanged action is invoked when the segment changes via a user event. set to UISegmentedControlNoSegment to turn off selection
 @property(nonatomic) NSInteger selectedSegmentIndex;
 
-// The tintColor is inherited through the superview hierarchy. See UIView for more information.
-@property(null_resettable,nonatomic,strong) UIColor *tintColor;
+// The color to use for highlighting the currently selected segment.
+@property(nullable, nonatomic, strong) UIColor *selectedSegmentTintColor API_AVAILABLE(ios(13.0)) UI_APPEARANCE_SELECTOR;
 
 /* If backgroundImage is an image returned from -[UIImage resizableImageWithCapInsets:] the cap widths will be calculated from that information, otherwise, the cap width will be calculated by subtracting one from the image's width then dividing by 2. The cap widths will also be used as the margins for text placement. To adjust the margin use the margin adjustment methods.
  
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIStepper.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStepper.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIStepper.h	2019-07-02 15:23:37.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIStepper.h	2019-06-28 06:31:20.000000000 -0400
@@ -25,9 +25,6 @@
 @property(nonatomic) double maximumValue;                 // default 100. must be greater than minimumValue
 @property(nonatomic) double stepValue;                    // default 1. must be greater than 0
 
-// The tintColor is inherited through the superview hierarchy. See UIView for more information.
-@property(null_resettable,nonatomic,strong) UIColor *tintColor API_AVAILABLE(ios(6.0));
-
 // a background image which will be 3-way stretched over the whole of the control. Each half of the stepper will paint the image appropriate for its state
 - (void)setBackgroundImage:(nullable UIImage*)image forState:(UIControlState)state API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
 - (nullable UIImage*)backgroundImageForState:(UIControlState)state API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UISwitch.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h
--- /tmp/1499-6498/UIKit.framework/Headers/UISwitch.h	2019-07-02 15:23:42.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISwitch.h	2019-06-28 06:31:23.000000000 -0400
@@ -16,7 +16,6 @@
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) API_UNAVAILABLE(tvos) @interface UISwitch : UIControl <NSCoding>
 
 @property(nullable, nonatomic, strong) UIColor *onTintColor API_AVAILABLE(ios(5.0)) UI_APPEARANCE_SELECTOR;
-@property(null_resettable, nonatomic, strong) UIColor *tintColor API_AVAILABLE(ios(6.0));
 @property(nullable, nonatomic, strong) UIColor *thumbTintColor API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
 
 @property(nullable, nonatomic, strong) UIImage *onImage API_AVAILABLE(ios(6.0)) UI_APPEARANCE_SELECTOR;
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UITabBarAppearance.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarAppearance.h
--- /tmp/1499-6498/UIKit.framework/Headers/UITabBarAppearance.h	2019-07-02 15:23:43.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarAppearance.h	2019-06-28 06:34:20.000000000 -0400
@@ -95,14 +95,6 @@
 
 @end
 
-// Original names, temporarily left for compatibility
-@interface UITabBarItemAppearance (Renamed)
-
-- (instancetype)initWithTabBarItemLayout:(UITabBarItemAppearanceStyle)style API_DEPRECATED_WITH_REPLACEMENT("initWithStyle:", ios(13.0, 13.0), tvos(13.0, 13.0));
-- (void)setupDefaultAppearanceForStyle:(UITabBarItemAppearanceStyle)style API_DEPRECATED_WITH_REPLACEMENT("configureWithDefaultForStyle:", ios(13.0, 13.0), tvos(13.0, 13.0));
-
-@end
-
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UITableView.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h
--- /tmp/1499-6498/UIKit.framework/Headers/UITableView.h	2019-07-02 15:23:42.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITableView.h	2019-06-28 06:34:17.000000000 -0400
@@ -171,8 +171,8 @@
 
 // Copy/Paste.  All three methods must be implemented by the delegate.
 
-- (BOOL)tableView:(UITableView *)tableView shouldShowMenuForRowAtIndexPath:(NSIndexPath *)indexPath API_DEPRECATED_WITH_REPLACEMENT("tableView:contextMenuConfigurationForRowAtIndexPath:", ios(5.0, 13.0));
-- (BOOL)tableView:(UITableView *)tableView canPerformAction:(SEL)action forRowAtIndexPath:(NSIndexPath *)indexPath withSender:(nullable id)sender API_DEPRECATED_WITH_REPLACEMENT("tableView:contextMenuConfigurationForRowAtIndexPath:", ios(5.0, 13.0));
+- (BOOL)tableView:(UITableView *)tableView shouldShowMenuForRowAtIndexPath:(NSIndexPath *)indexPath API_DEPRECATED_WITH_REPLACEMENT("tableView:contextMenuConfigurationForRowAtIndexPath:point:", ios(5.0, 13.0));
+- (BOOL)tableView:(UITableView *)tableView canPerformAction:(SEL)action forRowAtIndexPath:(NSIndexPath *)indexPath withSender:(nullable id)sender API_DEPRECATED_WITH_REPLACEMENT("tableView:contextMenuConfigurationForRowAtIndexPath:point:", ios(5.0, 13.0));
 - (void)tableView:(UITableView *)tableView performAction:(SEL)action forRowAtIndexPath:(NSIndexPath *)indexPath withSender:(nullable id)sender API_DEPRECATED_WITH_REPLACEMENT("tableView:contextMenuConfigurationForRowAtIndexPath:", ios(5.0, 13.0));
 
 // Focus
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UITextDropping.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropping.h
--- /tmp/1499-6498/UIKit.framework/Headers/UITextDropping.h	2019-07-02 15:23:41.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextDropping.h	2019-06-28 06:31:26.000000000 -0400
@@ -31,7 +31,7 @@
 
 /* Returns whether this control currently has at least one active drag session.
  */
-@property (nonatomic, readonly, getter=isTextDropActive) bool textDropActive;
+@property (nonatomic, readonly, getter=isTextDropActive) BOOL textDropActive;
 
 @end
 
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UITextPasteDelegate.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteDelegate.h
--- /tmp/1499-6498/UIKit.framework/Headers/UITextPasteDelegate.h	2019-07-02 15:23:40.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextPasteDelegate.h	2019-06-28 06:34:36.000000000 -0400
@@ -96,7 +96,7 @@
  *
  * If you don't implement this, the default is true.
  */
-- (BOOL)textPasteConfigurationSupporting:(id<UITextPasteConfigurationSupporting>)textPasteConfigurationSupporting shouldAnimatePasteOfAttributedString:(NSAttributedString*)attributedString toRange:(UITextRange*)textRange;
+- (BOOL)textPasteConfigurationSupporting:(id<UITextPasteConfigurationSupporting>)textPasteConfigurationSupporting shouldAnimatePasteOfAttributedString:(NSAttributedString*)attributedString toRange:(UITextRange*)textRange; // DEPRECATED IOS13
 
 @end
 
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIToolbarAppearance.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIToolbarAppearance.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIToolbarAppearance.h	2019-07-02 15:23:40.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIToolbarAppearance.h	2019-06-28 06:31:28.000000000 -0400
@@ -21,13 +21,6 @@
 
 @end
 
-// Original names, temporarily left for compatibility
-@interface UIToolbarAppearance (Renamed)
-
-@property (nonatomic, readwrite, copy) UIBarButtonItemAppearance *plainButtonAppearance API_DEPRECATED_WITH_REPLACEMENT("buttonAppearance", ios(13.0, 13.0));
-
-@end
-
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIViewController.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIViewController.h	2019-07-02 15:23:40.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h	2019-06-26 21:14:12.000000000 -0400
@@ -233,7 +233,7 @@
 
 /*
  Defines the presentation style that will be used for this view controller when it is presented modally. Set this property on the view controller to be presented, not the presenter.
- If this property has been set to UIModalPresentationAutomatic, reading it will always return a concrete presentation style. By default UIViewController resolves UIModalPresentationAutomatic to UIModalPresentationPageSheet, but other system-provided view controllers may resolve UIModalPresentationAutomatic to other concrete presentation styles.
+ If this property has been set to UIModalPresentationAutomatic, reading it will always return a concrete presentation style. By default UIViewController resolves UIModalPresentationAutomatic to UIModalPresentationPageSheet, but system-provided subclasses may resolve UIModalPresentationAutomatic to other concrete presentation styles. Participation in the resolution of UIModalPresentationAutomatic is reserved for system-provided view controllers.
  Defaults to UIModalPresentationAutomatic on iOS starting in iOS 13.0, and UIModalPresentationFullScreen on previous versions. Defaults to UIModalPresentationFullScreen on all other platforms.
  */
 @property(nonatomic,assign) UIModalPresentationStyle modalPresentationStyle API_AVAILABLE(ios(3.2));
diff -ruN /tmp/1499-6498/UIKit.framework/Headers/UIWindow.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWindow.h
--- /tmp/1499-6498/UIKit.framework/Headers/UIWindow.h	2019-07-02 15:23:36.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWindow.h	2019-06-28 06:31:26.000000000 -0400
@@ -28,6 +28,7 @@
 @property(nullable, nonatomic, weak) UIWindowScene *windowScene API_AVAILABLE(ios(13.0));
 
 @property(nonatomic,strong) UIScreen *screen API_AVAILABLE(ios(3.2));  // default is [UIScreen mainScreen]. changing the screen may be an expensive operation and should not be done in performance-sensitive code
+- (void)setScreen:(UIScreen *)screen API_DEPRECATED_WITH_REPLACEMENT("setWindowScene:", ios(3.2, 13.0));
 
 @property(nonatomic) UIWindowLevel windowLevel;                   // default = 0.0
 @property(nonatomic,readonly,getter=isKeyWindow) BOOL keyWindow;

```