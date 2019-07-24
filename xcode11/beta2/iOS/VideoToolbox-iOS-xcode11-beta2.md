#VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/6645

``` diff
diff -ruN /tmp/59035-583/VideoToolbox.framework/Headers/VTCompressionProperties.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h
--- /tmp/59035-583/VideoToolbox.framework/Headers/VTCompressionProperties.h	2019-06-17 14:07:07.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTCompressionProperties.h	2019-06-13 23:52:09.000000000 -0400
@@ -522,6 +522,15 @@
 */
 VT_EXPORT const CFStringRef kVTVideoEncoderSpecification_PreferredEncoderGPURegistryID API_AVAILABLE(macosx(10.14)); // CFNumber, Optional
 
+/*!
+	@constant	kVTCompressionPropertyKey_UsingGPURegistryID
+	@abstract
+	returns CFNumber indicating the gpu registryID of the encoder that was selected.  NULL indicates a built-in encoder or software encode was used.
+	@discussion
+		You can query this property using VTSessionCopyProperty after building a VTCompressionSession to find out which GPU the encoder is using.
+		If a encoder based on a built-in GPU was used it will return NULL.  If a software encoder is used, it will return NULL
+*/
+VT_EXPORT const CFStringRef kVTCompressionPropertyKey_UsingGPURegistryID API_AVAILABLE(macosx(10.15)) ; // CFNumberRef, Read;
 
 #pragma mark Per-frame configuration
 	
diff -ruN /tmp/59035-583/VideoToolbox.framework/Headers/VTDecompressionProperties.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h
--- /tmp/59035-583/VideoToolbox.framework/Headers/VTDecompressionProperties.h	2019-06-17 14:07:07.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTDecompressionProperties.h	2019-06-08 18:08:16.000000000 -0400
@@ -415,6 +415,17 @@
 */
 VT_EXPORT const CFStringRef kVTVideoDecoderSpecification_PreferredDecoderGPURegistryID API_AVAILABLE(macosx(10.13)); // CFNumber, Optional
 
+/*!
+	@constant	kVTDecompressionPropertyKey_UsingGPURegistryID
+	@abstract
+		returns CFNumber indicating the gpu registryID of the decoder that was selected.  NULL indicates a built-in decoder or software decode was used.
+	@discussion
+		You can query this property using VTSessionCopyProperty after building a VTDecompressionSession to find out which GPU the decoder is using.
+		If a decoder based on a built-in GPU was used it will return NULL.  If a software decoder is used, it will return NULL
+*/
+VT_EXPORT const CFStringRef kVTDecompressionPropertyKey_UsingGPURegistryID API_AVAILABLE(macosx(10.15)) ; // CFNumberRef, Read;
+
+
 	
 CM_ASSUME_NONNULL_END
 

```