#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/6434

``` diff
diff -ruN /tmp/62023-8627/AudioToolbox.framework/Headers/CAShow.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h
--- /tmp/62023-8627/AudioToolbox.framework/Headers/CAShow.h	2019-06-17 14:07:42.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h	2019-06-11 01:11:24.000000000 -0400
@@ -10,8 +10,11 @@
 #define AudioToolbox_CAShow_h
 
 #include <Availability.h>
+#include <CoreFoundation/CFBase.h>
 #include <os/base.h>
 
+CF_ASSUME_NONNULL_BEGIN
+
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -28,6 +31,8 @@
 }
 #endif
 
+CF_ASSUME_NONNULL_END
+
 #endif /* AudioToolbox_CAShow_h */
 #else
 #include <AudioToolboxCore/CAShow.h>

```