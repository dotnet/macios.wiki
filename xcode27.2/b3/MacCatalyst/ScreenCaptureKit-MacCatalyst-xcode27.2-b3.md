#ScreenCaptureKit.framework

``` diff
diff -ruN /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ScreenCaptureKit.framework/Headers/SCStream.h /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ScreenCaptureKit.framework/Headers/SCStream.h
--- /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ScreenCaptureKit.framework/Headers/SCStream.h	2026-08-08 20:30:09
+++ /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/ScreenCaptureKit.framework/Headers/SCStream.h	2026-10-04 04:35:05
@@ -225,12 +225,12 @@
 } NS_SWIFT_NAME(SCStreamConfiguration.Preset) API_AVAILABLE(macos(15.0), macCatalyst(18.2), ios(27.0)) API_UNAVAILABLE(visionos, tvos);
 
 /*!
- @abstract SCStreamProperty for output width as measured in pixels. On macOS default is set to 1920. In iOS/tvOS platforms, default is the native resolution width of the captured content. On supported embedded platforms, if either width or height is greater than native resolution, resulting frame will be capped at native resolution.
+ @abstract SCStreamProperty for output width as measured in pixels. On macOS default is set to 1920. In iOS/tvOS platforms, default is the native resolution width of the captured content. On supported embedded platforms, if this value is greater than native resolution, resulting frame will be capped at native resolution. On tvOS the captured content is capped so that neither dimension exceeds 1920 pixels, with the aspect ratio preserved, so the native resolution can be smaller than the resolution of the display.
  */
 @property(nonatomic, assign) size_t width API_AVAILABLE(macos(12.3), macCatalyst(18.2), ios(27.0), tvos(27.0)) API_UNAVAILABLE(visionos);
 
 /*!
- @abstract SCStreamProperty for output height as measured in pixels. on macOS default is set to 1080. In iOS/tvOS platforms, default is the native resolution width of the captured content. On supported embedded platforms, if either width or height is greater than native resolution, resulting frame will be capped at native resolution.
+ @abstract SCStreamProperty for output height as measured in pixels. on macOS default is set to 1080. In iOS/tvOS platforms, default is the native resolution height of the captured content. On supported embedded platforms, if this value is greater than native resolution, resulting frame will be capped at native resolution. On tvOS the captured content is capped so that neither dimension exceeds 1920 pixels, with the aspect ratio preserved, so the native resolution can be smaller than the resolution of the display.
  */
 @property(nonatomic, assign) size_t height API_AVAILABLE(macos(12.3), macCatalyst(18.2), ios(27.0), tvos(27.0)) API_UNAVAILABLE(visionos);
 

```