#VideoToolbox.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTPixelTransferProperties.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTPixelTransferProperties.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTPixelTransferProperties.h	2018-06-14 00:57:49.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTPixelTransferProperties.h	2018-06-29 10:31:34.000000000 -0400
@@ -18,17 +18,24 @@
 
 #ifndef VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER
 #if TARGET_OS_TV
-#define VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER (__TV_OS_VERSION_MIN_REQUIRED >= 93000)
+	#if (__TV_OS_VERSION_MIN_REQUIRED >= 93000)
+		#define VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER COREMEDIA_TRUE
+	#endif
 #elif TARGET_OS_WATCH
-#define VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER 0
+	#define VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER COREMEDIA_FALSE
 #elif TARGET_OS_IPHONE
-#define VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER (__IPHONE_OS_VERSION_MIN_REQUIRED >= 93000)
+	#if (__IPHONE_OS_VERSION_MIN_REQUIRED >= 93000)
+		#define VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER COREMEDIA_TRUE
+	#endif
 #elif TARGET_OS_MAC
-#define VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER (__MAC_OS_X_VERSION_MIN_REQUIRED >= 1080)
-#else
-#define VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER 0
+	#if (__MAC_OS_X_VERSION_MIN_REQUIRED >= 1080)
+		#define VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER COREMEDIA_TRUE
+	#endif
 #endif
 #endif
+#ifndef VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER
+	#define VT_SUPPORT_COLORSYNC_PIXEL_TRANSFER COREMEDIA_FALSE
+#endif
 
 #if defined(__cplusplus)
 extern "C"
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTVideoEncoderList.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTVideoEncoderList.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTVideoEncoderList.h	2018-06-14 00:57:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTVideoEncoderList.h	2018-06-29 12:41:29.000000000 -0400
@@ -53,8 +53,8 @@
 		int32_t						height,
 		CMVideoCodecType			codecType,
 		CM_NULLABLE CFDictionaryRef	encoderSpecification,
-		CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CFStringRef		* CM_NULLABLE outEncoderID,
-		CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CFDictionaryRef	* CM_NULLABLE outSupportedProperties ) API_AVAILABLE(macosx(10.13), ios(11.0), tvos(11.0));
+		CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CFStringRef		* CM_NULLABLE encoderIDOut,
+		CM_RETURNS_RETAINED_PARAMETER CM_NULLABLE CFDictionaryRef	* CM_NULLABLE supportedPropertiesOut ) API_AVAILABLE(macosx(10.13), ios(11.0), tvos(11.0));
 	
 #pragma pack(pop)
 
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes	2018-06-14 00:46:24.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VideoToolbox.apinotes	2018-06-27 23:36:46.000000000 -0400
@@ -75,6 +75,23 @@
   - Name: VTPixelTransferSessionTransferImage
     SwiftName: "VTPixelTransferSessionTransferImage(_:from:to:)"
 
+  - Name: VTSessionCopySupportedPropertyDictionary
+    SwiftName: "VTSessionCopySupportedPropertyDictionary(_:supportedPropertyDictionaryOut:)"
+  - Name: VTSessionSetProperty
+    SwiftName: "VTSessionSetProperty(_:key:value:)"
+  - Name: VTSessionCopyProperty
+    SwiftName: "VTSessionCopyProperty(_:key:allocator:valueOut:)"
+  - Name: VTSessionSetProperties
+    SwiftName: "VTSessionSetProperties(_:propertyDictionary:)"
+  - Name: VTSessionCopySerializableProperties
+    SwiftName: "VTSessionCopySerializableProperties(_:allocator:dictionaryOut:)"
+
+  - Name: VTCreateCGImageFromCVPixelBuffer
+    SwiftName: "VTCreateCGImageFromCVPixelBuffer(_:options:imageOut:)"
+
+  - Name: VTCopySupportedPropertyDictionaryForEncoder
+    SwiftName: "VTCopySupportedPropertyDictionaryForEncoder(width:height:codecType:encoderSpecification:encoderIDOut:supportedPropertiesOut:)"
+
 SwiftVersions:
   - Version: 4
     Functions:
@@ -157,3 +174,20 @@
         SwiftName: "VTPixelTransferSessionGetTypeID()"
       - Name: VTPixelTransferSessionTransferImage
         SwiftName: "VTPixelTransferSessionTransferImage(_:_:_:)"
+
+      - Name: VTSessionCopySupportedPropertyDictionary
+        SwiftName: "VTSessionCopySupportedPropertyDictionary(_:_:)"
+      - Name: VTSessionSetProperty
+        SwiftName: "VTSessionSetProperty(_:_:_:)"
+      - Name: VTSessionCopyProperty
+        SwiftName: "VTSessionCopyProperty(_:_:_:_:)"
+      - Name: VTSessionSetProperties
+        SwiftName: "VTSessionSetProperties(_:_:)"
+      - Name: VTSessionCopySerializableProperties
+        SwiftName: "VTSessionCopySerializableProperties(_:_:_:)"
+
+      - Name: VTCreateCGImageFromCVPixelBuffer
+        SwiftName: "VTCreateCGImageFromCVPixelBuffer(_:_:_:)"
+
+      - Name: VTCopySupportedPropertyDictionaryForEncoder
+        SwiftName: "VTCopySupportedPropertyDictionaryForEncoder(_:_:_:_:_:_:)"

```