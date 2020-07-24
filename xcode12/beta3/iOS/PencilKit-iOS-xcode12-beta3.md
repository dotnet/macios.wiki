#PencilKit.framework
https://github.com/xamarin/xamarin-macios/pull/9192

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h	2020-07-01 15:13:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h	2020-07-17 21:41:54.000000000 -0400
@@ -34,7 +34,7 @@
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
 
 /// Initializes a drawing with an array of strokes.
-- (instancetype)initWithStrokes:(NSArray<PKStroke *> *)strokes API_AVAILABLE(ios(14.0), macos(10.16));
+- (instancetype)initWithStrokes:(NSArray<PKStroke *> *)strokes API_AVAILABLE(ios(14.0), macos(11.0));
 
 /// Initializes and returns the drawing with the specified data.
 ///
@@ -51,7 +51,7 @@
 - (NSData *)dataRepresentation;
 
 /// The strokes that this drawing contains.
-@property (nonatomic, readonly) NSArray<PKStroke *> *strokes API_AVAILABLE(ios(14.0), macos(10.16));
+@property (nonatomic, readonly) NSArray<PKStroke *> *strokes API_AVAILABLE(ios(14.0), macos(11.0));
 
 /// The bounds of the drawing's contents, taking into account the rendered width of all content.
 /// If these bounds are used to render an image with `imageFromRect:scale:`, no contents will be cropped.
@@ -86,7 +86,7 @@
 ///
 /// @param strokes The strokes to append.
 /// @return A new copy of this drawing with `strokes` appended onto it.
-- (PKDrawing *)drawingByAppendingStrokes:(NSArray<PKStroke *> *)strokes API_AVAILABLE(ios(14.0), macos(10.16));
+- (PKDrawing *)drawingByAppendingStrokes:(NSArray<PKStroke *> *)strokes API_AVAILABLE(ios(14.0), macos(11.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKFloatRange.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKFloatRange.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKFloatRange.h	2020-07-01 15:13:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKFloatRange.h	2020-07-17 21:41:53.000000000 -0400
@@ -2,7 +2,6 @@
 //  PKFloatRange.h
 //  PencilKit
 //
-//  Created by Will Thimbleby on 1/24/20.
 //  Copyright © 2020 Apple. All rights reserved.
 //
 
@@ -11,7 +10,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 NS_REFINED_FOR_SWIFT
-API_AVAILABLE(ios(14.0), macos(10.16))
+API_AVAILABLE(ios(14.0), macos(11.0))
 @interface PKFloatRange : NSObject <NSCopying>
 
 @property (nonatomic, readonly) CGFloat lowerBound;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInk.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInk.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInk.h	2020-07-01 15:13:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInk.h	2020-07-17 21:41:54.000000000 -0400
@@ -12,7 +12,7 @@
 
 /// PKInk provides a description of how marks on a PKCanvas render and are created.
 NS_REFINED_FOR_SWIFT
-API_AVAILABLE(ios(14.0), macos(10.16))
+API_AVAILABLE(ios(14.0), macos(11.0))
 @interface PKInk : NSObject <NSCopying>
 
 /// Create a new ink, specifying its type, color.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h	2020-07-01 15:13:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStroke.h	2020-07-17 21:41:54.000000000 -0400
@@ -17,7 +17,7 @@
 
 /// The data model value representing a stroke in a `PKDrawing`.
 NS_REFINED_FOR_SWIFT
-// TODO: API_AVAILABLE(ios(14.0), macos(10.16))
+// TODO: API_AVAILABLE(ios(14.0), macos(11.0))
 @interface PKStroke : NSObject <NSCopying>
 
 /// Create a new stroke.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePath.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePath.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePath.h	2020-07-01 15:12:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePath.h	2020-07-17 21:39:54.000000000 -0400
@@ -14,7 +14,7 @@
 
 /// A uniform cubic B-spline representing the point data of a `PKStroke`.
 NS_REFINED_FOR_SWIFT
-API_AVAILABLE(ios(14.0), macos(10.16))
+API_AVAILABLE(ios(14.0), macos(11.0))
 @interface PKStrokePath : NSObject <NSCopying>
 
 /// Create a stroke path value with the given cubic B-spline control points.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePoint.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePoint.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePoint.h	2020-07-01 15:13:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKStrokePoint.h	2020-07-17 21:41:54.000000000 -0400
@@ -2,7 +2,6 @@
 //  PKStrokePoint.h
 //  PencilKit
 //
-//  Created by Will Thimbleby on 1/8/20.
 //  Copyright © 2020 Apple. All rights reserved.
 //
 
@@ -14,7 +13,7 @@
 /// `PKStrokePoint` stores its properties compressed, the value read for a property may not
 /// exactly equal the value set for a property.
 NS_REFINED_FOR_SWIFT
-API_AVAILABLE(ios(14.0), macos(10.16))
+API_AVAILABLE(ios(14.0), macos(11.0))
 @interface PKStrokePoint : NSObject <NSCopying>
 
 - (instancetype)init NS_UNAVAILABLE;

```