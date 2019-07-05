#PencilKit.framework
https://github.com/xamarin/xamarin-macios/pull/6491

``` diff
diff -ruN /tmp/92554-22398/PencilKit.framework/Headers/PKCanvasView.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKCanvasView.h
--- /tmp/92554-22398/PencilKit.framework/Headers/PKCanvasView.h	2019-07-02 15:15:49.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKCanvasView.h	2019-06-28 09:40:27.000000000 -0400
@@ -15,6 +15,7 @@
 
 /// The optional methods a delegate can receive from editing-related changes
 /// to a PKCanvasView.
+API_AVAILABLE(ios(13.0))
 @protocol PKCanvasViewDelegate<NSObject, UIScrollViewDelegate>
 @optional
 /// Called after the drawing on the canvas did change.
@@ -56,6 +57,7 @@
 
 
 /// The view for interactively drawing, and non-interactively showing PKDrawing contents.
+API_AVAILABLE(ios(13.0))
 @interface PKCanvasView : UIScrollView <PKToolPickerObserver>
 
 /// The delegate for drawing operations.
diff -ruN /tmp/92554-22398/PencilKit.framework/Headers/PKDrawing.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h
--- /tmp/92554-22398/PencilKit.framework/Headers/PKDrawing.h	2019-07-02 15:15:49.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKDrawing.h	2019-06-28 09:40:27.000000000 -0400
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
diff -ruN /tmp/92554-22398/PencilKit.framework/Headers/PKEraserTool.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h
--- /tmp/92554-22398/PencilKit.framework/Headers/PKEraserTool.h	2019-07-02 15:15:49.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKEraserTool.h	2019-06-28 09:40:27.000000000 -0400
@@ -10,13 +10,14 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NS_ENUM(NSInteger, PKEraserType) {
+API_AVAILABLE(ios(13.0)) typedef NS_ENUM(NSInteger, PKEraserType) {
     PKEraserTypeVector,
     PKEraserTypeBitmap
 } NS_REFINED_FOR_SWIFT;
 
 /// An eraser tool for erasing parts of a drawing.
 NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(13.0))
 @interface PKEraserTool : PKTool
 
 /// The eraser type.
diff -ruN /tmp/92554-22398/PencilKit.framework/Headers/PKInkingTool.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h
--- /tmp/92554-22398/PencilKit.framework/Headers/PKInkingTool.h	2019-07-02 15:15:49.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKInkingTool.h	2019-06-28 09:40:27.000000000 -0400
@@ -16,14 +16,15 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NSString * PKInkType NS_TYPED_ENUM NS_REFINED_FOR_SWIFT;
-FOUNDATION_EXPORT PKInkType const PKInkTypePen;
-FOUNDATION_EXPORT PKInkType const PKInkTypePencil;
-FOUNDATION_EXPORT PKInkType const PKInkTypeMarker;
+typedef NSString * PKInkType NS_TYPED_ENUM API_AVAILABLE(ios(13.0)) NS_REFINED_FOR_SWIFT;
+API_AVAILABLE(ios(13.0)) FOUNDATION_EXPORT PKInkType const PKInkTypePen;
+API_AVAILABLE(ios(13.0)) FOUNDATION_EXPORT PKInkType const PKInkTypePencil;
+API_AVAILABLE(ios(13.0)) FOUNDATION_EXPORT PKInkType const PKInkTypeMarker;
 
 
 /// A tool for drawing on a PKCanvasView.
 NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(13.0))
 @interface PKInkingTool : PKTool
 
 /// Create a new ink, specifying its type, color, and width.
@@ -61,6 +62,8 @@
 /// The base color of this ink.
 #if TARGET_OS_IPHONE
 @property (nonatomic, readonly) UIColor *color;
+
++ (UIColor *)convertColor:(UIColor *)color fromUserInterfaceStyle:(UIUserInterfaceStyle)fromUserInterfaceStyle to:(UIUserInterfaceStyle)toUserInterfaceStyle;
 #else
 @property (nonatomic, readonly) NSColor *color;
 #endif
diff -ruN /tmp/92554-22398/PencilKit.framework/Headers/PKLassoTool.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h
--- /tmp/92554-22398/PencilKit.framework/Headers/PKLassoTool.h	2019-07-02 15:15:49.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKLassoTool.h	2019-06-28 09:40:27.000000000 -0400
@@ -12,6 +12,7 @@
 
 /// A lasso tool for selection parts of a drawing.
 NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(13.0))
 @interface PKLassoTool : PKTool
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
diff -ruN /tmp/92554-22398/PencilKit.framework/Headers/PKTool.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h
--- /tmp/92554-22398/PencilKit.framework/Headers/PKTool.h	2019-07-02 15:15:49.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKTool.h	2019-06-28 09:40:27.000000000 -0400
@@ -12,6 +12,7 @@
 /// An interaction behavior for a PKCanvasView.
 /// Should not be subclassed outside of the PencilKit framework.
 NS_REFINED_FOR_SWIFT
+API_AVAILABLE(ios(13.0))
 @interface PKTool : NSObject <NSCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /tmp/92554-22398/PencilKit.framework/Headers/PKToolPicker.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKToolPicker.h
--- /tmp/92554-22398/PencilKit.framework/Headers/PKToolPicker.h	2019-07-02 15:15:49.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKToolPicker.h	2019-06-28 09:40:27.000000000 -0400
@@ -11,6 +11,7 @@
 
 @class PKTool, PKToolPicker;
 
+API_AVAILABLE(ios(13.0))
 @protocol PKToolPickerObserver <NSObject>
 
 @optional
@@ -40,6 +41,7 @@
 
 
 /// A user interface for selecting a PKTool.
+API_AVAILABLE(ios(13.0))
 @interface PKToolPicker : NSObject
 
 /// Add an observer for a tool picker changes.
@@ -58,7 +60,7 @@
 - (void)setVisible:(BOOL)visible forFirstResponder:(UIResponder *)responder;
 
 /// The currently selected tool.
-@property (nonatomic, strong) PKTool *selectedTool;
+@property (nonatomic, strong) PKTool *selectedTool NS_REFINED_FOR_SWIFT;
 
 /// Is the ruler toggled such that it should be active on canvases.
 @property (nonatomic, getter=isRulerActive) BOOL rulerActive;
@@ -73,6 +75,16 @@
 /// `CGRectNull` if no rect is obscured, or the tool picker is movable.
 - (CGRect)frameObscuredInView:(UIView *)view;
 
+/// Set `overrideUserInterfaceStyle` to cause this tool picker UI to have a specific user interface style.
+/// Consider if you need to set `colorUserInterfaceStyle` if you set this property.
+@property (nonatomic) UIUserInterfaceStyle overrideUserInterfaceStyle;
+
+/// Set `colorUserInterfaceStyle` to cause this tool picker to create colors for a canvas view of the
+/// specified user interface style. If this tool picker is used for selecting tools for canvas views that
+/// have different user interface styles, `colorUserInterfaceStyle` should be set to the canvas's user
+/// interface style.
+@property (nonatomic) UIUserInterfaceStyle colorUserInterfaceStyle;
+
 /// Returns the shared `PKToolPicker` instance for a window.
 /// The returned tool picker object is typically shared between window in the same UIWindowScene.
 + (nullable PKToolPicker *)sharedToolPickerForWindow:(UIWindow *)window NS_SWIFT_NAME(shared(for:));

```