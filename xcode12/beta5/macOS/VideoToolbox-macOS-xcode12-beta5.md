#VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/9457
##mandel

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2020-07-30 04:40:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2020-08-13 09:33:06.000000000 -0400
@@ -58,6 +58,8 @@
 	kVTColorCorrectionImageRotationFailedErr	= -12219,
 	kVTVideoDecoderRemovedErr				= -17690,
 	kVTSessionMalfunctionErr				= -17691,
+	kVTVideoDecoderNeedsRosettaErr			= -17692,
+	kVTVideoEncoderNeedsRosettaErr			= -17693,
 };
 
 /*!

```