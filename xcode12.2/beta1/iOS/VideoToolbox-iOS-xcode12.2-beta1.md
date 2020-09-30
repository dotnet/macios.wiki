#VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/9748

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2020-08-21 12:54:13.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2020-09-13 14:48:05.000000000 -0400
@@ -58,6 +58,8 @@
 	kVTColorCorrectionImageRotationFailedErr	= -12219,
 	kVTVideoDecoderRemovedErr				= -17690,
 	kVTSessionMalfunctionErr				= -17691,
+	kVTVideoDecoderNeedsRosettaErr			= -17692,
+	kVTVideoEncoderNeedsRosettaErr			= -17693,
 };
 
 /*!

```