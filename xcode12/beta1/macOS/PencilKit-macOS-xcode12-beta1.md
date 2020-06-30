#PencilKit.framework
https://github.com/xamarin/xamarin-macios/pull/8982

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h	2020-02-29 03:54:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h	2020-06-06 08:32:20.000000000 -0400
@@ -23,6 +23,8 @@
 }
 #endif
 
+@class PKStroke;
+
 /// The data model object for storing drawing data created from PKCanvasView.
 NS_REFINED_FOR_SWIFT
 API_AVAILABLE(ios(13.0), macos(10.15))
@@ -31,6 +33,9 @@
 /// Initializes and returns a blank drawing.
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
 
+/// Initializes a drawing with an array of strokes.
+- (instancetype)initWithStrokes:(NSArray<PKStroke *> *)strokes API_AVAILABLE(ios(14.0), macos(10.16));
+
 /// Initializes and returns the drawing with the specified data.
 ///
 /// @param data The data containing the drawing data.
@@ -45,6 +50,9 @@
 /// @return A NSData object containing a representation of the drawing.
 - (NSData *)dataRepresentation;
 
+/// The strokes that this drawing contains.
+@property (nonatomic, readonly) NSArray<PKStroke *> *strokes API_AVAILABLE(ios(14.0), macos(10.16));
+
 /// The bounds of the drawing's contents, taking into account the rendered width of all content.
 /// If these bounds are used to render an image with `imageFromRect:scale:`, no contents will be cropped.
 @property (nonatomic, readonly) CGRect bounds;
@@ -73,6 +81,13 @@
 /// @return A new copy of this drawing with `drawing` appended onto it.
 - (PKDrawing *)drawingByAppendingDrawing:(PKDrawing *)drawing;
 
