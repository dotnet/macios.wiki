#ReplayKit.framework

``` diff
diff -ruN /tmp/22092-5719/ReplayKit.framework/Headers/RPError.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /tmp/22092-5719/ReplayKit.framework/Headers/RPError.h	2019-07-29 14:47:45.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2019-07-25 17:52:11.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.15), ios(9.0))
+NS_ENUM_AVAILABLE(10_15, 9_0)
 typedef NS_ENUM(NSInteger, RPRecordingErrorCode) {
     RPRecordingErrorUnknown = -5800,
     RPRecordingErrorUserDeclined = -5801, // The user declined app recording.

```