#VisionKit.framework
##mandel

``` diff
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h	2022-02-23 08:00:45.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h	2022-05-31 14:53:01.000000000 -0400
@@ -15,8 +15,19 @@
 
 // The number of pages in the scanned document.
 @property (nonatomic, readonly) NSUInteger pageCount;
+
+#if TARGET_OS_OSX
+
+// The image of the page at a specified index.
+- (NSImage *)imageOfPageAtIndex:(NSUInteger)index;
+
+#elif TARGET_OS_IPHONE
+
 // The image of the page at a specified index.
 - (UIImage *)imageOfPageAtIndex:(NSUInteger)index;
+
+#endif
+
 // The title of the scanned document.
 @property (nonatomic, strong, readonly) NSString *title;
 

```
