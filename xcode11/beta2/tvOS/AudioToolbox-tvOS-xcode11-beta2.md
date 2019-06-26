#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/6434

``` diff
diff -ruN /tmp/67513-15552/AudioToolbox.framework/Headers/CAShow.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h
--- /tmp/67513-15552/AudioToolbox.framework/Headers/CAShow.h	2019-06-17 14:08:00.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h	2019-06-13 23:50:26.000000000 -0400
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