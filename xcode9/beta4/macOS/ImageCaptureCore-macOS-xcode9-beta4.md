#ImageCaptureCore.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2017-06-26 22:25:54.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2017-07-11 00:53:21.000000000 -0400
@@ -11,6 +11,13 @@
 
 #pragma once
 
+#import <Foundation/NSObjCRuntime.h>
+#import <objc/NSObject.h>
+
+@class NSError, NSDictionary, NSData, NSMutableDictionary;
+
+#import <CoreGraphics/CGImage.h>
+
 /*!
     @header ICDevice
     ICDevice is an abstract class that represents a device supported by Image Capture. ImageCaptureCore defines two concrete subclasses of ICDevice, ICCameraDevice and ICScannerDevice. ICDeviceBrowser creates instances of these two subclasses to represent cameras and scanners it finds.

```