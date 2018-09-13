#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/4796

``` diff
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCapturePhotoOutput.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCapturePhotoOutput.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCapturePhotoOutput.h	2018-08-10 15:06:31.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCapturePhotoOutput.h	2018-08-29 07:50:51.000000000 -0400
@@ -294,6 +294,17 @@
  */
 @property(nonatomic, readonly) NSArray<NSNumber *> *supportedFlashModes;
 
+
+/*!
+ @property autoRedEyeReductionSupported
+ @abstract
+    Indicates whether the receiver supports automatic red-eye reduction for flash captures.
+
+ @discussion
+    Flash images may cause subjects' eyes to appear red, golden, or white. Automatic red-eye reduction detects and corrects for reflected light in eyes, at the cost of additional processing time per image. This property may change as the session's -sessionPreset or source device's -activeFormat change. When red-eye reduction is not supported, your capture requests always resolve redEyeReductionEnabled to NO. This property is key-value observable.
+ */
+@property(nonatomic, readonly, getter=isAutoRedEyeReductionSupported) BOOL autoRedEyeReductionSupported API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
 /*!
  @property isFlashScene
  @abstract
@@ -839,6 +850,17 @@
  */
 @property(nonatomic) AVCaptureFlashMode flashMode;
 
+
+/*!
+ @property autoRedEyeReductionEnabled
+ @abstract
+    Specifies whether red-eye reduction should be applied automatically on flash captures.
+ 
+ @discussion
+    Default is YES on platforms that support automatic red-eye reduction unless you are capturing a bracket using AVCapturePhotoBracketSettings or a RAW photo without a processed photo.  For RAW photos with a processed photo the red-eye reduction will be applied to the processed photo only (RAW photos by definition are not processed). When set to YES, red-eye reduction is applied as needed for flash captures if the photo output's autoRedEyeReductionSupported property returns YES.
+ */
+@property(nonatomic, getter=isAutoRedEyeReductionEnabled) BOOL autoRedEyeReductionEnabled API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
 /*!
  @property autoStillImageStabilizationEnabled
  @abstract
@@ -1244,6 +1266,14 @@
  */
 @property(readonly, getter=isFlashEnabled) BOOL flashEnabled;
 
+
+/*!
+ @property redEyeReductionEnabled
+ @abstract
+    Indicates whether red-eye reduction will be applied as necessary when capturing the photo if flashEnabled is YES.
+ */
+@property(readonly, getter=isRedEyeReductionEnabled) BOOL redEyeReductionEnabled API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
 /*!
  @property stillImageStabilizationEnabled
  @abstract

```
