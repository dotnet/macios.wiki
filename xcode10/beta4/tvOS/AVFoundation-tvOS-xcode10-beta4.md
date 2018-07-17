#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h	2018-06-29 16:30:31.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h	2018-07-12 06:47:02.000000000 +0200
@@ -53,11 +53,7 @@
 @class AVMetadataItem;
 @class AVMediaSelection;
 @class AVCompositionTrack;
-
-#if TARGET_OS_TV
 @class AVDisplayCriteria;
-#endif // TARGET_OS_TV
-
 @class AVAssetInternal;
 
 NS_CLASS_AVAILABLE(10_7, 4_0)
@@ -97,13 +93,11 @@
 */
 @property (nonatomic, readonly) CGSize naturalSize NS_DEPRECATED(10_7, 10_8, 4_0, 5_0);
 
-#if TARGET_OS_TV
 /*!
  @property	preferredDisplayCriteria
  @abstract	Guides to a display mode that is optimal for playing this particular asset.
  */
-@property (nonatomic, readonly) AVDisplayCriteria *preferredDisplayCriteria API_AVAILABLE(tvos(11.2)) API_UNAVAILABLE(ios, macos, watchos);
-#endif // TARGET_OS_TV
+@property (nonatomic, readonly) AVDisplayCriteria *preferredDisplayCriteria API_AVAILABLE(tvos(11.2)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macos, watchos);
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h	2018-06-29 16:31:08.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h	2018-07-12 11:49:03.000000000 +0200
@@ -23,7 +23,7 @@
 				The value for this key should be a NSNumber.
  @discussion	By default, the highest media bitrate will be selected for download.
 */
-AVF_EXPORT NSString *const AVAssetDownloadTaskMinimumRequiredMediaBitrateKey API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, tvos, watchos);
+AVF_EXPORT NSString *const AVAssetDownloadTaskMinimumRequiredMediaBitrateKey API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, tvos, watchos);
 
 /*!
  @constant		AVAssetDownloadTaskMediaSelectionKey
@@ -31,7 +31,7 @@
 				The value for this key should be an AVMediaSelection.
  @discussion	By default, media selections for AVAssetDownloadTask will be automatically selected.
 */
-AVF_EXPORT NSString *const AVAssetDownloadTaskMediaSelectionKey API_AVAILABLE(ios(9.0)) API_PROHIBITED(macos, tvos, watchos);
+AVF_EXPORT NSString *const AVAssetDownloadTaskMediaSelectionKey API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos, tvos, watchos);
 
 /*!
  @class			AVAssetDownloadTask
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	2018-06-29 18:41:12.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	2018-07-12 06:46:36.000000000 +0200
@@ -3,7 +3,7 @@
 
 	Framework:  AVFoundation
 
-	Copyright 2017 Apple Inc. All rights reserved.
+	Copyright 2017-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -20,7 +20,7 @@
  @discussion	Certain display modes are more suitable for certain types of content.
  */
 
-API_AVAILABLE(macos(NA), ios(NA), watchos(NA), tvos(11.2))
+API_AVAILABLE(tvos(11.2)) API_UNAVAILABLE(ios) API_UNAVAILABLE(macos, watchos)
 @interface AVDisplayCriteria : NSObject <NSCopying>
 {
 @private
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-06-25 15:11:19.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-07-11 08:45:14.000000000 +0200
@@ -203,6 +203,17 @@
       MethodKind: Class
       Availability: nonswift
       AvailabilityMsg: 'use object initializers instead'
+- Name: AVCaptureSession
+  Methods:
+    - Selector: 'canAddConnection:'
+      SwiftName: 'canAddConnection(_:)'
+      MethodKind: Instance
+    - Selector: 'addConnection:'
+      SwiftName: 'addConnection(_:)'
+      MethodKind: Instance
+    - Selector: 'removeConnection:'
+      SwiftName: 'removeConnection(_:)'
+      MethodKind: Instance
 - Name: AVCaptureStillImageOutput
   Methods:
   - Selector: 'new'
@@ -2359,6 +2370,17 @@
       MethodKind: Class
       Availability: available
       NullabilityOfRet: N
+  - Name: AVCaptureSession
+    Methods:
+      - Selector: 'canAddConnection:'
+        SwiftName: 'canAdd(_:)'
+        MethodKind: Instance
+      - Selector: 'addConnection:'
+        SwiftName: 'add(_:)'
+        MethodKind: Instance
+      - Selector: 'removeConnection:'
+        SwiftName: 'remove(_:)'
+        MethodKind: Instance
   - Name: AVContentKeyRequest
     Methods:
     - Selector: 'makeStreamingContentKeyRequestDataForApp:contentIdentifier:options:completionHandler:'

```