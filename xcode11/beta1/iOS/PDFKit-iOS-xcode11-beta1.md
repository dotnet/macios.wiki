# PDFKit.framework
https://github.com/xamarin/xamarin-macios/pull/6743

``` diff
diff -ruN /tmp/68177-12107/PDFKit.framework/Headers/PDFThumbnailView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h
--- /tmp/68177-12107/PDFKit.framework/Headers/PDFThumbnailView.h	2019-06-05 16:44:52.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFThumbnailView.h	2019-06-01 13:43:34.000000000 -0700
@@ -19,20 +20,21 @@
     PDFThumbnailLayoutModeHorizontal = 1
 };
 
-@class PDFView, PDFPage, PDFThumbnailViewPrivateVars;
+
+@class PDFView, PDFPage, PDFThumbnailViewPrivate;
 
 // Notification when PDFDocument is modified.
-PDFKIT_EXTERN NSString *PDFThumbnailViewDocumentEditedNotification PDFKIT_AVAILABLE(10_4, 11_0);
+PDFKIT_EXTERN NSString* const PDFThumbnailViewDocumentEditedNotification PDFKIT_AVAILABLE(10_4, 11_0);
 
 PDFKIT_CLASS_AVAILABLE(10_5, 11_0)
 @interface PDFThumbnailView : PDFKitPlatformView <NSCoding>
 {
 @private
-    PDFThumbnailViewPrivateVars *_private;
+    PDFThumbnailViewPrivate *_private;
 }
 
 // PDFView associated with the thumbnail view.
-@property (nonatomic, strong, nullable) PDFView *PDFView;
+@property (nonatomic, weak, nullable) PDFView *PDFView;
 
 // Background color of view.
 @property (nonatomic, copy, nullable) PDFKitPlatformColor *backgroundColor;
diff -ruN /tmp/68177-12107/PDFKit.framework/Headers/PDFView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h
--- /tmp/68177-12107/PDFKit.framework/Headers/PDFView.h	2019-06-05 16:44:52.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2019-06-01 13:41:04.000000000 -0700
@@ -329,6 +330,11 @@
 - (void)PDFViewWillClickOnLink:(PDFView *)sender withURL:(NSURL *)url PDFKIT_AVAILABLE(10_5, 11_0);
 
 
+// A delegate that should return the main view controller the PDFView resides in. This is to add additional
+// support to one's view such as 'Lookup' from the text selection menu, along with support of entering text for notes.
+- (PDFKitPlatformViewController*) PDFViewParentViewController PDFKIT_AVAILABLE(10_15, 13_0);
+
+
 // Certain PDFAction's may request that the PDF viewer application perform a Find. Delegates responding to the below
 // method will be called when the user clicks on an annotation with such an action.
 - (void)PDFViewPerformFind:(PDFView *)sender PDFKIT_AVAILABLE(10_5, 11_0);

```