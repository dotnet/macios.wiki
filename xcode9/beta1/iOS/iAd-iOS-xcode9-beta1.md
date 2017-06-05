#iAd.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h	2017-02-19 21:57:53.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h	2017-05-28 01:30:48.000000000 -0400
@@ -7,6 +7,8 @@
 
 #import <UIKit/UIKit.h>
 
+NS_ASSUME_NONNULL_BEGIN
+
 /*!
  * @const ADErrorDomain
  *
@@ -129,7 +131,7 @@
  * Initialize the view with a specific ad type. The ad type cannot be changed
  * after initialization.
  */
-- (instancetype)initWithAdType:(ADAdType)type NS_AVAILABLE_IOS(6_0);
+- (nullable instancetype)initWithAdType:(ADAdType)type NS_AVAILABLE_IOS(6_0);
 
 /*!
  * @property adType
@@ -150,7 +152,7 @@
  * On iOS 5 and later, this property is a weak reference and cannot be used with
  * objects that modify the behavior of release or retain.
  */
-@property (nonatomic, weak) id<ADBannerViewDelegate> delegate;
+@property (nullable, nonatomic, weak) id<ADBannerViewDelegate> delegate;
 
 /*!
  * @property bannerLoaded
@@ -183,7 +185,7 @@
  * @discussion
  * Reserved for future use.
  */
-@property (nonatomic, copy) NSString *advertisingSection;
+@property (nullable, nonatomic, copy) NSString *advertisingSection;
 
 @end
 
@@ -253,3 +255,6 @@
 - (void)bannerViewActionDidFinish:(ADBannerView *)banner;
 
 @end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView_Deprecated.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView_Deprecated.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView_Deprecated.h	2016-09-30 01:23:01.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView_Deprecated.h	2017-05-28 01:30:48.000000000 -0400
@@ -7,6 +7,8 @@
 
 #import <iAd/ADBannerView.h>
 
+NS_ASSUME_NONNULL_BEGIN
+
 /*!
  * @category ADBannerView (Deprecated)
  *
@@ -26,9 +28,9 @@
  */
 @interface ADBannerView (Deprecated)
 
-@property (nonatomic, copy) NSSet *requiredContentSizeIdentifiers NS_DEPRECATED_IOS(4_0, 6_0);
+@property (nullable, nonatomic, copy) NSSet *requiredContentSizeIdentifiers NS_DEPRECATED_IOS(4_0, 6_0);
 
-@property (nonatomic, copy) NSString *currentContentSizeIdentifier NS_DEPRECATED_IOS(4_0, 6_0);
+@property (nullable, nonatomic, copy) NSString *currentContentSizeIdentifier NS_DEPRECATED_IOS(4_0, 6_0);
 
 + (CGSize)sizeFromBannerContentSizeIdentifier:(NSString *)contentSizeIdentifier NS_DEPRECATED_IOS(4_0, 6_0);
 
@@ -38,3 +40,5 @@
 extern NSString * const ADBannerContentSizeIdentifier480x32 NS_DEPRECATED_IOS(4_0, 4_2);
 extern NSString * const ADBannerContentSizeIdentifierPortrait NS_DEPRECATED_IOS(4_2, 6_0);
 extern NSString * const ADBannerContentSizeIdentifierLandscape NS_DEPRECATED_IOS(4_2, 6_0);
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2016-05-03 18:21:25.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2017-05-28 01:30:48.000000000 -0400
@@ -8,6 +8,8 @@
 
 #import <Foundation/Foundation.h>
 
+NS_ASSUME_NONNULL_BEGIN
+
 NS_CLASS_AVAILABLE_IOS(7_1) @interface ADClient : NSObject
 
 /*!
@@ -85,7 +87,7 @@
  * Provides a way for an app to determine when an iAd was shown to the user
  * which resulted in the user's purchase of the app.
  */
-- (void)lookupAdConversionDetails:(void (^)(NSDate *appPurchaseDate, NSDate *iAdImpressionDate))completionHandler NS_DEPRECATED_IOS(8_0, 9_0, "Use requestAttributionDetailsWithBlock instead.");
+- (void)lookupAdConversionDetails:(void (^)(NSDate *appPurchaseDate, NSDate * _Nullable iAdImpressionDate))completionHandler NS_DEPRECATED_IOS(8_0, 9_0, "Use requestAttributionDetailsWithBlock instead.");
 
 /*!
  * @method requestAttributionDetailsWithBlock:
@@ -102,7 +104,7 @@
  * Provides a way for an app to determine when an iAd was shown to the user
  * which resulted in the user's purchase of the app.
  */
-- (void)requestAttributionDetailsWithBlock:(void (^)(NSDictionary *attributionDetails, NSError *error))completionHandler NS_AVAILABLE_IOS(9_0);
+- (void)requestAttributionDetailsWithBlock:(void (^)(NSDictionary<NSString *, NSObject *> * _Nullable attributionDetails, NSError * _Nullable error))completionHandler NS_AVAILABLE_IOS(9_0);
 
 /*!
  * @method addClientToSegments:replaceExisting:
@@ -120,6 +122,9 @@
  * application.  If Limit Ad Tracking is enabled on the device, this method will
  * have no effect.
  */
