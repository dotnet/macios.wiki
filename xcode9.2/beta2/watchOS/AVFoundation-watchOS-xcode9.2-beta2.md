#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h
--- /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	2017-10-26 01:28:51.000000000 -0400
+++ /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	2017-10-30 02:50:28.000000000 -0400
@@ -20,7 +20,7 @@
  @discussion	Certain display modes are more suitable for certain types of content.
  */
 
-NS_CLASS_AVAILABLE_IOS(11_2) __IOS_PROHIBITED
+API_AVAILABLE(macos(NA), ios(NA), watchos(NA), tvos(11.2))
 @interface AVDisplayCriteria : NSObject <NSCopying>
 {
 @private
diff -ruN /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h
--- /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2017-10-26 01:28:48.000000000 -0400
+++ /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2017-10-30 02:50:26.000000000 -0400
@@ -103,3 +103,6 @@
 #import <AVFoundation/AVVideoComposition.h>
 #import <AVFoundation/AVVideoSettings.h>
 #endif
+#if TARGET_OS_TV
+#import <AVFoundation/AVDisplayCriteria.h>
+#endif

```