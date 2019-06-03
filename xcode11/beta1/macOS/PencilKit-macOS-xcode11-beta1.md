#PencilKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h	2019-05-26 01:09:57.000000000 -0400
@@ -0,0 +1,77 @@
+//
+//  PKDrawing.h
+//  PencilKit
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#if TARGET_OS_IPHONE
+#import <UIKit/UIKit.h>
+#else
+#import <Cocoa/Cocoa.h>
+#endif
+
+
+NS_ASSUME_NONNULL_BEGIN
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+/// The UTType for storing drawing data.
+extern const CFStringRef PKAppleDrawingTypeIdentifier;
+#ifdef __cplusplus
+}
+#endif
+
+/// The data model object for storing drawing data created from PKCanvasView.
+NS_REFINED_FOR_SWIFT
+@interface PKDrawing : NSObject <NSCopying, NSSecureCoding>
+
+/// Initializes and returns a blank drawing.
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+/// Initializes and returns the drawing with the specified data.
+///
+/// @param data The data containing the drawing data.
+/// @param error If an error occurs, upon return the NSError object describes the error.
+///   Set to NULL to ignore errors.
+/// @return On success, an initialized PKDrawing object. If nil, the outError parameter
+///   contains an NSError instance describing the problem.
+- (nullable instancetype)initWithData:(NSData *)data error:(NSError * _Nullable *)error NS_DESIGNATED_INITIALIZER;
+
+/// Generate a data representation of the drawing.
+///
+/// @return A NSData object containing a representation of the drawing.
+- (NSData *)dataRepresentation;
+
+/// The bounds of the drawing's contents, taking into account the rendered width of all content.
+/// If these bounds are used to render an image with `imageFromRect:scale:`, no contents will be cropped.
+@property (nonatomic, readonly) CGRect bounds;
+
+/// Renders the drawing to an image.
+///
+/// @param rect The rect in the drawing to render.
+/// @param scale The scale of image to render. If you specify a value of 0.0, the scale factor is set to the
+/// scale factor of the device’s main screen.
+/// @return A non-opaque image of this drawing with pixel dimensions `rect.size * scale`.
+#if TARGET_OS_IPHONE
+- (UIImage *)imageFromRect:(CGRect)rect scale:(CGFloat)scale;
+#else
+- (NSImage *)imageFromRect:(CGRect)rect scale:(CGFloat)scale;
+#endif
+
+/// Returns a new drawing with `transform` applied.
+///
+/// @param transform The transform to apply to this drawing.
+/// @return A new copy of this drawing with `transform` applied.
+- (PKDrawing *)drawingByApplyingTransform:(CGAffineTransform)transform;
+
+/// Returns a new drawing by appending the contents of `drawing` on top of the receiver’s contents.
+///
+/// @param drawing The drawing to append.
+/// @return A new copy of this drawing with `drawing` appended onto it.
+- (PKDrawing *)drawingByAppendingDrawing:(PKDrawing *)drawing;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h	2019-05-26 01:09:57.000000000 -0400
@@ -0,0 +1,29 @@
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
+typedef NS_ENUM(NSInteger, PKEraserType) {
+    PKEraserTypeVector,
+    PKEraserTypeBitmap
+} NS_REFINED_FOR_SWIFT;
+
+/// An eraser tool for erasing parts of a drawing.
+NS_REFINED_FOR_SWIFT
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h	2019-05-26 01:09:57.000000000 -0400
@@ -0,0 +1,72 @@
+//
+//  PKInkingTool.h
+//  PencilKit
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <PencilKit/PencilKit.h>
+#import <PencilKit/PKTool.h>
+
+#if TARGET_OS_IPHONE
+#import <UIKit/UIKit.h>
+#else
+#import <Cocoa/Cocoa.h>
+#endif
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NSString * PKInkType NS_TYPED_ENUM NS_REFINED_FOR_SWIFT;
+FOUNDATION_EXPORT PKInkType const PKInkTypePen;
+FOUNDATION_EXPORT PKInkType const PKInkTypePencil;
+FOUNDATION_EXPORT PKInkType const PKInkTypeMarker;
+
+
+/// A tool for drawing on a PKCanvasView.
+NS_REFINED_FOR_SWIFT
+@interface PKInkingTool : PKTool
+
+/// Create a new ink, specifying its type, color, and width.
+///
+/// @param type The type of ink.
+/// @param color The color of the ink.
+/// @param width The width of the ink.
+#if TARGET_OS_IPHONE
+- (instancetype)initWithInkType:(PKInkType)type color:(UIColor *)color width:(CGFloat)width NS_DESIGNATED_INITIALIZER;
+#else
+- (instancetype)initWithInkType:(PKInkType)type color:(NSColor *)color width:(CGFloat)width NS_DESIGNATED_INITIALIZER;
+#endif
+/// Create a new ink, specifying its type and color, using a default width.
+///
+/// @param type The type of ink.
+/// @param color The color of the ink.
+#if TARGET_OS_IPHONE
+- (instancetype)initWithInkType:(PKInkType)type color:(UIColor *)color;
+#else
+- (instancetype)initWithInkType:(PKInkType)type color:(NSColor *)color;
+#endif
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
+#else
+@property (nonatomic, readonly) NSColor *color;
+#endif
+
+/// The base width of the ink.
+@property (nonatomic, readonly) CGFloat width;
+
+@end
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h	2019-05-26 01:09:57.000000000 -0400
@@ -0,0 +1,21 @@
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
+@interface PKLassoTool : PKTool
+
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h	2019-05-26 01:09:57.000000000 -0400
@@ -0,0 +1,21 @@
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
+@interface PKTool : NSObject <NSCopying>
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.apinotes /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.apinotes	2019-05-26 01:09:37.000000000 -0400
@@ -0,0 +1,6 @@
+---
+Name: PencilKit
+Classes:
+- Name: PKDrawing
+  SwiftName: PKDrawingReference
+  SwiftBridge: PKDrawing
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PencilKit.h	2019-05-26 01:09:57.000000000 -0400
@@ -0,0 +1,19 @@
+//
+//  PencilKit.h
+//  PencilKit
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#if TARGET_OS_IPHONE
+#import <PencilKit/PKCanvasView.h>
+#import <PencilKit/PKTool.h>
+#import <PencilKit/PKLassoTool.h>
+#import <PencilKit/PKEraserTool.h>
+#import <PencilKit/PKInkingTool.h>
+#import <PencilKit/PKToolPicker.h>
+#endif
+
+#import <PencilKit/PKDrawing.h>

```