#PencilKit.framework
https://github.com/xamarin/xamarin-macios/pull/6612

``` diff
diff -ruN /tmp/17156-27388/PencilKit.framework/Headers/PKCanvasView.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKCanvasView.h
--- /tmp/17156-27388/PencilKit.framework/Headers/PKCanvasView.h	2019-07-17 15:20:44.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKCanvasView.h	2019-07-12 11:21:22.000000000 -0400
@@ -13,6 +13,7 @@
 
 @class PKDrawing, PKTool, PKCanvasView;
 
+#if !TARGET_OS_UIKITFORMAC
 /// The optional methods a delegate can receive from editing-related changes
 /// to a PKCanvasView.
 API_AVAILABLE(ios(13.0))
@@ -83,4 +84,14 @@
 
 @end
 
+#else // TARGET_OS_UIKITFORMAC
+API_AVAILABLE(ios(13.0))
+@interface PKCanvasView : UIScrollView
+
+/// The drawing shown on this view.
+@property (nonatomic, copy) PKDrawing *drawing;
+
+@end
+#endif
+
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/17156-27388/PencilKit.framework/Headers/PKToolPicker.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKToolPicker.h
--- /tmp/17156-27388/PencilKit.framework/Headers/PKToolPicker.h	2019-07-17 15:20:44.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKToolPicker.h	2019-07-12 11:21:22.000000000 -0400
@@ -11,7 +11,7 @@
 
 @class PKTool, PKToolPicker;
 
-API_AVAILABLE(ios(13.0))
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(uikitformac)
 @protocol PKToolPickerObserver <NSObject>
 
 @optional
@@ -41,7 +41,7 @@
 
 
 /// A user interface for selecting a PKTool.
-API_AVAILABLE(ios(13.0))
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(uikitformac)
 @interface PKToolPicker : NSObject
 
 /// Add an observer for a tool picker changes.

```