#PencilKit.framework
https://github.com/xamarin/xamarin-macios/pull/6491

``` diff
diff -ruN /tmp/95550-21666/PencilKit.framework/Headers/PKDrawing.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h
--- /tmp/95550-21666/PencilKit.framework/Headers/PKDrawing.h	2019-07-02 15:20:50.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h	2019-06-23 23:45:58.000000000 -0400
@@ -18,13 +18,14 @@
 extern "C" {
 #endif
 /// The UTType for storing drawing data.
-extern const CFStringRef PKAppleDrawingTypeIdentifier;
+extern const CFStringRef PKAppleDrawingTypeIdentifier API_AVAILABLE(ios(13.0), macos(10.15));
 #ifdef __cplusplus
 }
 #endif
 
 /// The data model object for storing drawing data created from PKCanvasView.
 NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(13.0), macos(10.15))
 @interface PKDrawing : NSObject <NSCopying, NSSecureCoding>
 
 /// Initializes and returns a blank drawing.
diff -ruN /tmp/95550-21666/PencilKit.framework/Headers/PKEraserTool.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h
--- /tmp/95550-21666/PencilKit.framework/Headers/PKEraserTool.h	2019-07-02 15:20:50.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,29 +0,0 @@
-//
-//  PKEraserTool.h
-//  PencilKit
-//
-//  Copyright © 2019 Apple. All rights reserved.
-//
-
-#import <PencilKit/PencilKit.h>
-#import <PencilKit/PKTool.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-typedef NS_ENUM(NSInteger, PKEraserType) {
-    PKEraserTypeVector,
-    PKEraserTypeBitmap
-} NS_REFINED_FOR_SWIFT;
-
-/// An eraser tool for erasing parts of a drawing.
-NS_REFINED_FOR_SWIFT
-@interface PKEraserTool : PKTool
-
-/// The eraser type.
-@property (nonatomic, readonly) PKEraserType eraserType;
-
-- (instancetype)initWithEraserType:(PKEraserType)eraserType NS_DESIGNATED_INITIALIZER;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /tmp/95550-21666/PencilKit.framework/Headers/PKInkingTool.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h
--- /tmp/95550-21666/PencilKit.framework/Headers/PKInkingTool.h	2019-07-02 15:20:50.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,72 +0,0 @@
-//
-//  PKInkingTool.h
-//  PencilKit
-//
-//  Copyright © 2019 Apple. All rights reserved.
-//
-
-#import <PencilKit/PencilKit.h>
-#import <PencilKit/PKTool.h>
-
-#if TARGET_OS_IPHONE
-#import <UIKit/UIKit.h>
-#else
-#import <Cocoa/Cocoa.h>
-#endif
-
-NS_ASSUME_NONNULL_BEGIN
-
-typedef NSString * PKInkType NS_TYPED_ENUM NS_REFINED_FOR_SWIFT;
-FOUNDATION_EXPORT PKInkType const PKInkTypePen;
-FOUNDATION_EXPORT PKInkType const PKInkTypePencil;
-FOUNDATION_EXPORT PKInkType const PKInkTypeMarker;
-
-
-/// A tool for drawing on a PKCanvasView.
-NS_REFINED_FOR_SWIFT
-@interface PKInkingTool : PKTool
-
-/// Create a new ink, specifying its type, color, and width.
-///
-/// @param type The type of ink.
-/// @param color The color of the ink.
-/// @param width The width of the ink.
-#if TARGET_OS_IPHONE
-- (instancetype)initWithInkType:(PKInkType)type color:(UIColor *)color width:(CGFloat)width NS_DESIGNATED_INITIALIZER;
-#else
-- (instancetype)initWithInkType:(PKInkType)type color:(NSColor *)color width:(CGFloat)width NS_DESIGNATED_INITIALIZER;
-#endif
-/// Create a new ink, specifying its type and color, using a default width.
-///
-/// @param type The type of ink.
-/// @param color The color of the ink.
-#if TARGET_OS_IPHONE
-- (instancetype)initWithInkType:(PKInkType)type color:(UIColor *)color;
-#else
-- (instancetype)initWithInkType:(PKInkType)type color:(NSColor *)color;
-#endif
-
-/// The default width for an ink of a type.
-+ (CGFloat)defaultWidthForInkType:(PKInkType)inkType;
-
-/// The minimum width for an ink of a type.
-+ (CGFloat)minimumWidthForInkType:(PKInkType)inkType;
-
-/// The maximum width for an ink of a type.
-+ (CGFloat)maximumWidthForInkType:(PKInkType)inkType;
-
-/// The type of ink, eg. pen, pencil...
-@property (nonatomic, readonly) PKInkType inkType;
-
-/// The base color of this ink.
-#if TARGET_OS_IPHONE
-@property (nonatomic, readonly) UIColor *color;
-#else
-@property (nonatomic, readonly) NSColor *color;
-#endif
-
-/// The base width of the ink.
-@property (nonatomic, readonly) CGFloat width;
-
-@end
-NS_ASSUME_NONNULL_END
diff -ruN /tmp/95550-21666/PencilKit.framework/Headers/PKLassoTool.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h
--- /tmp/95550-21666/PencilKit.framework/Headers/PKLassoTool.h	2019-07-02 15:20:50.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,21 +0,0 @@
-//
-//  PKLassoTool.h
-//  PencilKit
-//
-//  Copyright © 2019 Apple. All rights reserved.
-//
-
-#import <PencilKit/PencilKit.h>
-#import <PencilKit/PKTool.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/// A lasso tool for selection parts of a drawing.
-NS_REFINED_FOR_SWIFT
-@interface PKLassoTool : PKTool
-
-- (instancetype)init NS_DESIGNATED_INITIALIZER;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /tmp/95550-21666/PencilKit.framework/Headers/PKTool.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h
--- /tmp/95550-21666/PencilKit.framework/Headers/PKTool.h	2019-07-02 15:20:50.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,21 +0,0 @@
-//
-//  PKTool.h
-//  PencilKit
-//
-//  Copyright © 2019 Apple. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/// An interaction behavior for a PKCanvasView.
-/// Should not be subclassed outside of the PencilKit framework.
-NS_REFINED_FOR_SWIFT
-@interface PKTool : NSObject <NSCopying>
-
-- (instancetype)init NS_UNAVAILABLE;
-
-@end
-
-NS_ASSUME_NONNULL_END

```