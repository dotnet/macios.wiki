# iAd.framework
https://github.com/xamarin/xamarin-macios/pull/6780

``` diff
diff -ruN /tmp/13627-3954/iAd.framework/Headers/ADBannerView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h
--- /tmp/13627-3954/iAd.framework/Headers/ADBannerView.h	2019-07-29 14:46:32.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h	2019-07-25 17:46:25.000000000 -0400
@@ -262,8 +262,7 @@
 
 @end
 
-NS_DEPRECATED(14_0, 14_0, 12_0, 13_0)
+NS_DEPRECATED(10_14, 10_14, 12_0, 13_0)
 CGSize ADClampedBannerSize(CGSize size);
 
 NS_ASSUME_NONNULL_END
-
diff -ruN /tmp/13627-3954/iAd.framework/Headers/ADClient.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h
--- /tmp/13627-3954/iAd.framework/Headers/ADClient.h	2019-07-29 14:46:32.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2019-07-25 17:46:25.000000000 -0400
@@ -10,30 +10,17 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(14_0, 7_1) @interface ADClient : NSObject
-
-/*!
- * @method sharedClient
- *
- * @return
- * The shared singleton instance of ADClient.
- *
- * @discussion
- * ADClient is a singleton object.
- */
-+ (ADClient *)sharedClient API_AVAILABLE(macos(14.0), ios(7.1));
-
 /*!
  * @const ADClientErrorDomain
  *
  * @discussion
- * Error domain for NSErrors passed to the completionHandler as a 
+ * Error domain for NSErrors passed to the completionHandler as a
  * result of calling:
  *
  *   • -[[ADClient SharedClient] requestAttributionDetailsWithBlock]
  *
  */
-extern NSString * const ADClientErrorDomain;
+extern NSString * const ADClientErrorDomain NS_AVAILABLE(10_14, 7_1);
 
 /*!
  * @enum ADClientError
@@ -62,7 +49,20 @@
     ADClientErrorLimitAdTracking = 1,
     ADClientErrorMissingData = 2,
     ADClientErrorCorruptResponse = 3
-} API_AVAILABLE(macos(10.14), ios(7.1));
+} NS_ENUM_AVAILABLE(10_14, 7_1);
+
+NS_CLASS_AVAILABLE(10_14, 7_1) @interface ADClient : NSObject
+
+/*!
+ * @method sharedClient
+ *
+ * @return
+ * The shared singleton instance of ADClient.
+ *
+ * @discussion
+ * ADClient is a singleton object.
+ */
++ (ADClient *)sharedClient NS_AVAILABLE(10_14, 7_1);
 
 /*!
  * @method determineAppInstallationAttributionWithCompletionHandler:
@@ -113,7 +113,7 @@
  * Provides a way for an app to determine when an iAd was shown to the user
  * which resulted in the user's purchase of the app.
  */
-- (void)requestAttributionDetailsWithBlock:(void (^)(NSDictionary<NSString *, NSObject *> * _Nullable attributionDetails, NSError * _Nullable error))completionHandler API_AVAILABLE(macos(14.0), ios(9.0));
+- (void)requestAttributionDetailsWithBlock:(void (^)(NSDictionary<NSString *, NSObject *> * _Nullable attributionDetails, NSError * _Nullable error))completionHandler NS_AVAILABLE(10_14, 9_0);
 
 /*!
  * @method addClientToSegments:replaceExisting:
diff -ruN /tmp/13627-3954/iAd.framework/Headers/ADCommonDefinitions.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADCommonDefinitions.h
--- /tmp/13627-3954/iAd.framework/Headers/ADCommonDefinitions.h	2019-07-29 14:46:32.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADCommonDefinitions.h	2019-07-25 17:47:38.000000000 -0400
@@ -8,6 +8,14 @@
 #ifndef ADCommonDefinitions_h
 #define ADCommonDefinitions_h
 
+#import <Availability.h>
+
+#pragma warning "ADCommonDefinitions.h is deprecated and will be removed in a future release. Do not include this header."
+
+#if TARGET_OS_IOS && !TARGET_OS_MACCATALYST && (__IPHONE_OS_VERSION_MAX_ALLOWED <= __IPHONE_13_0)
+
+#import <UIKit/UIKit.h>
+
 #define IS_IPAD (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPad)
 #define IS_IPHONE (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPhone)
 #define IS_RETINA ([[UIScreen mainScreen] scale] >= 2.0)
@@ -23,4 +31,6 @@
 #define IS_IPHONE_6P_OR_7P_OR_8P (IS_IPHONE && SCREEN_MAX_LENGTH == 736.0)
 #define IS_IPHONE_X (IS_IPHONE && SCREEN_MAX_LENGTH == 812.0)
 
+#endif /* TARGET_OS_IOS ... */
+
 #endif /* ADCommonDefinitions_h */
diff -ruN /tmp/13627-3954/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h
--- /tmp/13627-3954/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h	2019-07-29 14:46:32.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h	2019-07-25 17:46:25.000000000 -0400
@@ -9,7 +9,7 @@
 #if TARGET_OS_IOS
 #import <AVKit/AVPlayerViewController.h>
 
-NS_CLASS_DEPRECATED(14_0, 14_0, 8_0, 13_0) @interface AVPlayerViewController (iAdPreroll)
+NS_CLASS_DEPRECATED(10_14, 10_14, 8_0, 13_0) @interface AVPlayerViewController (iAdPreroll)
 
 NS_ASSUME_NONNULL_BEGIN
 

```