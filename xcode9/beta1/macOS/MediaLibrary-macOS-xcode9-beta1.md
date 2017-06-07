#MediaLibrary.framework
## Risi

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h	2016-09-23 16:40:45.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MediaLibrary.framework/Headers/MLMediaTypes.h	2017-05-07 04:40:36.000000000 -0400
@@ -63,6 +63,9 @@
 extern NSString* const MLPhotosSharedPhotoStreamTypeIdentifier;
 extern NSString* const MLPhotosFavoritesGroupTypeIdentifier;
 extern NSString* const MLPhotosFrontCameraGroupTypeIdentifier;
+extern NSString* const MLPhotosLivePhotosGroupTypeIdentifier NS_AVAILABLE_MAC(10_13);
+extern NSString* const MLPhotosLongExposureGroupTypeIdentifier NS_AVAILABLE_MAC(10_13);
+extern NSString* const MLPhotosAnimatedGroupTypeIdentifier NS_AVAILABLE_MAC(10_13);
 extern NSString* const MLPhotosPanoramasGroupTypeIdentifier;
 extern NSString* const MLPhotosVideosGroupTypeIdentifier;
 extern NSString* const MLPhotosSloMoGroupTypeIdentifier;

```
