#AppKit.framework

https://github.com/xamarin/xamarin-macios/pull/7261

```diff
diff -ruN /tmp/95550-21666/AppKit.framework/Headers/NSItemProvider.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSItemProvider.h
--- /tmp/95550-21666/AppKit.framework/Headers/NSItemProvider.h	2019-07-02 15:21:09.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSItemProvider.h	2019-06-27 23:16:34.000000000 -0400
-API_AVAILABLE(macos(10.11), ios(9.0))
-@interface NSLayoutAnchor<AnchorType> : NSObject <NSCopying, NSCoding>
+NSLAYOUTANCHOR_EXTERN API_AVAILABLE(macos(10.11), ios(9.0))
+@interface NSLayoutAnchor<AnchorType> : NSObject
+// NSLayoutAnchor conforms to <NSCopying> and <NSCoding> on macOS 10.12, iOS 10, and tvOS 10
+#if (__MAC_OS_X_VERSION_MIN_REQUIRED >= 101200) || \
+    (__IPHONE_OS_VERSION_MIN_REQUIRED >= 100000) || \
+    (__TV_OS_VERSION_MIN_REQUIRED >= 100000)
+        <NSCopying, NSCoding>
+#endif
 
diff -ruN /tmp/95550-21666/AppKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h
--- /tmp/95550-21666/AppKit.framework/Headers/NSLayoutConstraint.h	2019-07-02 15:21:08.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSLayoutConstraint.h	2019-06-27 23:16:32.000000000 -0400
@@ -17,6 +17,37 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/* Where AppKit's use of priority levels interacts with the user's use, we must define the priority levels involved.  Note that most of the time there is no interaction.  The use of priority levels is likely to be local to one sub-area of the window that is under the control of one author.  
+ */
+
+typedef float NSLayoutPriority NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(macos(10.7));
+
+static const NSLayoutPriority NSLayoutPriorityRequired API_AVAILABLE(macos(10.7)) = 1000; // a required constraint.  Do not exceed this.
+static const NSLayoutPriority NSLayoutPriorityDefaultHigh API_AVAILABLE(macos(10.7)) = 750; // this is the priority level with which a button resists compressing its content.  Note that it is higher than NSLayoutPriorityWindowSizeStayPut.  Thus dragging to resize a window will not make buttons clip.  Rather the window frame is constrained.
+static const NSLayoutPriority NSLayoutPriorityDragThatCanResizeWindow API_AVAILABLE(macos(10.7)) = 510; // This is the appropriate priority level for a drag that may end up resizing the window.  This needn't be a drag whose explicit purpose is to resize the window. The user might be dragging around window contents, and it might be desirable that the window get bigger to accommodate.
+static const NSLayoutPriority NSLayoutPriorityWindowSizeStayPut API_AVAILABLE(macos(10.7)) = 500; // This is the priority level at which the window prefers to stay the same size.  It's generally not appropriate to make a constraint at exactly this priority. You want to be higher or lower.
+static const NSLayoutPriority NSLayoutPriorityDragThatCannotResizeWindow API_AVAILABLE(macos(10.7)) = 490; // This is the priority level at which a split view divider, say, is dragged.  It won't resize the window.
+static const NSLayoutPriority NSLayoutPriorityDefaultLow API_AVAILABLE(macos(10.7)) = 250; // this is the priority level at which a button hugs its contents horizontally.
+static const NSLayoutPriority NSLayoutPriorityFittingSizeCompression API_AVAILABLE(macos(10.7)) = 50; // When you issue -[NSView fittingSize], the smallest size that is large enough for the view's contents is computed.  This is the priority level with which the view wants to be as small as possible in that computation.  It's quite low.  It is generally not appropriate to make a constraint at exactly this priority.  You want to be higher or lower.
+
+#if TARGET_OS_IPHONE
+typedef float UILayoutPriority NS_TYPED_EXTENSIBLE_ENUM;
+#endif
+
+typedef NS_ENUM(NSInteger, NSLayoutConstraintOrientation) {
+    NSLayoutConstraintOrientationHorizontal = 0,
+    NSLayoutConstraintOrientationVertical = 1
+};
+
+#if !NSLAYOUTCONSTRAINT_H
+#define NSLAYOUTCONSTRAINT_H 1
+
+#if __cplusplus
+#define NSLAYOUTCONSTRAINT_EXTERN extern "C" __attribute((visibility("default")))
+#else
+#define NSLAYOUTCONSTRAINT_EXTERN extern __attribute((visibility("default")))
+#endif
+
 typedef NS_ENUM(NSInteger, NSLayoutRelation) {
     NSLayoutRelationLessThanOrEqual = -1,
     NSLayoutRelationEqual = 0,
@@ -35,14 +66,28 @@
     NSLayoutAttributeCenterX,
     NSLayoutAttributeCenterY,
     NSLayoutAttributeLastBaseline,
+#if TARGET_OS_IPHONE
+    NSLayoutAttributeBaseline NS_SWIFT_UNAVAILABLE("Use 'lastBaseline' instead") = NSLayoutAttributeLastBaseline,
+#else
     NSLayoutAttributeBaseline = NSLayoutAttributeLastBaseline,
-    NSLayoutAttributeFirstBaseline API_AVAILABLE(macos(10.11)),
+#endif
+    NSLayoutAttributeFirstBaseline API_AVAILABLE(macos(10.11), ios(8.0)),
+
+#if TARGET_OS_IPHONE
+    NSLayoutAttributeLeftMargin API_AVAILABLE(ios(8.0)),
+    NSLayoutAttributeRightMargin API_AVAILABLE(ios(8.0)),
+    NSLayoutAttributeTopMargin API_AVAILABLE(ios(8.0)),
+    NSLayoutAttributeBottomMargin API_AVAILABLE(ios(8.0)),
+    NSLayoutAttributeLeadingMargin API_AVAILABLE(ios(8.0)),
+    NSLayoutAttributeTrailingMargin API_AVAILABLE(ios(8.0)),
+    NSLayoutAttributeCenterXWithinMargins API_AVAILABLE(ios(8.0)),
+    NSLayoutAttributeCenterYWithinMargins API_AVAILABLE(ios(8.0)),
+#endif
     
     NSLayoutAttributeNotAnAttribute = 0
 };
 
-
-typedef NS_OPTIONS(NSUInteger, NSLayoutFormatOptions) {        
+typedef NS_OPTIONS(NSUInteger, NSLayoutFormatOptions) {
     NSLayoutFormatAlignAllLeft = (1 << NSLayoutAttributeLeft),
     NSLayoutFormatAlignAllRight = (1 << NSLayoutAttributeRight),
     NSLayoutFormatAlignAllTop = (1 << NSLayoutAttributeTop),
@@ -51,9 +96,13 @@
     NSLayoutFormatAlignAllTrailing = (1 << NSLayoutAttributeTrailing),
     NSLayoutFormatAlignAllCenterX = (1 << NSLayoutAttributeCenterX),
     NSLayoutFormatAlignAllCenterY = (1 << NSLayoutAttributeCenterY),
-    NSLayoutFormatAlignAllBaseline = (1 << NSLayoutAttributeBaseline),
-    NSLayoutFormatAlignAllLastBaseline = NSLayoutFormatAlignAllBaseline,
-    NSLayoutFormatAlignAllFirstBaseline API_AVAILABLE(macos(10.11)) = (1 << NSLayoutAttributeFirstBaseline),
+    NSLayoutFormatAlignAllLastBaseline = (1 << NSLayoutAttributeLastBaseline),
+    NSLayoutFormatAlignAllFirstBaseline API_AVAILABLE(macos(10.11), ios(8.0)) = (1 << NSLayoutAttributeFirstBaseline),
+#if TARGET_OS_IPHONE
+    NSLayoutFormatAlignAllBaseline NS_SWIFT_UNAVAILABLE("Use 'alignAllLastBaseline' instead") = NSLayoutFormatAlignAllLastBaseline,
+#else
+    NSLayoutFormatAlignAllBaseline = NSLayoutFormatAlignAllLastBaseline,
+#endif
     
     NSLayoutFormatAlignmentMask = 0xFFFF,
     
@@ -61,54 +110,58 @@
 
-typedef NS_ENUM(NSInteger, NSLayoutConstraintOrientation) {
-    NSLayoutConstraintOrientationHorizontal = 0,
-    NSLayoutConstraintOrientationVertical = 1
+#if TARGET_OS_IPHONE
+    /* choose only one spacing format
+     */
+    NSLayoutFormatSpacingEdgeToEdge API_AVAILABLE(ios(11.0),tvos(11.0)) = 0 << 19, // default
+    
+    /* Valid only for vertical layouts. Between views with text content the value
+     will be used to determine the distance from the last baseline of the view above
+     to the first baseline of the view below. For views without text content the top
+     or bottom edge will be used in lieu of the baseline position.
+     The default spacing "]-[" will be determined from the line heights of the fonts
+     involved in views with text content, when present.
+     */
+    NSLayoutFormatSpacingBaselineToBaseline API_AVAILABLE(ios(11.0),tvos(11.0)) = 1 << 19,
+    
+    NSLayoutFormatSpacingMask API_AVAILABLE(ios(11.0),tvos(11.0)) = 0x1 << 19,
+#endif
 };
 
-/* Where AppKit's use of priority levels interacts with the user's use, we must define the priority levels involved.  Note that most of the time there is no interaction.  The use of priority levels is likely to be local to one sub-area of the window that is under the control of one author.  
- */
-typedef float NSLayoutPriority NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(macos(10.7));
-
-static const NSLayoutPriority NSLayoutPriorityRequired API_AVAILABLE(macos(10.7)) = 1000; // a required constraint.  Do not exceed this.
-static const NSLayoutPriority NSLayoutPriorityDefaultHigh API_AVAILABLE(macos(10.7)) = 750; // this is the priority level with which a button resists compressing its content.  Note that it is higher than NSLayoutPriorityWindowSizeStayPut.  Thus dragging to resize a window will not make buttons clip.  Rather the window frame is constrained.
-static const NSLayoutPriority NSLayoutPriorityDragThatCanResizeWindow API_AVAILABLE(macos(10.7)) = 510; // This is the appropriate priority level for a drag that may end up resizing the window.  This needn't be a drag whose explicit purpose is to resize the window. The user might be dragging around window contents, and it might be desirable that the window get bigger to accommodate.
-static const NSLayoutPriority NSLayoutPriorityWindowSizeStayPut API_AVAILABLE(macos(10.7)) = 500; // This is the priority level at which the window prefers to stay the same size.  It's generally not appropriate to make a constraint at exactly this priority. You want to be higher or lower.
-static const NSLayoutPriority NSLayoutPriorityDragThatCannotResizeWindow API_AVAILABLE(macos(10.7)) = 490; // This is the priority level at which a split view divider, say, is dragged.  It won't resize the window.
-static const NSLayoutPriority NSLayoutPriorityDefaultLow API_AVAILABLE(macos(10.7)) = 250; // this is the priority level at which a button hugs its contents horizontally.
-static const NSLayoutPriority NSLayoutPriorityFittingSizeCompression API_AVAILABLE(macos(10.7)) = 50; // When you issue -[NSView fittingSize], the smallest size that is large enough for the view's contents is computed.  This is the priority level with which the view wants to be as small as possible in that computation.  It's quite low.  It is generally not appropriate to make a constraint at exactly this priority.  You want to be higher or lower.
-
-@interface NSLayoutConstraint : NSObject <NSAnimatablePropertyContainer>
+NSLAYOUTCONSTRAINT_EXTERN API_AVAILABLE(macos(10.7), ios(6.0), tvos(9.0))
+@interface NSLayoutConstraint : NSObject
 
-/* Create an array of constraints using an ASCII art-like visual format string.
+/* Create an array of constraints using an ASCII-art-like visual format string.  The values of the `metrics` dictionary should be NSNumber (or some other type that responds to -doubleValue and returns a double).
  */
-+ (NSArray<NSLayoutConstraint *> *)constraintsWithVisualFormat:(NSString *)format options:(NSLayoutFormatOptions)opts metrics:(nullable NSDictionary<NSString *, NSNumber *> *)metrics views:(NSDictionary<NSString *, id> *)views;
++ (NSArray<NSLayoutConstraint *> *)constraintsWithVisualFormat:(NSString *)format options:(NSLayoutFormatOptions)opts metrics:(nullable NSDictionary<NSString *, id> *)metrics views:(NSDictionary<NSString *, id> *)views API_AVAILABLE(macos(10.7), ios(6.0), tvos(9.0));
 
-/* This macro is a helper for making view dictionaries for +constraintsWithVisualFormat:options:metrics:views:.  
+/* This macro is a helper for making view dictionaries for +constraintsWithVisualFormat:options:metrics:views:.
  NSDictionaryOfVariableBindings(v1, v2, v3) is equivalent to [NSDictionary dictionaryWithObjectsAndKeys:v1, @"v1", v2, @"v2", v3, @"v3", nil];
  */
 #define NSDictionaryOfVariableBindings(...) _NSDictionaryOfVariableBindings(@"" # __VA_ARGS__, __VA_ARGS__, nil)
-APPKIT_EXTERN NSDictionary<NSString *, id> * _NSDictionaryOfVariableBindings(NSString * commaSeparatedKeysString, id firstValue, ...); // not for direct use
+NSLAYOUTCONSTRAINT_EXTERN NSDictionary<NSString *, id> *_NSDictionaryOfVariableBindings(NSString *commaSeparatedKeysString, __nullable id firstValue, ...) API_AVAILABLE(macos(10.7), ios(6.0)); // not for direct use
 
-
-/* Create constraints explicitly.  Constraints are of the form "view1.attr1 = view2.attr2 * multiplier + constant" 
+/* Create constraints explicitly.  Constraints are of the form "view1.attr1 = view2.attr2 * multiplier + constant"
  If your equation does not have a second view and attribute, use nil and NSLayoutAttributeNotAnAttribute.
  Use of this method is not recommended. Constraints should be created using anchor objects on views and layout guides.
  */
-+ (instancetype)constraintWithItem:(id)view1 attribute:(NSLayoutAttribute)attr1 relatedBy:(NSLayoutRelation)relation toItem:(nullable id)view2 attribute:(NSLayoutAttribute)attr2 multiplier:(CGFloat)multiplier constant:(CGFloat)c;
++ (instancetype)constraintWithItem:(id)view1 attribute:(NSLayoutAttribute)attr1 relatedBy:(NSLayoutRelation)relation toItem:(nullable id)view2 attribute:(NSLayoutAttribute)attr2 multiplier:(CGFloat)multiplier constant:(CGFloat)c API_AVAILABLE(macos(10.7), ios(6.0), tvos(9.0));
 
-/* If a constraint's priority level is less than NSLayoutPriorityRequired, then it is optional.  Higher priority constraints are met before lower priority constraints.
+/* If a constraint's priority level is less than required, then it is optional.  Higher priority constraints are met before lower priority constraints.
  Constraint satisfaction is not all or nothing.  If a constraint 'a == b' is optional, that means we will attempt to minimize 'abs(a-b)'.
  This property may only be modified as part of initial set up or when optional.  After a constraint has been added to a view, an exception will be thrown if the priority is changed from/to NSLayoutPriorityRequired.
  */
+#if TARGET_OS_IPHONE
+@property UILayoutPriority priority;
+#else
 @property NSLayoutPriority priority;
+#endif
 
-/* When a view is archived, it archives some but not all constraints in its -constraints array.  The value of shouldBeArchived informs NSView if a particular constraint should be archived by NSView.
+/* When a view is archived, it archives some but not all constraints in its -constraints array.  The value of shouldBeArchived informs the view if a particular constraint should be archived by the view.
  If a constraint is created at runtime in response to the state of the object, it isn't appropriate to archive the constraint - rather you archive the state that gives rise to the constraint.  Since the majority of constraints that should be archived are created in Interface Builder (which is smart enough to set this prop to YES), the default value for this property is NO.
  */
 @property BOOL shouldBeArchived;
@@ -117,9 +170,9 @@
 
diff -ruN /tmp/95550-21666/AppKit.framework/Headers/NSStepperTouchBarItem.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepperTouchBarItem.h
--- /tmp/95550-21666/AppKit.framework/Headers/NSStepperTouchBarItem.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSStepperTouchBarItem.h	2019-06-27 23:16:31.000000000 -0400
@@ -0,0 +1,50 @@
+/*
+    NSStepperTouchBarItem.h
+    Application Kit
+    Copyright (c) 1995-2018, Apple Inc.
+    All rights reserved.
+*/
+
+#import <AppKit/NSTouchBarItem.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.15), ios(13.0))
+@interface NSStepperTouchBarItem : NSTouchBarItem
+
+/// Creates an `NSStepperTouchBarItem` with a `formatter` to display the stepper's value as text
+///
+/// @param formatter A formatter used to display a textual representation of the stepper's value
++ (instancetype)stepperTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier formatter:(NSFormatter *)formatter;
+
+/// Creates an `NSStepperTouchBarItem` using the result of `drawingHandler` to display the stepper's value as an image
+///
+/// @param drawingHandler A block that draws a graphical representation of the stepper's value
+/// @param rect The rectangle in which to draw. The coordinates of this rectangle are specified in points.
+/// @param value The value of the stepper to represent
++ (instancetype)stepperTouchBarItemWithIdentifier:(NSTouchBarItemIdentifier)identifier drawingHandler:(void (^)(NSRect rect, double value))drawingHandler;
+
+/// The stepper's maximum value. The default is 59.0.
+@property double maxValue;
+
+/// The stepper's minimum value. The default is 0.0.
+@property double minValue;
+
+/// The stepper's increment value. The default is 1.0.
+@property double increment;
+
+/// The current value of the stepper.
+@property double value;
+
+/// The target object that receives action messages from the stepper.
+@property (weak, nullable) id target;
+
+/// The action-message selector associated with the stepper.
+@property (nullable) SEL action;
+
+/// The localized string labelling this item during user customization. The default value is empty string.
+@property (copy, null_resettable) NSString *customizationLabel;
+
+@end
+
+NS_ASSUME_NONNULL_END
```