-- (void)addClientToSegments:(NSArray *)segmentIdentifiers replaceExisting:(BOOL)replaceExisting NS_AVAILABLE_IOS(8_0);
+- (void)addClientToSegments:(NSArray<NSString *> *)segmentIdentifiers replaceExisting:(BOOL)replaceExisting NS_AVAILABLE_IOS(8_0);
 
 @end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADInterstitialAd.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADInterstitialAd.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADInterstitialAd.h	2016-09-23 21:54:31.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADInterstitialAd.h	2017-05-28 01:30:48.000000000 -0400
@@ -8,6 +8,8 @@
 #import <Foundation/Foundation.h>
 #import <iAd/ADBannerView.h>
 
+NS_ASSUME_NONNULL_BEGIN
+
 #define IAD_DEPRECATED_IOS_MSG(_iosIntro, _iosDep, _msg) \
     __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA, __IPHONE_##_iosIntro, __IPHONE_##_iosDep, _msg)
 
@@ -45,7 +47,7 @@
  * On iOS 5 and later, this property is a weak reference and cannot be used with
  * objects that modify the behavior of release or retain.
  */
-@property (nonatomic, weak) id<ADInterstitialAdDelegate> delegate;
+@property (nullable, nonatomic, weak) id<ADInterstitialAdDelegate> delegate;
 
 /*!
  * @property loaded
@@ -196,3 +198,6 @@
 - (void)interstitialAdActionDidFinish:(ADInterstitialAd *)interstitialAd;
 
 @end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h	2016-09-30 01:23:01.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h	2017-05-28 01:30:48.000000000 -0400
@@ -9,6 +9,8 @@
 
 @interface AVPlayerViewController (iAdPreroll)
 
+NS_ASSUME_NONNULL_BEGIN
+
 /*!
  * @method +preparePrerollAds
  *
@@ -36,7 +38,7 @@
  *
  * Passing nil as the completion handler is an error and will throw an exception.
  */
-- (void)playPrerollAdWithCompletionHandler:(void (^)(NSError *error))completionHandler NS_AVAILABLE_IOS(8_0);
+- (void)playPrerollAdWithCompletionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_AVAILABLE_IOS(8_0);
 
 /*!
  * @method -cancelPreroll
@@ -47,3 +49,5 @@
 - (void)cancelPreroll NS_AVAILABLE_IOS(8_0);
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/MPMoviePlayerController_iAdPreroll.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/MPMoviePlayerController_iAdPreroll.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/MPMoviePlayerController_iAdPreroll.h	2016-09-30 01:23:01.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/MPMoviePlayerController_iAdPreroll.h	2017-05-28 01:30:48.000000000 -0400
@@ -10,6 +10,8 @@
 #if TARGET_OS_IOS && TARGET_OS_EMBEDDED
 #import <MediaPlayer/MediaPlayer.h>
 
+NS_ASSUME_NONNULL_BEGIN
+
 /*!
  * @category MPMoviePlayerController (iAdPreroll)
  *
@@ -53,7 +55,7 @@
  * MPMoviePlayerController starts regular playback during pre-roll playback, the
  * ad will be skipped immediately.
  */
-- (void)playPrerollAdWithCompletionHandler:(void (^)(NSError *error))completionHandler NS_AVAILABLE_IOS(7_0);
+- (void)playPrerollAdWithCompletionHandler:(void (^)(NSError * _Nullable error))completionHandler NS_AVAILABLE_IOS(7_0);
 
 /*!
  * @method -cancelPreroll
@@ -64,4 +66,8 @@
 - (void)cancelPreroll NS_AVAILABLE_IOS(8_0);
 
 @end
+
+NS_ASSUME_NONNULL_END
+
 #endif
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/UIViewControlleriAdAdditions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/UIViewControlleriAdAdditions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/UIViewControlleriAdAdditions.h	2016-09-23 21:54:31.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/UIViewControlleriAdAdditions.h	2017-05-28 01:30:48.000000000 -0400
@@ -8,6 +8,8 @@
 
 #import <UIKit/UIKit.h>
 
+NS_ASSUME_NONNULL_BEGIN
+
 /*!
  * @enum ADInterstitialPresentationPolicy
  *
@@ -95,7 +97,7 @@
  * disabled, the view controller's content view will remain embedded - that operation
  * will not be reversed.
  */
-@property (nonatomic, retain, readonly) UIView *originalContentView NS_DEPRECATED_IOS(7_0, 10_0);
+@property (nullable, nonatomic, retain, readonly) UIView *originalContentView NS_DEPRECATED_IOS(7_0, 10_0);
 
 /*!
  * @property presentingFullScreenAd
@@ -144,3 +146,6 @@
 @property (NS_NONATOMIC_IOSONLY, readonly) BOOL shouldPresentInterstitialAd NS_DEPRECATED_IOS(7_0, 10_0);
 
 @end
+
+NS_ASSUME_NONNULL_END
+

```