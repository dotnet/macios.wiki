#ScreenTime.framework

``` diff
diff -ruN /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h /Applications/Xcode_14.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h
--- /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h	2023-02-12 14:12:42
+++ /Applications/Xcode_14.3.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h	2023-02-25 10:25:03
@@ -40,7 +40,7 @@
 /// stops playing video.
 ///
 /// - Important: Set this value to `NO` prior to changing
-/// ``STWebpageController/URL`` if the new webpage at that URL stops currently
+/// ``ScreenTime/STWebpageController/URL`` if the new webpage at that URL stops currently
 /// playing media and won’t immediately start playing new media.
 @property (nonatomic) BOOL URLIsPlayingVideo NS_SWIFT_NAME(urlIsPlayingVideo);
 
@@ -51,7 +51,7 @@
 /// stops displaying a Picture in Picture window.
 ///
 /// - Important: Set this value to `NO` prior to changing
-/// ``STWebpageController/URL`` if the new webpage at that URL ends all
+/// ``ScreenTime/STWebpageController/URL`` if the new webpage at that URL ends all
 /// currently displayed Picture in Picture windows, and won’t immediately
 /// display a new one.
 @property (nonatomic) BOOL URLIsPictureInPicture NS_SWIFT_NAME(urlIsPictureInPicture);

```