+/// Create a new drawing by appending an array of strokes to this drawing.
+/// This is a convenience method, to quickly add strokes to a drawing.
+///
+/// @param strokes The strokes to append.
+/// @return A new copy of this drawing with `strokes` appended onto it.
+- (PKDrawing *)drawingByAppendingStrokes:(NSArray<PKStroke *> *)strokes API_AVAILABLE(ios(14.0), macos(10.16));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h	2020-06-06 08:32:20.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  PKEraserTool.h
+//  PencilKit
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <PencilKit/PencilKit.h>
+#import <PencilKit/PKTool.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), macos(10.15)) typedef NS_ENUM(NSInteger, PKEraserType) {
+    PKEraserTypeVector,
+    PKEraserTypeBitmap
+} NS_REFINED_FOR_SWIFT;
+
+/// An eraser tool for erasing parts of a drawing.
+NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(13.0), macos(10.15))
+@interface PKEraserTool : PKTool
+
+/// The eraser type.
+@property (nonatomic, readonly) PKEraserType eraserType;
+
+- (instancetype)initWithEraserType:(PKEraserType)eraserType NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKFloatRange.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKFloatRange.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKFloatRange.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKFloatRange.h	2020-06-06 08:32:20.000000000 -0400
@@ -0,0 +1,24 @@
+//
+//  PKFloatRange.h
+//  PencilKit
+//
+//  Created by Will Thimbleby on 1/24/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(14.0), macos(10.16))
+@interface PKFloatRange : NSObject <NSCopying>
+
+@property (nonatomic, readonly) CGFloat lowerBound;
+@property (nonatomic, readonly) CGFloat upperBound;
+
+- (instancetype)initWithLowerBound:(CGFloat)lowerBound upperBound:(CGFloat)upperBound;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInk.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInk.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInk.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInk.h	2020-06-06 08:32:20.000000000 -0400
@@ -0,0 +1,40 @@
+//
+//  PKInk.h
+//  PencilKit
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <PencilKit/PKInkType.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// PKInk provides a description of how marks on a PKCanvas render and are created.
+NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(14.0), macos(10.16))
+@interface PKInk : NSObject <NSCopying>
+
+/// Create a new ink, specifying its type, color.
+///
+/// @param type The type of ink.
+/// @param color The color of the ink.
+#if TARGET_OS_IPHONE
+- (instancetype)initWithInkType:(PKInkType)type color:(UIColor *)color NS_DESIGNATED_INITIALIZER;
+#else
+- (instancetype)initWithInkType:(PKInkType)type color:(NSColor *)color NS_DESIGNATED_INITIALIZER;
+#endif
+
+/// The type of ink, eg. pen, pencil...
+@property (nonatomic, readonly) PKInkType inkType;
+
+/// The base color of this ink.
+#if TARGET_OS_IPHONE
+@property (nonatomic, readonly) UIColor *color;
+#else
+@property (nonatomic, readonly) NSColor *color;
+#endif
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkType.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkType.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkType.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkType.h	2020-06-06 08:32:20.000000000 -0400
@@ -0,0 +1,14 @@
+//
+//  PKInkType.h
+//  PencilKit
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+
+typedef NSString * PKInkType NS_TYPED_ENUM API_AVAILABLE(ios(13.0)) NS_REFINED_FOR_SWIFT;
+API_AVAILABLE(ios(13.0)) FOUNDATION_EXPORT PKInkType const PKInkTypePen;
+API_AVAILABLE(ios(13.0)) FOUNDATION_EXPORT PKInkType const PKInkTypePencil;
+API_AVAILABLE(ios(13.0)) FOUNDATION_EXPORT PKInkType const PKInkTypeMarker;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h	2020-06-06 08:32:20.000000000 -0400
@@ -0,0 +1,91 @@
+//
+//  PKInkingTool.h
+//  PencilKit
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <PencilKit/PKTool.h>
+#import <PencilKit/PKInkType.h>
+
+#if TARGET_OS_IPHONE
+#import <UIKit/UIKit.h>
+#else
+#import <Cocoa/Cocoa.h>
+#endif
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+@class PKInk;
+
+/// A tool for drawing on a PKCanvasView.
+NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(13.0), macos(10.15))
+@interface PKInkingTool : PKTool
+
+/// Create a new inking tool, specifying its type, color, and width.
+///
+/// @param type The type of ink.
+/// @param color The color of the ink.
+/// @param width The width of the ink.
+#if TARGET_OS_IPHONE
+- (instancetype)initWithInkType:(PKInkType)type color:(UIColor *)color width:(CGFloat)width NS_DESIGNATED_INITIALIZER;
+#else
+- (instancetype)initWithInkType:(PKInkType)type color:(NSColor *)color width:(CGFloat)width NS_DESIGNATED_INITIALIZER;
+#endif
+
+/// Create a new inking tool, specifying its type and color, using a default width.
+///
+/// @param type The type of ink.
+/// @param color The color of the ink.
+#if TARGET_OS_IPHONE
+- (instancetype)initWithInkType:(PKInkType)type color:(UIColor *)color;
+#else
+- (instancetype)initWithInkType:(PKInkType)type color:(NSColor *)color;
+#endif
+
+/// Create a new inking tool for the provided ink.
+///
+/// @param ink The ink to use.
+/// @param width The width of stroke to create.
+- (instancetype)initWithInk:(PKInk *)ink width:(CGFloat)width API_AVAILABLE(ios(14.0));
+
+/// The default width for an ink of a type.
++ (CGFloat)defaultWidthForInkType:(PKInkType)inkType;
+
+/// The minimum width for an ink of a type.
++ (CGFloat)minimumWidthForInkType:(PKInkType)inkType;
+
+/// The maximum width for an ink of a type.
++ (CGFloat)maximumWidthForInkType:(PKInkType)inkType;
+
+/// The type of ink, eg. pen, pencil...
+@property (nonatomic, readonly) PKInkType inkType;
+
+/// The base color of this ink.
+#if TARGET_OS_IPHONE
+@property (nonatomic, readonly) UIColor *color;
+
+/// Converts a color from one user interface style to another.
+///
+/// A dark color in a light user interface style is converted to a lighter color in a
+/// dark user interface style. This conversion is not guaranteed to roundtrip losslessly, or to
+/// be consistent between different OS versions.
+///
+/// @param color The color to convert
+/// @param fromUserInterfaceStyle The user interface style to convert the color from.
+/// @param toUserInterfaceStyle The user interface style to convert the color to.
++ (UIColor *)convertColor:(UIColor *)color fromUserInterfaceStyle:(UIUserInterfaceStyle)fromUserInterfaceStyle to:(UIUserInterfaceStyle)toUserInterfaceStyle;
+#else
+@property (nonatomic, readonly) NSColor *color;
+#endif
+
+/// The base width of the ink.
+@property (nonatomic, readonly) CGFloat width;
+
+/// The ink that this tool will create strokes with.
+@property (nonatomic, readonly) PKInk *ink API_AVAILABLE(ios(14.0));
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h	2020-06-06 08:32:20.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  PKLassoTool.h
+//  PencilKit
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <PencilKit/PencilKit.h>
+#import <PencilKit/PKTool.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// A lasso tool for selection parts of a drawing.
+NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(13.0), macos(10.15))
+@interface PKLassoTool : PKTool
+
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h	2020-06-06 08:32:20.000000000 -0400
@@ -0,0 +1,63 @@
+//
+//  PKStroke.h
+//  PencilKit
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#if TARGET_OS_IPHONE
+#import <UIKit/UIKit.h>
+#else
+#import <Cocoa/Cocoa.h>
+#endif
+
+@class PKInk, PKStrokePath, PKFloatRange;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// The data model value representing a stroke in a `PKDrawing`.
+NS_REFINED_FOR_SWIFT
+// TODO: API_AVAILABLE(ios(14.0), macos(10.16))
+@interface PKStroke : NSObject <NSCopying>
+
+/// Create a new stroke.
+///
+/// @param ink The ink for the stroke.
+/// @param strokePath The B-spine stroke path for the stroke.
+/// @param transform The affine transform of the stroke. Defaults to `.identity`.
+/// @param mask The mask for the stroke.
+#if TARGET_OS_IPHONE
+- (instancetype)initWithInk:(PKInk *)ink strokePath:(PKStrokePath *)strokePath transform:(CGAffineTransform)transform mask:(nullable UIBezierPath *)mask;
+#else
+- (instancetype)initWithInk:(PKInk *)ink strokePath:(PKStrokePath *)strokePath transform:(CGAffineTransform)transform mask:(nullable NSBezierPath *)mask;
+#endif
+
+/// The ink used to render this stroke.
+@property (nonatomic, readonly) PKInk *ink;
+
+/// The affine transform of the stroke when rendered.
+@property (nonatomic, readonly) CGAffineTransform transform;
+
+/// The B-spline path that describes this stroke.
+@property (nonatomic, readonly) PKStrokePath *path;
+
+/// The mask pre-transform that is used to clip the
+/// rendering of the stroke.
+#if TARGET_OS_IPHONE
+@property (nonatomic, readonly, nullable) UIBezierPath *mask;
+#else
+@property (nonatomic, readonly, nullable) NSBezierPath *mask;
+#endif
+
+/// The bounds of the rendered stroke.
+/// This includes the width & ink of the stroke after the transform
+/// is applied.
+@property (nonatomic, readonly) CGRect renderBounds;
+
+/// These are the parametric parameter ranges of points in `strokePath`
+/// that intersect the stroke's mask.
+@property (nonatomic, readonly) NSArray<PKFloatRange *> *maskedPathRanges;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePath.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePath.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePath.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePath.h	2020-06-18 10:41:39.000000000 -0400
@@ -0,0 +1,91 @@
+//
+//  PKStrokePath.h
+//  PencilKit
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class PKStrokePoint;
+
+/// A uniform cubic B-spline representing the point data of a `PKStroke`.
+NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(14.0), macos(10.16))
+@interface PKStrokePath : NSObject <NSCopying>
+
+/// Create a stroke path value with the given cubic B-spline control points.
+///
+/// @param controlPoints An array of control points for a cubic B-spline.
+/// @param creationDate The start time of this path.
+- (instancetype)initWithControlPoints:(NSArray<PKStrokePoint *> *)controlPoints creationDate:(NSDate *)creationDate NS_DESIGNATED_INITIALIZER;
+
+/// The number of control points in this stroke path.
+@property (nonatomic, readonly) NSUInteger count;
+
+/// The time at which this stroke path was started.
+/// The `timeOffset` of contained PKStrokePoints is relative to this date.
+@property (nonatomic, readonly) NSDate *creationDate;
+
+/// Returns B-spline control point at index `i`.
+- (PKStrokePoint *)pointAtIndex:(NSUInteger)i;
+
+/// Returns B-spline control point at index `i`.
+- (PKStrokePoint *)objectAtIndexedSubscript:(NSUInteger)i;
+
+/// The on-curve location for the floating point [0, count-1] `parametricValue` parameter.
+///
+/// This has better performance than `[self interpolatedPointAt: parametricValue].location`
+/// for when only the location is required.
+- (CGPoint)interpolatedLocationAt:(CGFloat)parametricValue;
+
+/// The on-curve point for the floating point [0, count-1] `parametricValue` parameter.
+- (PKStrokePoint *)interpolatedPointAt:(CGFloat)parametricValue;
+
+/// Executes a given block using each point in a range with a distance step.
+///
+/// @param range The parametric range to enumerate points in.
+/// @param distanceStep The distance to step between points.
+/// @param block The block to execute for each point. This block takes two parameters
+///        point The interpolated point on the spline.
+///        stop A reference to a Boolean value. Setting the value to YES within the block stops further enumeration of the array. If a block stops further enumeration, that block continues to run until it’s finished.
+- (void)enumerateInterpolatedPointsInRange:(PKFloatRange *)range strideByDistance:(CGFloat)distanceStep usingBlock:(void (^)(PKStrokePoint *point, BOOL *stop))block;
+
+/// Executes a given block using each point in a range with a time step.
+///
+/// @param range The parametric range to enumerate points in.
+/// @param timeStep The time interval to step between points.
+/// @param block The block to execute for each point. This block takes two parameters
+///        point The interpolated point on the spline.
+///        stop A reference to a Boolean value. Setting the value to YES within the block stops further enumeration of the array. If a block stops further enumeration, that block continues to run until it’s finished.
+- (void)enumerateInterpolatedPointsInRange:(PKFloatRange *)range strideByTime:(NSTimeInterval)timeStep usingBlock:(void (^)(PKStrokePoint *point, BOOL *stop))block;
+
+/// Executes a given block using each point in a range with a parametric step.
+///
+/// @param range The parametric range to enumerate points in.
+/// @param parametricStep The parametric step between points.
+/// @param block The block to execute for each point. This block takes two parameters
+///        point The interpolated point on the spline.
+///        stop A reference to a Boolean value. Setting the value to YES within the block stops further enumeration of the array. If a block stops further enumeration, that block continues to run until it’s finished.
+- (void)enumerateInterpolatedPointsInRange:(PKFloatRange *)range strideByParametricStep:(CGFloat)parametricStep usingBlock:(void (^)(PKStrokePoint *point, BOOL *stop))block;
+
+/// Returns a parametric value on the B-spline that is a specified distance from the given parametric value.
+///
+/// @param parametricValue The floating point [0, count-1] parametric value.
+/// @param distanceStep The distance to offset `parametricValue`. `distanceStep` can be positive or negative.
+/// @return A parametric value offset by `distanceStep` from `parametricValue`.
+- (CGFloat)parametricValue:(CGFloat)parametricValue offsetByDistance:(CGFloat)distanceStep;
+
+/// Returns a parametric value on the B-spline that is a specified time from the given parametric value.
+///
+/// @param parametricValue The floating point [0, count-1] parametric value.
+/// @param timeStep The time to offset `parametricValue`. `timeStep` can be positive or negative.
+/// @return A parametric value offset by `timeStep` from `parametricValue`.
+- (CGFloat)parametricValue:(CGFloat)parametricValue offsetByTime:(NSTimeInterval)timeStep;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePoint.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePoint.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePoint.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePoint.h	2020-06-06 08:32:20.000000000 -0400
@@ -0,0 +1,43 @@
+//
+//  PKStrokePoint.h
+//  PencilKit
+//
+//  Created by Will Thimbleby on 1/8/20.
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// A point value stores all the attributes of a PKStroke at a specific point.
+/// `PKStrokePoint` stores its properties compressed, the value read for a property may not
+/// exactly equal the value set for a property.
+NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(14.0), macos(10.16))
+@interface PKStrokePoint : NSObject <NSCopying>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+/// Create a new point with the provided properties.
+- (instancetype)initWithLocation:(CGPoint)location timeOffset:(NSTimeInterval)timeOffset size:(CGSize)size opacity:(CGFloat)opacity force:(CGFloat)force azimuth:(CGFloat)azimuth altitude:(CGFloat)altitude NS_DESIGNATED_INITIALIZER;
+
+/// Location of the point.
+@property (nonatomic, readonly) CGPoint location;
+/// Time offset since the start of the stroke path in seconds.
+@property (nonatomic, readonly) NSTimeInterval timeOffset;
+/// Size of the point.
+@property (nonatomic, readonly) CGSize size;
+/// Opacity of the point 0-2.
+@property (nonatomic, readonly) CGFloat opacity;
+/// Azimuth of the point in radians, 0.0-2π radians
+@property (nonatomic, readonly) CGFloat azimuth;
+
+/// Force used to create this point.
+@property (nonatomic, readonly) CGFloat force;
+/// Altitude used to create this point in radians, 0.0-π/2 radians
+@property (nonatomic, readonly) CGFloat altitude;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h	2020-06-06 08:32:20.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  PKTool.h
+//  PencilKit
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// An interaction behavior for a PKCanvasView.
+/// Should not be subclassed outside of the PencilKit framework.
+NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(13.0), macos(10.15))
+@interface PKTool : NSObject <NSCopying>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.apinotes	2020-02-29 03:52:53.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.apinotes	2020-06-06 08:30:28.000000000 -0400
@@ -4,3 +4,24 @@
 - Name: PKDrawing
   SwiftName: PKDrawingReference
   SwiftBridge: PKDrawing
