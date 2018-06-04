#VideoDecodeAcceleration.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/VideoDecodeAcceleration.framework/Headers/VDADecoder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/VideoDecodeAcceleration.framework/Headers/VDADecoder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/VideoDecodeAcceleration.framework/Headers/VDADecoder.h	2017-10-06 21:18:44.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/VideoDecodeAcceleration.framework/Headers/VDADecoder.h	2018-05-15 13:15:37.000000000 -0700
@@ -45,6 +45,8 @@
 	kVDADecoderFormatNotSupportedErr	= -12471,
 	kVDADecoderConfigurationError		= -12472,
 	kVDADecoderDecoderFailedErr			= -12473,
+	kVDADecoderParamErr			= -12474,
+	kVDADecoderAllocationFailedErr	= -12475,
 };
 
 /*!

```