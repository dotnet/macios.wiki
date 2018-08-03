#CoreMedia.framework
https://github.com/xamarin/xamarin-macios/pull/4567

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h	2018-07-12 05:48:35.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMFormatDescription.h	2018-07-23 00:55:02.000000000 -0400
@@ -589,6 +589,8 @@
 	@constant	kCMVideoCodecType_AppleProRes422	Apple ProRes 422 format
 	@constant	kCMVideoCodecType_AppleProRes422LT	Apple ProRes 422 LT format
 	@constant	kCMVideoCodecType_AppleProRes422Proxy	Apple ProRes 422 Proxy format
+	@constant	kCMVideoCodecType_AppleProResRAW	Apple ProRes RAW format
+	@constant	kCMVideoCodecType_AppleProResRAWHQ	Apple ProRes RAW HQ format
 */
 typedef FourCharCode CMVideoCodecType;
 #if COREMEDIA_USE_DERIVED_ENUMS_FOR_CONSTANTS
@@ -629,6 +631,9 @@
 	kCMVideoCodecType_AppleProRes422   = 'apcn',
 	kCMVideoCodecType_AppleProRes422LT = 'apcs',
 	kCMVideoCodecType_AppleProRes422Proxy = 'apco',
+
+	kCMVideoCodecType_AppleProResRAW   = 'aprn',
+	kCMVideoCodecType_AppleProResRAWHQ = 'aprh',
 };
 
 /*!

```