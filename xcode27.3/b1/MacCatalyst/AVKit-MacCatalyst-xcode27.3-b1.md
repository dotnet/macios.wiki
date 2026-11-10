#AVKit.framework
https://github.com/dotnet/macios/pull/27247

``` diff
diff -ruN /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/AVKit.framework/Headers/AVCaptureDeviceDirectionCoordinator.h /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/AVKit.framework/Headers/AVCaptureDeviceDirectionCoordinator.h
--- /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/AVKit.framework/Headers/AVCaptureDeviceDirectionCoordinator.h	2026-10-08 09:28:48
+++ /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/AVKit.framework/Headers/AVCaptureDeviceDirectionCoordinator.h	2026-11-04 09:32:11
@@ -28,7 +28,7 @@
 /// A descriptor of a capture device.
 ///
 /// Represents an ``AVCaptureDevice`` and exposes the subset of its properties needed to identify the device.
-API_AVAILABLE(ios(27.1), macCatalyst(27.1)) API_UNAVAILABLE(macos, tvos, visionos, watchos)
+API_AVAILABLE(ios(27.1), macCatalyst(27.1), tvos(27.3), visionos(27.3)) API_UNAVAILABLE(macos, watchos)
 NS_SWIFT_SENDABLE
 @interface AVCaptureDeviceDescriptor : NSObject
 
@@ -64,7 +64,7 @@
 // MARK: -
 
 /// An object containing arrays that describe the direction the camera is facing.
-API_AVAILABLE(ios(27.1), macCatalyst(27.1)) API_UNAVAILABLE(macos, tvos, visionos, watchos)
+API_AVAILABLE(ios(27.1), macCatalyst(27.1), tvos(27.3), visionos(27.3)) API_UNAVAILABLE(macos, watchos)
 NS_SWIFT_SENDABLE
 @interface AVCaptureDeviceDirectionMap : NSObject
 
@@ -85,7 +85,7 @@
 // MARK: -
 
 /// A monitor that describes the direction a capture device faces in relation to a view.
-API_AVAILABLE(ios(27.1), macCatalyst(27.1)) API_UNAVAILABLE(macos, tvos, visionos, watchos)
+API_AVAILABLE(ios(27.1), macCatalyst(27.1), tvos(27.3), visionos(27.3)) API_UNAVAILABLE(macos, watchos)
 @interface AVCaptureDeviceDirectionCoordinator : NSObject
 
 AVKIT_INIT_UNAVAILABLE
diff -ruN /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2026-10-08 09:28:48
+++ /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2026-11-04 09:32:11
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