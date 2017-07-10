#PDFKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2017-06-12 01:19:10.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2017-06-30 02:41:52.000000000 -0400
@@ -177,7 +177,7 @@
 // the property -[PDFView displayMode] is ignored: layout is always assumed single page continuous.
 // The viewOptions argument is given to the UIPageViewController initializer, as a way to pass in page spacing, etc.
 - (void)usePageViewController:(BOOL)enable withViewOptions:(nullable NSDictionary*)viewOptions PDFKIT_AVAILABLE(NA, 11_0);
-- (BOOL)isUsingPageViewController PDFKIT_AVAILABLE(NA, 11_0);
+@property (nonatomic, readonly) BOOL isUsingPageViewController PDFKIT_AVAILABLE(NA, 11_0);
 
 
 // -------- delegate
@@ -280,19 +280,15 @@
 - (nullable PDFPage *)pageForPoint:(PDFPoint)point nearest:(BOOL)nearest;
 
 // Converts a point from view coordinates to page coordinates.
-// Note that page coordinates are in "kPDFDisplayBoxMediaBox" space, page-view space.
 - (PDFPoint)convertPoint:(PDFPoint)point toPage:(PDFPage *)page;
 
 // Converts a rect from view coordinates to page coordinates.
-// Note that page coordinates are in "kPDFDisplayBoxMediaBox" space, page-view space.
 - (PDFRect)convertRect:(PDFRect)rect toPage:(PDFPage *)page;
 
 // Converts a point from page coordinates to view coordinates.
-// Note that page coordinates are in "kPDFDisplayBoxMediaBox" space, page-view space.
 - (PDFPoint)convertPoint:(PDFPoint)point fromPage:(PDFPage *)page;
 
 // Converts a rect from page coordinates to view coordinates.
-// Note that page coordinates are in "kPDFDisplayBoxMediaBox" space, page-view space.
 - (PDFRect)convertRect:(PDFRect)rect fromPage:(PDFPage *)page;
 
 // -------- misc

```