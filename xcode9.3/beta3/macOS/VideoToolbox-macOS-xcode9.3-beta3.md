#VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/3580

``` diff
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2018-01-29 05:31:37.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2018-02-12 03:16:52.000000000 -0500
@@ -56,6 +56,7 @@
 	kVTCouldNotFindTemporalFilterErr		= -12217,
 	kVTPixelTransferNotPermittedErr			= -12218,
 	kVTColorCorrectionImageRotationFailedErr	= -12219,
+	kVTVideoDecoderRemovedErr				= -17690,
 };
 
 /*!

```