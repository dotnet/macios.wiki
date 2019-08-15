# iAd.framework
https://github.com/xamarin/xamarin-macios/pull/6780

``` diff
diff -ruN /tmp/17156-27388/iAd.framework/Headers/ADActionViewControllerInterface.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADActionViewControllerInterface.h
--- /tmp/17156-27388/iAd.framework/Headers/ADActionViewControllerInterface.h	2019-07-17 15:20:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADActionViewControllerInterface.h	2019-07-12 11:20:01.000000000 -0400
@@ -10,6 +10,7 @@
 
 @class ADAdSpace;
 
+NS_DEPRECATED(10_14, 10_14, 8_0, 13_0)
 @protocol ADActionViewControllerInterface <NSObject>
 
 @property (nonatomic, readonly) BOOL readyForPresentation;
@@ -22,6 +23,7 @@
 
 @end
 
+NS_DEPRECATED(10_14, 10_14, 8_0, 13_0)
 @protocol ADActionViewControllerChildInterface <NSObject>
 
 - (void)actionViewControllerClosed;
diff -ruN /tmp/17156-27388/iAd.framework/Headers/ADBannerView.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h
--- /tmp/17156-27388/iAd.framework/Headers/ADBannerView.h	2019-07-17 15:20:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView.h	2019-07-08 05:46:53.000000000 -0400
@@ -21,6 +21,8 @@
  *   • -[ADInterstitialAdDelegate interstitialAd:didFailWithError:]
  *
  */
+
+NS_DEPRECATED(10_14, 10_14, 4_1, 13_0)
 extern NSString * const ADErrorDomain;
 
 /*!
@@ -86,7 +88,7 @@
     ADErrorAdResponseValidateFailure = 9,
     ADErrorAdAssetLoadPending = 10
 #endif
-} NS_ENUM_DEPRECATED_IOS(4_0, 10_0);
+} NS_ENUM_DEPRECATED(10_14, 10_14, 4_0, 10_0);
 
 /*!
  * @enum ADAdType
@@ -106,7 +108,7 @@
 typedef NS_ENUM(NSInteger, ADAdType) {
     ADAdTypeBanner,
     ADAdTypeMediumRectangle
-} NS_ENUM_DEPRECATED_IOS(6_0, 10_0);
+} NS_ENUM_DEPRECATED(10_14, 10_14, 6_0, 10_0);
 
 @protocol ADBannerViewDelegate;
 
@@ -124,7 +126,8 @@
  * managing the banner view must be correctly configured to ensure banner action
  * presentation works correctly.
  */
-NS_CLASS_DEPRECATED_IOS(4_0, 10_0) @interface ADBannerView : UIView
+NS_CLASS_DEPRECATED(10_14, 10_14, 4_0, 10_0)
+@interface ADBannerView : UIView
 
 /*!
  * @method initWithAdType:
@@ -194,6 +197,7 @@
 /*!
  * @protocol ADBannerViewDelegate
  */
+NS_DEPRECATED(10_14, 10_14, 4_1, 13_0)
 @protocol ADBannerViewDelegate <NSObject>
 @optional
 
@@ -258,6 +262,7 @@
 
 @end
 
+NS_DEPRECATED(14_0, 14_0, 12_0, 13_0)
 CGSize ADClampedBannerSize(CGSize size);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/17156-27388/iAd.framework/Headers/ADBannerView_Deprecated.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView_Deprecated.h
--- /tmp/17156-27388/iAd.framework/Headers/ADBannerView_Deprecated.h	2019-07-17 15:20:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADBannerView_Deprecated.h	2019-07-12 11:20:01.000000000 -0400
@@ -28,17 +28,17 @@
  */
 @interface ADBannerView (Deprecated)
 
-@property (nullable, nonatomic, copy) NSSet *requiredContentSizeIdentifiers NS_DEPRECATED_IOS(4_0, 6_0);
+@property (nullable, nonatomic, copy) NSSet *requiredContentSizeIdentifiers NS_DEPRECATED(10_14, 10_14, 4_0, 6_0);
 
-@property (nullable, nonatomic, copy) NSString *currentContentSizeIdentifier NS_DEPRECATED_IOS(4_0, 6_0);
+@property (nullable, nonatomic, copy) NSString *currentContentSizeIdentifier NS_DEPRECATED(10_14, 10_14, 4_0, 6_0);
 
-+ (CGSize)sizeFromBannerContentSizeIdentifier:(NSString *)contentSizeIdentifier NS_DEPRECATED_IOS(4_0, 6_0);
++ (CGSize)sizeFromBannerContentSizeIdentifier:(NSString *)contentSizeIdentifier NS_DEPRECATED(10_14, 10_14, 4_0, 6_0);
 
 @end
 
-extern NSString * const ADBannerContentSizeIdentifier320x50 NS_DEPRECATED_IOS(4_0, 4_2);
-extern NSString * const ADBannerContentSizeIdentifier480x32 NS_DEPRECATED_IOS(4_0, 4_2);
-extern NSString * const ADBannerContentSizeIdentifierPortrait NS_DEPRECATED_IOS(4_2, 6_0);
-extern NSString * const ADBannerContentSizeIdentifierLandscape NS_DEPRECATED_IOS(4_2, 6_0);
+extern NSString * const ADBannerContentSizeIdentifier320x50 NS_DEPRECATED(10_14, 10_14, 4_0, 4_2);
+extern NSString * const ADBannerContentSizeIdentifier480x32 NS_DEPRECATED(10_14, 10_14, 4_0, 4_2);
+extern NSString * const ADBannerContentSizeIdentifierPortrait NS_DEPRECATED(10_14, 10_14, 4_2, 6_0);
+extern NSString * const ADBannerContentSizeIdentifierLandscape NS_DEPRECATED(10_14, 10_14, 4_2, 6_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/17156-27388/iAd.framework/Headers/ADClient.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h
--- /tmp/17156-27388/iAd.framework/Headers/ADClient.h	2019-07-17 15:20:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADClient.h	2019-07-12 11:17:40.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE_IOS(7_1) @interface ADClient : NSObject
+NS_CLASS_AVAILABLE(14_0, 7_1) @interface ADClient : NSObject
 
 /*!
  * @method sharedClient
@@ -21,7 +21,7 @@
  * @discussion
  * ADClient is a singleton object.
  */
-+ (ADClient *)sharedClient NS_AVAILABLE_IOS(7_1);
++ (ADClient *)sharedClient NS_AVAILABLE(14_0, 7_1);
 
 /*!
  * @const ADClientErrorDomain
@@ -62,7 +62,7 @@
     ADClientErrorLimitAdTracking = 1,
     ADClientErrorMissingData = 2,
     ADClientErrorCorruptResponse = 3
-};
+} NS_ENUM_AVAILABLE(10_14, 7_1);
 
 /*!
  * @method determineAppInstallationAttributionWithCompletionHandler:
@@ -80,7 +80,8 @@
  * Provides a way for an app to determine if it was installed by the user in
  * response to seeing an iAd for the app.
  */
-- (void)determineAppInstallationAttributionWithCompletionHandler:(void (^)(BOOL appInstallationWasAttributedToiAd))completionHandler NS_DEPRECATED_IOS(7_1, 9_0, "Use requestAttributionDetailsWithBlock instead.");
+
+- (void)determineAppInstallationAttributionWithCompletionHandler:(void (^)(BOOL appInstallationWasAttributedToiAd))completionHandler NS_DEPRECATED(10_14, 10_14, 7_1, 9_0, "Use requestAttributionDetailsWithBlock instead.");
 
 /*!
  * @method lookupAdConversionDetails:
@@ -95,7 +96,7 @@
  * Provides a way for an app to determine when an iAd was shown to the user
  * which resulted in the user's purchase of the app.
  */
-- (void)lookupAdConversionDetails:(void (^)(NSDate * _Nullable appPurchaseDate, NSDate * _Nullable iAdImpressionDate))completionHandler NS_DEPRECATED_IOS(8_0, 9_0, "Use requestAttributionDetailsWithBlock instead.");
+- (void)lookupAdConversionDetails:(void (^)(NSDate * _Nullable appPurchaseDate, NSDate * _Nullable iAdImpressionDate))completionHandler NS_DEPRECATED(10_14, 10_14, 8_0, 9_0, "Use requestAttributionDetailsWithBlock instead.");
 
 /*!
  * @method requestAttributionDetailsWithBlock:
@@ -112,7 +113,7 @@
  * Provides a way for an app to determine when an iAd was shown to the user
  * which resulted in the user's purchase of the app.
  */
-- (void)requestAttributionDetailsWithBlock:(void (^)(NSDictionary<NSString *, NSObject *> * _Nullable attributionDetails, NSError * _Nullable error))completionHandler NS_AVAILABLE_IOS(9_0);
+- (void)requestAttributionDetailsWithBlock:(void (^)(NSDictionary<NSString *, NSObject *> * _Nullable attributionDetails, NSError * _Nullable error))completionHandler NS_AVAILABLE(14_0, 9_0);
 
 /*!
  * @method addClientToSegments:replaceExisting:
@@ -130,7 +131,7 @@
  * application.  If Limit Ad Tracking is enabled on the device, this method will
  * have no effect.
  */
-- (void)addClientToSegments:(NSArray<NSString *> *)segmentIdentifiers replaceExisting:(BOOL)replaceExisting NS_AVAILABLE_IOS(8_0);
+- (void)addClientToSegments:(NSArray<NSString *> *)segmentIdentifiers replaceExisting:(BOOL)replaceExisting NS_DEPRECATED(10_14, 10_14, 8_0, 13_0);
 
 @end
 
diff -ruN /tmp/17156-27388/iAd.framework/Headers/ADInterstitialAd.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADInterstitialAd.h
--- /tmp/17156-27388/iAd.framework/Headers/ADInterstitialAd.h	2019-07-17 15:20:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/ADInterstitialAd.h	2019-07-08 05:46:53.000000000 -0400
@@ -12,9 +12,7 @@
 
 #pragma clang system_header
 
-#define IAD_DEPRECATED_IOS_MSG(_iosIntro, _iosDep, _msg) \
-    __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA, __IPHONE_##_iosIntro, __IPHONE_##_iosDep, _msg)
-
+NS_CLASS_DEPRECATED(10_14, 10_14, 4_3, 10_0)
 @protocol ADInterstitialAdDelegate;
 
 /*!
@@ -37,7 +35,9 @@
  * Note that using interstitial ads on iPhones running iOS < 7.0 will cause an
  * exception to be thrown.
  */
-NS_CLASS_DEPRECATED_IOS(4_3, 10_0) @interface ADInterstitialAd : NSObject
+
+NS_CLASS_DEPRECATED(10_14, 10_14, 4_3, 10_0)
+@interface ADInterstitialAd : NSObject
 
 /*!
  * @property delegate
@@ -120,13 +120,15 @@
  * User dismissal of either the interstitial or the ad unit to which it is
  * linked will restore control to the application immediately.
  */
-- (void)presentFromViewController:(UIViewController *)viewController IAD_DEPRECATED_IOS_MSG(4_3, 7_0, "Use -[UIViewController requestInterstitialAdPresentation] and related APIs documented in <iAd/UIViewControlleriAdAdditions.h>.");
+- (void)presentFromViewController:(UIViewController *)viewController;
 
 @end
 
 /*!
  * @protocol ADInterstitialAdDelegate
  */
+
+NS_CLASS_DEPRECATED(10_14, 10_14, 4_3, 10_0)
 @protocol ADInterstitialAdDelegate <NSObject>
 
 /*!
@@ -201,12 +203,10 @@
 
 @end
 
+NS_CLASS_DEPRECATED(10_14, 10_14, 12_0, 13_0)
 @interface ADInterstitialAdPresentationViewController : UIViewController
 
-#pragma clang diagnostic push
-#pragma clang diagnostic ignored "-Wdeprecated-declarations"
 - (id)initForInterstitialAd:(ADInterstitialAd *)interstitialAd;
-#pragma clang diagnostic pop
 - (BOOL)shouldTestVisibilityAtPoint:(CGPoint)point;
 
 @end
diff -ruN /tmp/17156-27388/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h
--- /tmp/17156-27388/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h	2019-07-17 15:20:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/AVPlayerViewController_iAdPreroll.h	2019-07-12 11:20:00.000000000 -0400
@@ -9,7 +9,7 @@
 #if TARGET_OS_IOS
 #import <AVKit/AVPlayerViewController.h>
 
-@interface AVPlayerViewController (iAdPreroll)
+NS_CLASS_DEPRECATED(14_0, 14_0, 8_0, 13_0) @interface AVPlayerViewController (iAdPreroll)
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /tmp/17156-27388/iAd.framework/Headers/UIViewControlleriAdAdditions.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/UIViewControlleriAdAdditions.h
--- /tmp/17156-27388/iAd.framework/Headers/UIViewControlleriAdAdditions.h	2019-07-17 15:20:53.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/iAd.framework/Headers/UIViewControlleriAdAdditions.h	2019-07-08 05:46:53.000000000 -0400
@@ -34,7 +34,7 @@
     ADInterstitialPresentationPolicyNone = 0,
     ADInterstitialPresentationPolicyAutomatic,
     ADInterstitialPresentationPolicyManual
-}  NS_ENUM_DEPRECATED_IOS(7_0, 10_0);
+}  NS_ENUM_DEPRECATED(10_14, 10_14, 7_0, 10_0);
 
 /*!
  * @category UIViewController (iAdAdditions)
@@ -61,7 +61,7 @@
  * view controller's interstitialPresentationPolicy is set to something other
  * than ADInterstitialPresentationPolicyNone.
  */
-+ (void)prepareInterstitialAds NS_DEPRECATED_IOS(7_0, 10_0);
++ (void)prepareInterstitialAds NS_DEPRECATED(10_14, 10_14, 7_0, 10_0);
 
 /*!
  * @property interstitialPresentationPolicy
@@ -72,7 +72,7 @@
  * -requestInterstitialAdPresentation. By default the policy is "None", so to be
  * able to present an interstitial it must be changed to either "Automatic" or "Manual".
  */
-@property (nonatomic, assign) ADInterstitialPresentationPolicy interstitialPresentationPolicy NS_DEPRECATED_IOS(7_0, 10_0);
+@property (nonatomic, assign) ADInterstitialPresentationPolicy interstitialPresentationPolicy NS_DEPRECATED(10_14, 10_14, 7_0, 10_0);
 
 /*!
  * @property canDisplayBannerAds
@@ -87,7 +87,7 @@
  *
  * @seealso originalContentView
  */
-@property (nonatomic, assign) BOOL canDisplayBannerAds NS_DEPRECATED_IOS(7_0, 10_0);
+@property (nonatomic, assign) BOOL canDisplayBannerAds NS_DEPRECATED(10_14, 10_14, 7_0, 10_0);
 
 /*!
  * @property originalContentView
@@ -99,7 +99,7 @@
  * disabled, the view controller's content view will remain embedded - that operation
  * will not be reversed.
  */
-@property (nullable, nonatomic, strong, readonly) UIView *originalContentView NS_DEPRECATED_IOS(7_0, 10_0);
+@property (nullable, nonatomic, strong, readonly) UIView *originalContentView NS_DEPRECATED(10_14, 10_14, 7_0, 10_0);
 
 /*!
  * @property presentingFullScreenAd
@@ -108,7 +108,7 @@
  * Can be used to query the controller to determine if it is presenting a full screen
  * ad, which may be an interstitial or the iAd shown when the user taps a banner.
  */
-@property (nonatomic, readonly, getter=isPresentingFullScreenAd) BOOL presentingFullScreenAd NS_DEPRECATED_IOS(7_0, 10_0);
+@property (nonatomic, readonly, getter=isPresentingFullScreenAd) BOOL presentingFullScreenAd NS_DEPRECATED(10_14, 10_14, 7_0, 10_0);
 
 /*!
  * @property displayingBannerAd
@@ -116,7 +116,7 @@
  * @discussion
  * Can be used to query the controller to determine if it is displaying a banner ad.
  */
-@property (nonatomic, readonly, getter=isDisplayingBannerAd) BOOL displayingBannerAd NS_DEPRECATED_IOS(7_0, 10_0);
+@property (nonatomic, readonly, getter=isDisplayingBannerAd) BOOL displayingBannerAd NS_DEPRECATED(10_14, 10_14, 7_0, 10_0);
 
 /*!
  * @method requestInterstitialAdPresentation
@@ -130,7 +130,7 @@
  * manage significant state changes, such as game levels. Returns YES if an interstitial
  * will be presented.
  */
-- (BOOL)requestInterstitialAdPresentation NS_DEPRECATED_IOS(7_0, 10_0);
+- (BOOL)requestInterstitialAdPresentation NS_DEPRECATED(10_14, 10_14, 7_0, 10_0);
 
 /*!
  * @method shouldPresentInterstitialAd
@@ -145,7 +145,7 @@
  * state. The method will be invoked when the framework is about to present an interstitial
  * ad in the ADInterstitialPresentationPolicyAutomatic configuration.
  */
-@property (NS_NONATOMIC_IOSONLY, readonly) BOOL shouldPresentInterstitialAd NS_DEPRECATED_IOS(7_0, 10_0);
+@property (NS_NONATOMIC_IOSONLY, readonly) BOOL shouldPresentInterstitialAd NS_DEPRECATED(10_14, 10_14, 7_0, 10_0);
 
 @end
 

```