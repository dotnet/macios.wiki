# ImageKit.framework
https://github.com/xamarin/xamarin-macios/pull/6772

``` diff
diff -ruN /tmp/70810-24984/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h
--- /tmp/70810-24984/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h	2019-06-05 16:45:19.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKCameraDeviceView.h	2019-05-18 19:43:21.000000000 -0700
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
diff -ruN /tmp/70810-24984/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h
--- /tmp/70810-24984/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h	2019-06-05 16:45:20.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKDeviceBrowserView.h	2019-05-18 19:43:22.000000000 -0700
@@ -40,7 +40,7 @@
 @end
 
 
-typedef NS_ENUM(NSInteger, IKDeviceBrowserViewDisplayMode)
+typedef NS_CLOSED_ENUM(NSInteger, IKDeviceBrowserViewDisplayMode)
 {
     IKDeviceBrowserViewDisplayModeTable,
     IKDeviceBrowserViewDisplayModeOutline,
diff -ruN /tmp/70810-24984/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h
--- /tmp/70810-24984/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h	2019-06-05 16:45:20.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/ImageKit.framework/Headers/IKScannerDeviceView.h	2019-05-18 19:43:21.000000000 -0700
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