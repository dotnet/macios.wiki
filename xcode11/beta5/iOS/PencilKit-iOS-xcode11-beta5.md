#PencilKit.framework

``` diff
diff -ruN /tmp/13627-3954/PencilKit.framework/Headers/PKCanvasView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKCanvasView.h
--- /tmp/13627-3954/PencilKit.framework/Headers/PKCanvasView.h	2019-07-29 14:46:26.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKCanvasView.h	2019-07-25 17:47:35.000000000 -0400
@@ -13,7 +13,7 @@
 
 @class PKDrawing, PKTool, PKCanvasView;
 
-#if !TARGET_OS_UIKITFORMAC
+#if !TARGET_OS_MACCATALYST
 /// The optional methods a delegate can receive from editing-related changes
 /// to a PKCanvasView.
 API_AVAILABLE(ios(13.0))
@@ -84,7 +84,7 @@
 
 @end
 
-#else // TARGET_OS_UIKITFORMAC
+#else // TARGET_OS_MACCATALYST
 API_AVAILABLE(ios(13.0))
 @interface PKCanvasView : UIScrollView
 
diff -ruN /tmp/13627-3954/PencilKit.framework/Headers/PKToolPicker.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKToolPicker.h
--- /tmp/13627-3954/PencilKit.framework/Headers/PKToolPicker.h	2019-07-29 14:46:26.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PencilKit.framework/Headers/PKToolPicker.h	2019-07-25 17:47:35.000000000 -0400
@@ -11,7 +11,7 @@
 
 @class PKTool, PKToolPicker;
 
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(uikitformac)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macCatalyst)
 @protocol PKToolPickerObserver <NSObject>
 
 @optional
@@ -41,7 +41,7 @@
 
 
 /// A user interface for selecting a PKTool.
-API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(uikitformac)
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macCatalyst)
 @interface PKToolPicker : NSObject
 
 /// Add an observer for a tool picker changes.

```