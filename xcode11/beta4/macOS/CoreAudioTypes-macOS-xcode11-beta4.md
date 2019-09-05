# CoreAudioTypes.framework
https://github.com/xamarin/xamarin-macios/pull/6919

``` diff
diff -ruN /tmp/20144-16294/CoreAudioTypes.framework/Headers/AudioSessionTypes.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/AudioSessionTypes.h
--- /tmp/20144-16294/CoreAudioTypes.framework/Headers/AudioSessionTypes.h	2019-07-17 15:22:16.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreAudioTypes.framework/Headers/AudioSessionTypes.h	2019-07-11 10:41:17.000000000 -0400
@@ -9,7 +9,15 @@
 #define CoreAudioTypes_AudioSessionTypes_h
 
 #include <CoreFoundation/CFAvailability.h>
-#include <objc/NSObjCRuntime.h> // NSUInteger
+
+// Types which are binary-compatible with NS(U)Integer but without pulling in objc headers.
+#if __LP64__ || 0 || NS_BUILD_32_LIKE_64
+typedef long AVAudioInteger;
+typedef unsigned long AVAudioUInteger;
+#else
+typedef int AVAudioInteger;
+typedef unsigned int AVAudioUInteger;
+#endif
 
 /*!
     @enum    AVAudioSessionErrorCode
@@ -59,7 +67,7 @@
 	@var		AVAudioSessionErrorCodeSessionNotActive
 		The operation failed because the session is not active.
  */
-typedef CF_ENUM(NSInteger, AVAudioSessionErrorCode) {
+typedef CF_ENUM(AVAudioInteger, AVAudioSessionErrorCode) {
     AVAudioSessionErrorCodeNone = 0,
     AVAudioSessionErrorCodeMediaServicesFailed = 'msrv',   // 0x6D737276, 1836282486
     AVAudioSessionErrorCodeIsBusy = '!act',                // 0x21616374, 560030580

```