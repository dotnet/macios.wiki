#VisionKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h	2019-06-01 16:43:25.000000000 -0400
@@ -0,0 +1,27 @@
+//
+//  VNDocumentCameraScan.h
+//  VisionKit
+//
+//  Copyright © 2017-2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface VNDocumentCameraScan : NSObject
+
+// The number of pages in the scanned document.
+@property (nonatomic, readonly) NSUInteger pageCount;
+// The image of the page at a specified index.
+- (UIImage *)imageOfPageAtIndex:(NSUInteger)index;
+// The title of the scanned document.
+@property (nonatomic, strong, readonly) NSString *title;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h	2019-06-01 16:43:25.000000000 -0400
@@ -0,0 +1,46 @@
+//
+//  VNDocumentCameraViewController.h
+//  VisionKit
+//
+//  Copyright © 2017-2019 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+@class VNDocumentCameraScan;
+
+@protocol VNDocumentCameraViewControllerDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface VNDocumentCameraViewController : UIViewController
+
+// The delegate to be notified when the user saves or cancels
+@property (nonatomic, weak, nullable) id <VNDocumentCameraViewControllerDelegate>delegate;
+
+// Returns false for unsupported hardware
+@property (class, nonatomic, readonly, getter=isSupported) BOOL supported;
+
+// Unavailable
+- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;
+- (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_UNAVAILABLE;
+
+@end
+
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@protocol VNDocumentCameraViewControllerDelegate<NSObject>
+@optional
+// The client is responsible for dismissing the document camera in these callbacks.
+// The delegate will receive one of the following calls, depending whether the user saves or cancels, or if the session fails.
+- (void)documentCameraViewController:(VNDocumentCameraViewController *)controller didFinishWithScan:(VNDocumentCameraScan *)scan;
+
+// The delegate will receive this call when the user cancels.
+- (void)documentCameraViewControllerDidCancel:(VNDocumentCameraViewController *)controller;
+
+// The delegate will receive this call when the user is unable to scan, with the following error.
+- (void)documentCameraViewController:(VNDocumentCameraViewController *)controller didFailWithError:(NSError *)error;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.apinotes /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.apinotes	2019-05-23 23:36:33.000000000 -0400
@@ -0,0 +1,8 @@
+---
+Name: VisionKit
+Classes:
+- Name: VNDocumentCameraViewController
+  Methods:
+  - Selector: "documentCameraViewController:didFailWithError:"
+    MethodKind: Instance
+    SwiftName: documentCameraViewController(_:didFailWith:)
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.h	2019-06-01 16:43:25.000000000 -0400
@@ -0,0 +1,9 @@
+//
+//  VisionKit.h
+//  VisionKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <VisionKit/VNDocumentCameraViewController.h>
+#import <VisionKit/VNDocumentCameraScan.h>

```