#AVKit.framework
https://github.com/dotnet/macios/pull/27247

``` diff
diff -ruN /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2026-10-07 07:19:49
+++ /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2026-11-04 09:32:06
@@ -38,12 +38,12 @@
 #endif // TARGET_OS_OSX
 
 #if TARGET_OS_IOS
+#import <AVKit/AVCaptureDeviceDirectionCoordinator.h>
 #import <AVKit/AVInputPickerInteraction.h>
 #import <AVKit/AVLegibleMediaOptionsMenuController.h>
 #endif // TARGET_OS_IOS
 
 #if TARGET_OS_IOS && !TARGET_OS_VISION
-#import <AVKit/AVCaptureDeviceDirectionCoordinator.h>
 #import <AVKit/AVCaptureEvent.h>
 #import <AVKit/AVCaptureEventInteraction.h>
 #import <AVKit/AVCaptureEventSound.h>
@@ -68,6 +68,7 @@
 
 
 #if TARGET_OS_TV
+#import <AVKit/AVCaptureDeviceDirectionCoordinator.h>
 #import <AVKit/AVContentProposal.h>
 #import <AVKit/AVContentProposalViewController.h>
 #import <AVKit/AVContinuityDevicePickerViewController.h>

```