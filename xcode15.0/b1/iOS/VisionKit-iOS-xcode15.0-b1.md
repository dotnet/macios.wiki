#VisionKit.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/DocumentCamera.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/DocumentCamera.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/DocumentCamera.h	2023-03-04 21:41:30
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/DocumentCamera.h	2023-05-26 21:53:41
@@ -2,7 +2,7 @@
 //  DocumentCamera.h
 //  DocumentCamera
 //
-//  Copyright © 2017 Apple Inc. All rights reserved.
+//  Copyright © 2023 Apple Inc. All rights reserved.
 //
 
 #import <VisionKit/VNDocumentCameraViewController.h>
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h	2023-03-09 23:54:24
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h	2023-05-26 21:53:41
@@ -8,27 +8,44 @@
 
 #import <Foundation/Foundation.h>
 
+#if TARGET_OS_IPHONE
+#import <UIKit/UIImage.h>
+#elif TARGET_OS_OSX
+#import <AppKit/NSImage.h>
+#endif
+
 NS_ASSUME_NONNULL_BEGIN
 
+/// A single document scanned in the document camera.
+///
+/// When the document camera scans a document, it returns the resulting
+/// information in this format, through the delegate method
+/// ``VisionKit/VNDocumentCameraViewControllerDelegate/documentCameraViewController(_:didFinishWith:)``.
 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @interface VNDocumentCameraScan : NSObject
 
-// The number of pages in the scanned document.
+/// The number of pages in the scanned document.
 @property (nonatomic, readonly) NSUInteger pageCount;
 
 #if TARGET_OS_OSX
 
-// The image of the page at a specified index.
+/// Requests the image of a page at a specified index.
+///
+/// - Parameter index: The index of the image in the scanned document you'd like to return. Page `1` is at index `0`.
+/// - Returns: The image of the page at the specified index. If no page exists, this method returns `nil`.
 - (NSImage *)imageOfPageAtIndex:(NSUInteger)index;
 
 #elif TARGET_OS_IPHONE
 
-// The image of the page at a specified index.
+/// The image of the page at a specified index.
+///
+/// - Parameter index: The index of the image in the scanned document you'd like to return. Page `1` is at index `0`.
+/// - Returns: The image of the page at the specified index. If no page exists, this method returns `nil`.
 - (UIImage *)imageOfPageAtIndex:(NSUInteger)index;
 
 #endif
 
-// The title of the scanned document.
+/// The title of the scanned document.
 @property (nonatomic, strong, readonly) NSString *title;
 
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h	2023-03-09 23:54:24
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h	2023-05-26 21:53:41
@@ -14,13 +14,42 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+
+/// A view controller that shows what the document camera sees.
+///
+/// Present this view controller, as follows, and add it to your view controller
+/// hierarchy to scan documents.
+///
+/// ```occ VNDocumentCameraViewController* documentCameraViewController =
+/// [[VNDocumentCameraViewController alloc] init];
+/// documentCameraViewController.delegate = self; [self
+/// presentViewController:documentCameraViewController animated:YES
+/// completion:nil]; ```
 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @interface VNDocumentCameraViewController : UIViewController
 
 // The delegate to be notified when the user saves or cancels
+
+/// The delegate to be notified when the user saves or cancels the document
+/// scanner.
+///
+/// The delegate receives one of the following three calls:
+///
+/// -
+/// ``VisionKit/VNDocumentCameraViewControllerDelegate/documentCameraViewController(_:didFinishWith:)``
+/// when the camera successfully completes a scan. -
+/// ``VisionKit/VNDocumentCameraViewControllerDelegate/documentCameraViewControllerDidCancel(_:)``
+/// when the user cancels out of the document camera interface. -
+/// ``VisionKit/VNDocumentCameraViewControllerDelegate/documentCameraViewController(_:didFailWithError:)``
+/// when the document scan fails or is unable to capture a photo.
+///
+/// Your app is responsible for dismissing the document camera in all delegate
+/// callback methods.
 @property (nonatomic, weak, nullable) id <VNDocumentCameraViewControllerDelegate>delegate;
 
-// Returns false for unsupported hardware
+/// A Boolean variable that indicates whether or not the current device supports document scanning.
+///
+/// This class method returns `false` for unsupported hardware.
 @property (class, nonatomic, readonly, getter=isSupported) BOOL supported;
 
 // Unavailable
@@ -30,16 +59,29 @@
 @end
 
 API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, tvos, watchos)
+
+/// A delegate protocol through which the document camera returns its scanned
+/// results.
+///
+/// Your app is responsible for dismissing the document camera in all delegate
+/// callback methods.
 @protocol VNDocumentCameraViewControllerDelegate<NSObject>
 @optional
-// The client is responsible for dismissing the document camera in these callbacks.
-// The delegate will receive one of the following calls, depending whether the user saves or cancels, or if the session fails.
+/// Tells the delegate that the user successfully saved a scanned document from the document camera.
+///
+/// - Parameter controller: The document camera view controller that captured the scan.
+/// - Parameter scan: The scanned document that the camera detected.
 - (void)documentCameraViewController:(VNDocumentCameraViewController *)controller didFinishWithScan:(VNDocumentCameraScan *)scan;
 
-// The delegate will receive this call when the user cancels.
+/// Tells the delegate that the user canceled out of the document scanner camera.
+///
+/// - Parameter controller: The document camera view controller in which the user canceled.
 - (void)documentCameraViewControllerDidCancel:(VNDocumentCameraViewController *)controller;
 
-// The delegate will receive this call when the user is unable to scan, with the following error.
+/// Tells the delegate that document scanning failed while the camera view controller was active.
+///
+/// - Parameter controller: The document camera view controller that failed.
+/// - Parameter error: The error containing the reason for failure.
 - (void)documentCameraViewController:(VNDocumentCameraViewController *)controller didFailWithError:(NSError *)error;
 
 @end

```