#VisionKit.framework
## Alex

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/DocumentCamera.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/DocumentCamera.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/DocumentCamera.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/DocumentCamera.h	2020-06-18 10:43:33.000000000 -0400
@@ -0,0 +1,9 @@
+//
+//  DocumentCamera.h
+//  DocumentCamera
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <VisionKit/VNDocumentCameraViewController.h>
+#import <VisionKit/VNDocumentCameraScan.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h	2020-05-02 22:40:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraScan.h	2020-06-18 10:43:33.000000000 -0400
@@ -1,3 +1,4 @@
+#if (defined(USE_VISIONKIT_PUBLIC_HEADERS) && USE_VISIONKIT_PUBLIC_HEADERS) || !__has_include(<DocumentCamera/VNDocumentCameraScan.h>)
 //
 //  VNDocumentCameraScan.h
 //  VisionKit
@@ -25,3 +26,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <DocumentCamera/VNDocumentCameraScan.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h	2020-05-02 22:40:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VNDocumentCameraViewController.h	2020-06-18 10:43:33.000000000 -0400
@@ -1,3 +1,4 @@
+#if (defined(USE_VISIONKIT_PUBLIC_HEADERS) && USE_VISIONKIT_PUBLIC_HEADERS) || !__has_include(<DocumentCamera/VNDocumentCameraViewController.h>)
 //
 //  VNDocumentCameraViewController.h
 //  VisionKit
@@ -44,3 +45,7 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#else
+#import <DocumentCamera/VNDocumentCameraViewController.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.h	2020-05-02 22:40:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VisionKit.framework/Headers/VisionKit.h	2020-06-18 10:43:33.000000000 -0400
@@ -5,5 +5,6 @@
 //  Copyright © 2017 Apple Inc. All rights reserved.
 //
 
-#import <VisionKit/VNDocumentCameraViewController.h>
-#import <VisionKit/VNDocumentCameraScan.h>
+#if __has_include(<VisionKit/DocumentCamera.h>)
+#import <VisionKit/DocumentCamera.h>
+#endif

```