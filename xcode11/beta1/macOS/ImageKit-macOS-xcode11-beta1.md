#ImageKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h	2018-08-17 20:37:38.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h	2019-05-18 22:43:21.000000000 -0400
@@ -46,14 +46,15 @@
 
 
 
-typedef NS_ENUM(NSInteger, IKCameraDeviceViewDisplayMode)
+typedef NS_CLOSED_ENUM(NSInteger, IKCameraDeviceViewDisplayMode)
 {
+    IKCameraDeviceViewDisplayModeNone = -1,
     IKCameraDeviceViewDisplayModeTable = 0,
     IKCameraDeviceViewDisplayModeIcon
     
 };
 
-typedef NS_ENUM(NSInteger, IKCameraDeviceViewTransferMode)
+typedef NS_CLOSED_ENUM(NSInteger, IKCameraDeviceViewTransferMode)
 {
     IKCameraDeviceViewTransferModeFileBased = 0,
     IKCameraDeviceViewTransferModeMemoryBased
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h	2018-08-17 20:37:38.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h	2019-05-18 22:43:22.000000000 -0400
@@ -40,7 +40,7 @@
 @end
 
 
-typedef NS_ENUM(NSInteger, IKDeviceBrowserViewDisplayMode)
+typedef NS_CLOSED_ENUM(NSInteger, IKDeviceBrowserViewDisplayMode)
 {
     IKDeviceBrowserViewDisplayModeTable,
     IKDeviceBrowserViewDisplayModeOutline,
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h	2018-08-17 20:37:38.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h	2019-05-18 22:43:21.000000000 -0400
@@ -79,7 +79,7 @@
 
 
 
-typedef NS_ENUM(NSInteger, IKScannerDeviceViewTransferMode)
+typedef NS_CLOSED_ENUM(NSInteger, IKScannerDeviceViewTransferMode)
 {
     IKScannerDeviceViewTransferModeFileBased = 0,
     IKScannerDeviceViewTransferModeMemoryBased
@@ -87,8 +87,9 @@
 
 
 
-typedef NS_ENUM(NSInteger, IKScannerDeviceViewDisplayMode)
+typedef NS_CLOSED_ENUM(NSInteger, IKScannerDeviceViewDisplayMode)
 {
+    IKScannerDeviceViewDisplayModeNone = -1,
     IKScannerDeviceViewDisplayModeSimple,
     IKScannerDeviceViewDisplayModeAdvanced
 };

```