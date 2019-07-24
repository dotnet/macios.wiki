#VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/6645

``` diff
diff -ruN /tmp/92554-22398/VideoToolbox.framework/Headers/VTCompressionProperties.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h
--- /tmp/92554-22398/VideoToolbox.framework/Headers/VTCompressionProperties.h	2019-07-02 15:16:23.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h	2019-06-25 07:39:14.000000000 -0400
@@ -452,7 +452,6 @@
 
 
 #pragma mark Hardware acceleration
-// hardware acceleration is default behavior on iOS.  no opt-in required.
 #if !TARGET_OS_IPHONE
 /*!
 	@constant	kVTVideoEncoderSpecification_EnableHardwareAcceleratedVideoEncoder
@@ -461,12 +460,11 @@
 		kCFBooleanFalse, hardware encode will never be used.
 	@discussion
 		This key is set in the encoderSpecification passed in to VTCompressionSessionCreate.  Set it
-		to kCFBooleanTrue to allow hardware accelerated encode.  To specifically prevent hardware encode,
+		to kCFBooleanTrue to allow hardware accelerated encode.  To prevent hardware encode,
 		this property can be set to kCFBooleanFalse.
-		This is useful for clients doing realtime encode operations to allow the VideoToolbox
-		to choose the optimal encode path.
+ 		In MacOS 10.15 and later, hardware encode is enabled in VTCompressionSessions by default.
 */
-VT_EXPORT const CFStringRef kVTVideoEncoderSpecification_EnableHardwareAcceleratedVideoEncoder API_AVAILABLE(macosx(10.9), ios(8.0), tvos(10.2)); // CFBoolean, Optional
+VT_EXPORT const CFStringRef kVTVideoEncoderSpecification_EnableHardwareAcceleratedVideoEncoder API_AVAILABLE(macosx(10.9), ios(8.0), tvos(10.2)); // CFBoolean, Optional, true by default
 
 /*!
 	@constant	kVTVideoEncoderSpecification_RequireHardwareAcceleratedVideoEncoder
diff -ruN /tmp/92554-22398/VideoToolbox.framework/Headers/VTDecompressionProperties.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h
--- /tmp/92554-22398/VideoToolbox.framework/Headers/VTDecompressionProperties.h	2019-07-02 15:16:23.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h	2019-06-25 07:39:14.000000000 -0400
@@ -137,7 +137,6 @@
 VT_EXPORT const CFStringRef kVTDecompressionPropertyKey_ContentHasInterframeDependencies API_AVAILABLE(macosx(10.8), ios(8.0), tvos(10.2)); // Read-only, CFBoolean
 
 #pragma mark Hardware acceleration
-// hardware acceleration is default behavior on iOS.  no opt-in required.
 #if !TARGET_OS_IPHONE
 /*!
 	@constant	kVTVideoDecoderSpecification_EnableHardwareAcceleratedVideoDecoder
@@ -146,12 +145,11 @@
 		kCFBooleanFalse, hardware decode will never be used.
 	@discussion
 		This key is set in the decoderSpecification passed in to VTDecompressionSessionCreate.  Set it
-		to kCFBooleanTrue to allow hardware accelerated decode.  To specifically prevent hardware decode,
+		to kCFBooleanTrue to allow hardware accelerated decode.  To  prevent hardware decode,
 		this property can be set to kCFBooleanFalse.
-		This is useful for clients doing realtime decode operations to allow the VideoToolbox
-		to choose the optimal decode path.
+		In MacOS 10.15 and later, hardware decode is enabled in VTDecompressionSessions by default.
 */
-VT_EXPORT const CFStringRef kVTVideoDecoderSpecification_EnableHardwareAcceleratedVideoDecoder API_AVAILABLE(macosx(10.9), ios(8.0), tvos(10.2)); // CFBoolean, Optional
+VT_EXPORT const CFStringRef kVTVideoDecoderSpecification_EnableHardwareAcceleratedVideoDecoder API_AVAILABLE(macosx(10.9), ios(8.0), tvos(10.2)); // CFBoolean, Optional, true by default
 
 /*!
 	@constant	kVTVideoDecoderSpecification_RequireHardwareAcceleratedVideoDecoder

```