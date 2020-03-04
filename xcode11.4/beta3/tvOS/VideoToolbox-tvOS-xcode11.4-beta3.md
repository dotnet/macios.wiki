#VideoToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/8043

``` diff
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2020-02-13 14:33:30.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoToolbox.framework/Headers/VTErrors.h	2020-02-28 05:31:53.000000000 -0500
@@ -57,6 +57,7 @@
 	kVTPixelTransferNotPermittedErr			= -12218,
 	kVTColorCorrectionImageRotationFailedErr	= -12219,
 	kVTVideoDecoderRemovedErr				= -17690,
+	kVTSessionMalfunctionErr				= -17691,
 };
 
 /*!

```