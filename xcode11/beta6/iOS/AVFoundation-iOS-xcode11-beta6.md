#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/6852

``` diff
diff -ruN /tmp/91619-30413/AVFoundation.framework/Headers/AVCaptureDevice.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h
--- /tmp/91619-30413/AVFoundation.framework/Headers/AVCaptureDevice.h	2019-08-19 19:25:24.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2019-08-06 20:59:26.000000000 -0400
@@ -1143,6 +1143,34 @@
 @end
 
 
+@interface AVCaptureDevice (AVCaptureDeviceToneMapping)
+
+/*!
+ @property globalToneMappingEnabled
+ @abstract
+    Indicates whether the receiver should use global tone mapping.
+ 
+ @discussion
+    Tone mapping is a technique used by the device to map the pixel levels in high dynamic range images to a more limited dynamic range (such as 16 bit to 8 bit), while still retaining as close an appearance as possible. Normally the device employs adaptive, local tone curves to preserve highest image quality and adapt quickly to changing lighting conditions.
+ 
+    This property indicates to the receiver to use a global tone map. If set to YES, the tone map is adjusted dynamically depending on the current scene and the same tone map is applied to all pixels in an image. If set to its default value of NO, different tone maps may be applied to different pixels in an image.
+ 
+    globalToneMappingEnabled may only be set to YES if the receiver's activeFormat.isGlobalToneMappingSupported property returns YES, otherwise an NSGenericException is thrown. Setting globalToneMappingEnabled throws an NSGenericException if called without first obtaining exclusive access to the receiver using lockForConfiguration:.
+ 
+    When global tone mapping is enabled, an AVCapturePhotoOutput connected to the AVCaptureDeviceInput’s session disables all forms of still image fusion, resulting in still images with no automatic stabilization applied.
+ 
+    The receiver’s globalToneMappingEnabled resets to its default value of NO under the following conditions:
+     - The receiver’s activeFormat changes
+     - The receiver’s AVCaptureDeviceInput’s session’s sessionPreset changes
+     - The receiver’s AVCaptureDeviceInput is added to a session
+ 
+    Clients can observe automatic changes to the receiver's globalToneMappingEnabled by key value observing this property.
+ */
+@property(nonatomic, getter=isGlobalToneMappingEnabled) BOOL globalToneMappingEnabled API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos);
+
+@end
+
+
 /*!
  @enum AVCaptureWhiteBalanceMode
  @abstract
@@ -2076,6 +2104,16 @@
 @property(nonatomic, readonly) float maxISO API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos);
 
 /*!
+ @property globalToneMappingSupported
+ @abstract
+    A property indicating whether the format supports global tone mapping.
+ 
+ @discussion
+    globalToneMappingSupported is a BOOL indicating whether the format supports global tone mapping. See AVCaptureDevice's globalToneMappingEnabled property.
+ */
+@property(nonatomic, readonly, getter=isGlobalToneMappingSupported) BOOL globalToneMappingSupported API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos);
+
+/*!
  @property videoHDRSupported
  @abstract
     A property indicating whether the format supports high dynamic range streaming.
diff -ruN /tmp/91619-30413/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /tmp/91619-30413/AVFoundation.framework/Headers/AVFoundation.apinotes	2019-07-21 22:50:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2019-07-31 02:55:37.000000000 -0400
@@ -2484,34 +2484,6 @@
       PropertyKind: Instance
       Type: 'NSArray<NSString *> *'
       Nullability: O
-  Enumerators:
-  # AVAudioSession Error Codes
-  - Name: AVAudioSessionErrorCodeNone
-    SwiftName: codeNone
-  - Name: AVAudioSessionErrorCodeMediaServicesFailed
-    SwiftName: codeMediaServicesFailed
-  - Name: AVAudioSessionErrorCodeIsBusy
-    SwiftName: codeIsBusy
-  - Name: AVAudioSessionErrorCodeIncompatibleCategory
-    SwiftName: codeIncompatibleCategory
-  - Name: AVAudioSessionErrorCodeCannotInterruptOthers
-    SwiftName: codeCannotInterruptOthers
-  - Name: AVAudioSessionErrorCodeMissingEntitlement
-    SwiftName: codeMissingEntitlement
-  - Name: AVAudioSessionErrorCodeSiriIsRecording
-    SwiftName: codeSiriIsRecording
-  - Name: AVAudioSessionErrorCodeCannotStartPlaying
-    SwiftName: codeCannotStartPlaying
-  - Name: AVAudioSessionErrorCodeCannotStartRecording
-    SwiftName: codeCannotStartRecording
-  - Name: AVAudioSessionErrorCodeBadParam
-    SwiftName: codeBadParam
-  - Name: AVAudioSessionErrorCodeInsufficientPriority
-    SwiftName: insufficientPriority
-  - Name: AVAudioSessionErrorCodeResourceNotAvailable
-    SwiftName: codeResourceNotAvailable
-  - Name: AVAudioSessionErrorCodeUnspecified
-    SwiftName: codeUnspecified
   Tags:
   - Name: AVAssetExportSessionStatus
     SwiftName: AVAssetExportSessionStatus
@@ -2524,8 +2496,6 @@
 # AVAudioSession Options and Enums
   - Name: AVAudioSessionCategoryOptions
     SwiftName: AVAudioSessionCategoryOptions
-  - Name: AVAudioSessionErrorCode
-    SwiftName: AVAudioSessionErrorCode
   - Name: AVAudioSessionInterruptionOptions
     SwiftName: AVAudioSessionInterruptionOptions
   - Name: AVAudioSessionInterruptionType

```