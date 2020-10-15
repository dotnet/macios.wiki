# VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/9884

``` diff
diff -ruN /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h
--- /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h	2020-09-09 11:30:33.000000000 -0400
+++ /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h	2020-09-30 21:19:17.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  VideoToolbox
 	
-	Copyright 2007-2018 Apple Inc. All rights reserved.
+	Copyright 2007-2020 Apple Inc. All rights reserved.
 	
 	Standard Video Toolbox compression properties.
 */
@@ -791,6 +791,19 @@
 */
 VT_EXPORT const CFStringRef kVTCompressionPropertyKey_EncoderID API_AVAILABLE(macosx(10.13), ios(11.0), tvos(11.0)); // CFStringRef
 
+/*!
+	@constant	kVTCompressionPropertyKey_PreserveDynamicHDRMetadata
+	@abstract
+		Controls whether or not to preserve any dynamic HDR metadata on the input pixel buffer
+	@discussion
+		If set to false, and kVTCompressionPropertyKey_HDRMetadataInsertionMode is not
+		kVTHDRMetadataInsertionMode_None, then VTCompressionSession will generate the
+		dynamic HDR metadata for the pixel buffer, if the HDR format is supported.
+*/
+VT_EXPORT const CFStringRef kVTCompressionPropertyKey_PreserveDynamicHDRMetadata // CFBoolean, Write, Optional
+							API_AVAILABLE(macosx(11.0), ios(14.0), tvos(14.0));
+
+
 	
 CM_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h
--- /Applications/Xcode_12.0.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h	2020-08-10 13:40:17.000000000 -0400
+++ /Applications/Xcode_12.1.0-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h	2020-09-30 21:17:17.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  VideoToolbox
  
-	Copyright © 2007-2018 Apple Inc. All rights reserved.
+	Copyright © 2007-2020 Apple Inc. All rights reserved.
   
 	Standard Video Toolbox decompression properties.
 */
@@ -423,6 +423,15 @@
 */
 VT_EXPORT const CFStringRef kVTDecompressionPropertyKey_UsingGPURegistryID API_AVAILABLE(macosx(10.15)) ; // CFNumberRef, Read;
 
+/*!
+	@constant    kVTDecompressionPropertyKey_PropagatePerFrameHDRDisplayMetadata
+	@abstract
+		This controls whether or not to propagate any per frame HDR
+		display metadata from the input compressed bitstream to the output pixel buffer.
+	@discussion
+*/
+VT_EXPORT const CFStringRef kVTDecompressionPropertyKey_PropagatePerFrameHDRDisplayMetadata API_AVAILABLE(macosx(11.0), ios(14.0), tvos(14.0)); // Read/write, CFBoolean, Optional, default is kCFBooleanTrue
+
 
 	
 CM_ASSUME_NONNULL_END

```