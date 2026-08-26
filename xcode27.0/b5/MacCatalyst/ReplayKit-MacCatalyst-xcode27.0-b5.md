#ReplayKit.framework
https://github.com/dotnet/macios/pull/26438

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2026-07-11 04:24:23
+++ /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2026-08-04 18:04:03
@@ -6,12 +6,12 @@
 //
 
 #import <Foundation/Foundation.h>
-extern NSErrorDomain const __nonnull RPRecordingErrorDomain;
+extern NSErrorDomain const __nonnull RPRecordingErrorDomain API_DEPRECATED("Use ScreenCaptureKit instead", ios(9.0, 27.0), tvos(10.0, 27.0), macos(11.0, 27.0));
 extern NSErrorDomain const __nonnull SCStreamErrorDomain;
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_ENUM_AVAILABLE(11_0, 9_0)
+API_DEPRECATED("Use ScreenCaptureKit instead", ios(9.0, 27.0), tvos(10.0, 27.0), macos(11.0, 27.0))
 typedef NS_ENUM (NSInteger, RPRecordingErrorCode) {
     RPRecordingErrorUnknown = -5800,
     RPRecordingErrorUserDeclined = -5801,                           // The user declined app recording.
diff -ruN /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h
--- /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h	2026-07-11 08:10:33
+++ /Applications/Xcode_27.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h	2026-08-04 12:41:41
@@ -31,18 +31,17 @@
     RPCameraPositionBack,
 };
 
-API_AVAILABLE(ios(9.0), tvos(10.0))
-
 @protocol RPScreenRecorderDelegate;
 @class RPBroadcastActivityViewController;
 
 /*! @class RPScreenRecorder
  @abstract Singleton class used to control app recording.
  */
+API_DEPRECATED("Use ScreenCaptureKit instead", ios(9.0, 27.0), tvos(10.0, 27.0), macos(11.0, 27.0))
 @interface RPScreenRecorder : NSObject
 
 /* @abstract Shared instance of the screen recorder. */
-+ (RPScreenRecorder *)sharedRecorder;
++ (RPScreenRecorder *)sharedRecorder API_DEPRECATED("Use ScreenCaptureKit instead", ios(9.0, 27.0), tvos(10.0, 27.0), macos(11.0, 27.0));
 
 - (instancetype)init API_UNAVAILABLE(ios, tvos, macCatalyst, macos); // Use sharedRecorder instead
 

```