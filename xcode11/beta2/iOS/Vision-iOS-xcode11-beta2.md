#Vision.framework
https://github.com/xamarin/xamarin-macios/pull/6837
``` diff
diff -ruN /tmp/59035-583/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h
--- /tmp/59035-583/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h	2019-06-17 14:07:02.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNDetectFaceCaptureQualityRequest.h	2019-06-14 04:57:16.000000000 -0400
@@ -27,8 +27,5 @@
 API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))
 static const NSUInteger VNDetectFaceCaptureQualityRequestRevision1 = 1;
 
-API_DEPRECATED_WITH_REPLACEMENT("Use VNDetectFaceCaptureQualityRequestRevision1 instead", macos(10.15, 10.15), ios(13.0, 13.0), tvos(13.0, 13.0))
-static const NSUInteger VNDetectFaceQualityRequestRevision1 = 1;
-
 
 NS_ASSUME_NONNULL_END

```