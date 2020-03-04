#VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/8043

``` diff
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2020-02-09 08:38:50.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2020-02-26 01:28:42.000000000 -0500
@@ -57,6 +57,7 @@
 	kVTPixelTransferNotPermittedErr			= -12218,
 	kVTColorCorrectionImageRotationFailedErr	= -12219,
 	kVTVideoDecoderRemovedErr				= -17690,
+	kVTSessionMalfunctionErr				= -17691,
 };
 
 /*!

```