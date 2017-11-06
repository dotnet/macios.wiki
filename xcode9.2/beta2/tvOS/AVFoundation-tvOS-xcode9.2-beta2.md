#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h
--- /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h	2017-10-26 00:15:29.000000000 -0400
+++ /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h	2017-10-30 03:11:29.000000000 -0400
@@ -54,9 +54,9 @@
 @class AVMediaSelection;
 @class AVCompositionTrack;
 
-#if TARGET_OS_IPHONE
+#if TARGET_OS_TV
 @class AVDisplayCriteria;
-#endif // TARGET_OS_IPHONE
+#endif // TARGET_OS_TV
 
 @class AVAssetInternal;
 
@@ -97,13 +97,13 @@
 */
 @property (nonatomic, readonly) CGSize naturalSize NS_DEPRECATED(10_7, 10_8, 4_0, 5_0);
 
-#if TARGET_OS_IPHONE
+#if TARGET_OS_TV
 /*!
  @property	preferredDisplayCriteria
  @abstract	Guides to a display mode that is optimal for playing this particular asset.
  */
 @property (nonatomic, readonly) AVDisplayCriteria *preferredDisplayCriteria API_AVAILABLE(tvos(11.2)) API_UNAVAILABLE(ios, macos, watchos);
-#endif // TARGET_OS_IPHONE
+#endif // TARGET_OS_TV
 
 @end
 
diff -ruN /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h
--- /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	2017-10-25 23:15:24.000000000 -0400
+++ /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	2017-10-30 02:07:26.000000000 -0400
@@ -20,7 +20,7 @@
  @discussion	Certain display modes are more suitable for certain types of content.
  */
 
-NS_CLASS_AVAILABLE_IOS(11_2) __IOS_PROHIBITED
+API_AVAILABLE(macos(NA), ios(NA), watchos(NA), tvos(11.2))
 @interface AVDisplayCriteria : NSObject <NSCopying>
 {
 @private
diff -ruN /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h
--- /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2017-10-25 23:15:19.000000000 -0400
+++ /Applications/Xcode92-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2017-10-30 02:07:24.000000000 -0400
@@ -103,3 +103,6 @@
 #import <AVFoundation/AVVideoComposition.h>
 #import <AVFoundation/AVVideoSettings.h>
 #endif
+#if TARGET_OS_TV
+#import <AVFoundation/AVDisplayCriteria.h>
+#endif

```