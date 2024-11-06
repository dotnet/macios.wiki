#PencilKit.framework

``` diff
diff -ruN /Applications/Xcode_16.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKCanvasView.h /Applications/Xcode_16.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKCanvasView.h
--- /Applications/Xcode_16.1.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKCanvasView.h	2024-10-06 22:50:11
+++ /Applications/Xcode_16.2.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKCanvasView.h	2024-10-26 03:45:46
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class PKDrawing, PKTool, PKCanvasView, PKStroke;
+@class PKDrawing, PKTool, PKCanvasView;
 
 /// The optional methods a delegate can receive from editing-related changes
 /// to a PKCanvasView.
@@ -54,8 +54,6 @@
 ///
 /// @param canvasView The canvas view that the user ended interacting with.
 - (void)canvasViewDidEndUsingTool:(PKCanvasView *)canvasView NS_SWIFT_NAME(canvasViewDidEndUsingTool(_:));
-
-- (void)canvasView:(PKCanvasView *)canvasView didRefineStrokes:(NSArray<PKStroke *> *)strokes withNewStrokes:(NSArray *)newStrokes NS_SWIFT_NAME(canvasView(_:didRefine:with:));
 @end
 
 

```