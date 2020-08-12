#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/9354

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h	2020-06-18 10:56:41.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h	2020-07-01 15:12:36.000000000 -0400
@@ -27,6 +27,14 @@
 AVF_EXPORT NSString *const AVAssetDownloadTaskMinimumRequiredMediaBitrateKey API_AVAILABLE(macos(10.15), ios(9.0)) API_UNAVAILABLE(tvos, watchos);
 
 /*!
+ @constant		AVAssetDownloadTaskMinimumRequiredPresentationSizeKey
+ @abstract		The lowest media presentation size greater than or equal to this value will be selected. If no suitable media presentation size is found, the highest media presentation size will be selected.
+				The value for this key should be a NSValue of CGSize.
+ @discussion	By default, the highest media presentation size will be selected for download.
+*/
+AVF_EXPORT NSString *const AVAssetDownloadTaskMinimumRequiredPresentationSizeKey API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+
+/*!
  @constant		AVAssetDownloadTaskMediaSelectionKey
  @abstract		The media selection for this download.
 				The value for this key should be an AVMediaSelection.
@@ -43,6 +51,14 @@
 AVF_EXPORT NSString *const AVAssetDownloadTaskMediaSelectionPrefersMultichannelKey API_AVAILABLE(macos(10.15), ios(13.0)) API_UNAVAILABLE(tvos, watchos);
 
 /*!
+@constant		AVAssetDownloadTaskPrefersHDRKey
+@abstract		Download the specified media selections with or without HDR content.
+				The value for this key should be an NSNumber representing a BOOL.
+@discussion		By default AVAssetDownloadTask will prefer HDR content.
+ */
+AVF_EXPORT NSString *const AVAssetDownloadTaskPrefersHDRKey API_AVAILABLE(macos(10.16), ios(14.0)) API_UNAVAILABLE(tvos, watchos);
+
+/*!
  @class			AVAssetDownloadTask
  @abstract		A NSURLSessionTask that accepts remote AVURLAssets to download locally.
  @discussion	Should be created with -[AVAssetDownloadURLSession assetDownloadTaskWithURLAsset:assetTitle:assetArtworkData:options:]. To utilize local data for playback for downloads that are in-progress, re-use the URLAsset supplied in initialization. An AVAssetDownloadTask may be instantiated with a destinationURL pointing to an existing asset on disk, for the purpose of completing or augmenting a downloaded asset.
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2020-06-18 00:26:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2020-07-01 15:09:56.000000000 -0400
@@ -170,7 +170,7 @@
  @discussion
     This property can be used to identify capture devices from a particular manufacturer. All Apple devices return "Apple Inc.". Devices from third party manufacturers may return an empty string.
  */
-@property(nonatomic, readonly) NSString *manufacturer API_AVAILABLE(macos(10.9)) API_UNAVAILABLE(ios, watchos, tvos);
+@property(nonatomic, readonly) NSString *manufacturer API_AVAILABLE(macos(10.9), ios(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  @property transportType
@@ -548,7 +548,7 @@
  @param mediaType
     The media type, such as AVMediaTypeVideo, AVMediaTypeAudio, or AVMediaTypeMuxed, supported by the returned device. Pass nil to consider devices with any media type.
  @param position
-    The position supported by the returned device. Pass AVCaptureDevicePositionUnspecified to consider devices with any position. On Mac Catalyst, position is an optional argument where if no device is found with the provided position, then a device of any position is returned.
+    The position supported by the returned device. Pass AVCaptureDevicePositionUnspecified to consider devices with any position.
  @result
     The default device with the given device type, media type and position or nil if no device with that media type exists and nil otherwise.
  
@@ -1886,7 +1886,7 @@
  @param mediaType
     The media type, such as AVMediaTypeVideo, AVMediaTypeAudio, or AVMediaTypeMuxed, to include in the list of discovered devices. Pass nil to search for devices with any media type.
  @param position
-    The position to include in the list of discovered devices. Pass AVCaptureDevicePositionUnspecified to search for devices with any position. On Mac Catalyst, position is an optional argument where if no devices are found with the provided position, then devices of any position are included.
+    The position to include in the list of discovered devices. Pass AVCaptureDevicePositionUnspecified to search for devices with any position.
  @result
     The AVCaptureDeviceDiscoverySession from which the list of devices can be obtained.
  

```