#iAd.framework
https://github.com/xamarin/xamarin-macios/pull/4425


``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADCommonDefinitions.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADCommonDefinitions.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADCommonDefinitions.h	2018-05-31 04:40:46.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADCommonDefinitions.h	2018-06-14 08:49:47.000000000 -0400
@@ -23,13 +23,4 @@
 #define IS_IPHONE_6P_OR_7P_OR_8P (IS_IPHONE && SCREEN_MAX_LENGTH == 736.0)
 #define IS_IPHONE_X (IS_IPHONE && SCREEN_MAX_LENGTH == 812.0)
 
-static CGRect currentWindowBounds() {
-    // keyWindow will return the Medusa window size if Medusa is enabled
-    CGRect bounds = [UIApplication sharedApplication].keyWindow.bounds;
-    if (CGRectIsEmpty(bounds)) {
-        bounds = [UIScreen mainScreen].bounds;
-    }
-    return bounds;
-}
-
 #endif /* ADCommonDefinitions_h */

```