+- Name: PKLassoTool
+  SwiftName: PKLassoToolReference
+  SwiftBridge: PKLassoTool
+- Name: PKEraserTool
+  SwiftName: PKEraserToolReference
+  SwiftBridge: PKEraserTool
+- Name: PKInkingTool
+  SwiftName: PKInkingToolReference
+  SwiftBridge: PKInkingTool
+- Name: PKStroke
+  SwiftName: PKStrokeReference
+  SwiftBridge: PKStroke
+- Name: PKStrokePath
+  SwiftName: PKStrokePathReference
+  SwiftBridge: PKStrokePath
+- Name: PKStrokePoint
+  SwiftName: PKStrokePointReference
+  SwiftBridge: PKStrokePoint
+- Name: PKInk
+  SwiftName: PKInkReference
+  SwiftBridge: PKInk
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.h	2020-02-29 03:54:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.h	2020-06-06 08:32:20.000000000 -0400
@@ -2,18 +2,25 @@
 //  PencilKit.h
 //  PencilKit
 //
-//  Copyright © 2019 Apple. All rights reserved.
+//  Copyright © 2020 Apple. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 
 #if TARGET_OS_IPHONE
 #import <PencilKit/PKCanvasView.h>
+#import <PencilKit/PKToolPicker.h>
+#endif
+
 #import <PencilKit/PKTool.h>
 #import <PencilKit/PKLassoTool.h>
 #import <PencilKit/PKEraserTool.h>
 #import <PencilKit/PKInkingTool.h>
-#import <PencilKit/PKToolPicker.h>
-#endif
 
 #import <PencilKit/PKDrawing.h>
+#import <PencilKit/PKStroke.h>
+#import <PencilKit/PKFloatRange.h>
+#import <PencilKit/PKStrokePath.h>
+#import <PencilKit/PKStrokePoint.h>
+#import <PencilKit/PKInk.h>
+#import <PencilKit/PKInkType.h>

```